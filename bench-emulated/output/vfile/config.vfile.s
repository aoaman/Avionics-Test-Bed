/* vfile Configuration */ 
/* Generated: Wed Jan 14 19:10:04 2026 */ 

.data
.P2align 3
__config_endianness:
.long 0x12345678                        /* Little-endian systems will interpret this as 0x78563412 and will know to reverse larger integers. */
__vfile_version_number:
.long 0x00000009                        /* Version increments if the format of this file changes */
__length_of_file:
.long __end_of_file                     /* Offset of __end_of_file */

__offset_to_quotas:
.long __quotas                          /* Offset of __quotas */

__offset_to_maximums:
.long __maximums                        /* Offset of __maximums */

__offset_to_stdio:
.long __stdio                           /* Offset of __stdio */

__number_of_aliases:
.long 0x00000008                        /* This is the number of entries in alias array */
__offset_to_aliases:
.long __aliases                         /* Offset of __aliases */

__number_of_inodes:
.long 0x00000016                        /* This is the number of entries in inode array */
__offset_to_inodes:
.long __inodes                          /* Offset of __inodes */

__number_of_sysfses:
.long 0x00000000                        /* This is the number of entries in sysfs array */
__offset_to_sysfses:
.long __sysfses                         /* Offset of __sysfses */

__number_of_systemSemaphores:
.long 0x00000000                        /* This is the number of entries in systemSemaphore array */
__offset_to_systemSemaphores:
.long __systemSemaphores                /* Offset of __systemSemaphores */

__offset_to_cvt_data:
.long __cvt_data                        /* Offset of __cvt_data */

__quotas:
.long 0x00000032                        /* Number of file descriptors. */
.long 0x00000004                        /* Maximum number of installed character device drivers. */
.long 0x00000004                        /* Maximum number of installed character devices. */

__maximums:
.long 0x00000041                        /* Maximum length of an individual path name component. */
.long 0x00000200                        /* Maximum length of a fully qualified path name. */
.long 0x0000000a                        /* Maximum number of path components in a single path (directory depth). */
.long 0x0000000a                        /* Maximum number of queueable asynchronous I/O operations. */

__stdio:
.long 0x00000000                        /* Maximum file buffer size. */

__aliases:
/* Alias 0: crittbl -> libvfile-support.so */
.long __string_00000000                 /* Pointer to 'crittbl' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

/* Alias 1: crittbl.deos -> libvfile-support.so */
.long __string_00000002                 /* Pointer to 'crittbl.deos' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

/* Alias 2: kfs -> libkfs.so */
.long __string_00000003                 /* Pointer to 'kfs' */
.long __string_00000004                 /* Pointer to 'libkfs.so' */

