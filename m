Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=71.95.196.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796208302;
	b=mJKeAYYcURHfio3SKRMqv85dsQw4cLRsl6LfOqH8F9iYfG/TyEW3/4YxPV6WS24v14c8
	 NeWAail2JGaTHtuFC7i+CJzZOkMt3xLSTGxWBEUCAivbiGl/UJubCwP87CCqTtNTtnIPP
	 LZXrODRsySAmCh7tBECeod/o/EJI318+otqTKvG9qjH6lGppLW9yIgRSJ/XUgP/nhDxvL
	 TkFZCgjIaY6h6cw5YEuGKqPHE+9uj5mhsllNAy/bAmZC4D0iCr8TZMohX7wmXJeUx7TnT
	 G/r0ZMNBrDVFfOBcyqu3ts1l4KhNkJnkSA8OTej/9EjgdlO4cFlKXPPWEMM478iuKXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796208302;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:Subject:To:Cc:
	 Message-ID:X-Originator-Info:X-FTN-PID:Content-Type:MIME-Version:
	 User-Agent:Content-Language;
	bh=AqquMqXCTs9Ub4roGZGZENomzVj29HO4Ve7FCPTVI6Q=;
	b=lH0asTa/jl/5lFlwy8Y2/OyXcCCTPDYcEoL7WbpgJv2RjcB6qBV+mw2KEAgHsQhzgA3Y
	 wsSXtEUvAUmNItmihnEy9SLvQ6bIWlGzItyFENjYAfcGAwiYWS9y/3NzNQbnuPwG9iCpA
	 zmqMZn9bATmZn9gBRMFeMGbyg76xe9Ia6JtMX0MN9/l4r8LGS1iraiiwYJ6Jzy0pkyzbf
	 QoNv4/OuEcvFQHELA0NKY3pkh3NGypi6Xz0P0BzGPGHxtQBHDn+KWKB0wHc++05oq/8jN
	 +IYAtMufNxMTqzWN38ErVfHHsxFWeMpqDJBbST6bF3nZRmoTdmuaKIlYQgPZvIHxpkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=synchro.net;
	spf=pass smtp.mailfrom=synchro.net;
	dkim=pass header.d=synchro.net header.i=@synchro.net header.a=rsa-sha256 header.s=sbbs header.b="OBsfV/E2";
	arc=none smtp.remote-ip=71.95.196.36
Received: from cvs.synchro.net (synchro.net [71.95.196.36])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES128-SHA256 (128/128 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CDED606A33F
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 10:45:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CDED606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=synchro.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=synchro.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=synchro.net header.i=@synchro.net header.a=rsa-sha256 header.s=sbbs header.b=OBsfV/E2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=synchro.net; s=sbbs; t=1796208301;
	h=Date:From:Subject:To:Cc:Message-ID:Content-Type:MIME-Version;
	bh=AqquMqXCTs9Ub4roGZGZENomzVj29HO4Ve7FCPTVI6Q=;
	b=OBsfV/E2seqNpLE/Pz3M+FU3mKmWbnhkNMklRH296/4fKmRKJGdUzjjtOd10w+aw
	W6U/hxoZeu0eUnBXeRwHH9HzP9/B40fPh3Q+ko4cu1KHPRYZMbl5GjtD1FNf7hSS
	qgyAK/7gkITYJvD4rQ3NB5WmPCwlN5yl1y+N+6P3niGXyznEZL6A/mNOdzTBHcPc
	zCXZjUWObFkrsRuumPAE3/doY+CT/1SSBAbbBT8HYUsFm/613cmEyZwbn3EQul9k
	uEBNh/tp3Uf6a3vsr32yjl579yNQOmX8wOUk4vKAxK23bbUSW5380FsdZcv4HMmu
	JH+mNtmW+rkdAvYXDhyByA==
Received: from vert.search.charter.net ([IPV6:2600:6c88:8c40:5b:f1d0:1:103:705] [IPv6: 2600:6c88:8c40:5b:f1d0:1:103:705])
          by vert.synchro.net [IPv6: 2600:6c88:8c40:5b:f1d0:1:103:705] (Synchronet Mail Server 3.22a-Win32) with ESMTPS
          for <linux-cifs@vger.kernel.org>; Wed, 2 Dec 2026 02:44:47 -0800
          (envelope-from <rob@synchro.net>)
Date: Wed, 2 Dec 2026 02:44:40 -0800
From: Rob Swindell <rob@synchro.net>
Subject: cifs: lost writes and EIO/EACCES with concurrent byte-range-locked, writers on one file (cache=strict) on 6.12 and 7.3; lock hang with, cache=none on 7.3.4
To: linux-cifs@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Message-ID: <7a4fe014-a4c8-469c-83bf-17f3b8669920@synchro.net>
X-Originator-Info: account=1; login-id=Digital Man; server=vert.synchro.net; client=vert.search.charter.net; addr=2600:6c88:8c40:5b:f1d0:1:103:705; prot=SMTPS; port=55227; time=20261202104440Z
X-FTN-PID: Synchronet 3.22a-Win32 master/cdaab0f494 Dec 01 2026 MSC 1944
Content-Type: multipart/mixed; boundary="------------L0lYTQlAaYp1eYJk9UN4S3fQ"
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US

This is a multi-part message in MIME format.
--------------L0lYTQlAaYp1eYJk9UN4S3fQ
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hello,

With several processes writing disjoint, byte-range-locked regions of
one file on a CIFS mount, kernels 6.12.118 and 7.3.4 return EIO from
pwrite() and EACCES from fsync(), and some writes are silently lost: the
file keeps an earlier generation of a region after a pwrite() that
returned success. The same test passes on 6.1.140 against the same
server, share and mount options (6.1 has a different lock problem, see
Notes). On 6.12 and 7.3 it fails within about a second, with 4 processes
and 2,560 writes.

With cache=none, 6.12.118 passes everything, including the long run.
On 7.3.4, cache=none passes the short runs, but the long run hung: after
"cifs_setlk failed" errors, six processes blocked in cifs_setlk()
indefinitely while the server held no byte-range locks.

A reproducer is attached (brlock-torture.c, ~490 lines of plain C, no
dependencies).


Setup
-----

Client and server are the same host: the share is mounted over loopback.
I have not tested against a remote server.

   Hardware : x86_64, Intel i7-14700 (28 threads), 62 GB RAM, NVMe
   Distro   : Debian 13 (trixie), cifs-utils 2:7.4-1+deb13u2
   Server   : Samba 2:4.22.11+dfsg-0+deb13u1 (same on every kernel),
              exporting a directory on ext4
   Kernels  : 6.1.140-1 (Debian 6.1.0-37-amd64)       good
              6.12.118-1 (Debian 6.12.118+deb13-amd64)  bad
              7.3.4-1~bpo13+1 (Debian backports)        bad

fstab:

   //127.0.0.1/share/sbbs /sbbs cifs rw,_netdev,file_mode=0777,
       dir_mode=0777,uid=1001,gid=1001,credentials=/root/.smbcred 0 0

Effective options (from /proc/mounts on 6.1):

   vers=3.1.1,cache=strict,username=...,uid=1001,forceuid,gid=1001,
   forcegid,addr=127.0.0.1,file_mode=0777,dir_mode=0777,soft,nounix,
mapposix,rsize=4194304,wsize=4194304,bsize=1048576,echo_interval=60,
   actimeo=1,closetimeo=1

The cache=none mount was a second mount of the same share with the same
options plus cache=none.

Relevant smb.conf [global] settings: oplocks = no, level2 oplocks = no,
kernel oplocks = no, smb2 leases = no, smb3 directory leases = no,
strict locking = yes, sync always = yes, aio read size = 0,
aio write size = 0, use sendfile = no, unix extensions = no,
tdb:nommap = yes.


Reproducer
----------

   cc -O2 -Wall -o brlock-torture brlock-torture.c
   ./brlock-torture /mnt/cifs/test.tst -w 4 -r 10 -s 256     # fsync
   ./brlock-torture /mnt/cifs/test.tst -w 4 -r 10 -s 256 -n  # no fsync

N worker processes open the same file, each with its own fd. The file is
divided into 512-byte slots owned round-robin, so the 8 slots in each
4 KiB page belong to different workers. In each round, every worker
visits its own slots in shuffled order, and for each slot it:
F_SETLKW-locks exactly that slot, pwrite()s a CRC'd record (owner, slot,
generation, offset), fsync()s (unless -n), and unlocks. No two workers
ever write the same byte. A final pass reads every slot back and counts
lost (stale-generation), torn, misdirected and never-written slots,
along with failed lock/write/fsync calls.


