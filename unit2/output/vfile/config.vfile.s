/* vfile Configuration */ 
/* Generated: Mon Apr 13 22:20:17 2026 */ 

.data
.P2align 3
__config_endianness:
.long 0x12345678                        /* Little-endian systems will interpret this as 0x78563412 and will know to reverse larger integers. */
__vfile_version_number:
.long 0x0000000a                        /* Version increments if the format of this file changes */
__length_of_file:
.long __end_of_file                     /* Offset of __end_of_file */

__offset_to_quotas:
.long __quotas                          /* Offset of __quotas */

__offset_to_maximums:
.long __maximums                        /* Offset of __maximums */

__offset_to_stdio:
.long __stdio                           /* Offset of __stdio */

__number_of_aliases:
.long 0x00000005                        /* This is the number of entries in alias array */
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

__number_of_contentProviders:
.long 0x00000000                        /* This is the number of entries in contentProvider array */
__offset_to_contentProviders:
.long __contentProviders                /* Offset of __contentProviders */

__offset_to_cvt_data:
.long __cvt_data                        /* Offset of __cvt_data */

__quotas:
.long 0x00000032                        /* Number of file descriptors. */
.long 0x00000003                        /* Maximum number of installed character device drivers. */
.long 0x00000003                        /* Maximum number of installed character devices. */

__maximums:
.long 0x00000041                        /* Maximum length of an individual path name component. */
.long 0x00000200                        /* Maximum length of a fully qualified path name. */
.long 0x0000000a                        /* Maximum number of path components in a single path (directory depth). */
.long 0x0000000a                        /* Maximum number of queueable asynchronous I/O operations. */

__stdio:
.long 0x00000000                        /* Maximum file buffer size. */

__aliases:
/* Alias 0x0: crittbl -> libvfile-support.so */
.long __string_00000000                 /* Pointer to 'crittbl' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

/* Alias 0x1: crittbl.deos -> libvfile-support.so */
.long __string_00000002                 /* Pointer to 'crittbl.deos' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

/* Alias 0x2: videobuf -> libvfile-support.so */
.long __string_00000003                 /* Pointer to 'videobuf' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

/* Alias 0x3: vm -> libvfile-support.so */
.long __string_00000004                 /* Pointer to 'vm' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

/* Alias 0x4: zero -> libvfile-support.so */
.long __string_00000005                 /* Pointer to 'zero' */
.long __string_00000001                 /* Pointer to 'libvfile-support.so' */

