Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938150;
	b=5EmEt3OXIqC0SkSMJ026I1ZCpwvvzrm+TpkWOIKaEPhZDAzca2Cko5GCvS5rggY/bzVn
	 /TGMd4AHaaqQRZ6P0J0UGURzWBb+D5w4wnE6hocp5hBk/c5PGegIx7nR+HLblfB2uwDS8
	 ORAYRXG3j14TSLZ8e452az8372DNC2PQ6zYQf4bb5qQRh+/P6Xgq92DdfL8PqGdCezRjE
	 o4VESJvBJGgJ0AsdALC+YbaC1T+hHHH0+fWDnqvMLnjP457fJeA3W1Up9IsoYByOAFK3L
	 dI+50fk6UeCBoHdHElxabd6Y7TK/5UfEAUd/JPtpH0LGjgyvnyJm7rHENue25TpK9AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0QUDAnkFT/cMWVTNh8d2q3AAr/PT2+85n1QVVedWb4k=;
	b=ma7UoTAFqEKmB3eJ35Oq9RXZAn2bm43yIrGAi6V/5yxq1i97fHMhEVxlaoDTLQRwhMg1
	 bmiFOgnpqezQ9PKGFb4CLiSyDsAVAL1Xum2cHXOyFg1tTcxveRRIj9UBNwGJNXb5fFWXz
	 AkS3tYqgDL0te/1wJniUKDx+WeDqYjZhsbd+FShsLuxxt+AwKA912YmV5Bc4byX0u2c5B
	 N96Sx0VV+lmXJr2dPK99uzQN2GAEvfabKwTl9TyfI1Y40OTLfp3uMRHH7tMjEymbcZbLV
	 umsPZZZkez8s8sYAhPoEmYajvbI3qiJCA1GmgwNysdmmoTTWUEdlUJuNlZwIlgbgjmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JP+N6agp;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D000E606A338
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 11:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D000E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JP+N6agp
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ef78b685b8so486075f8f.3
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797938148; x=1798542948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0QUDAnkFT/cMWVTNh8d2q3AAr/PT2+85n1QVVedWb4k=;
        b=JP+N6agpa2oPwLlHvds997hS+t14keApsSAkssUMPMlML0vlYtkVhUrnLBCDQCQ7e6
         s82bH5CiUaj5iwF483CF2j5DgK4yx49KkcHiLBIUEcU+RSRBV6dzelaBLDSTPnnJ9DSr
         +83sQnNldxPbKEmaULgYlihA4drYPZvf1kAlhsZp44/LjKGcD0NGumJvL2HACYOnkxWu
         P+39mgEDXpZ11dyXNMR5vn5dGl0nHGc9BRBe7oygJTVaBTRSlVjs+NOTqpI8/1GANF4t
         2KTRlllsd6w9mwTYkZa0Et4Gj7DGwhhB5tRBjeZM+cJj8qkPdl6IEabQBXDE0NQHm4Ka
         mjGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797938148; x=1798542948;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0QUDAnkFT/cMWVTNh8d2q3AAr/PT2+85n1QVVedWb4k=;
        b=DBdprFbjjWaBYaCyhor2fZ73izkRSSscXtgknBbDIF5VM9nl5vFY27jhygAH/GD/xb
         8KLnJagiHxdNuRLh20jIy5L4Mwltn5QdLywn5WKlJkhl93maTykYQaLv8fC0EG9yKosK
         9REhev+wHbxKzT2x2khX3d5sQSvN9WD/NQbMZc8xgq08MNjMLnhYQ0m/ghieUDDcbOEk
         ZORd2/THYqGgB6pYYRRN/X5xbxHCT0j061r5T4635DLbH6N8PSWmB3wLJDBxRGwxDqKX
         horlS0KtQ4k4L18uFVTsbLLooERfpgHBxTKgCMJ9PYVLwtxcIvuQo5oh78coZgf9ZuVd
         3HEQ==
