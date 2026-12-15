Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338628;
	b=5U9ZJ+K1MTx55wcdiIqjkPu2q5gSoSO6EO841JQWuT3t0TiIVng6uJF6nk469tustDZe
	 nVr0i1NthmdBoF3goK8zrm8Ttz0QQkA7DO+DUPsqyZvH+ridCVBqd7uAnUwPt4yHN7nls
	 nb1LAE6qQbhm9nTplfwxDKhOotIg0Xexv03WaqIpdzA7C7lubd6R31jUxvtQeg+k+7PAR
	 UexHhN4ewSSWDfx1tP+vipQAGC8hE5DUxAZbND6Ye9KLc1hNKbdO4Z/SPAU1tIp3YyVs4
	 i7tuwTpI0jHIOnaqk8FSIQ0s5ocw6cQTnW0TMbzUqNLEzvt0UqF6l+n4L4HyLYXOL2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338628;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gRhKQ+kJ5FNOIo+jzS6c8i+DvmrmnzG/F3buS5kBeA4=;
	b=WpC63adF+DuCQUWs9vH8jbtIH+SW7oIZA3hw/hhZ21b8znqtuHCkS8a9fMBPws9mjhdJ
	 07dyLV6awm6PFI2kOH8vkYkiyiccdQTYv551bRumUNWFuwUvefPDbhOTZ6lG8GvFfSy96
	 Cxftyt6/+ltbFYPGvTHm6ErjMstJiyHnjfkfHv5UGWAeRBRvMDenSP9/mMJb/GQt4A2jy
	 N3ryAiSOOugqBFBqm7w2NSzmpzRfQnfBDo5GlFi2nJjO7Df5DWyXYwwWdpNZ9s9NLVp4L
	 3Mh3tHsgHXsJ4HzyyoouYkRi2NDg4l9h90FzW4FbmYtU2loP41BDouISuQcnw3UwIFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF07B606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF07B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2609ed9ef88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:b72d0c5a-b305-4abf-bcf5-abcc6ba4a024,IP:0,U
	RL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:fb0fc8e8384fa071747d4f807f1d07da,BulkI
	D:nil,BulkQuantity:0,SF:102|136|865|898,TC:nil,Content:0|15|50|99,EDM:-3|-
	100,IP:nil,URL:11|99|83|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OS
	I:0,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2609ed9ef88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1702427261; Tue, 15 Dec 2026 20:43:37 +0800
From: Ze Tan <tanze@kylinos.cn>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ralph Boehme <slow@samba.org>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 00/29] smb: support SMB3 POSIX v2 namespace-qualified EAs
Date: Tue, 15 Dec 2026 20:42:56 +0800
Message-ID: <cover.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.43.0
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

