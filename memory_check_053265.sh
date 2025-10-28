#!/bin/bash
# Memory usage information generated on Tue Oct 28 12:54:20 UTC 2025

# Memory usage summary:
               total        used        free      shared  buff/cache   available
Mem:           534Mi       287Mi        41Mi        36Ki       216Mi       247Mi
Swap:             0B          0B          0B

# Detailed memory information:
MemTotal:         546884 kB
MemFree:           42740 kB
MemAvailable:     253092 kB
Buffers:            1164 kB
Cached:           197632 kB
SwapCached:            0 kB
Active:           266064 kB
Inactive:         184540 kB
Active(anon):     251820 kB
Inactive(anon):       16 kB
Active(file):      14244 kB
Inactive(file):   184524 kB
Unevictable:           0 kB
Mlocked:               0 kB
SwapTotal:             0 kB
SwapFree:              0 kB
Dirty:               840 kB
Writeback:             0 kB
AnonPages:        251836 kB
Mapped:            81168 kB
Shmem:                36 kB
Slab:              34232 kB
SReclaimable:      23180 kB
SUnreclaim:        11052 kB
KernelStack:        1424 kB
PageTables:         1448 kB
NFS_Unstable:          0 kB
Bounce:                0 kB
WritebackTmp:          0 kB
CommitLimit:      273440 kB
Committed_AS:     478388 kB
VmallocTotal:   34359738367 kB
VmallocUsed:           0 kB
VmallocChunk:          0 kB
Percpu:              400 kB
AnonHugePages:         0 kB
ShmemHugePages:        0 kB
ShmemPmdMapped:        0 kB
HugePages_Total:       0
HugePages_Free:        0
HugePages_Rsvd:        0
HugePages_Surp:        0
Hugepagesize:       2048 kB
Hugetlb:               0 kB
DirectMap4k:       10240 kB
DirectMap2M:      948224 kB
DirectMap1G:           0 kB

# Memory usage by process (top 10):
USER       PID %CPU %MEM    VSZ   RSS TTY      STAT START   TIME COMMAND
root         3 17.8 58.1 823564 318140 pts/0   Sl+  12:53   0:05 python openhands/action_execution_server.py --no-enable-browser --working-dir /workspace 35123
root       220  0.0  0.7   8532  4252 pts/2    R+   12:54   0:00 ps aux --sort=-%mem
root        28  0.3  0.7   6268  4164 ?        Ss   12:53   0:00 /usr/bin/tmux new-session -P -F#{session_id} -sopenhands-qwencoder-7b736d59-6606-4352-902e-61bad3edf4c0 -d -c /workspace -x 1000 -y 1000
root        37  0.0  0.6   4612  3808 pts/2    Ss   12:53   0:00 /bin/bash
root         1  0.0  0.6   6016  3556 ?        Ss+  12:53   0:00 sudo python openhands/action_execution_server.py --no-enable-browser --working-dir /workspace 35123
root       212  0.0  0.5   4348  3084 pts/2    S+   12:54   0:00 /bin/bash /workspace/check_memory.sh
root       221  0.0  0.1   2916   880 pts/2    S+   12:54   0:00 head -11
root         2  0.0  0.0   6016   380 pts/0    Ss   12:53   0:00 sudo python openhands/action_execution_server.py --no-enable-browser --working-dir /workspace 35123