X-Forwarded-Encrypted: i=1; AL+hErGgVqYiEIrwJqlPYsJvCrSAIoOsMtqEj1bRxblxqpa3AZjG3zGkBXjXDh0L58Ztg68sxBcavTKMyN51@vger.kernel.org
X-Gm-Message-State: AB4q+uHnmM2IoNXOr9M7uA+lDxCHxL3mu+XgeL5CFUWcG9+RRsIwGyBm
	zkQpz6CVpHssiy0oILc1lFNCDCH7kOzZe3gR64MyctH4qL9qaGc35CKNunvIIA==
X-Gm-Gg: AZFdTZcSiICbqWwpKcZY4I5uKZC4USSxz9R8oiNomfWBQS7EdKA4DCklSjimaIDctng
	enLMMMnUqgeME2E2MsIDBCtMBEAZn+WYC+M6k5gNdOf5baLZrroZNgGQCr0J1gcrCvhlAA5RlzI
	2TPEFn9YJb3eb/im/bqx3xMCPqj4DIRSwWyLSWKTz29wqPO5YOdpxmI4Ah/pbLuLftV9HUkJvmV
	GOGtkh4W+QmjQdQrMiU+4ik7Pqo1XkfNFINZmjdzRRRqFLI7TCphKRV1ND8x+kkc5V/gklQs0Oh
	C94pDia6qU0VqkX6jt66JhJ4HmRtuhz6O0uMNyMqdrXmda32jzO4GpoRDq7W/QYPqFzMWLRj+VV
	Wzq5QwW1/vj0HrOkz5eRarReECvcYfcBLcsHm82899qCoJVW5UF3agtqj1nWTVmj0cUQU7nHPPq
	0iwCoeermjbKwx2WbXO9r52T8vOA9aenhOo3XZQy/FWKZTDRJ25nWw5cyUEiof2lwzIpwRkyJPV
	Ov+jcnmoBaMDODQcj0b5md1gwNxfaF4tL2ZOpw1kDT5rQat0G/6uG8g4SYwOrNft6HR9cXRl6E9
	kzUqs4UNUKu98hKChXkd1o7CS3J5LAYXOIwe9kP2Sck/M56E4iDdi3MRew+OPRWouTKnW/fdbw=
	=
X-Received: by 2002:a05:6000:4203:b0:4f0:1ec6:fdae with SMTP id ffacd0b85a97d-4f01ec6ff28mr2751724f8f.47.1797938147741;
        Tue, 22 Dec 2026 03:15:47 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee19e0307sm22760567f8f.43.2026.12.22.03.15.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:15:47 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v5 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
Date: Tue, 22 Dec 2026 14:15:34 +0300
Message-ID: <20261222111538.730-1-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

For an open that asks for MAXIMUM_ALLOWED, smb_check_perm_dacl() skips
allow and deny ACEs for the caller's Unix groups. A caller whose access
comes only from a group ACE is refused, and a deny ACE for its group
does not limit what the other ACEs grant: with a DACL that denies
FILE_READ_DATA to the guest's group and then grants Everyone read, the
guest is refused an explicit read but reads the file with
MAXIMUM_ALLOWED.

Count group ACEs in DACL order for MAXIMUM_ALLOWED too.

Commit 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER
RIGHTS ACEs allow") left them out because smb2_open() turns the result
into the open's access and checks it with inode_permission(). A group
ACE that grants write or DELETE on an object the caller cannot write, or
in a directory it cannot write, would then fail an open that succeeds
today. In smb2_open(), drop the read, write, execute and DELETE rights
of a MAXIMUM_ALLOWED result that ksmbd_vfs_query_maximal_access() does
not give and that the request does not name, so that the
inode_permission() checks that follow do not fail the open on them. On
a file, FILE_EXECUTE goes with read access, as ksmbd reads with either
right and the open does not check MAY_EXEC. When neither a read right
nor, on a file, a write right is left and the VFS refuses read, keep
only FILE_READ_ATTRIBUTES and READ_CONTROL besides what was requested
explicitly. Refuse the open if the result has no right.