/* Alias 3: null -> libvfile-support.so */
.long __string_00000005                 /* Pointer to 'null' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

/* Alias 4: res -> libvfile-support.so */
.long __string_00000006                 /* Pointer to 'res' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

/* Alias 5: videobuf -> libvfile-support.so */
.long __string_00000007                 /* Pointer to 'videobuf' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

/* Alias 6: vm -> libvfile-support.so */
.long __string_00000008                 /* Pointer to 'vm' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

/* Alias 7: zero -> libvfile-support.so */
.long __string_00000009                 /* Pointer to 'zero' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

__inodes:
/* Inode 0: (hash=0x79D3D2D4) / */
.long 0x79d3d2d4                        /* Hash of '/' */
.long __string_0000000A                 /* Pointer to '/' */
.long 0x00000000                        /* Hash of '' */
.long __string_0000000B                 /* Pointer to '' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 1: (hash=0x1AD14C10) /cffs */
.long 0x79d3d2d4                        /* Hash of '/' */
.long __string_0000000A                 /* Pointer to '/' */
.long 0xbe26dcc4                        /* Hash of 'cffs' */
.long __string_0000000C                 /* Pointer to 'cffs' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 2: (hash=0x8885125F) /deostest */
.long 0x79d3d2d4                        /* Hash of '/' */
.long __string_0000000A                 /* Pointer to '/' */
.long 0x56e694ea                        /* Hash of 'deostest' */
.long __string_0000000D                 /* Pointer to 'deostest' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 3: (hash=0x3B3DD377) /deostest/crittbl.deos */
.long 0x8885125f                        /* Hash of '/deostest' */
.long __string_0000000E                 /* Pointer to '/deostest' */
.long 0xe62f8c55                        /* Hash of 'crittbl.deos' */
.long __string_00000002                 /* Pointer to 'crittbl.deos' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 4: (hash=0x37274863) /dev */
.long 0x79d3d2d4                        /* Hash of '/' */
.long __string_0000000A                 /* Pointer to '/' */
.long 0x1173f105                        /* Hash of 'dev' */
.long __string_0000000F                 /* Pointer to 'dev' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 5: (hash=0x37E6C10E) /dev/cffs */
.long 0x37274863                        /* Hash of '/dev' */
.long __string_00000010                 /* Pointer to '/dev' */
.long 0xbe26dcc4                        /* Hash of 'cffs' */
.long __string_0000000C                 /* Pointer to 'cffs' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 6: (hash=0x525E3BED) /dev/kfs */
.long 0x37274863                        /* Hash of '/dev' */
.long __string_00000010                 /* Pointer to '/dev' */
.long 0x41681174                        /* Hash of 'kfs' */
.long __string_00000003                 /* Pointer to 'kfs' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 7: (hash=0xAC0BE185) /dev/null */
.long 0x37274863                        /* Hash of '/dev' */
.long __string_00000010                 /* Pointer to '/dev' */
.long 0x25cbfc4f                        /* Hash of 'null' */
.long __string_00000005                 /* Pointer to 'null' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 8: (hash=0x221EEC58) /dev/zero */
.long 0x37274863                        /* Hash of '/dev' */
.long __string_00000010                 /* Pointer to '/dev' */
.long 0xabdef192                        /* Hash of 'zero' */
.long __string_00000009                 /* Pointer to 'zero' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 9: (hash=0x673CA812) /kfs */
.long 0x79d3d2d4                        /* Hash of '/' */
.long __string_0000000A                 /* Pointer to '/' */
.long 0x41681174                        /* Hash of 'kfs' */
.long __string_00000003                 /* Pointer to 'kfs' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 10: (hash=0xBBF31B5E) /mount */
.long 0x79d3d2d4                        /* Hash of '/' */
.long __string_0000000A                 /* Pointer to '/' */
.long 0x3ae9fa03                        /* Hash of 'mount' */
.long __string_00000011                 /* Pointer to 'mount' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 11: (hash=0x8F2714E0) /proc */
.long 0x79d3d2d4                        /* Hash of '/' */
.long __string_0000000A                 /* Pointer to '/' */
.long 0x2bd08434                        /* Hash of 'proc' */
.long __string_00000012                 /* Pointer to 'proc' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 12: (hash=0xD38740FE) /proc/files */
.long 0x8f2714e0                        /* Hash of '/proc' */
.long __string_00000013                 /* Pointer to '/proc' */
.long 0x06354059                        /* Hash of 'files' */
.long __string_00000014                 /* Pointer to 'files' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 13: (hash=0x15B51EE0) /proc/kernel */
.long 0x8f2714e0                        /* Hash of '/proc' */
.long __string_00000013                 /* Pointer to '/proc' */
.long 0x5dd29aab                        /* Hash of 'kernel' */
.long __string_00000015                 /* Pointer to 'kernel' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 14: (hash=0xDFBECBCA) /proc/kernel/crittbl */
.long 0x15b51ee0                        /* Hash of '/proc/kernel' */
.long __string_00000016                 /* Pointer to '/proc/kernel' */
.long 0x5190e3e1                        /* Hash of 'crittbl' */
.long __string_00000000                 /* Pointer to 'crittbl' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 15: (hash=0x3574056E) /proc/res */
.long 0x8f2714e0                        /* Hash of '/proc' */
.long __string_00000013                 /* Pointer to '/proc' */
.long 0x79b2da48                        /* Hash of 'res' */
.long __string_00000006                 /* Pointer to 'res' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 16: (hash=0xF453D36C) /proc/videobuf */
.long 0x8f2714e0                        /* Hash of '/proc' */
.long __string_00000013                 /* Pointer to '/proc' */
.long 0x0d0b4afc                        /* Hash of 'videobuf' */
.long __string_00000007                 /* Pointer to 'videobuf' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 17: (hash=0xA470A94B) /proc/vm */
.long 0x8f2714e0                        /* Hash of '/proc' */
.long __string_00000013                 /* Pointer to '/proc' */
.long 0x0bbfd16a                        /* Hash of 'vm' */
.long __string_00000008                 /* Pointer to 'vm' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 18: (hash=0xB8535444) /sys */
.long 0x79d3d2d4                        /* Hash of '/' */
.long __string_0000000A                 /* Pointer to '/' */
.long 0x9e07ed22                        /* Hash of 'sys' */
.long __string_00000017                 /* Pointer to 'sys' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 19: (hash=0x1CC8344C) /sys/dev */
.long 0xb8535444                        /* Hash of '/sys' */
.long __string_00000018                 /* Pointer to '/sys' */
.long 0x1173f105                        /* Hash of 'dev' */
.long __string_0000000F                 /* Pointer to 'dev' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 20: (hash=0xD7DEC4B6) /sys/vfile */
.long 0xb8535444                        /* Hash of '/sys' */
.long __string_00000018                 /* Pointer to '/sys' */
.long 0x1d6b0b7e                        /* Hash of 'vfile' */
.long __string_00000019                 /* Pointer to 'vfile' */
.long 0x00000000                        /* No sysfs child element */
/* Inode 21: (hash=0x4260F1CF) /sys/vfile/debug-level */
.long 0xd7dec4b6                        /* Hash of '/sys/vfile' */
.long __string_0000001A                 /* Pointer to '/sys/vfile' */
.long 0x838af239                        /* Hash of 'debug-level' */
.long __string_0000001B                 /* Pointer to 'debug-level' */
.long 0x00000000                        /* No sysfs child element */

