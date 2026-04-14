#include <deos.h>
#include <videobuf.h>
#include <timeout.h>
#include <socketapi.h>
#include <lwip-socket.h>
#include <mem.h>
#include <string.h>


#define DATA_BUFF_LEN 32
// *************************************************************************************************
// Description: Introduction to socket programming within Deos.
// This example demonstrates the basic use of the Deos Socket API Library, the Mailbox Transport
// Library and the Network Server Process by setting up a UDP and a TCP connection.  The Socket API
// Library relies on functions within the ANSI Library, and the Mailbox Transport Library requires a
// configuration file (mailbox-transport.config).  All of theses libraries and the config file must
// be loaded onto the target, and the C++ link options "Additional Options" within OpenArbor must
// include: -lsal -lansi -lmtl.
//
// The Deos Network Server is based on lwIP. Access to lwIP network stack socket capability and
// services is provided through the Socket Library API. Lack of Socket API support indicates
// unsupported lwIP service(s).  Please refer to the User Guide for the Deos LWIP Network Stack for
// details on which services are supported.
//
// To run this example, load your executable and mailbox-transport.config file onto the target,
// along with the libraries described above.  The main thread of the application creates two threads,
// one for the UDP connection and one for the TCP connection.  Once the application is running, you
// need to create the UDP and TCP clients, as follows:
//
// To create the UDP client, execute the UDP-echo.py script from a DESK command prompt.  This python
// script will prompt you to type anything.  If everything is loaded properly, you will see your
// data displayed on your target and echoed back to the DESK window.
//
// To create the TCP client, create a telnet session with the target. You will be prompted to enter
// some text.  If everything is loaded properly, the text you entered will be displayed on the
// target and echoed back to your telnet window.
//**************************************************************************************************

typedef struct Data{
	char label[8];
	uint64_t data;
} Data;

Data dataBuffer[DATA_BUFF_LEN];
int dIdx = 0;
int dIdxW = 0;


int setupTransport(clientConnectionHandleType &connectionHandle, char* connectionId)
//**************************************************************************************************
// Function used to set up the mailbox transport for a network connection.
// The steps for setting up the transport layer and establishing a connection with the Network
// Server are identical for UDP and TCP.  This example uses one MTL configuration file to configure
// both connections (UDP and TCP). Within Deos, you are only allowed one MTL config file per process.
// For details on the format and content of the config file refer to Chapter 3. Configuration File
// in the User Guide for the Deos Mailbox Transport Library.
//**************************************************************************************************
{
  int setupStatus, setupError;
  void * sendBuffer;
  size_t bufferSizeInBytes;
  VideoStream	VideoOutErr (14, 0, 4, 80);

  if ((setupStatus = socketTransportInitialize("mailbox-transport.config","transportConfigurationId",(uint32_t)waitIndefinitely,&setupError)) != transportSuccess)
    VideoOutErr << "socketTransportInitialize returned 0x" << setupStatus << ", error " << setupError << "\n";
  else if ((setupStatus = socketTransportClientInitialize((uint32_t)waitIndefinitely, &setupError)) != transportSuccess)
    VideoOutErr << "socketTransportClientInitialize returned 0x" << setupStatus << ", error " << setupError << "\n";
  else if ((setupStatus = socketTransportCreateConnection(connectionId, (uint32_t)waitIndefinitely, COMPATIBILITY_ID_2, &connectionHandle, &sendBuffer, &bufferSizeInBytes, &setupError)) != transportSuccess)
    VideoOutErr << "socketTransportCreateConnection returned 0x" << setupStatus << ", error " << setupError << "\n";
  else if ((setupStatus = socketTransportSetConnectionForThread(currentThreadHandle(), connectionHandle, (uint32_t)waitIndefinitely, &setupError)) != transportSuccess)
    VideoOutErr << "socketTransportSetConnectionForThread returned 0x" << setupStatus << ", error " << setupError << "\n";

  return setupStatus;
}

char receiveBuffer[65535];

