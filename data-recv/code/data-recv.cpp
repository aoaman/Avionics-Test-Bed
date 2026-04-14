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
void goToSleep()
//**************************************************************************************************
// Function used to loop indefinitely when a failure occurs.  How you handle failure cases depends
// on your system requirements and design.  If you choose to delete the process with the failure,
// the video display destructor would run and any error messages displayed on the video display
// would be lost...therefore, it's better to loop forever.
//**************************************************************************************************
{
  while(1) waitUntilNextPeriod();
}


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
  int TCPsocket;
  void * sendBuffer;

  int numBytes, index;
  int recieved = 0;
  int failed = 0;
  VideoStream VideoOutTCPtitle(8, 0, 1, 80);
  VideoStream VideoOutTCP(9, 0, 2, 80);

  // set up the mailbox transport
  if (setupTransport(TCPconnectionHandle, (char*)"connectionId2") != transportSuccess)
  {
    VideoOutTCP << "TCP transport set up failed \n";
    goToSleep();
  }
  socketAddr.sin_family = AF_INET;
  socketAddr.sin_port = htons(1234);  // port number must be in network byte order

  socketAddr.sin_addr.s_addr = inet_addr("192.168.1.83");




  while (1)
  {
	  Data message = {"TEST123",0};
	  VideoOutTCPtitle << "Received: " << recieved  << " / " << recieved + failed << endl;
    // Accept a connection request from the client, and create a socket for communicating with the client.
	  TCPsocket = socket(AF_INET, SOCK_STREAM, 0);
	  if (TCPsocket == SOCKET_ERROR)
	  {
		VideoOutTCP << "Error creating TCP socket \n";
		goToSleep();
	  }
	  struct timeval timeout;
	  timeout.tv_sec = 0;
	  timeout.tv_usec = 100000;

	  setsockopt(TCPsocket, SOL_SOCKET, SO_RCVTIMEO, &timeout, sizeof (timeout));


	  setsockopt(TCPsocket, SOL_SOCKET, SO_SNDTIMEO, &timeout, sizeof (timeout));
	  // Bind the socket to port 23

	  connect(TCPsocket,(sockaddr *)&socketAddr, sizeof(socketAddr));
	  send(TCPsocket,&message.label,8,0);
	  recv(TCPsocket,&message,sizeof(message),0);
	  if(message.data != 0){
		  recieved++;
	  } else{
		  failed++;
	  }
	  closesocket(TCPsocket);

	  VideoOutTCP << message.label << ":" << (int)message.data << endl;
	  waitUntilNextPeriod();
  }
} // end of TCPserver


int main(void)
//***************************************************************************************************
// The main() thread is responsible for creating the UDP and TCP threads...that's it.  So, once these
// two threads are created, we'll delete the main thread so that it's thread budget is returned to
// slack for other processes to use.
//***************************************************************************************************
{
  VideoStream VideoOutMain(0, 0, 3, 80);
  VideoOutMain << "Data receive test";

  // Create the UDP and TCP server threads
  thread_handle_t TCPhandle;
  threadStatus ts;


  ts = createThread("TCPserver", "TCPThreadTemplate", TCPserver, 0, &TCPhandle );
  if (ts != threadSuccess)
  {
    VideoOutMain << "Unable to create TCP server thread " << (uint32_t)ts << endl;
  }

   // Let's go ahead and delete this thread
   deleteThread(currentThreadHandle());
}