This applies to the whole result, not only to rights from group ACEs:
where the DACL grants more than the VFS allows, a MAXIMUM_ALLOWED open
that was refused may now succeed with the read, write, execute and
DELETE rights that both allow. Other rights, such as WRITE_DAC, come
from the DACL as before. A deny ACE for the owner's group now also
limits the owner's MAXIMUM_ALLOWED result, as deny ACEs for Everyone or
for the owner already do.

smb2_handle_app_instance_id() also counts group ACEs now, and gets the
rights of the POSIX ACL entry where that entry decides (see below). It
still requires read access through the VFS.

A group deny ACE can now leave the MxAc result at zero, which
smb2_open() took as not computed and replaced with what the VFS allows.
Report the DACL result as it is.

The MxAc query names no right, so smb_check_perm_dacl() does not look at
the parent directory's DACL, which can be all that grants an explicit
FILE_READ_ATTRIBUTES or DELETE. When no ACE of the object matches the
caller, the query fails an open that the check of the request allowed.
This happens today when the DACL has only the owner's ACE, and the next
patch would extend it to guests on a file with an Authenticated Users
ACE. Report the access that the open was granted instead.

Add FILE_EXECUTE for GENERIC_EXECUTE to what group ACEs grant, as
for the other ACEs, unless a group ACE denies it, so that a
MAXIMUM_ALLOWED request with GENERIC_EXECUTE is not refused when
only group ACEs apply. Do not add it to the result of the other ACEs
either when a deny ACE denies FILE_EXECUTE. That deny was undone before,
and with group deny ACEs counted it would undo those too.

The POSIX ACL fallback already lets group ACEs decide first for a strict
MAXIMUM_ALLOWED request. Do the same for a MAXIMUM_ALLOWED request that
is not strict when group ACEs grant it a right and every right that it
names. Otherwise the POSIX ACL entry still decides, without the rights
that group ACEs deny, and a MAXIMUM_ALLOWED request that is not strict
is granted what group ACEs grant and the rights ksmbd maps the entry to,
the same rights an explicit request is checked against there. For a read
entry these include WRITE_DAC and WRITE_OWNER (SET_FILE_READ_RIGHTS).
Before, such a request got no right from the entry: smb2_open() would
now refuse the open and report a zero MxAc result.

With an object deny ACE, which ksmbd does not parse, leave group grants
out of a MAXIMUM_ALLOWED request that is not strict, as before, but do
not let a later deny ACE deny what such a grant allowed first.

Found, and the fix written, with an AI coding assistant (Claude); I
reviewed and tested it.

Fixes: 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER RIGHTS ACEs allow")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v5 (after Sashiko's review of v4):
- Do not fail the open when only the MxAc query is refused (found while
  rechecking v5, not by Sashiko). Reproduced: a file with owner full
  access and Authenticated Users read, in a directory that Everyone may
  read. The guest's FILE_READ_ATTRIBUTES open with an MxAc context works
  without the series, was refused with 2/2 applied, and works now.
- Let the POSIX ACL entry decide a MAXIMUM_ALLOWED request that names
  a right which group ACEs do not grant (also found while rechecking).
  Reproduced: with a group ACE for FILE_READ_ATTRIBUTES only and a
  POSIX group entry r--, MAXIMUM_ALLOWED | FILE_READ_DATA reads
  without the series, was refused with an earlier version of this
  patch, and reads now. A request that names no right still gets only
  what the group ACE grants there.
- Do not add FILE_EXECUTE for GENERIC_EXECUTE when a deny ACE denies
  it. Reproduced: with a deny ACE for the guest's group's FILE_EXECUTE
  before Everyone read, the guest's MAXIMUM_ALLOWED | GENERIC_EXECUTE
  open got FILE_EXECUTE without the series and with v4, and is refused
  now.