void TCPserver(uintData_t)
//***************************************************************************************************
// Function (thread) to handle the TCP connection
// This thread is defined as a slack consumer in the pd (process developer) xml file.  For details
// on slack, refer to the Deos User's Guide, section "Slack Scheduling".
//***************************************************************************************************
{
  clientConnectionHandleType TCPconnectionHandle;
  sockaddr_in socketAddr;
  socklen_t socketAddrLen = sizeof(sockaddr);
  int TCPsocket, clientSocket, bindStatus;
  void * sendBuffer;
  int numBytes, index;
  VideoStream VideoOutTCPtitle(8, 0, 1, 80);
  VideoStream VideoOutTCP(9, 0, 10, 80);
  char label[8];

  // set up the mailbox transport
  if (setupTransport(TCPconnectionHandle, (char*)"connectionId2") != transportSuccess)
  {
    VideoOutTCP << "TCP transport set up failed \n";
    waitUntilNextPeriod();
  }

	// Create a TCP socket (SOCK_STREAM) to listen for connection requests; default set up is "blocking"
  TCPsocket = socket(AF_INET, SOCK_STREAM, 0);
  if (TCPsocket == SOCKET_ERROR)
  {
    VideoOutTCP << "Error creating TCP socket \n";
    waitUntilNextPeriod();
  }

  // Bind the socket to port 23
  socketAddr.sin_family = AF_INET;
  socketAddr.sin_port = htons(1234);  // port number must be in network byte order
  socketAddr.sin_addr.s_addr = INADDR_ANY;
  if (bindStatus = bind(TCPsocket, (sockaddr *)&socketAddr, sizeof(sockaddr_in)) == SOCKET_ERROR)
  {
    VideoOutTCP << "Error binding TCP socket \n";
    waitUntilNextPeriod();
  }

  // Transport and socket were successfully set up
  // Listen for a connection request from a client
  listen(TCPsocket, 1);


  while (1)
  {
    // Accept a connection request from the client, and create a socket for communicating with the client.
    clientSocket = accept(TCPsocket, (sockaddr *)&socketAddr, &socketAddrLen);


      index = 0;
      // Receive characters from the TCP client until end-of-line is detected or the connection is closed.
      // The logic handles clients that send an entire line at once, or individual characters.
      // Messages containing control characters are ignored.
      do {
      numBytes = recv(clientSocket, &label, sizeof(label) , 0);
      } while(numBytes == 0);
      int i;
      VideoOutTCP << "label " << label << "recvd" << dataBuffer[dIdx].label << endl;
      for(i = 0; (i < sizeof(label) -1) && (label[i] == dataBuffer[dIdx].label[i]);i++);
      if(i >= 7){
    	  send(clientSocket, dataBuffer + dIdx, sizeof(Data), 0);
    	  VideoOutTCP << "label " << label << "sent" << dIdx << endl;
    	  dIdx = (dIdx + 1) % DATA_BUFF_LEN;
      }

      // stream the message to the video display
      closesocket(clientSocket);
      waitUntilNextPeriod();

  }
} // end of TCPserver

void genData(uintData_t d){
	uint64_t n = 0;
	char str[8] = "TEST123";
	VideoStream	VideoOut (0, 0, 32, 80);
	while(1){

		n ++;
		for(int i = 0; i < 8; i++){dataBuffer[dIdxW].label[i]=str[i];}
		dataBuffer[dIdxW].data = n;
		dIdxW = (dIdxW + 1) % DATA_BUFF_LEN;
		//VideoOut << dataBuffer[dIdxW].label << dataBuffer[dIdxW].data << endl;
		waitUntilNextPeriod();
	}


}

int main(void)
//***************************************************************************************************
// The main() thread is responsible for creating the UDP and TCP threads...that's it.  So, once these
// two threads are created, we'll delete the main thread so that it's thread budget is returned to
// slack for other processes to use.
//***************************************************************************************************
{
  VideoStream VideoOutMain(0, 0, 3, 80);
  VideoOutMain << "Data send test";

  // Create the UDP and TCP server threads
  thread_handle_t TCPhandle,writerHandle;
  threadStatus ts;


  ts = createThread("TCPserver", "TCPThreadTemplate", TCPserver, 0, &TCPhandle );
  if (ts != threadSuccess)
  {
    VideoOutMain << "Unable to create TCP server thread " << (uint32_t)ts << endl;
  }
  ts = createThread("writer", "WriterThreadTemplate", genData, 0, &writerHandle );
  if (ts != threadSuccess)
  {
    VideoOutMain << "Unable to create data generaator thread " << (uint32_t)ts << endl;
  }
   // Let's go ahead and delete this thread
   deleteThread(currentThreadHandle());
}