__sysfses:

__systemSemaphores:

__vfile_string_table:
__string_00000000:
.ascii "crittbl"
.byte           0

__string_00000001:
.ascii "libvfile-support.so"
.byte           0

__string_00000002:
.ascii "crittbl.deos"
.byte           0

__string_00000003:
.ascii "kfs"
.byte           0

__string_00000004:
.ascii "libkfs.so"
.byte           0

__string_00000005:
.ascii "null"
.byte           0

__string_00000006:
.ascii "res"
.byte           0

__string_00000007:
.ascii "videobuf"
.byte           0

__string_00000008:
.ascii "vm"
.byte           0

__string_00000009:
.ascii "zero"
.byte           0

__string_0000000A:
.ascii "/"
.byte           0

__string_0000000B:
.ascii ""
.byte           0

__string_0000000C:
.ascii "cffs"
.byte           0

__string_0000000D:
.ascii "deostest"
.byte           0

__string_0000000E:
.ascii "/deostest"
.byte           0

__string_0000000F:
.ascii "dev"
.byte           0

__string_00000010:
.ascii "/dev"
.byte           0

__string_00000011:
.ascii "mount"
.byte           0

__string_00000012:
.ascii "proc"
.byte           0

__string_00000013:
.ascii "/proc"
.byte           0

__string_00000014:
.ascii "files"
.byte           0

__string_00000015:
.ascii "kernel"
.byte           0

__string_00000016:
.ascii "/proc/kernel"
.byte           0

__string_00000017:
.ascii "sys"
.byte           0

__string_00000018:
.ascii "/sys"
.byte           0

__string_00000019:
.ascii "vfile"
.byte           0

__string_0000001A:
.ascii "/sys/vfile"
.byte           0

__string_0000001B:
.ascii "debug-level"
.byte           0


.P2align 3
__cvt_data:
__vfile_cvt_version_number:
.long 0x00000009                        /* Version increments if the format of this file changes */
__cvt_number_of_contributors:
.long 0x00000004                        /* This is the number of contributing files and their names */
__offset_to_cvt_contributors:
.long __cvt_contributors                /* Offset of __cvt_contributors */

__cvt_number_of_quotas:
.long 0x00000004                        /* This is the number of entries in CVT quotas array */
__offset_to_cvt_quotas:
.long __cvt_quotas                      /* Offset of __cvt_quotas */

__cvt_number_of_maximums:
.long 0x00000001                        /* This is the number of entries in CVT maximums array */
__offset_to_cvt_maximums:
.long __cvt_maximums                    /* Offset of __cvt_maximums */

__cvt_number_of_stdios:
.long 0x00000000                        /* This is the number of entries in CVT stdios array */
__offset_to_cvt_stdios:
.long __cvt_stdios                      /* Offset of __cvt_stdios */

__cvt_number_of_aliases:
.long 0x00000008                        /* This is the number of entries in CVT aliases array */
__offset_to_cvt_aliases:
.long __cvt_aliases                     /* Offset of __cvt_aliases */

__cvt_number_of_inodes:
.long 0x00000016                        /* This is the number of entries in CVT inodes array */
__offset_to_cvt_inodes:
.long __cvt_inodes                      /* Offset of __cvt_inodes */

__cvt_number_of_sysfses:
.long 0x00000000                        /* This is the number of entries in CVT sysfs array */
__offset_to_cvt_sysfses:
.long __cvt_sysfses                     /* Offset of __cvt_sysfses */