- Let the POSIX ACL entry decide a MAXIMUM_ALLOWED request that is not
  strict when group ACEs only deny. v4 skipped it, and the MxAc query
  then failed the open. Reproduced with Sashiko's case: owner full
  access, a deny ACE for the guest's group's FILE_WRITE_DATA, and that
  group as the SD group, so the POSIX ACL has a group:65534:r-x entry.
  The guest's explicit read with an MxAc context opened without the
  series, was refused with v4, and opens now. My note in v3 that this
  fallback could not be reached over SMB was wrong: set_info_sec()
  stores the SD after the POSIX ACL.
- In the POSIX ACL fallback, grant a MAXIMUM_ALLOWED request that is
  not strict what the entry gives, without the rights group ACEs deny.
  It got no right there before, which v4 turned into a refused open and
  a zero MxAc result. Reproduced on the file above and on one where a
  <domain>-513 ACE makes the POSIX group entry: the guest's
  MAXIMUM_ALLOWED open got a handle with no rights without the series,
  was refused with v4, and reads now. The guest's MxAc on the first
  file is 0x001f01b9 now (the VFS's 0x001200a9 was reported without
  the series), and its MAXIMUM_ALLOWED handle is 0x001e00a9: the
  rights ksmbd maps a POSIX read entry to. On a file with
  the same DACL, an explicit WRITE_DAC | WRITE_OWNER open already works
  without the series. Setting a new DACL through either handle was
  refused to the guest, with and without the series.
- With an object deny ACE, do not let a later deny ACE deny what a
  skipped group grant allowed first. From reading only: ksmbd refuses
  object ACEs in a DACL set over SMB, so I could not store one.
- Correction to v4: I wrote FILE_GENERIC_EXECUTE for the
  GENERIC_EXECUTE bit (0x20000000) that ksmbd's FILE_GENERIC_EXECUTE_LE
  stands for. The v4 tests that I described with FILE_GENERIC_EXECUTE
  sent 0x001200a0, so they did not reach the FILE_EXECUTE synthesis,
  and my v4 reason for the group-grant case (the VFS refused read) is
  probably wrong too. Both syntheses are tested with GENERIC_EXECUTE
  now, see the rows below.

Changes in v4 (after Ian's and Sashiko's review of v3):
- Keep FILE_EXECUTE on a file the caller may read (Ian). v3 dropped it
  when the mode has no execute bit. Reproduced: a guest's
  MAXIMUM_ALLOWED handle on a 0774 file with Everyone read and a group
  GENERIC_ALL ACE lacked FILE_EXECUTE with v3 and has it now. An
  explicit READ_DATA | EXECUTE open keeps it on all builds.
- Keep the explicitly requested rights instead of skipping the whole
  limit when the VFS refuses one of them. MAXIMUM_ALLOWED |
  FILE_GENERIC_EXECUTE on that file was refused with v3 (and without
  the series) and opens now.
- Report a zero MxAc result instead of the VFS rights. With a group
  deny-all ACE before Everyone read, the guest's MxAc was 0x00120089
  with v3 and is 0 now.
- Add FILE_EXECUTE for FILE_GENERIC_EXECUTE to group grants. From
  reading only: in the file I built for it the VFS refused the guest
  read, so the open was refused on other grounds.
- Leave group grants out of a non-strict MAXIMUM_ALLOWED request when
  the DACL has an object deny ACE. From reading only.
- Also treat FILE_DIRECTORY_FILE as a directory when limiting rights,
  as smb2_create_open_flags() does. From reading only.
- Drop grp_allowed, which equals grp_granted now.