__inodes:
/* Inode 0x0: (hash=0x79D3D2D4) / */
.long __string_00000006                 /* Pointer to '/' */
.long __string_00000007                 /* Pointer to '' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0xffffffff                        /* Parent index */
/* Inode 0x1: (hash=0x1AD14C10) /cffs */
.long __string_00000006                 /* Pointer to '/' */
.long __string_00000008                 /* Pointer to 'cffs' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000000                        /* Parent index */
/* Inode 0x2: (hash=0x8885125F) /deostest */
.long __string_00000006                 /* Pointer to '/' */
.long __string_00000009                 /* Pointer to 'deostest' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000000                        /* Parent index */
/* Inode 0x3: (hash=0x3B3DD377) /deostest/crittbl.deos */
.long __string_0000000A                 /* Pointer to '/deostest' */
.long __string_00000002                 /* Pointer to 'crittbl.deos' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000002                        /* Parent index */
/* Inode 0x4: (hash=0x37274863) /dev */
.long __string_00000006                 /* Pointer to '/' */
.long __string_0000000B                 /* Pointer to 'dev' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000000                        /* Parent index */
/* Inode 0x5: (hash=0x37E6C10E) /dev/cffs */
.long __string_0000000C                 /* Pointer to '/dev' */
.long __string_00000008                 /* Pointer to 'cffs' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000004                        /* Parent index */
/* Inode 0x6: (hash=0xAC0BE185) /dev/null */
.long __string_0000000C                 /* Pointer to '/dev' */
.long __string_0000000D                 /* Pointer to 'null' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000004                        /* Parent index */
/* Inode 0x7: (hash=0x221EEC58) /dev/zero */
.long __string_0000000C                 /* Pointer to '/dev' */
.long __string_00000005                 /* Pointer to 'zero' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000004                        /* Parent index */
/* Inode 0x8: (hash=0x08E1E5AF) /etc */
.long __string_00000006                 /* Pointer to '/' */
.long __string_0000000E                 /* Pointer to 'etc' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000000                        /* Parent index */
/* Inode 0x9: (hash=0x673CA812) /kfs */
.long __string_00000006                 /* Pointer to '/' */
.long __string_0000000F                 /* Pointer to 'kfs' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000000                        /* Parent index */
/* Inode 0xA: (hash=0xBBF31B5E) /mount */
.long __string_00000006                 /* Pointer to '/' */
.long __string_00000010                 /* Pointer to 'mount' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000000                        /* Parent index */
/* Inode 0xB: (hash=0x8F2714E0) /proc */
.long __string_00000006                 /* Pointer to '/' */
.long __string_00000011                 /* Pointer to 'proc' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000000                        /* Parent index */
/* Inode 0xC: (hash=0xD38740FE) /proc/files */
.long __string_00000012                 /* Pointer to '/proc' */
.long __string_00000013                 /* Pointer to 'files' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x0000000b                        /* Parent index */
/* Inode 0xD: (hash=0x15B51EE0) /proc/kernel */
.long __string_00000012                 /* Pointer to '/proc' */
.long __string_00000014                 /* Pointer to 'kernel' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x0000000b                        /* Parent index */
/* Inode 0xE: (hash=0xDFBECBCA) /proc/kernel/crittbl */
.long __string_00000015                 /* Pointer to '/proc/kernel' */
.long __string_00000000                 /* Pointer to 'crittbl' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x0000000d                        /* Parent index */
/* Inode 0xF: (hash=0x3574056E) /proc/res */
.long __string_00000012                 /* Pointer to '/proc' */
.long __string_00000016                 /* Pointer to 'res' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x0000000b                        /* Parent index */
/* Inode 0x10: (hash=0xF453D36C) /proc/videobuf */
.long __string_00000012                 /* Pointer to '/proc' */
.long __string_00000003                 /* Pointer to 'videobuf' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x0000000b                        /* Parent index */
/* Inode 0x11: (hash=0xA470A94B) /proc/vm */
.long __string_00000012                 /* Pointer to '/proc' */
.long __string_00000004                 /* Pointer to 'vm' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x0000000b                        /* Parent index */
/* Inode 0x12: (hash=0xB8535444) /sys */
.long __string_00000006                 /* Pointer to '/' */
.long __string_00000017                 /* Pointer to 'sys' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000000                        /* Parent index */
/* Inode 0x13: (hash=0x1CC8344C) /sys/dev */
.long __string_00000018                 /* Pointer to '/sys' */
.long __string_0000000B                 /* Pointer to 'dev' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000012                        /* Parent index */
/* Inode 0x14: (hash=0xD7DEC4B6) /sys/vfile */
.long __string_00000018                 /* Pointer to '/sys' */
.long __string_00000019                 /* Pointer to 'vfile' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000012                        /* Parent index */
/* Inode 0x15: (hash=0x4260F1CF) /sys/vfile/debug-level */
.long __string_0000001A                 /* Pointer to '/sys/vfile' */
.long __string_0000001B                 /* Pointer to 'debug-level' */
.long 0x00000000                        /* No sysfs child element */
.long 0x00000000                        /* No contentProvider child element */
.long 0x00000014                        /* Parent index */

__sysfses:

__contentProviders:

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
.ascii "videobuf"
.byte           0

__string_00000004:
.ascii "vm"
.byte           0

__string_00000005:
.ascii "zero"
.byte           0

__string_00000006:
.ascii "/"
.byte           0

__string_00000007:
.ascii ""
.byte           0

__string_00000008:
.ascii "cffs"
.byte           0

__string_00000009:
.ascii "deostest"
.byte           0