__cvt_number_of_sysfsOverrides:
.long 0x00000000                        /* This is the number of entries in CVT sysfsOverride array */
__offset_to_cvt_sysfsOverrides:
.long __cvt_sysfsOverrides              /* Offset of __cvt_sysfsOverrides */

__cvt_number_of_systemSemaphore:
.long 0x00000000                        /* This is the number of entries in CVT systemSemaphore array */
__offset_to_cvt_systemSemaphores:
.long __cvt_systemSemaphores            /* Offset of __cvt_systemSemaphores */

__cvt_contributors:
.long __cvtString_00000000              /* Pointer to 'cffs.vfile.xml' */
.long __cvtString_00000001              /* Pointer to '1.12.0' */
.long __cvtString_00000002              /* Pointer to '' */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
.long __cvtString_00000001              /* Pointer to '1.12.0' */
.long __cvtString_00000002              /* Pointer to '' */
.long __cvtString_00000004              /* Pointer to 'kfs.vfile.xml' */
.long __cvtString_00000001              /* Pointer to '1.12.0' */
.long __cvtString_00000002              /* Pointer to '' */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
.long __cvtString_00000001              /* Pointer to '1.12.0' */
.long __cvtString_00000002              /* Pointer to '' */

__cvt_quotas:
.long __cvtString_00000000              /* Pointer to 'cffs.vfile.xml' */
.long 0x00000000                        /* Number of file descriptors. */
.long 0x00000001                        /* Maximum number of installed character device drivers. */
.long 0x00000001                        /* Maximum number of installed character devices. */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
.long 0x00000032                        /* Number of file descriptors. */
.long 0x00000000                        /* Maximum number of installed character device drivers. */
.long 0x00000000                        /* Maximum number of installed character devices. */
.long __cvtString_00000004              /* Pointer to 'kfs.vfile.xml' */
.long 0x00000000                        /* Number of file descriptors. */
.long 0x00000001                        /* Maximum number of installed character device drivers. */
.long 0x00000001                        /* Maximum number of installed character devices. */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
.long 0x00000000                        /* Number of file descriptors. */
.long 0x00000002                        /* Maximum number of installed character device drivers. */
.long 0x00000002                        /* Maximum number of installed character devices. */

__cvt_maximums:
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
.long 0x00000041                        /* Maximum length of an individual path name component. */
.long 0x00000200                        /* Maximum length of a fully qualified path name. */
.long 0x0000000a                        /* Maximum number of path components in a single path (directory depth). */
.long 0x0000000a                        /* Maximum number of queued asynchronous I/O requests. */

__cvt_stdios:

__cvt_aliases:
/* Alias 0: crittbl -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Alias 1: crittbl.deos -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Alias 2: kfs -> libkfs.so */
.long __cvtString_00000004              /* Pointer to 'kfs.vfile.xml' */
/* Alias 3: null -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Alias 4: res -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Alias 5: videobuf -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Alias 6: vm -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Alias 7: zero -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */

__cvt_inodes:
/* Inode 0: / */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 1: /cffs */
.long __cvtString_00000000              /* Pointer to 'cffs.vfile.xml' */
/* Inode 2: /deostest */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 3: /deostest/crittbl.deos */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 4: /dev */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 5: /dev/cffs */
.long __cvtString_00000000              /* Pointer to 'cffs.vfile.xml' */
/* Inode 6: /dev/kfs */
.long __cvtString_00000004              /* Pointer to 'kfs.vfile.xml' */
/* Inode 7: /dev/null */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 8: /dev/zero */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 9: /kfs */
.long __cvtString_00000004              /* Pointer to 'kfs.vfile.xml' */
/* Inode 10: /mount */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 11: /proc */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 12: /proc/files */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 13: /proc/kernel */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 14: /proc/kernel/crittbl */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 15: /proc/res */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 16: /proc/videobuf */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 17: /proc/vm */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 18: /sys */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 19: /sys/dev */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 20: /sys/vfile */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 21: /sys/vfile/debug-level */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */

__cvt_sysfses:

__cvt_sysfsOverrides:

__cvt_systemSemaphores:

__cvt_string_table:
__cvtString_00000000:
.ascii "cffs.vfile.xml"
.byte           0

__cvtString_00000001:
.ascii "1.12.0"
.byte           0

__cvtString_00000002:
.ascii ""
.byte           0

__cvtString_00000003:
.ascii "config.vfile.xml"
.byte           0

__cvtString_00000004:
.ascii "kfs.vfile.xml"
.byte           0

__cvtString_00000005:
.ascii "vfile-support.vfile.xml"
.byte           0


__end_of_cvt_data:
__end_of_file:
