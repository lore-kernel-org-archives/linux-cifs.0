Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797767081;
	b=Vt1up+mRL+4S7w65NyRiadjQODcDIZFmstMJY3xNK85wJ4LxXHcjUyLe27kIE7Ud5NG4
	 2U+RADg4BicvBteZgT/1qZiSZ23b1RAOFntB+1Fl0IOIPwFrTkZ6bXfcY+Njm9alB3arB
	 uTTu6uvRWa5FBysho1nq7Ae4S7ByEz12LeSjBl+amBY7M0jGCXFs2YULvjiMq1577dMzt
	 SUGYHec7QeXQyoGa9/udEKcTVrCM187x3jE2B5PSD0oGIdisQtNTl9/VP31MKZbfld0x3
	 AJAXUw72PPJ7uxr19t7WtL80OoBPwNli2JV85YiNuDiMEoIuyPqfgFSAC8dH/u8IMoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797767081;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=910wMYM8SDGZ2cWqKVWdzJZUCLJyhILtnJ2oY87slOE=;
	b=erXdsp0ab8Z1lo6Lfwrsxc2ZU14+9Wxs3/HrsD2IALZdtH7NheqeCKR5dIpvPYnEt7H8
	 LM1l9in50C5NhLYXxNwtzYS1DOG7XSMvobTy92mUMt3aJoGU1wrLDX68kX09MBqhS7Jrp
	 0QLB0nOxPNiPbV8j1DbmwWN2kfQmDEo6l+sIrjyagWhZtoCD/cW/uYo/KxHLsFEVGk1fm
	 EDkFB643tAaIMF/oW3Iy9QfMwdFXM3Q71r90KwsUcr1TVBQAD1Rt1uaSyHsDdWvOKezQH
	 JSmZ/cZ72RL9jDrDO29DR8rZ82XksmE8SXgaQeZd4tElLC4V6fCR9yV2qeIxPTaiFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dD1Ya6Yj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60C5606A325
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 11:44:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dD1Ya6Yj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3F8D1F000D9
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 11:44:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797767080;
	bh=910wMYM8SDGZ2cWqKVWdzJZUCLJyhILtnJ2oY87slOE=;
	h=From:Date:Subject:To:Cc;
	b=dD1Ya6YjRFScGltQT34jp3FkqKHeC4xtnQloRTB+mTZxWNxD2MEJRGHEPFtMh8aFC
	 XIk6Pv+AICDiSHLJPAMVeg823cj6bMEtXqvhGLCQj6pxRM5u+LW5yAJfoK7ZWxySPz
	 QPHjgcUG2uaARq1NHyO7iXqGKQIe2jHowDpNI7y2aGejhwv2dol1acg55ta4yK/zRP
	 b/2a/3huQvJwEWIIOafUJqzRvRRP8G6/D0xmK/iLcds/1y4yh5DK0xNuoYeUkbNvfJ
	 m57rNPc1XSVj9q4qEk1iYEaa2xeyKTpuiJq86D6jkqdcvtniEczVkulGl5ulelo8IZ
	 0OE06ahgqi+cA==
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c599178442fso249600666b.2
        for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 03:44:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGA3N3+HK8AgTsl5DW346gnsFa9KtXlagFb21FSzFDq7PKNx7np2OVbHrM1XQWeLd/HBNZuAlJdaYtp@vger.kernel.org
X-Gm-Message-State: AB4q+uEueNKt0JodNVK6vXYY8PthZJUgIUAVFj1LDJ/MsENLyivSfwif
	mctzqApNd8Nh6yT62Q/LCC9Ar21A39JkuQwQEFViytCmJoGMflSIUMXTmktFhQ7se+RUNtcrC3v
	/72oTP3qU5Hz2YXuFGTBNZdAvrbg3q3k=
X-Received: by 2002:a17:907:72d4:b0:c59:97a2:809f with SMTP id
 a640c23a62f3a-c599c1fe36emr220265966b.5.1797767079343; Sun, 20 Dec 2026
 03:44:39 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 20 Dec 2026 20:44:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_SxEL2Y095ffwni9q_ZNm6BoCub9V5TpbVU+rTte1aRg@mail.gmail.com>
X-Gm-Features: Aa3M54pQby9I5C0MUP3rY9rOW27DE13Uj_-HZiK7vl3wybRlB1UI8_f2rdbMYkk
Message-ID: <CAKYAXd_SxEL2Y095ffwni9q_ZNm6BoCub9V5TpbVU+rTte1aRg@mail.gmail.com>
Subject: [GIT PULL] ksmbd server update for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, CIFS <linux-cifs@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

This is ksmbd server update pull request for v7.5-rc1. I add a description of
this pull request below. Please pull ksmbd with following ones.

Thanks!