Results
-------

Writes are 512 bytes. "Small" is -w 4 -r 10 -s 256 (2,560 writes).
"Full" is -w 8 -r 200 -s 4096 (819,200 writes).

   kernel   mount         run            result
   -------  ------------  ------------- --------------------------------
   6.1.140  cache=strict  full, fsync    PASS
   6.1.140  ext4 direct   full, fsync    PASS (control, no SMB)
   6.12.118 ext4 direct   full, fsync    PASS (control, no SMB)
   6.12.118 cache=strict  small, fsync   FAIL: fsync() EACCES,
                                         4-1289/run; no lost writes
   6.12.118 cache=strict  small, -n      FAIL: pwrite() EIO, 29-49/run;
                                         4-9 lost writes/run
   6.12.118 cache=strict  -w 2           PASS
   6.12.118 cache=none    small/medium,  PASS
                          fsync and -n
   6.12.118 cache=none    full, fsync    PASS (one run)
   7.3.4    cache=strict  small, fsync   FAIL: fsync() EACCES, 4-54/run;
                                         1 lost write in one run
   7.3.4    cache=strict  small, -n      FAIL: pwrite() EIO, 53-61/run;
                                         7-13 lost writes/run
   7.3.4    cache=strict  -w 8 -r 20     FAIL: 417 EIO, 28 lost writes
            (1024 slots), -n
   7.3.4    cache=none    small/medium,  PASS
                          fsync and -n
   7.3.4    cache=none    full, fsync    HUNG at about round 160 (below)

No torn or misdirected slots were seen in any run. The lost writes are
pwrite() calls that returned success, with the slot still locked and no
other writer touching it, yet the verify pass reads an older generation.

On 6.12.118, each cache=strict failing run logs:

   CIFS: VFS: cifs_revalidate_mapping: invalidate inode 000000005217c147
   failed with rc -5

On 7.3.4, the cache=strict failures log nothing.


cache=none hang on 7.3.4
------------------------

About 7 minutes into the full run, the kernel logged:

   CIFS: VFS: cifs_setlk failed rc=-11
   CIFS: VFS: cifs_setlk failed rc=-22   (x2)
   CIFS: VFS: cifs_setlk failed rc=-9    (x3)

Two workers got EAGAIN from fsync(). From then on, the six remaining
workers sat in state S indefinitely, all with this stack:

   cifs_setlk+0x369/0x7e0 [cifs]
   cifs_lock+0x12b/0x8f0 [cifs]
   fcntl_setlk+0x176/0x3f0
   do_fcntl+0x627/0x7e0
   __x64_sys_fcntl+0x80/0x110
   do_syscall_64+0xc4/0x560
   entry_SYSCALL_64_after_hwframe+0x76/0x7e

At that point, "smbstatus -B" on the server listed no byte-range locks.
/proc/locks showed each stuck worker holding one POSIX lock on its own
512-byte range, with no two ranges overlapping. So nothing on the
server, and no lock visible to the VFS, conflicted with the requests
they were waiting on. My guess is that the failed unlocks left stale
entries in the client's per-inode lock list, but I haven't verified
that. SIGKILL cleared the hang. There was no D-state and no reconnect.


Notes
-----

- The commit range 6.1 -> 6.12 includes the conversion of the cifs
   client I/O path to netfslib (6.10), which may be relevant. I have not
   bisected.
- Background: the application is a BBS whose message bases and user
   records are written concurrently, under byte-range locks, through this
   mount. Upgrading from Debian 12 to 13 (kernel 6.1 to 6.12.73, Samba
   4.17 to 4.22) brought silent corruption of those files plus
   intermittent EACCES on writes to locked regions. Booting 6.1 again
   made it go away, with Samba 4.22 and smb.conf unchanged. The
   reproducer shows both symptoms.
- 6.1 is not clean either. With F_OFD_SETLK, when two opens share one
   SMB handle, cifs_setlk() takes the server lock, the VFS OFD check then
   returns EAGAIN, and the server lock is not released: smbd still shows
   the lock, /proc/locks shows nothing, and every later lock attempt gets
   EACCES until the last fd on that handle closes. We now work around it
   in the application by unlocking the range after EAGAIN on CIFS. The
   7.3.4 hang above may be related: it also follows cifs_setlk() failures
   that leave the client and server disagreeing about lock state.
- I can test patches or run other configurations on request. The host
   runs 6.1 in production, so each test boot needs a maintenance window.

This analysis and report was AI-assisted (using Claude Code).

Thank you,
Rob Swindell

--------------L0lYTQlAaYp1eYJk9UN4S3fQ
Content-Type: text/plain; charset=UTF-8; name="brlock-torture.c"
Content-Disposition: attachment; filename="brlock-torture.c"
Content-Transfer-Encoding: base64

