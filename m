Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395378;
	b=LQox1WjQLJSPg3lg9QGZ/2pVceYUecQx7E5/vwM8N33NH1xW0PsoHb2Mjb3JzlGtAKxV
	 bOLuMXEITScXlOoNbQB9CwW8pOrR2eCCmPaF3OjiPhJjmYzPiihmq4OA+MdzFh7rPsFWS
	 vnnre0z+Hd7VMMGTweElt0vSmWKXE4zOxB5UDl3afDnCGcGJC43Zfvy6qp9XfzZlPdZHD
	 xKxabFGMmvGPCSZrd2nL+DNyRCJLCihWttYkWgTaEObme86Jh9KcrLWl6ACwAquupkucZ
	 ujCn1LdwJYAyQ71Qr1GqdpD8I+T57caXRTg/pUjwodwFYiasoBxV3KNZz8L66yvZkfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395378;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=df2eWKVkzgxLX6GhrXDzy9jP6ciPqla9cgPRVOLel1o=;
	b=eVLifdXpFeEPVsDJqZ1Zu0x0SEd2E9asUdIMUAcC8ixTaH6mj8pAvjCU7mprRaX75hCe
	 M0eDsbNlXJQKWuROLz4cnSK+Pd9K/Hh0TlKgQ1l5X2iVBEeifTCZZ0CZ92DVbqyVBSKTg
	 tqByKfg7llzsyrTab/wmQCb1zqL3tVrKImu2dRQEP5JbdMSqbNke/t5IcJM/j9a57KHy/
	 bnyQuQ/aNKWfedgMs9evs3XDkCtgf7mxR2NPJ2xSvPNL5Z6rnvxbppi1zw2uzTcMUzMZC
	 qcuttUpmhiWHfYnou1CFMcNJGrct2IXjDnisSdEJHMeXy+kAOMBI1+r7Exs53d+lc0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=E4w339mz;
	arc=none smtp.remote-ip=95.215.58.151
Received: from mta1.migadu.com (out-151.mta1.migadu.com [95.215.58.151])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F12C606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:29:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F12C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=E4w339mz
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=L8hrXupBbfS0ZeiAX6sV2w9NB6NlY7pu7CLDvtBH3AY=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797395376; v=1; x=1798000176;
 b=E4w339mzG4TZikuJVx09tZXW9ryeh7wd3y0mIICUb5tzmFZt9hOLvoyItT/hy+9ngbTYXMsr
 IDoSYaR6juOZgwBvOzvrfhdPjz+D2pPfGGCuBkm19kxMDyuTQVKdDOcKKRc+zla8ibf/F0DEGlc
 yYGbvwdeVUtAEdVbVsvN/EB9iCjKDsdwiGN0hJGUXzAvqq9mhCjORgqvOvarOEuy8aExBxFtO6F
 PcDjjP0Vt1y2UTpSwM1h6rOZbRJ7GCEs0YD7Wdz84lz6hcOfmeUOj4tXLo73ZzG78Ty01nfFVVp
 9vwxJfvFDAQvdj0KdtM/bxe6W4moNpUf9DUEOc8KdepOA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bd3da5876755a30a;
	Wed, 16 Dec 2026 04:29:36 +0000
X-Mizu-Trace-ID: bd3da5876755a30a
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	metze@samba.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	tanze@kylinos.cn,
	chenxiaosong@chenxiaosong.com
Subject: [RFC PATCH 00/29] smb: support SMB3 POSIX v2 namespace-qualified EAs
Date: Wed, 16 Dec 2026 04:28:47 +0000
Message-ID: <cover.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
Message-ID: <20261216042847.fGwXIf774tJxfDHs4o1h8QPJvMk-rmdy0QIkHdxVAcA@z>

From: Ze Tan <tanze@kylinos.cn>

This RFC series implements SMB3 POSIX extensions v2 negotiation and
namespace-qualified Extended Attributes (EAs) across fs/smb/common,
ksmbd, and the Linux SMB client.

Why RFC
=======

This series is a follow-up to the earlier discussion on exposing
non-user Linux xattr namespaces over SMB EAs [1]. Based on that
feedback, instead of overloading legacy or unversioned EA naming with
special-case namespace handling, this series implements the protocol
approach proposed in SMB3 POSIX extensions MR !10 [2].

It is posted as an RFC rather than for immediate merge because:

  1. The protocol specification in MR !10 [2] is still under review and
     not yet finalized, including the proposed 16-byte POSIX v2 tag and
     several edge-case semantics.
  2. The series spans fs/smb/common, ksmbd, and fs/smb/client, and
     temporarily bundles a few prerequisite/companion fixes needed for
     end-to-end POSIX + idsfromsid testing (such as xfstests
     generic/093). We would like feedback on both the protocol behavior
     and how maintainers prefer to split the series for submission.