Changes in v3 (after Sashiko's review of v2):
- Limit the rights in smb2_open() for directories too. With v2, a guest
  whose group ACE grants DELETE on a readable directory in a parent it
  cannot write was refused the open. Reproduced, and fixed.
- Refuse the open if no right is left. With v2, a guest whose only
  right was a group FILE_READ_DATA on a file it cannot read got a
  handle with no rights. Reproduced, and fixed.
- Limit FILE_EXECUTE as well, so a MAXIMUM_ALLOWED result keeps it only
  when the VFS allows it, as ksmbd_vfs_query_maximal_access() does.
- Drop "strict" from the POSIX ACL fallback guard. From reading only:
  over SMB the stored SD is dropped when the POSIX ACL or mode changes
  afterwards, so I could not reach this fallback with a group ACE.
- When no read or write right is left and the VFS refuses read, keep
  only FILE_READ_ATTRIBUTES and READ_CONTROL (and what was requested
  explicitly), so that SYNCHRONIZE or WRITE_DAC from a group ACE does
  not make the open check MAY_READ (Sashiko's third case). Reproduced
  with Everyone READ_CONTROL + group GENERIC_READ on a mode 770 file,
  and fixed. For a directory only read counts, since the open drops
  write access there; that part is from reading only, as ksmbd gave
  the group read access too in the directory I built.

Changes in v2:
- New patch. Namjae pointed out that with v1 a guest whose read access
  comes from a Unix group ACE is refused when the DACL also has an
  Authenticated Users ACE, and that the MxAc query fails the CREATE the
  same way.

v4: https://lore.kernel.org/all/20261211161535.1372-1-fleyah33x@gmail.com/
v3: https://lore.kernel.org/all/20261211120745.1171-1-fleyah33x@gmail.com/
v2: https://lore.kernel.org/all/20261211075125.151-1-fleyah33x@gmail.com/
v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/

The AI assistant was Claude (models claude-opus-5-5 and, for the MxAc
change in v5, claude-opus-5-6).

Based on ksmbd-for-next 14be9d75aaad. smbacl.c has not changed there
since 4f1fc2af62f5, and the smb2pdu.c changes in between are outside
smb2_open(). The tests below were run on 4f1fc2af62f5, and again with
the patched smbacl.c and smb2pdu.c of 14be9d75aaad inside that tree,
with the same results. I did not build the rest of 14be9d75aaad.

Tested with fs/smb from ksmbd-for-next 4f1fc2af62f5 on mainline
07aa4b02beee, with KASAN in QEMU, ksmbd-tools, a guest mapped to
nobody:nogroup, a group ACE for S-1-22-2-65534, and /share 0755 owned
by another user. Guest opens, MAXIMUM_ALLOWED unless noted, without ->
with this series:
  group read + Authenticated Users read:         read   -> read
  same file, explicit read + MxAc context:      opens  -> opens
  only a group FILE_ALL ACE, mode 774:           denied -> read
  deny group FILE_READ_DATA, then Everyone read: read   -> opens, READ
                                                           refused
  group FILE_READ_DATA only, mode 770:           denied -> denied
  Everyone FILE_EXECUTE only, mode 771:          denied -> denied
  Everyone READ_CONTROL + group read, mode 770:  opens  -> opens
  directory, Everyone read + group FILE_ALL:     opens  -> opens
  Everyone read + group FILE_ALL, mode 774:      read, no FILE_EXECUTE
                                                 -> read, FILE_EXECUTE
  same, MAXIMUM_ALLOWED | 0x001200a0:           denied -> read
  group deny all, then Everyone read,
  explicit FILE_READ_ATTRIBUTES + MxAc:          MxAc 0x00120089 -> 0
  deny group FILE_EXECUTE, then Everyone read,
  MAXIMUM_ALLOWED | GENERIC_EXECUTE:             read, FILE_EXECUTE
                                                 -> denied
  only a group read ACE, SD group = owner's:     denied -> opens, READ
                                                 refused
  only a group read ACE, SD group = guest's,
  MAXIMUM_ALLOWED | GENERIC_EXECUTE:             denied -> read,
                                                 FILE_EXECUTE
  Authenticated Users read, parent directory
  Everyone read, explicit
  FILE_READ_ATTRIBUTES + MxAc:                   MxAc 0x00120089
                                                 -> 0x00000080
  only the owner's ACE, same parent and request: denied
                                                 -> MxAc 0x00000080
  owner full, deny group FILE_WRITE_DATA, SD
  group = guest's group (POSIX group entry r-x),
  explicit read + MxAc:                          read   -> read
  same file, MAXIMUM_ALLOWED:                    opens, no rights
                                                 -> read
  group FILE_READ_ATTRIBUTES, <domain>-513 read,
  SD group = guest's group,
  MAXIMUM_ALLOWED | FILE_READ_DATA:              read   -> read
  <domain>-513 read, SD group = guest's group:   opens, no rights
                                                 -> read
With v1 alone the first two are refused. With v2 the directory is
refused and the group FILE_READ_DATA file opens with no rights. With v4
the two rows that deny group FILE_WRITE_DATA and the <domain>-513-only
row are refused, and the row that denies FILE_EXECUTE reads with
FILE_EXECUTE. No KASAN reports.
The ksmbd KUnit tests (ksmbd-smbacl, ksmbd_secdesc) pass on UML with
the series on 4f1fc2af62f5.
Not run: smbtorture, anonymous sessions.

 fs/smb/server/smb2pdu.c | 58 ++++++++++++++++++++++++++++++-
 fs/smb/server/smbacl.c  | 76 +++++++++++++++++++++++++++--------------
 2 files changed, 108 insertions(+), 26 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955..5868acc 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4715,6 +4715,7 @@ int smb2_open(struct ksmbd_work *work)
 	int rc = 0;
 	int contxt_cnt = 0, query_disk_id = 0;
 	bool maximal_access_ctxt = false, posix_ctxt = false;
+	bool maximal_set = false;
 	bool aapl_ctxt = false;
 	bool durable_rsp = true;
 	__u64 aapl_req_bitmap = 0, aapl_client_caps = 0;
@@ -5043,6 +5044,7 @@ int smb2_open(struct ksmbd_work *work)
 resolve_path:
 	file_present = false;
 	maximal_access = 0;
+	maximal_set = false;
 	rc = ksmbd_vfs_kern_path(work, name, LOOKUP_NO_SYMLINKS,
 				 &path, 1);
 	/* The share root must never be removed. */
@@ -5261,12 +5263,64 @@ resolve_path:
 		if (rc)
 			goto err_out;
 
+		/*
+		 * The DACL can give MAXIMUM_ALLOWED read, write, execute or
+		 * DELETE rights that the VFS does not, for example through a
+		 * group ACE. Drop those that were not requested explicitly, so
+		 * that the inode_permission() checks below do not fail the open
+		 * on them. Refuse the open if the result has no right.
+		 */
+		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
+		    !(daccess & FILE_MAXIMAL_ACCESS_LE)) {
+			__le32 checked = FILE_READ_DESIRED_ACCESS_LE |
+					 FILE_WRITE_DESIRE_ACCESS_LE |
+					 FILE_EXECUTE_LE | FILE_DELETE_LE;
+			__le32 asked, data, vfs_access;
+			bool dir = S_ISDIR(d_inode(path.dentry)->i_mode) ||
+				   req->CreateOptions & FILE_DIRECTORY_FILE_LE;
+
+			asked = smb_map_generic_desired_access(req->DesiredAccess);
+			ksmbd_vfs_query_maximal_access(idmap, path.dentry,
+						       &vfs_access);
+			/* Reading a file needs FILE_READ_DATA or FILE_EXECUTE */
+			if (!dir && vfs_access & FILE_READ_DATA_LE)
+				vfs_access |= FILE_EXECUTE_LE;
+			daccess &= vfs_access | ~checked | asked;
+			/*
+			 * With neither a read right nor, on a file, a write
+			 * right, any right besides FILE_READ_ATTRIBUTES and
+			 * READ_CONTROL makes the open check MAY_READ. If the
+			 * VFS refuses it, keep only those two and the rights
+			 * requested explicitly.
+			 */
+			data = FILE_READ_DESIRED_ACCESS_LE;
+			if (!dir)
+				data |= FILE_WRITE_DESIRE_ACCESS_LE;
+			if (!(daccess & data) &&
+			    !(vfs_access & FILE_READ_DATA_LE))
+				daccess &= FILE_READ_ATTRIBUTES_LE |
+					   FILE_READ_CONTROL_LE | asked;
+			if (!daccess) {
+				rc = -EACCES;
+				goto err_out;
+			}
+		}
+
 		if (maximal_access_ctxt) {
 			maximal_access = FILE_MAXIMAL_ACCESS_LE;
 			rc = smb_check_perm_dacl(conn, &path, &maximal_access,
 						 0, sess->user->uid,
 						 ksmbd_user_authenticated(sess->user),
 						 false);
+			if (rc == -EACCES) {
+				/*
+				 * The parent may have granted this open's
+				 * rights, which the query does not count.
+				 * Report them, do not fail the open.
+				 */
+				maximal_access = daccess;
+				rc = 0;
+			}
 			if (rc)
 				goto err_out;
 
@@ -5280,6 +5334,8 @@ resolve_path:
 			if (maximal_access == FILE_MAXIMAL_ACCESS_LE)
 				ksmbd_vfs_query_maximal_access(idmap, path.dentry,
 							       &maximal_access);
+			/* A DACL can deny every right */
+			maximal_set = true;
 		}
 	}
 