__string_0000000A:
.ascii "/deostest"
.byte           0

__string_0000000B:
.ascii "dev"
.byte           0

__string_0000000C:
.ascii "/dev"
.byte           0

__string_0000000D:
.ascii "null"
.byte           0

__string_0000000E:
.ascii "etc"
.byte           0

__string_0000000F:
.ascii "kfs"
.byte           0

__string_00000010:
.ascii "mount"
.byte           0

__string_00000011:
.ascii "proc"
.byte           0

__string_00000012:
.ascii "/proc"
.byte           0

__string_00000013:
.ascii "files"
.byte           0

__string_00000014:
.ascii "kernel"
.byte           0

__string_00000015:
.ascii "/proc/kernel"
.byte           0

__string_00000016:
.ascii "res"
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


__vfile_fileData_table:
.P2align 12

.P2align 3
__cvt_data:
__vfile_cvt_version_number:
.long 0x0000000a                        /* Version increments if the format of this file changes */
__cvt_number_of_contributors:
.long 0x00000004                        /* This is the number of contributing files and their names */
__offset_to_cvt_contributors:
.long __cvt_contributors                /* Offset of __cvt_contributors */

__cvt_number_of_quotas:
.long 0x00000003                        /* This is the number of entries in CVT quotas array */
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
.long 0x00000005                        /* This is the number of entries in CVT aliases array */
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

__cvt_number_of_contentProviders:
.long 0x00000000                        /* This is the number of entries in CVT contentProvider array */
__offset_to_cvt_contentProviders:
.long __cvt_contentProviders            /* Offset of __cvt_contentProviders */

__cvt_contributors:
.long __cvtString_00000000              /* Pointer to 'cffs.vfile.xml' */
.long __cvtString_00000001              /* Pointer to '1.13.0' */
.long __cvtString_00000002              /* Pointer to '' */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
.long __cvtString_00000001              /* Pointer to '1.13.0' */
.long __cvtString_00000002              /* Pointer to '' */
.long __cvtString_00000004              /* Pointer to 'kfs.vfile.xml' */
.long __cvtString_00000001              /* Pointer to '1.13.0' */
.long __cvtString_00000002              /* Pointer to '' */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
.long __cvtString_00000001              /* Pointer to '1.13.0' */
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
/* Alias 0x0: crittbl -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Alias 0x1: crittbl.deos -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Alias 0x2: videobuf -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Alias 0x3: vm -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Alias 0x4: zero -> libvfile-support.so */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */

__cvt_inodes:
/* Inode 0x0: / */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0x1: /cffs */
.long __cvtString_00000000              /* Pointer to 'cffs.vfile.xml' */
/* Inode 0x2: /deostest */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0x3: /deostest/crittbl.deos */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 0x4: /dev */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0x5: /dev/cffs */
.long __cvtString_00000000              /* Pointer to 'cffs.vfile.xml' */
/* Inode 0x6: /dev/null */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0x7: /dev/zero */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 0x8: /etc */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0x9: /kfs */
.long __cvtString_00000004              /* Pointer to 'kfs.vfile.xml' */
/* Inode 0xA: /mount */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0xB: /proc */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0xC: /proc/files */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0xD: /proc/kernel */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 0xE: /proc/kernel/crittbl */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 0xF: /proc/res */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0x10: /proc/videobuf */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 0x11: /proc/vm */
.long __cvtString_00000005              /* Pointer to 'vfile-support.vfile.xml' */
/* Inode 0x12: /sys */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0x13: /sys/dev */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0x14: /sys/vfile */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */
/* Inode 0x15: /sys/vfile/debug-level */
.long __cvtString_00000003              /* Pointer to 'config.vfile.xml' */

__cvt_sysfses:

__cvt_sysfsOverrides:

__cvt_systemSemaphores:

__cvt_contentProviders:

__cvt_string_table:
__cvtString_00000000:
.ascii "cffs.vfile.xml"
.byte           0

__cvtString_00000001:
.ascii "1.13.0"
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