Background
==========

Under legacy SMB and SMB3 POSIX v1 [3], wire EA names are unqualified
and mapped solely into the Linux "user." namespace. That prevents
passing native "trusted.*" or "security.*" xattrs (such as
"security.capability") without prefix mangling or client/server
ambiguity.

Following MR !10 [2], when both client and server negotiate SMB3 POSIX
extensions v2 during SMB 3.1.1 NEGOTIATE, EA operations on POSIX opens
carry full, case-sensitive, namespace-qualified Linux xattr names over
the wire (e.g. "user.foo", "trusted.bar", "security.capability").
Non-POSIX and POSIX v1 opens keep their existing "user."-only behavior.

Base Tree
=========

To allow end-to-end testing between the Linux SMB client and ksmbd in a
single RFC series, these patches are based on a merge of:

  - cifs-next: commit 46468e30a3c0
    ("smb: client: apply traditional oplock breaks on SMB3 connections")
  - ksmbd-for-next: commit 9d42f13410d5
    ("smb: smbdirect: reject impossible RDMA credit requests")

Series Organization
===================

  Patch 01:
    Shared protocol definitions for SMB3 POSIX v1/v2 version tags in
    fs/smb/common/smb2pdu.h while keeping SMB2_CREATE_TAG_POSIX on v1.

  Patches 02-06, 08, 11, 13:
    ksmbd EA refactoring and pre-existing bug fixes (mapping helpers,
    exact-length matching, empty/disappearing EAs, bounded debug
    output, EA list entry bounds checks, zero-length size-probe
    handling, and single-record response encoding with proper
    STATUS_BUFFER_TOO_SMALL / STATUS_BUFFER_OVERFLOW handling).

  Patches 07, 09-10, 12, 14-17:
    ksmbd POSIX v2 negotiation and namespace-qualified EA support:
    multi-tag NEGOTIATE parsing, scoped user credentials for EA
    mutations and queries/enumeration so non-root SMB users cannot
    bypass VFS capability checks, namespace/UTF-8 validation, direct
    named EA lookup, filtering of ksmbd private xattrs and POSIX/XFS
    ACL xattrs, upfront EA list validation for CREATE and SET_INFO, and
    finally advertising POSIX v2 once all checks are in place.

  Patches 18-20:
    ksmbd security descriptor permission enforcement and Unix
    well-known SID support (S-1-22-1/2-* and S-1-5-88-1/2-*), plus
    skipping the zero-mask deny ACE marker for S-1-5-88-3-4095. These
    are independent of the POSIX v2 EA wire format, included here so
    POSIX + idsfromsid end-to-end tests work out of the box, and can be
    split into a separate patchset.

  Patches 21-28:
    SMB client POSIX v2 negotiation and namespace-qualified EA support:
    reusing inode lease keys for temporary EA opens and listxattr (with
    a single no-lease retry on hard links), dual-tag negotiation with a
    single-v1-tag reconnect fallback for older ksmbd servers that
    reject 32-byte POSIX negotiate contexts, avoiding batch oplocks on
    POSIX v2 data-writing opens when leases are unavailable to prevent
    killpriv reentrant EA self-deadlocks, sending/parsing/validating
    namespace-qualified EAs with local caller visibility checks,
    rejecting values > U16_MAX and empty non-delete sets, and direct
    named EA queries on POSIX v2.

  Patch 29:
    SMB client fix to query POSIX inode info using the open FID from
    OPEN/CREATE (including O_TMPFILE) instead of re-querying by path.
    Like patches 18-20, this is independent of POSIX v2 EA and can be
    submitted separately.

Open Questions & Known Limitations
==================================