@@ -5900,7 +5956,7 @@ resolve_path:
 	if (maximal_access_ctxt) {
 		struct create_context *mxac_ccontext;
 
-		if (maximal_access == 0)
+		if (!maximal_set && maximal_access == 0)
 			ksmbd_vfs_query_maximal_access(idmap,
 						       path.dentry,
 						       &maximal_access);
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c..32f74be 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1122,18 +1122,18 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	const struct ksmbd_ace *ace;
 	int i, found = 0;
 	unsigned int access_bits = 0, denied = 0, grp_granted = 0;
-	unsigned int grp_allowed = 0, grp_denied = 0, bits;
+	unsigned int grp_denied = 0, skipped = 0, bits;
 	const struct ksmbd_ace *others_ace = NULL;
 	bool or_ace = false, obj_deny = false, au_ace = false, member, counted;
-	bool grp_ace = false;
+	bool grp_ace = false, skip;
 	struct posix_acl_entry *pa_entry;
 	unsigned int sid_type = SIDOWNER;
 	bool is_owner, owner_rights = false;
 	bool maximal = *pdaccess & FILE_MAXIMAL_ACCESS_LE;
 	/*
 	 * MAXIMUM_ALLOWED requests that are not strict match every session
-	 * against Authenticated Users and do not count ACEs for the
-	 * caller's groups. Strict ones match SIDs as explicit requests do.
+	 * against Authenticated Users. Strict ones match SIDs as explicit
+	 * requests do.
 	 */
 	bool open_max = maximal && !strict;
 	bool authusers = authenticated || open_max;
@@ -1185,8 +1185,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 
 	/*
 	 * Evaluate the DACL in order (MS-DTYP 2.5.3.2). access_bits collects
-	 * the result for the ACEs that apply to the caller, without its groups
-	 * for a MAXIMUM_ALLOWED request that is not strict. grp_granted
+	 * the result for the ACEs that apply to the caller. grp_granted
 	 * collects what ACEs for the caller's groups, or OWNER RIGHTS for the
 	 * owner, grant. It is used when the SID lookup and POSIX ACL fallback
 	 * below do not decide.
@@ -1197,6 +1196,10 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		     ace->type == ACCESS_DENIED_CALLBACK_OBJECT_ACE_TYPE) &&
 		    !(ace->flags & INHERIT_ONLY_ACE))
 			obj_deny = true;
+	}
+
+	for (i = 0; i < sd->num_aces; i++) {
+		ace = &sd->aces[i];
 		/* An object ACE or a SID with no sub-authority matches no one */
 		if (ace->obj_len || !ace->sid->num_subauth)
 			continue;
@@ -1229,26 +1232,29 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 			continue;
 
 		bits = ace->mask;
+		/*
+		 * An object deny ACE, which ksmbd does not parse, could deny
+		 * what a group grants, so MAXIMUM_ALLOWED requests that are not
+		 * strict do not count group grants then. A later deny ACE still
+		 * does not deny what such a grant allowed first.
+		 */
+		skip = open_max && member && obj_deny;
 		switch (ace->type) {
 		case ACCESS_ALLOWED_ACE_TYPE:
 			grp_ace |= counted;
-			if (counted)
-				grp_allowed |= bits;
-			/* An open's MAXIMUM_ALLOWED takes no group grants */
-			if (open_max && member)
-				break;
 			if (counted)
 				grp_granted |= bits;
-			access_bits |= bits;
+			if (skip)
+				skipped |= bits;
+			else
+				access_bits |= bits;
 			break;
 		case ACCESS_DENIED_ACE_TYPE:
 		case ACCESS_DENIED_CALLBACK_ACE_TYPE:
 			grp_ace |= counted;
 			if (counted)
-				grp_denied |= ~grp_allowed & bits;
-			/* nor group denials */
-			if (!(open_max && member))
-				denied |= ~access_bits & bits;
+				grp_denied |= ~grp_granted & bits;
+			denied |= ~(access_bits | skipped) & bits;
 			break;
 		}
 	}