LyoKICogYnJsb2NrLXRvcnR1cmUuYyAtIGNvbmN1cnJlbnQgYnl0ZS1yYW5nZS1sb2NrZWQg
d3JpdGVzIHRvIG9uZSBmaWxlLCB2ZXJpZmllZAogKgogKiBOIHByb2Nlc3NlcyBvcGVuIE9O
RSBmaWxlLCBlYWNoIHdpdGggaXRzIG93biBmZC4gVGhlIGZpbGUgaXMgY3V0IGludG8KICog
Zml4ZWQtc2l6ZSBzbG90cyBvd25lZCByb3VuZC1yb2Jpbiwgc28gYWRqYWNlbnQgc2xvdHMg
YmVsb25nIHRvIGRpZmZlcmVudAogKiB3b3JrZXJzIGFuZCBzZXZlcmFsIHNsb3RzIHNoYXJl
IG9uZSBwYWdlICg4IHggNTEyLWJ5dGUgc2xvdHMgcGVyIDQgS2lCIHBhZ2UKICogYnkgZGVm
YXVsdCkuIEVhY2ggcm91bmQsIGV2ZXJ5IHdvcmtlciB2aXNpdHMgaXRzIG93biBzbG90cyBp
biBhIHNodWZmbGVkCiAqIG9yZGVyIGFuZCwgZm9yIGVhY2g6IHRha2VzIGFuIEZfU0VUTEtX
IHdyaXRlIGxvY2sgb24gZXhhY3RseSB0aGF0IHNsb3QsCiAqIHB3cml0ZSgpcyBhIHNlbGYt
ZGVzY3JpYmluZyBDUkMnZCByZWNvcmQgKG93bmVyLCBzbG90LCBnZW5lcmF0aW9uLCBvZmZz
ZXQpLAogKiBvcHRpb25hbGx5IGZzeW5jKClzLCBhbmQgdW5sb2Nrcy4gTm8gdHdvIHdvcmtl
cnMgZXZlciB3cml0ZSB0aGUgc2FtZSBieXRlLgogKgogKiBBZnRlcndhcmRzIGEgdmVyaWZ5
IHBhc3MgcmVhZHMgZXZlcnkgc2xvdCBhbmQgY2xhc3NpZmllcyBpdDogT0ssIHN0YWxlCiAq
IChhbiBlYXJsaWVyIGdlbmVyYXRpb246IGEgbG9zdCB3cml0ZSksIHRvcm4gKGJhZCBDUkMp
LCBtaXNkaXJlY3RlZCAoYW5vdGhlcgogKiBzbG90J3MgcmVjb3JkKSwgb3IgbmV2ZXIgd3Jp
dHRlbi4gRmFpbGVkIGxvY2svd3JpdGUvZnN5bmMgY2FsbHMgYXJlIGNvdW50ZWQsCiAqIEVB
Q0NFUy9FUEVSTSBzZXBhcmF0ZWx5LCBhbmQgdGhlIGZpcnN0IGZldyBlcnJub3MgcGVyIHdv
cmtlciBhcmUgcHJpbnRlZC4KICoKICogQnVpbGQ6ICBjYyAtTzIgLVdhbGwgLW8gYnJsb2Nr
LXRvcnR1cmUgYnJsb2NrLXRvcnR1cmUuYwogKiBVc2FnZTogIGJybG9jay10b3J0dXJlIDxm
aWxlPiBbLXcgd29ya2Vyc10gWy1yIHJvdW5kc10gWy1zIHNsb3RzXQogKiAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICBbLWIgc2xvdGJ5dGVzXSBbLW5dIFstcV0gWy1WXQogKiAg
ICAgICAgICAgLW4gIG5vIGZzeW5jIGFmdGVyIGVhY2ggd3JpdGUKICogICAgICAgICAgIC1W
ICB2ZXJpZnkgYW4gZXhpc3RpbmcgZmlsZSBvbmx5CiAqIEV4aXQ6ICAgMCA9IGNsZWFuLCAx
ID0gY29ycnVwdGlvbiBvciBsb2NrL3dyaXRlL2ZzeW5jIGVycm9ycywgMiA9IHVzYWdlLgog
KgogKiBXQVJOSU5HOiB0cnVuY2F0ZXMgPGZpbGU+LgogKi8KCiNkZWZpbmUgX0dOVV9TT1VS
Q0UKI2RlZmluZSBfRklMRV9PRkZTRVRfQklUUyA2NAoKI2luY2x1ZGUgPGVycm5vLmg+CiNp
bmNsdWRlIDxmY250bC5oPgojaW5jbHVkZSA8c3RkYXJnLmg+CiNpbmNsdWRlIDxzdGRpbnQu
aD4KI2luY2x1ZGUgPHN0ZGlvLmg+CiNpbmNsdWRlIDxzdGRsaWIuaD4KI2luY2x1ZGUgPHN0
cmluZy5oPgojaW5jbHVkZSA8c3lzL3N0YXQuaD4KI2luY2x1ZGUgPHN5cy90eXBlcy5oPgoj
aW5jbHVkZSA8c3lzL3dhaXQuaD4KI2luY2x1ZGUgPHVuaXN0ZC5oPgoKI2RlZmluZSBCUlRP
UlRfTUFHSUMgICAgMHg0MjUyNEM0QnUgICAgIC8qICJCUkxLIiAqLwoKLyogRGVmYXVsdHM6
IDUxMi1ieXRlIHNsb3RzIG1lYW5zIDggc2xvdHMgcGVyIDRLaUIgcGFnZSwgc28gZWlnaHQg
ZGlmZmVyZW50CiAqIHdvcmtlcnMgY2FuIGJlIHdyaXRpbmcgaW5zaWRlIG9uZSBwYWdlIGF0
IG9uY2UuIFRoYXQgcGFnZS1zaGFyaW5nIGlzIHRoZQogKiBjb25kaXRpb24gdGhlIGNvcnJ1
cHRpb24gd2FzIGh5cG90aGVzaXNlZCB0byBuZWVkLCBhbmQgdGhlIG9uZSBmaW8gd2l0aAog
KiBzZXBhcmF0ZSBmaWxlcyBwZXIgcHJvY2VzcyBjYW4gbmV2ZXIgcHJvZHVjZS4gKi8KI2Rl
ZmluZSBCUlRPUlRfREVGX1dPUktFUlMgICA4CiNkZWZpbmUgQlJUT1JUX0RFRl9ST1VORFMg
IDIwMAojZGVmaW5lIEJSVE9SVF9ERUZfU0xPVFMgIDQwOTYKI2RlZmluZSBCUlRPUlRfREVG
X0JZVEVTICAgNTEyCgpzdHJ1Y3QgYnJ0b3J0X3JlYyB7Cgl1aW50MzJfdCBtYWdpYzsKCXVp
bnQzMl90IG93bmVyOwoJdWludDMyX3Qgc2xvdDsKCXVpbnQzMl90IGdlbjsKCXVpbnQ2NF90
IG9mZjsKCXVpbnQzMl90IHBpZDsKCXVpbnQzMl90IGNyYzsgICAgICAgICAgIC8qIG92ZXIg
dGhlIHdob2xlIHNsb3Qgd2l0aCB0aGlzIGZpZWxkIHplcm9lZCAqLwp9OwoKLyogUGVyLXdv
cmtlciB0YWxsaWVzLCBzdW1tZWQgYnkgdGhlIHBhcmVudC4gKi8Kc3RydWN0IGJydG9ydF9z
dGF0cyB7Cgl1aW50NjRfdCB3cml0ZXM7Cgl1aW50NjRfdCBsb2NrX2ZhaWw7Cgl1aW50NjRf
dCB3cml0ZV9mYWlsOwoJdWludDY0X3Qgd3JpdGVfZWFjY2VzOyAgLyogdGhlIGVycm5vIDEz
IHN5bXB0b20sIGNvdW50ZWQgc2VwYXJhdGVseSAqLwoJdWludDY0X3Qgc2hvcnRfd3JpdGU7
Cgl1aW50NjRfdCBmc3luY19mYWlsOwp9OwoKc3RhdGljIGludCAgICAgIGJydG9ydF9xdWll
dDsKc3RhdGljIHVpbnQzMl90IGJydG9ydF9jcmNfdGFiWzI1Nl07CgpzdGF0aWMgdm9pZCBi
cnRvcnRfY3JjX2luaXQodm9pZCkKewoJZm9yICh1aW50MzJfdCBpID0gMDsgaSA8IDI1Njsg
aSsrKSB7CgkJdWludDMyX3QgYyA9IGk7CgkJZm9yIChpbnQgayA9IDA7IGsgPCA4OyBrKysp
CgkJCWMgPSAoYyAmIDEpID8gMHhFREI4ODMyMHUgXiAoYyA+PiAxKSA6IGMgPj4gMTsKCQli
cnRvcnRfY3JjX3RhYltpXSA9IGM7Cgl9Cn0KCnN0YXRpYyB1aW50MzJfdCBicnRvcnRfY3Jj
KGNvbnN0IHZvaWQgKmJ1Ziwgc2l6ZV90IGxlbikKewoJY29uc3QgdWludDhfdCAqcCA9IGJ1
ZjsKCXVpbnQzMl90ICAgICAgIGMgPSAweEZGRkZGRkZGdTsKCgl3aGlsZSAobGVuLS0pCgkJ
YyA9IGJydG9ydF9jcmNfdGFiWyhjIF4gKnArKykgJiAweEZGXSBeIChjID4+IDgpOwoJcmV0
dXJuIGMgXiAweEZGRkZGRkZGdTsKfQoKLyogRGV0ZXJtaW5pc3RpYyBmaWxsZXIgc28gYSB0
b3JuIHdyaXRlIGluc2lkZSBvbmUgc2xvdCBpcyBjYXVnaHQsIG5vdCBqdXN0IGEKICogd2hv
bGx5IGxvc3Qgb25lLiAqLwpzdGF0aWMgdm9pZCBicnRvcnRfZmlsbCh1aW50OF90ICpidWYs
IHNpemVfdCBsZW4sIHVpbnQzMl90IHNsb3QsIHVpbnQzMl90IGdlbikKewoJdWludDMyX3Qg
eCA9IChzbG90ICogMjY1NDQzNTc2MXUpIF4gKGdlbiAqIDIyNDY4MjI1MTl1KSBeIDB4OUUz
Nzc5Qjl1OwoKCWZvciAoc2l6ZV90IGkgPSBzaXplb2Yoc3RydWN0IGJydG9ydF9yZWMpOyBp
IDwgbGVuOyBpKyspIHsKCQl4IF49IHggPDwgMTM7IHggXj0geCA+PiAxNzsgeCBePSB4IDw8
IDU7CgkJYnVmW2ldID0gKHVpbnQ4X3QpeDsKCX0KfQoKc3RhdGljIHZvaWQgYnJ0b3J0X2J1
aWxkKHVpbnQ4X3QgKmJ1Ziwgc2l6ZV90IGxlbiwgdWludDMyX3Qgb3duZXIsCiAgICAgICAg
ICAgICAgICAgICAgICAgICB1aW50MzJfdCBzbG90LCB1aW50MzJfdCBnZW4sIHVpbnQ2NF90
IG9mZikKewoJc3RydWN0IGJydG9ydF9yZWMgKnIgPSAoc3RydWN0IGJydG9ydF9yZWMgKili
dWY7CgoJbWVtc2V0KGJ1ZiwgMCwgc2l6ZW9mKCpyKSk7CglyLT5tYWdpYyA9IEJSVE9SVF9N
QUdJQzsKCXItPm93bmVyID0gb3duZXI7CglyLT5zbG90ICA9IHNsb3Q7CglyLT5nZW4gICA9
IGdlbjsKCXItPm9mZiAgID0gb2ZmOwoJci0+cGlkICAgPSAodWludDMyX3QpZ2V0cGlkKCk7
CglyLT5jcmMgICA9IDA7CglicnRvcnRfZmlsbChidWYsIGxlbiwgc2xvdCwgZ2VuKTsKCXIt
PmNyYyA9IGJydG9ydF9jcmMoYnVmLCBsZW4pOwp9CgpzdGF0aWMgaW50IGJydG9ydF9sb2Nr
KGludCBmZCwgaW50IHR5cGUsIG9mZl90IHN0YXJ0LCBvZmZfdCBsZW4pCnsKCXN0cnVjdCBm
bG9jayBmbDsKCgltZW1zZXQoJmZsLCAwLCBzaXplb2YoZmwpKTsKCWZsLmxfdHlwZSAgID0g
dHlwZTsKCWZsLmxfd2hlbmNlID0gU0VFS19TRVQ7CglmbC5sX3N0YXJ0ICA9IHN0YXJ0OwoJ
ZmwubF9sZW4gICAgPSBsZW47CglyZXR1cm4gZmNudGwoZmQsIEZfU0VUTEtXLCAmZmwpOwp9
CgovKiBPbmUgd29ya2VyOiBldmVyeSByb3VuZCwgd2FsayBpdHMgb3duIHNsb3RzIGluIGEg
c2h1ZmZsZWQgb3JkZXIuICovCnN0YXRpYyB2b2lkIGJydG9ydF93b3JrZXIoY29uc3QgY2hh
ciAqcGF0aCwgdWludDMyX3Qgb3duZXIsIHVpbnQzMl90IHdvcmtlcnMsCiAgICAgICAgICAg
ICAgICAgICAgICAgICAgdWludDMyX3Qgcm91bmRzLCB1aW50MzJfdCBzbG90cywgc2l6ZV90
IGJ5dGVzLAogICAgICAgICAgICAgICAgICAgICAgICAgIGludCBkb19mc3luYywgaW50IHdm
ZCkKewoJc3RydWN0IGJydG9ydF9zdGF0cyBzdDsKCXVpbnQ4X3QgICAgICAgICAgICAqYnVm
OwoJdWludDMyX3QgICAgICAgICAgICptaW5lLCBubWluZSA9IDA7Cgl1aW50MzJfdCAgICAg
ICAgICAgIHNlZWQgPSBvd25lciAqIDB4MDEwMDAxOTN1ICsgMHg4MTFDOURDNXU7CglpbnQg
ICAgICAgICAgICAgICAgIGZkOwoKCW1lbXNldCgmc3QsIDAsIHNpemVvZihzdCkpOwoKCWZk
ID0gb3BlbihwYXRoLCBPX1JEV1IpOwoJaWYgKGZkIDwgMCkgewoJCWZwcmludGYoc3RkZXJy
LCAid29ya2VyICV1OiBvcGVuOiAlc1xuIiwgb3duZXIsIHN0cmVycm9yKGVycm5vKSk7CgkJ
X2V4aXQoMSk7Cgl9CglidWYgID0gbWFsbG9jKGJ5dGVzKTsKCW1pbmUgPSBtYWxsb2Moc2l6
ZW9mKCptaW5lKSAqIHNsb3RzKTsKCWlmIChidWYgPT0gTlVMTCB8fCBtaW5lID09IE5VTEwp
CgkJX2V4aXQoMSk7CgoJZm9yICh1aW50MzJfdCBzID0gMDsgcyA8IHNsb3RzOyBzKyspCgkJ
aWYgKHMgJSB3b3JrZXJzID09IG93bmVyKQoJCQltaW5lW25taW5lKytdID0gczsKCglmb3Ig
KHVpbnQzMl90IGdlbiA9IDA7IGdlbiA8IHJvdW5kczsgZ2VuKyspIHsKCQkvKiBGaXNoZXIt
WWF0ZXMgd2l0aCBhIHBlci13b3JrZXIgUFJORzogbm8gdHdvIHdvcmtlcnMgbWFyY2gKCQkg
KiB0aHJvdWdoIHRoZSBmaWxlIGluIHN0ZXAsIHNvIGNvbGxpc2lvbnMgbGFuZCBhdCB2YXJ5
aW5nCgkJICogb2Zmc2V0cyB3aXRoaW4gYSBwYWdlIHJhdGhlciB0aGFuIGluIGEgZml4ZWQg
cGF0dGVybi4gKi8KCQlmb3IgKHVpbnQzMl90IGkgPSBubWluZTsgaSA+IDE7IGktLSkgewoJ
CQlzZWVkIF49IHNlZWQgPDwgMTM7IHNlZWQgXj0gc2VlZCA+PiAxNzsgc2VlZCBePSBzZWVk
IDw8IDU7CgkJCXVpbnQzMl90IGogPSBzZWVkICUgaTsKCQkJdWludDMyX3QgdCA9IG1pbmVb
aSAtIDFdOyBtaW5lW2kgLSAxXSA9IG1pbmVbal07IG1pbmVbal0gPSB0OwoJCX0KCgkJZm9y
ICh1aW50MzJfdCBpID0gMDsgaSA8IG5taW5lOyBpKyspIHsKCQkJdWludDMyX3Qgc2xvdCA9
IG1pbmVbaV07CgkJCW9mZl90ICAgIG9mZiAgPSAob2ZmX3Qpc2xvdCAqIChvZmZfdClieXRl
czsKCQkJc3NpemVfdCAgbjsKCgkJCWlmIChicnRvcnRfbG9jayhmZCwgRl9XUkxDSywgb2Zm
LCAob2ZmX3QpYnl0ZXMpIDwgMCkgewoJCQkJc3QubG9ja19mYWlsKys7CgkJCQljb250aW51
ZTsKCQkJfQoKCQkJYnJ0b3J0X2J1aWxkKGJ1ZiwgYnl0ZXMsIG93bmVyLCBzbG90LCBnZW4s
ICh1aW50NjRfdClvZmYpOwoKCQkJZXJybm8gPSAwOwoJCQluID0gcHdyaXRlKGZkLCBidWYs
IGJ5dGVzLCBvZmYpOwoJCQlpZiAobiA8IDApIHsKCQkJCS8qIEEgZmFpbGVkIHdyaXRlIG9u
IGEgc2xvdCB3ZSBob2xkIHRoZSBsb2NrIGZvciBpcwoJCQkJICogdGhlIGVycm5vIDEzIHN5
bXB0b207IHJlY29yZCBpdCBhbmQga2VlcCBnb2luZy4gKi8KCQkJCWlmIChzdC53cml0ZV9m
YWlsIDwgMykKCQkJCQlmcHJpbnRmKHN0ZGVyciwgIndvcmtlciAldTogcHdyaXRlOiAlcyAo
ZXJybm8gJWQpXG4iLAoJCQkJCSAgICAgICAgb3duZXIsIHN0cmVycm9yKGVycm5vKSwgZXJy
bm8pOwoJCQkJc3Qud3JpdGVfZmFpbCsrOwoJCQkJaWYgKGVycm5vID09IEVBQ0NFUyB8fCBl
cnJubyA9PSBFUEVSTSkKCQkJCQlzdC53cml0ZV9lYWNjZXMrKzsKCQkJfSBlbHNlIGlmICgo
c2l6ZV90KW4gIT0gYnl0ZXMpIHsKCQkJCXN0LnNob3J0X3dyaXRlKys7CgkJCX0gZWxzZSB7
CgkJCQlzdC53cml0ZXMrKzsKCQkJCWlmIChkb19mc3luYyAmJiBmc3luYyhmZCkgPCAwKSB7
CgkJCQkJaWYgKHN0LmZzeW5jX2ZhaWwgPCAzKQoJCQkJCQlmcHJpbnRmKHN0ZGVyciwgIndv
cmtlciAldTogZnN5bmM6ICVzIChlcnJubyAlZClcbiIsCgkJCQkJCSAgICAgICAgb3duZXIs
IHN0cmVycm9yKGVycm5vKSwgZXJybm8pOwoJCQkJCXN0LmZzeW5jX2ZhaWwrKzsKCQkJCX0K
CQkJfQoKCQkJYnJ0b3J0X2xvY2soZmQsIEZfVU5MQ0ssIG9mZiwgKG9mZl90KWJ5dGVzKTsK
CQl9CgoJCWlmICghYnJ0b3J0X3F1aWV0ICYmIG93bmVyID09IDAgJiYgcm91bmRzID49IDEw
CgkJICAgICYmIChnZW4gJSAocm91bmRzIC8gMTApKSA9PSAwKQoJCQlmcHJpbnRmKHN0ZGVy
ciwgIiAgcm91bmQgJXUvJXVcbiIsIGdlbiwgcm91bmRzKTsKCX0KCgljbG9zZShmZCk7Cglp
ZiAod3JpdGUod2ZkLCAmc3QsIHNpemVvZihzdCkpICE9IChzc2l6ZV90KXNpemVvZihzdCkp
CgkJX2V4aXQoMSk7CglfZXhpdCgwKTsKfQoKLyogUmVhZCBldmVyeSBzbG90IGJhY2sgdW5k
ZXIgYSByZWFkIGxvY2sgYW5kIGNsYXNzaWZ5IHdoYXQgaXMgd3JvbmcuICovCnN0YXRpYyBp
bnQgYnJ0b3J0X3ZlcmlmeShjb25zdCBjaGFyICpwYXRoLCB1aW50MzJfdCB3b3JrZXJzLCB1
aW50MzJfdCByb3VuZHMsCiAgICAgICAgICAgICAgICAgICAgICAgICB1aW50MzJfdCBzbG90
cywgc2l6ZV90IGJ5dGVzKQp7Cgl1aW50OF90ICAqZ290LCAqd2FudDsKCXVpbnQ2NF90ICBz
dGFsZSA9IDAsIHRvcm4gPSAwLCBtaXNkaXJlY3RlZCA9IDAsIGFsaWVuID0gMCwgb2sgPSAw
OwoJdWludDMyX3QgIGV4cGVjdF9nZW4gPSByb3VuZHMgLSAxOwoJaW50ICAgICAgIGZkLCBz
aG93biA9IDA7CgoJZmQgPSBvcGVuKHBhdGgsIE9fUkRPTkxZKTsKCWlmIChmZCA8IDApIHsK
CQlmcHJpbnRmKHN0ZGVyciwgInZlcmlmeTogb3BlbjogJXNcbiIsIHN0cmVycm9yKGVycm5v
KSk7CgkJcmV0dXJuIDE7Cgl9Cglnb3QgID0gbWFsbG9jKGJ5dGVzKTsKCXdhbnQgPSBtYWxs
b2MoYnl0ZXMpOwoJaWYgKGdvdCA9PSBOVUxMIHx8IHdhbnQgPT0gTlVMTCkKCQlyZXR1cm4g
MTsKCglmb3IgKHVpbnQzMl90IHNsb3QgPSAwOyBzbG90IDwgc2xvdHM7IHNsb3QrKykgewoJ
CXN0cnVjdCBicnRvcnRfcmVjICpyID0gKHN0cnVjdCBicnRvcnRfcmVjICopZ290OwoJCW9m
Zl90ICAgICAgICAgICAgICBvZmYgPSAob2ZmX3Qpc2xvdCAqIChvZmZfdClieXRlczsKCQl1
aW50MzJfdCAgICAgICAgICAgb3duZXIgPSBzbG90ICUgd29ya2VyczsKCQl1aW50MzJfdCAg
ICAgICAgICAgc2F2ZWQ7CgoJCWJydG9ydF9sb2NrKGZkLCBGX1JETENLLCBvZmYsIChvZmZf
dClieXRlcyk7CgkJaWYgKHByZWFkKGZkLCBnb3QsIGJ5dGVzLCBvZmYpICE9IChzc2l6ZV90
KWJ5dGVzKSB7CgkJCWZwcmludGYoc3RkZXJyLCAidmVyaWZ5OiBwcmVhZCBzbG90ICV1OiAl
c1xuIiwgc2xvdCwKCQkJICAgICAgICBzdHJlcnJvcihlcnJubykpOwoJCQlicnRvcnRfbG9j
ayhmZCwgRl9VTkxDSywgb2ZmLCAob2ZmX3QpYnl0ZXMpOwoJCQlyZXR1cm4gMTsKCQl9CgkJ
YnJ0b3J0X2xvY2soZmQsIEZfVU5MQ0ssIG9mZiwgKG9mZl90KWJ5dGVzKTsKCgkJaWYgKHIt
Pm1hZ2ljICE9IEJSVE9SVF9NQUdJQykgewoJCQlhbGllbisrOwoJCQlnb3RvIHJlcG9ydDsK
CQl9CgoJCXNhdmVkICA9IHItPmNyYzsKCQlyLT5jcmMgPSAwOwoJCWlmIChicnRvcnRfY3Jj
KGdvdCwgYnl0ZXMpICE9IHNhdmVkKSB7CgkJCXRvcm4rKzsKCQkJci0+Y3JjID0gc2F2ZWQ7
CgkJCWdvdG8gcmVwb3J0OwoJCX0KCQlyLT5jcmMgPSBzYXZlZDsKCgkJaWYgKHItPnNsb3Qg
IT0gc2xvdCB8fCByLT5vZmYgIT0gKHVpbnQ2NF90KW9mZgoJCSAgICB8fCByLT5vd25lciAh
PSBvd25lcikgewoJCQltaXNkaXJlY3RlZCsrOwoJCQlnb3RvIHJlcG9ydDsKCQl9CgkJaWYg
KHItPmdlbiAhPSBleHBlY3RfZ2VuKSB7CgkJCXN0YWxlKys7CgkJCWdvdG8gcmVwb3J0OwoJ
CX0KCgkJLyogQ29udGVudCBtdXN0IG1hdGNoIGJ5dGUgZm9yIGJ5dGUsIG5vdCBtZXJlbHkg
Y2hlY2tzdW0uICovCgkJYnJ0b3J0X2J1aWxkKHdhbnQsIGJ5dGVzLCBvd25lciwgc2xvdCwg
ZXhwZWN0X2dlbiwgKHVpbnQ2NF90KW9mZik7CgkJKChzdHJ1Y3QgYnJ0b3J0X3JlYyAqKXdh
bnQpLT5waWQgPSByLT5waWQ7CgkJKChzdHJ1Y3QgYnJ0b3J0X3JlYyAqKXdhbnQpLT5jcmMg
PSAwOwoJCSgoc3RydWN0IGJydG9ydF9yZWMgKil3YW50KS0+Y3JjID0gYnJ0b3J0X2NyYyh3
YW50LCBieXRlcyk7CgkJaWYgKG1lbWNtcChnb3QsIHdhbnQsIGJ5dGVzKSAhPSAwKSB7CgkJ
CXRvcm4rKzsKCQkJZ290byByZXBvcnQ7CgkJfQoJCW9rKys7CgkJY29udGludWU7CgpyZXBv
cnQ6CgkJaWYgKHNob3duIDwgMTApIHsKCQkJZnByaW50ZihzdGRlcnIsCgkJCSAgICAgICAg
IiAgQkFEIHNsb3QgJXUgQCAlbGxkOiBtYWdpYz0lMDh4IG93bmVyPSV1KHdhbnQgJXUpICIK
CQkJICAgICAgICAic2xvdD0ldSBnZW49JXUod2FudCAldSkgcGlkPSV1XG4iLAoJCQkgICAg
ICAgIHNsb3QsIChsb25nIGxvbmcpb2ZmLCByLT5tYWdpYywgci0+b3duZXIsIG93bmVyLAoJ
CQkgICAgICAgIHItPnNsb3QsIHItPmdlbiwgZXhwZWN0X2dlbiwgci0+cGlkKTsKCQkJc2hv
d24rKzsKCQl9Cgl9CgljbG9zZShmZCk7CgoJcHJpbnRmKCJcblZlcmlmeTogJWxsdSBzbG90
cyBPS1xuIiwgKHVuc2lnbmVkIGxvbmcgbG9uZylvayk7CglwcmludGYoIiAgc3RhbGUgKGxv
c3Qgd3JpdGUpICAgICAgOiAlbGx1XG4iLCAodW5zaWduZWQgbG9uZyBsb25nKXN0YWxlKTsK
CXByaW50ZigiICB0b3JuL2dhcmJsZWQgKGJhZCBDUkMpICA6ICVsbHVcbiIsICh1bnNpZ25l
ZCBsb25nIGxvbmcpdG9ybik7CglwcmludGYoIiAgbWlzZGlyZWN0ZWQgKHdyb25nIHNsb3Qp
OiAlbGx1XG4iLCAodW5zaWduZWQgbG9uZyBsb25nKW1pc2RpcmVjdGVkKTsKCXByaW50Zigi
ICBuZXZlciB3cml0dGVuICAgICAgICAgICA6ICVsbHVcbiIsICh1bnNpZ25lZCBsb25nIGxv
bmcpYWxpZW4pOwoKCXJldHVybiAoc3RhbGUgfHwgdG9ybiB8fCBtaXNkaXJlY3RlZCB8fCBh
bGllbikgPyAxIDogMDsKfQoKc3RhdGljIHZvaWQgYnJ0b3J0X3VzYWdlKGNvbnN0IGNoYXIg
KmFyZ3YwKQp7CglmcHJpbnRmKHN0ZGVyciwKInVzYWdlOiAlcyA8ZmlsZT4gW29wdGlvbnNd
XG4iCiJcbiIKIkNvbmN1cnJlbnQgYnl0ZS1yYW5nZS1sb2NrZWQgd3JpdGUgdG9ydHVyZSB3
aXRoIHZlcmlmaWNhdGlvbi5cbiIKIlBvaW50IDxmaWxlPiBhdCBhIENJRlMgbW91bnQgdG8g
dGVzdCB0aGUgU01CIGNsaWVudCBwYXRoLCBvciBhdCB0aGVcbiIKImV4cG9ydGVkIGRpcmVj
dG9yeSBpdHNlbGYgYXMgdGhlIG5vLVNNQiBjb250cm9sIG9uIHRoZSBzYW1lIGRpc2suXG4i
CiJcbiIKIiAgLXcgTiAgIHdvcmtlciBwcm9jZXNzZXMgICAgICAgICAgICAoZGVmYXVsdCAl
ZClcbiIKIiAgLXIgTiAgIHJvdW5kczsgZXZlcnkgc2xvdCBpcyB3cml0dGVuIG9uY2UgcGVy
IHJvdW5kIChkZWZhdWx0ICVkKVxuIgoiICAtcyBOICAgc2xvdHMgaW4gdGhlIGZpbGUgICAg
ICAgICAgIChkZWZhdWx0ICVkKVxuIgoiICAtYiBOICAgYnl0ZXMgcGVyIHNsb3QgICAgICAg
ICAgICAgIChkZWZhdWx0ICVkOyA0MDk2L04gc2hhcmUgYSBwYWdlKVxuIgoiICAtbiAgICAg
c2tpcCBmc3luYyBhZnRlciBlYWNoIHdyaXRlIChkZWZhdWx0OiBmc3luYylcbiIKIiAgLXEg
ICAgIHF1aWV0IHByb2dyZXNzXG4iCiIgIC1WICAgICB2ZXJpZnkgYW4gZXhpc3RpbmcgZmls
ZSBvbmx5OyB3cml0ZSBub3RoaW5nXG4iCiIgIC1oICAgICB0aGlzIGhlbHBcbiIKIlxuIgoi
RXhpdCAwID0gY2xlYW4sIDEgPSBjb3JydXB0aW9uIG9yIHdyaXRlL2xvY2sgZXJyb3JzLCAy
ID0gdXNhZ2UuXG4iCiJXQVJOSU5HOiB0cnVuY2F0ZXMgPGZpbGU+LlxuIiwKCSAgICAgICAg
YXJndjAsIEJSVE9SVF9ERUZfV09SS0VSUywgQlJUT1JUX0RFRl9ST1VORFMsCgkgICAgICAg
IEJSVE9SVF9ERUZfU0xPVFMsIEJSVE9SVF9ERUZfQllURVMpOwp9CgovKiBSZWZ1c2UgdG8g
dHJ1bmNhdGUgYW55dGhpbmcgdGhhdCBsb29rcyBsaWtlIGFwcGxpY2F0aW9uIGRhdGEuICov
CnN0YXRpYyBpbnQgYnJ0b3J0X3BhdGhfdW5zYWZlKGNvbnN0IGNoYXIgKnApCnsKCXN0YXRp
YyBjb25zdCBjaGFyICpleHRbXSA9IHsgIi5zaGQiLCAiLnNkdCIsICIuc2lkIiwgIi5zaGEi
LCAiLnNjaCIsCgkJICAgICAgICAgICAgICAgICAgICAgIi5kYWIiLCAiLnRhYiIsICIuaXhi
IiwgIi5kYXQiLCBOVUxMIH07CglzaXplX3QgbGVuID0gc3RybGVuKHApOwoKCWlmIChzdHJz
dHIocCwgIi9kYXRhLyIpICE9IE5VTEwgfHwgc3Ryc3RyKHAsICIvY3RybC8iKSAhPSBOVUxM
KQoJCXJldHVybiAxOwoJZm9yIChpbnQgaSA9IDA7IGV4dFtpXSAhPSBOVUxMOyBpKyspIHsK
CQlzaXplX3QgZSA9IHN0cmxlbihleHRbaV0pOwoJCWlmIChsZW4gPj0gZSAmJiBzdHJjYXNl
Y21wKHAgKyBsZW4gLSBlLCBleHRbaV0pID09IDApCgkJCXJldHVybiAxOwoJfQoJcmV0dXJu
IDA7Cn0KCmludCBtYWluKGludCBhcmdjLCBjaGFyICoqYXJndikKewoJc3RydWN0IGJydG9y
dF9zdGF0cyB0b3Q7Cgljb25zdCBjaGFyICAgICAgICAgKnBhdGg7Cgl1aW50MzJfdCAgICAg
ICAgICAgIHdvcmtlcnMgPSBCUlRPUlRfREVGX1dPUktFUlM7Cgl1aW50MzJfdCAgICAgICAg
ICAgIHJvdW5kcyAgPSBCUlRPUlRfREVGX1JPVU5EUzsKCXVpbnQzMl90ICAgICAgICAgICAg
c2xvdHMgICA9IEJSVE9SVF9ERUZfU0xPVFM7CglzaXplX3QgICAgICAgICAgICAgIGJ5dGVz
ICAgPSBCUlRPUlRfREVGX0JZVEVTOwoJaW50ICAgICAgICAgICAgICAgICBkb19mc3luYyA9
IDEsIHZlcmlmeV9vbmx5ID0gMDsKCWludCAgICAgICAgICAgICAgICAgZmQsIHBpcGVmZFsy
XSwgZmFpbGVkID0gMCwgb3B0OwoKCXdoaWxlICgob3B0ID0gZ2V0b3B0KGFyZ2MsIGFyZ3Ys
ICJ3OnI6czpiOm5xVmgiKSkgIT0gLTEpIHsKCQlzd2l0Y2ggKG9wdCkgewoJCQljYXNlICd3
Jzogd29ya2VycyA9ICh1aW50MzJfdClhdG9pKG9wdGFyZyk7IGJyZWFrOwoJCQljYXNlICdy
Jzogcm91bmRzICA9ICh1aW50MzJfdClhdG9pKG9wdGFyZyk7IGJyZWFrOwoJCQljYXNlICdz
Jzogc2xvdHMgICA9ICh1aW50MzJfdClhdG9pKG9wdGFyZyk7IGJyZWFrOwoJCQljYXNlICdi
JzogYnl0ZXMgICA9IChzaXplX3QpYXRvaShvcHRhcmcpOyAgIGJyZWFrOwoJCQljYXNlICdu
JzogZG9fZnN5bmMgPSAwOyBicmVhazsKCQkJY2FzZSAncSc6IGJydG9ydF9xdWlldCA9IDE7
IGJyZWFrOwoJCQljYXNlICdWJzogdmVyaWZ5X29ubHkgPSAxOyBicmVhazsKCQkJY2FzZSAn
aCc6IGJydG9ydF91c2FnZShhcmd2WzBdKTsgcmV0dXJuIDA7CgkJCWRlZmF1bHQ6ICBicnRv
cnRfdXNhZ2UoYXJndlswXSk7IHJldHVybiAyOwoJCX0KCX0KCWlmIChvcHRpbmQgPj0gYXJn
YykgewoJCWJydG9ydF91c2FnZShhcmd2WzBdKTsKCQlyZXR1cm4gMjsKCX0KCXBhdGggPSBh
cmd2W29wdGluZF07CgoJaWYgKHdvcmtlcnMgPCAyIHx8IHJvdW5kcyA8IDEgfHwgc2xvdHMg
PCB3b3JrZXJzCgkgICAgfHwgYnl0ZXMgPCBzaXplb2Yoc3RydWN0IGJydG9ydF9yZWMpICsg
MTYpIHsKCQlmcHJpbnRmKHN0ZGVyciwgImJhZCBwYXJhbWV0ZXJzXG4iKTsKCQlyZXR1cm4g
MjsKCX0KCWlmIChicnRvcnRfcGF0aF91bnNhZmUocGF0aCkpIHsKCQlmcHJpbnRmKHN0ZGVy
ciwKCQkgICAgICAgICJyZWZ1c2luZyB0byB0cnVuY2F0ZSAnJXMnOiBsb29rcyBsaWtlIGFw
cGxpY2F0aW9uIGRhdGEuXG4iCgkJICAgICAgICAiUG9pbnQgdGhpcyBhdCBhIHNjcmF0Y2gg
ZmlsZS5cbiIsCgkJICAgICAgICBwYXRoKTsKCQlyZXR1cm4gMjsKCX0KCglicnRvcnRfY3Jj
X2luaXQoKTsKCW1lbXNldCgmdG90LCAwLCBzaXplb2YodG90KSk7CgoJLyogLVYgcmUtY2hl
Y2tzIGEgZmlsZSBhbiBlYXJsaWVyIHJ1biAob3IgYW5vdGhlciBob3N0KSB3cm90ZSwgd2l0
aG91dAoJICogdG91Y2hpbmcgaXQuIEl0IGlzIGFsc28gaG93IHRoaXMgdG9vbCdzIG93biBk
ZXRlY3Rpb24gaXMgdGVzdGVkOgoJICogcnVuLCBmbGlwIGEgYnl0ZSwgcmUtdmVyaWZ5LCBl
eHBlY3QgYSBmYWlsdXJlLiAqLwoJaWYgKHZlcmlmeV9vbmx5KSB7CgkJcHJpbnRmKCJ2ZXJp
Znktb25seTogJXMgKCV1IHNsb3RzIHggJXp1IGJ5dGVzLCBleHBlY3QgZ2VuICV1KVxuIiwK
CQkgICAgICAgcGF0aCwgc2xvdHMsIGJ5dGVzLCByb3VuZHMgLSAxKTsKCQlyZXR1cm4gYnJ0
b3J0X3ZlcmlmeShwYXRoLCB3b3JrZXJzLCByb3VuZHMsIHNsb3RzLCBieXRlcyk7Cgl9CgoJ
cHJpbnRmKCJmaWxlICAgICAgOiAlc1xuIiwgcGF0aCk7CglwcmludGYoIndvcmtlcnMgICA6
ICV1ICAgcm91bmRzOiAldVxuIiwgd29ya2Vycywgcm91bmRzKTsKCXByaW50Zigic2xvdHMg
ICAgIDogJXUgeCAlenUgYnl0ZXMgPSAlbGx1IGJ5dGVzXG4iLCBzbG90cywgYnl0ZXMsCgkg
ICAgICAgKHVuc2lnbmVkIGxvbmcgbG9uZylzbG90cyAqICh1bnNpZ25lZCBsb25nIGxvbmcp
Ynl0ZXMpOwoJcHJpbnRmKCJzbG90cy9wYWdlOiAlenUgKDQwOTYtYnl0ZSBwYWdlKVxuIiwg
NDA5NiAvIGJ5dGVzKTsKCXByaW50ZigiZnN5bmMgICAgIDogJXNcbiIsIGRvX2ZzeW5jID8g
InllcyIgOiAibm8iKTsKCXByaW50Zigid3JpdGVzICAgIDogJWxsdSBsb2NrZWQgd3JpdGVz
IHRvdGFsXG5cbiIsCgkgICAgICAgKHVuc2lnbmVkIGxvbmcgbG9uZyl3b3JrZXJzCgkgICAg
ICAgKiAodW5zaWduZWQgbG9uZyBsb25nKXJvdW5kcwoJICAgICAgICogKCh1bnNpZ25lZCBs
b25nIGxvbmcpc2xvdHMgLyB3b3JrZXJzKSk7CgoJZmQgPSBvcGVuKHBhdGgsIE9fUkRXUiB8
IE9fQ1JFQVQgfCBPX1RSVU5DLCAwNjQ0KTsKCWlmIChmZCA8IDApIHsKCQlmcHJpbnRmKHN0
ZGVyciwgImNyZWF0ZSAlczogJXNcbiIsIHBhdGgsIHN0cmVycm9yKGVycm5vKSk7CgkJcmV0
dXJuIDE7Cgl9CglpZiAoZnRydW5jYXRlKGZkLCAob2ZmX3Qpc2xvdHMgKiAob2ZmX3QpYnl0
ZXMpIDwgMCkgewoJCWZwcmludGYoc3RkZXJyLCAiZnRydW5jYXRlOiAlc1xuIiwgc3RyZXJy
b3IoZXJybm8pKTsKCQlyZXR1cm4gMTsKCX0KCWNsb3NlKGZkKTsKCglpZiAocGlwZShwaXBl
ZmQpIDwgMCkgewoJCXBlcnJvcigicGlwZSIpOwoJCXJldHVybiAxOwoJfQoKCWZvciAodWlu
dDMyX3QgdyA9IDA7IHcgPCB3b3JrZXJzOyB3KyspIHsKCQlwaWRfdCBwaWQgPSBmb3JrKCk7
CgoJCWlmIChwaWQgPCAwKSB7CgkJCXBlcnJvcigiZm9yayIpOwoJCQlyZXR1cm4gMTsKCQl9
CgkJaWYgKHBpZCA9PSAwKSB7CgkJCWNsb3NlKHBpcGVmZFswXSk7CgkJCWJydG9ydF93b3Jr
ZXIocGF0aCwgdywgd29ya2Vycywgcm91bmRzLCBzbG90cywgYnl0ZXMsCgkJCSAgICAgICAg
ICAgICAgZG9fZnN5bmMsIHBpcGVmZFsxXSk7CgkJfQoJfQoJY2xvc2UocGlwZWZkWzFdKTsK
Cglmb3IgKHVpbnQzMl90IHcgPSAwOyB3IDwgd29ya2VyczsgdysrKSB7CgkJc3RydWN0IGJy
dG9ydF9zdGF0cyBzdDsKCQlzc2l6ZV90ICAgICAgICAgICAgIG4gPSByZWFkKHBpcGVmZFsw
XSwgJnN0LCBzaXplb2Yoc3QpKTsKCgkJaWYgKG4gIT0gKHNzaXplX3Qpc2l6ZW9mKHN0KSkg
ewoJCQlmcHJpbnRmKHN0ZGVyciwgIndvcmtlciAldSBwcm9kdWNlZCBubyBzdGF0cyAiCgkJ
CSAgICAgICAgIihjcmFzaGVkIG9yIHdhcyBraWxsZWQpXG4iLCB3KTsKCQkJZmFpbGVkID0g
MTsKCQkJY29udGludWU7CgkJfQoJCXRvdC53cml0ZXMgICAgICAgKz0gc3Qud3JpdGVzOwoJ
CXRvdC5sb2NrX2ZhaWwgICAgKz0gc3QubG9ja19mYWlsOwoJCXRvdC53cml0ZV9mYWlsICAg
Kz0gc3Qud3JpdGVfZmFpbDsKCQl0b3Qud3JpdGVfZWFjY2VzICs9IHN0LndyaXRlX2VhY2Nl
czsKCQl0b3Quc2hvcnRfd3JpdGUgICs9IHN0LnNob3J0X3dyaXRlOwoJCXRvdC5mc3luY19m
YWlsICAgKz0gc3QuZnN5bmNfZmFpbDsKCX0KCWNsb3NlKHBpcGVmZFswXSk7CgoJd2hpbGUg
KHdhaXQoTlVMTCkgPiAwKQoJCTsKCglwcmludGYoIlxuV3JpdGVzOiAlbGx1IGNvbXBsZXRl
ZFxuIiwgKHVuc2lnbmVkIGxvbmcgbG9uZyl0b3Qud3JpdGVzKTsKCXByaW50ZigiICBsb2Nr
IGZhaWx1cmVzICAgICAgICAgICA6ICVsbHVcbiIsICh1bnNpZ25lZCBsb25nIGxvbmcpdG90
LmxvY2tfZmFpbCk7CglwcmludGYoIiAgd3JpdGUgZmFpbHVyZXMgICAgICAgICAgOiAlbGx1
XG4iLCAodW5zaWduZWQgbG9uZyBsb25nKXRvdC53cml0ZV9mYWlsKTsKCXByaW50ZigiICAu
Li4gb2Ygd2hpY2ggRUFDQ0VTL0VQRVJNOiAlbGx1ICA8LS0gdGhlIGVycm5vIDEzIHN5bXB0
b21cbiIsCgkgICAgICAgKHVuc2lnbmVkIGxvbmcgbG9uZyl0b3Qud3JpdGVfZWFjY2VzKTsK
CXByaW50ZigiICBzaG9ydCB3cml0ZXMgICAgICAgICAgICA6ICVsbHVcbiIsICh1bnNpZ25l
ZCBsb25nIGxvbmcpdG90LnNob3J0X3dyaXRlKTsKCXByaW50ZigiICBmc3luYyBmYWlsdXJl
cyAgICAgICAgICA6ICVsbHVcbiIsICh1bnNpZ25lZCBsb25nIGxvbmcpdG90LmZzeW5jX2Zh
aWwpOwoKCWlmICh0b3QubG9ja19mYWlsIHx8IHRvdC53cml0ZV9mYWlsIHx8IHRvdC5zaG9y
dF93cml0ZSB8fCB0b3QuZnN5bmNfZmFpbCkKCQlmYWlsZWQgPSAxOwoJaWYgKGJydG9ydF92
ZXJpZnkocGF0aCwgd29ya2Vycywgcm91bmRzLCBzbG90cywgYnl0ZXMpICE9IDApCgkJZmFp
bGVkID0gMTsKCglwcmludGYoIlxuJXNcbiIsIGZhaWxlZCA/ICIqKiogRkFJTEVEIC0gc2Vl
IGNvdW50cyBhYm92ZSAqKioiCgkgICAgICAgICAgICAgICAgICAgICAgICA6ICJQQVNTIC0g
bm8gY29ycnVwdGlvbiwgbm8gd3JpdGUgZXJyb3JzIik7CglyZXR1cm4gZmFpbGVkOwp9Cg==


--------------L0lYTQlAaYp1eYJk9UN4S3fQ--