Feedback is especially welcome on the following points:

  1. POSIX v2 tag & compatibility fallback:
     - Is the 16-byte tag proposed in MR !10
       (610677E9-43EA-4C26-B519-E975782C3ADC) expected to remain
       unchanged?
     - Older ksmbd servers require an exact 16-byte POSIX negotiate
       context and return STATUS_INVALID_PARAMETER for a two-tag offer.
       Is the client reconnect-and-retry-v1 approach acceptable? (Note:
       transport wake-up during reconnect fallback has not yet been
       verified on SMB Direct / RDMA.)

  2. Empty EA values vs. deletion:
     In MS-FSCC FileFullEaInformation, EaValueLength == 0 deletes an
     EA. To prevent Linux setxattr(name, "", 0) from silently deleting
     an existing xattr, the client currently rejects empty non-delete
     sets with -EOPNOTSUPP. Should POSIX v2 keep this limitation?

  3. Remaining MR !10 / implementation edge cases for follow-up:
     - ksmbd named POSIX v2 queries currently handle only the first
       FILE_GET_EA_INFORMATION entry in the input list.
     - ksmbd v2 enumeration currently skips backing xattr names that
       cannot be represented on the wire rather than failing with
       STATUS_INVALID_EA_NAME.
     - Conditional XATTR_CREATE / XATTR_REPLACE flags are not yet
       enforced atomically on the new POSIX v2 xattr path.
     - Patch 18 still needs merging semantics for partial SD updates
       when KSMBD_SHARE_FLAG_ACL_XATTR is enabled.

  4. Series split:
     Should the independent fixes (pre-existing ksmbd EA bug fixes,
     patches 18-20, and patch 29) be split out as regular non-RFC
     patches first, leaving only the POSIX v2 protocol work in this
     series?


References
==========

[1] https://lore.kernel.org/all/8356a15c-5ad7-4f98-a8fd-01d6aa4e2dec@samba.org/
[2] https://gitlab.com/smb3-posix-extensions/smb3-posix-extensions/-/merge_requests/10
[3] https://smb3posix.org/spec/latest/smb3_posix_extensions.html

Ze Tan (29):
  smb: common: define SMB3 POSIX extension version tags
  ksmbd: extract SMB EA backing xattr name mapping
  ksmbd: extract SMB EA response name handling
  ksmbd: match SMB2 EA names by exact length
  ksmbd: handle empty and disappearing EAs
  ksmbd: bound SMB2 EA name debug output
  ksmbd: prepare POSIX extension version negotiation
  ksmbd: validate SMB2 EA list entry boundaries
  ksmbd: restrict credentials for EA mutations
  ksmbd: set namespace-qualified EAs
  ksmbd: fetch xattr data after a zero-length size probe
  ksmbd: restrict credentials for EA queries
  ksmbd: factor single EA response encoding
  ksmbd: query namespace-qualified EAs
  ksmbd: exclude ACL xattrs from SMB2 EA queries and sets
  ksmbd: validate EA lists before CREATE and SET_INFO
  ksmbd: advertise POSIX extension v2
  ksmbd: enforce SD permissions before modifying ACLs
  ksmbd: support Unix well-known SIDs in sid_to_id()
  ksmbd: skip zero-mask deny ACEs for the NFS mode SID
  smb: client: reuse inode leases for EA opens
  smb: client: negotiate POSIX extension versions
  smb: client: reuse inode leases when listing EAs
  smb: client: avoid batch oplocks for reentrant POSIX EAs
  smb: client: send namespace-qualified EAs
  smb: client: reject EA values that cannot be sent
  smb: client: parse namespace-qualified EAs
  smb: client: query named POSIX v2 EAs directly
  smb: client: query POSIX inode info by open file ID

 fs/smb/client/cifs_debug.c        |   4 +-
 fs/smb/client/cifsfs.h            |   1 +
 fs/smb/client/cifsglob.h          |   8 +-
 fs/smb/client/cifssmb.c           |   6 +-
 fs/smb/client/connect.c           |  18 +-
 fs/smb/client/dir.c               |  21 +-
 fs/smb/client/file.c              |  39 +-
 fs/smb/client/inode.c             |   4 +-
 fs/smb/client/smb1ops.c           |   6 +-
 fs/smb/client/smb1proto.h         |   5 +-
 fs/smb/client/smb2file.c          |  20 ++
 fs/smb/client/smb2inode.c         |  63 ++--
 fs/smb/client/smb2ops.c           | 135 +++++--
 fs/smb/client/smb2pdu.c           | 153 +++++---
 fs/smb/client/smb2pdu.h           |  10 +
 fs/smb/client/smb2proto.h         |  12 +-
 fs/smb/client/xattr.c             | 123 ++++++-
 fs/smb/common/smb2pdu.h           |  13 +-
 fs/smb/server/connection.c        |   2 +-
 fs/smb/server/connection.h        |   2 +-
 fs/smb/server/mgmt/user_session.c |   2 +-
 fs/smb/server/smb2pdu.c           | 575 ++++++++++++++++++++++--------
 fs/smb/server/smbacl.c            |  88 +++--
 fs/smb/server/smbacl.h            |   3 +-
 fs/smb/server/vfs.c               |   4 +-
 fs/smb/server/xattr.h             |  14 +
 26 files changed, 995 insertions(+), 336 deletions(-)

-- 
2.43.0