@@ -1264,9 +1270,14 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		if (!open_max && obj_deny)
 			access_bits = 0;
 		if ((raw_daccess & FILE_GENERIC_EXECUTE_LE) &&
-		    S_ISREG(d_inode(path->dentry)->i_mode) &&
-		    (access_bits & GENERIC_READ_FLAGS) == GENERIC_READ_FLAGS)
-			access_bits |= FILE_EXECUTE;
+		    S_ISREG(d_inode(path->dentry)->i_mode)) {
+			if ((access_bits & GENERIC_READ_FLAGS) ==
+			    GENERIC_READ_FLAGS && !(denied & FILE_EXECUTE))
+				access_bits |= FILE_EXECUTE;
+			if ((grp_granted & GENERIC_READ_FLAGS) ==
+			    GENERIC_READ_FLAGS && !(grp_denied & FILE_EXECUTE))
+				grp_granted |= FILE_EXECUTE;
+		}
 		granted = requested | access_bits;
 	} else if (!obj_deny) {
 		/* An explicit request takes the ordered result */
@@ -1303,13 +1314,17 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		posix_acls = get_inode_acl(d_inode(path->dentry), ACL_TYPE_ACCESS);
 		/*
 		 * An Authenticated Users ACE keeps the POSIX ACL from deciding,
-		 * also for sessions that it does not match. For a strict
+		 * also for sessions that it does not match. For a
 		 * MAXIMUM_ALLOWED request, ACEs for the caller's groups or
 		 * OWNER RIGHTS decide before the POSIX ACL, unless the DACL has
-		 * an object deny ACE, which ksmbd does not parse.
+		 * an object deny ACE, which ksmbd does not parse. If the request
+		 * is not strict, they decide only when they grant a right and
+		 * every right that the request names.
 		 */
 		if (!IS_ERR_OR_NULL(posix_acls) && !found && !others_ace &&
-		    !au_ace && !(strict && maximal && grp_ace && !obj_deny)) {
+		    !au_ace && !(maximal && grp_ace && !obj_deny &&
+				 (strict ||
+				  (grp_granted && !(requested & ~grp_granted))))) {
 			unsigned int id = -1;
 
 			pa_entry = posix_acls->a_entries;
@@ -1336,10 +1351,21 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 					 * or OWNER RIGHTS for the owner, apply
 					 * here. The POSIX ACL entry does not
 					 * grant an explicitly requested right
-					 * that they deny first in DACL order.
+					 * that they deny first in DACL order,
+					 * nor any such right for a
+					 * MAXIMUM_ALLOWED request that is not
+					 * strict, which is granted what is
+					 * left and what those ACEs grant.
 					 */
-					access_bits &= ~(grp_denied &
-							 requested);
+					if (open_max) {
+						access_bits &= ~grp_denied;
+						if (!obj_deny)
+							access_bits |= grp_granted;
+						granted |= access_bits;
+					} else {
+						access_bits &= ~(grp_denied &
+								 requested);
+					}
 					posix_acl_release(posix_acls);
 					goto check_access_bits;
 				}