The following changes since commit c7e6e95444f8ce006354c276220cbcf1948d086a:

  Merge tag 'ksmbd-for-7.4-rc7' of
git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb
(2026-12-11 15:43:23 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git
tags/ksmbd-for-7.5-rc1

for you to fetch changes up to 63882ae693398cf44d7f347929777aca846ef9dc:

  ksmbd: don't start the server from an init work that a reset
overtook (2026-12-17 07:25:05 +0900)

----------------------------------------------------------------
Performance improvements:

 - Use MSG_SPLICE_PAGES to avoid an extra copy when sending eligible
   standalone READ replies over TCP. For single-channel 256 KiB
   sequential reads, this increased throughput by 60.8% and reduced
   host CPU cycles per GiB by 40.5%. Also queue unsent READ pages
   by reference after a partial TCP send.

 - Let ksmbd.mountd select an unbound request workqueue at startup
   so that the receive thread and workers can run on different CPUs.
   Compared with the per-CPU default, unbound dispatch increased
   single-channel write throughput by 48.1% at 256 KiB and 51.0%
   at 1 MiB, but reduced it by 29.5% at 4 KiB.

 - Reduce compound reply buffer sizes using per-command limits for
   CREATE, SET_INFO and CLOSE. This reduced elapsed time by 34.3%
   for tar extraction, 26.7% to 32.5% for touch and 63.5% for rm -r.
   For FILE_ALL_INFORMATION and POSIX queries, size reply buffers
   for the fixed fields and a UTF-16 pathname, reducing rsync scan
   time for unchanged files by 83.3% to 84.4%.

Other changes:

 - Export the workqueue attribute and sysfs registration helpers
   needed by ksmbd when built as a module.

 - Return long pathnames in standalone SMB3 POSIX file queries when
   they fit in the client's output buffer.

 - Use a common security descriptor decoder and encoder for access
   checks, inheritance, QUERY_INFO and SET_INFO. Add KUnit coverage
   for security descriptors and ACL handling.

 - Match SIDs exactly during DACL inheritance and POSIX ACL conversion.
   Accept revision 3 DACLs from smbcacls and older ksmbd versions.
   Report security descriptor read and write errors to clients.

 - Verify SMB3 session binding signatures and use the channel signing
   key for reauthentication. Use the negotiated SMB 3.1.1 signing
   algorithm and check each command's signing flags in a compound.

 - Use a per-session nonce counter for encrypted responses and SMB
   Direct reads. Check for session keys before decrypting requests.

 - Support FSCTL_VALIDATE_NEGOTIATE_INFO on SMB 2.1 connections and
   disconnect clients on a mismatch. Check NTLMv2 key lengths and
   NTLMSSP challenge sizes.

 - Fix message ID and credit accounting for invalid or expired sessions.
   Prevent guest and anonymous logins from closing other sessions.

 - Hold mount write references during CREATE and SET_INFO metadata
   updates to protect against filesystem freezes. Pin parent dentries
   during lease breaks, maximal access checks and rename share checks.

 - Enforce DOS attribute checks on open, overwrite and rename. Prevent
   removal of the share root through delete-on-close or SET_INFO.
   Keep the share mode unchanged when updating a security descriptor.

 - Fix FILE_CREATE and FILE_OVERWRITE handling for named streams.
   Prevent concurrent opens from truncating a newly created stream.

 - Fix user.DOSATTRIB alignment and validity flags for compatibility
   with Samba. Keep version 3 size and timestamp fields intact across
   updates. Fix UTF-16 filename conversion on big-endian systems.

 - Read CREATE context data at the supplied DataOffset. Check for
   embedded NULs in extended attribute names and bound FileId reads
   in compound requests.

 - Fix durable handle expiration across timer wraparound and keep the
   scavenger running until all disconnected handles are gone.

 - Fix a race between CANCEL and request decompression. Unblock
   deferred byte-range locks before freeing them. Avoid a deadlock
   between rename and the last close of a parent directory handle.

 - Fix server startup and reset races, a deadlock in the IPC heartbeat
   path and lifetime issues in procfs readers. Register the netlink
   family last during module initialization.

 - Release the SMB Direct listener socket on setup failure and avoid
   waiting for more RDMA credits than the connection can provide.

----------------------------------------------------------------
Andreas Claesson (1):
      ksmbd: refuse to write to a handle that is not open for writing

Bin Luo (1):
      ksmbd: fix deadlock between startup_lock and ipc_timer_work

Hang Nan (1):
      ksmbd: reject a short NTLMv2 key instead of truncating it

Huiwen He (9):
      ksmbd: send READ payloads with MSG_SPLICE_PAGES
      ksmbd: retain unsent READ pages on the TCP send queue
      ksmbd: keep server in RESETTING until defaults are restored
      ksmbd: reset the server directly on startup failure
      workqueue: export attribute and sysfs setup helpers
      ksmbd: add request workqueue mode startup option
      ksmbd: return long pathnames in standalone POSIX file queries
      ksmbd: shrink reply buffers for CREATE, SET_INFO and CLOSE compounds
      ksmbd: shrink reply buffers for FILE_ALL_INFORMATION and POSIX queries

Hungyu Lin (1):
      ksmbd: require read permission for FILE_EXECUTE in maximal access

Ian Bridges (38):
      ksmbd: fix smb2_cancel() use-after-free during request decompression
      ksmbd: read create context data at its DataOffset
      ksmbd: do not treat an unreadable security descriptor as none
      ksmbd: drop the get_write argument that every caller sets
      ksmbd: store the security descriptor from a copy
      ksmbd: do not log a stale security descriptor as an error
      ksmbd: allocate the security descriptor reply at its padded size
      ksmbd: rate limit the log for a failed security descriptor store
      ksmbd: omit the DACL flags when the query omits the DACL
      ksmbd: fail SET_INFO when the security descriptor cannot be stored
      ksmbd: build an inherited security descriptor with its own offsets
      ksmbd: compare the whole SID when adding POSIX ACL entries to a DACL
      ksmbd: count the ACL header when bounding the DACL size
      ksmbd: check the ACEs after an NFS mode ACE in a DACL
      ksmbd: reject a security descriptor with OffsetDacl but no DACL_PRESENT
      ksmbd: return only the control flags of the parts in a query reply
      ksmbd: add a security descriptor decoder and encoder
      ksmbd: use the security descriptor codec in callers
      ksmbd: match SIDs exactly when a DACL is mapped to POSIX
      ksmbd: replace only the CREATOR SIDs in inheritance
      ksmbd: skip SIDs with no sub-authority in the access check
      ksmbd: build the SD from the inode if an inherited SD is not stored
      ksmbd: fail a non-directory delete-on-close open of a directory
      ksmbd: don't take an existing file's attributes from an open request
      ksmbd: don't create a missing stream for FILE_OVERWRITE
      ksmbd: fail an open whose stream cannot be created
      ksmbd: accept a DACL with ACL revision 3
      ksmbd: check the cached read-only attribute for delete-on-close
      ksmbd: fail an overwrite or supersede of a directory
      ksmbd: fail an overwrite that would clear the hidden or system attribute
      ksmbd: refuse write access to a read-only file at open
      ksmbd: fail a rename that replaces a directory or a read-only file
      ksmbd: fail FILE_CREATE of a named stream that exists
      ksmbd: use wrap-safe durable handle deadlines
      ksmbd: keep the durable scavenger until disconnected handles are removed
      ksmbd: check the rename share access without a handle reference
      ksmbd: do not count a stream deletion mark in NumberOfLinks
      ksmbd: create a named stream only if it is still missing

Michail Andreas Michalopoulos (11):
      ksmbd: refuse EA names that contain a NUL byte
      ksmbd: verify the signature of session binding requests
      ksmbd: sign with the negotiated SMB 3.1.1 signing algorithm
      ksmbd: use the channel signing key for session setup on a bound channel
      ksmbd: refuse a binding request on a connection that is already a channel
      ksmbd: check a request before signing STATUS_NETWORK_SESSION_EXPIRED
      ksmbd: use the current command's header for signing in a compound
      ksmbd: consume the sequence number of a request on a failed session
      ksmbd: account for the credits of a request on a failed session
      ksmbd: do not decrypt requests for a session without encryption keys
      ksmbd: do not let guest or anonymous sessions remove other sessions

Namjae Jeon (7):
      ksmbd: protect SET_INFO metadata updates against filesystem freezing
      ksmbd: protect CREATE metadata updates against filesystem freezing
      ksmbd: fix DOS attribute NDR union alignment
      ksmbd: validate startup configuration strings
      ksmbd: bound NTLMSSP session setup challenge blobs
      ksmbd: return success for absent DACL
      ksmbd: statically initialize ipc_timer_work

Piyus Kedia (3):
      ksmbd: compare the passkey lengths in ksmbd_compare_user()
      ksmbd: unblock a deferred byte-range lock before freeing it
      ksmbd: do not read past a directory entry name in __query_dir()

Sasha Levin (6):
      ksmbd: give global_ft.lock its own lockdep class
      ksmbd: don't take conn->session_lock in show_proc_sessions()
      ksmbd: create the files procfs entry after the global file table
      ksmbd: fix use-after-free when reading /proc/fs/ksmbd/server
      ksmbd: register the netlink family last in module init
      ksmbd: don't start the server from an init work that a reset overtook

Shawn Shao (1):
      smb: smbdirect: reject impossible RDMA credit requests

Stefan Metzmacher (3):
      smb: server: use a counter for the nonce of encrypted responses
      smb: server: don't leak the smbdirect listener socket on errors
      MAINTAINERS: add the trees of the SMBDIRECT entry

Taigo Nakajima (2):
      ksmbd: disconnect on invalid negotiate info
      ksmbd: validate negotiate info on SMB 2.1 connections

Ukhyeon Lee (1):
      ksmbd: refuse to remove the share root via delete-on-close or disposition

Xingyuan Mo (1):
      ksmbd: fix use-after-free of parent dentry in lease break notification

Yashvardhan Saraf (2):
      ksmbd: update fp->conn under fp->f_lock in the durable unbind
and rebind paths
      ksmbd: bound the FileId reads of an unvalidated compound request

Yiqing Wu (1):
      ksmbd: remove unreachable input length check in FSCTL_SET_SPARSE

Yuansheng Yang (2):
      ksmbd: pin parent dentry in maximal access check
      ksmbd: pin parent dentry in rename share check

ZhangGuoDong (2):
      smb/server: fix little-endian values in diagnostic messages
      smb/server: fix file name conversion on big-endian systems

Zhenwen Liang (1):
      ksmbd: add a barrier between atomic_dec() and waitqueue_active()

Zong Cao (1):
      ksmbd: do not grant FILE_SHARE_DELETE in smb2_set_info_sec()

koraynilay (3):
      ksmbd: decode and honor DOS attribute validity flags
      ksmbd: decode version 3 fields in ndr_decode_dos_attr()
      ksmbd: zero out file_kattr fa in __ksmbd_vfs_set_compression()

 MAINTAINERS                         |    2 +
 fs/smb/server/Makefile              |    2 +-
 fs/smb/server/auth.c                |  108 ++-
 fs/smb/server/auth.h                |   11 +-
 fs/smb/server/connection.c          |   50 ++
 fs/smb/server/connection.h          |    2 +
 fs/smb/server/ksmbd_netlink.h       |    8 +-
 fs/smb/server/ksmbd_work.c          |   88 ++-
 fs/smb/server/ksmbd_work.h          |   18 +-
 fs/smb/server/mgmt/share_config.c   |   60 ++
 fs/smb/server/mgmt/share_config.h   |    2 +
 fs/smb/server/mgmt/user_config.c    |    3 +-
 fs/smb/server/mgmt/user_config.h    |    5 +
 fs/smb/server/mgmt/user_session.c   |   17 +-
 fs/smb/server/mgmt/user_session.h   |    7 +
 fs/smb/server/misc.c                |    7 +-
 fs/smb/server/ndr.c                 |   29 +-
 fs/smb/server/oplock.c              |   52 +-
 fs/smb/server/oplock.h              |   10 +
 fs/smb/server/proc.c                |    2 +
 fs/smb/server/secdesc.c             |  800 ++++++++++++++++++++++
 fs/smb/server/secdesc.h             |   66 ++
 fs/smb/server/server.c              |  195 +++++-
 fs/smb/server/server.h              |    5 +-
 fs/smb/server/smb2ops.c             |    4 +-
 fs/smb/server/smb2pdu.c             | 1254 +++++++++++++++++++++++++----------
 fs/smb/server/smb2pdu.h             |   20 +-
 fs/smb/server/smb_common.c          |    2 +-
 fs/smb/server/smbacl.c              | 1106 ++++++++++--------------------
 fs/smb/server/smbacl.h              |   17 +-
 fs/smb/server/tests/Makefile        |    3 +
 fs/smb/server/tests/secdesc_kunit.c |  922 +++++++++++++++++++++++++
 fs/smb/server/tests/smbacl_kunit.c  |   84 ++-
 fs/smb/server/transport_ipc.c       |   32 +-
 fs/smb/server/transport_ipc.h       |    1 +
 fs/smb/server/transport_rdma.c      |    2 +-
 fs/smb/server/transport_tcp.c       |  223 ++++++-
 fs/smb/server/transport_tcp.h       |    1 +
 fs/smb/server/unicode.c             |    4 +-
 fs/smb/server/vfs.c                 |  204 ++++--
 fs/smb/server/vfs.h                 |   14 +-
 fs/smb/server/vfs_cache.c           |  251 +++++--
 fs/smb/server/vfs_cache.h           |    8 +-
 fs/smb/smbdirect/rw.c               |    4 +
 kernel/workqueue.c                  |    4 +
 45 files changed, 4307 insertions(+), 1402 deletions(-)
 create mode 100644 fs/smb/server/secdesc.c
 create mode 100644 fs/smb/server/secdesc.h
 create mode 100644 fs/smb/server/tests/secdesc_kunit.c
