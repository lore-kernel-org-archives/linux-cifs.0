Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797945415;
	b=ZtiWrmZIiIgR/i3iXArYvYAT2y7cKsYh15Ukx7GdlNt4rSzBhCzmqa0EI5xDJ09b6kpu
	 tAu0HB5gnhFo9Z4g6s2lWK8xYEzkXOY9BdfsOzPPeXpemVX3ZtOijj5DIib8WKmQFgMwE
	 GHkPS5nyYX7CtqE0sILwUTtmC2tFcvld2vn/XlLCpb52LvkwMXwXoKE55l0h4JmWX25fW
	 RXd1VZQ61+yzAm479NVSISLmJruYoeiKXfc6Y4aEMy4L3N0rXcU6NLjkxhAqsEZZ9+0Jx
	 JC2WpZAOZXEcues6WVAa2KCX9iyU1xpcnvggHA53vHieUOehd88Mek0JyYCToBFvEDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797945415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lc4w5aY1luXorWd632ijeZ0fFaYaVK7SRHa5/8D8UwY=;
	b=LDMH+5i6IkIMaWjZEV5Q7MXmSq7zIkyrByblmoHYtxOlhC77ow82WROlw58zAJuUV6n+
	 WE9Xahu8uUpz72BxEDX+vDnkPfuoNZaXBVCm3ojEELodjy81sa+rpdfTnbd77u55j/rtS
	 A74CDBN6vBgi70OTZ0HVmK4xnFh6upHseeZ7+Iz/H5iqj3q94fmC0frUZrfc1MezM5ehU
	 0xOTvbZwqSPzQRFbTk77Qzjt/t9Cp/VGAmtATGwPlYiwspnzypEaPriTwyte6JL90sIfK
	 Utvy0FAiwb+E3q1pYaOONT+WLLvDD9uWfoLEJw+3V/4OKQTsF7hBd0UapG/MVb4r7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="PdD/e06f";
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0BBC606A334
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 13:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0BBC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PdD/e06f
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bdc862b885so8400825e9.2
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 05:16:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797945413; x=1798550213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lc4w5aY1luXorWd632ijeZ0fFaYaVK7SRHa5/8D8UwY=;
        b=PdD/e06fxrIpnBKGX+4dpWw2Fn5i/LLidWFQgnosI4rxf+DcX4sx/9TrYMblgsO/J7
         6JORToCV19oBBLQ32KYhQwAbGIZpeu12C0fWz7ZzMeVeTFPotfPrKcfnFXKZUCcTXTF8
         j23Im8FkdWwxm5Xlxh0g7fmIcqARLoSkl9Ib9JkDVwZPqZh7CWjFhGiXJ/GS/StZxB2p
         L8k4wmcoXPKbhdM+9gOQyV+7WyXkLnSt7qeHc9QI+J+q+f7PugGZpIueXldjLbsHUUbl
         uHRgenrrS0bnLHDzeoDVPdtKFqk/f85Yvp815Nol0tXCOUkYXlSdc3QfE+ec+cTjGbGD
         pvBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797945413; x=1798550213;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lc4w5aY1luXorWd632ijeZ0fFaYaVK7SRHa5/8D8UwY=;
        b=kgXKAuv4gCiJh3lIaYPr5fapm9uCwSbWRJYCyE2r6aRofFgaiZmk61EskgtZC3opFR
         IfHXgsPSt+B2AgGg/aVZxF0nxcO9JvZdpSs8bwLTgOdfGz6u/baXAFjWw5u2DzkQU/AO
         Og7CL2e0V5tq3bcbCDJAxguwd6LXWEjKGh7Saf5+DRRS/di2DHVJqWuEvXHWR7ybIobG
         0unio6Z6If5IjbfUeM9Bys52acBWgBXYmYvQwPxAxQYChDIlftwLMkRxS6zJLxUBzlZw
         fIEyWSIU1fMDDzD2eAHKPqRtcbu63COsrsWUeyx5UvfsaLBd8+EGEPuyDDuKbfcd0wGp
         066Q==
X-Forwarded-Encrypted: i=1; AL+hErGh6blhttfd6HIl0n9dfUCi8SfHbCWTPM13TmcaK6JEp9gQDC+GDXASxI6r0iZ0qpXjJWdlTjXebZFQ@vger.kernel.org
X-Gm-Message-State: AB4q+uGaqfXQlgDy0GNoGzGPJ+n78o+IDj5DQ21TgEiHGG6Gm2bztwtx
	xnxvyQvBILnZR0yyti6s+5f6bb2XXCztnRoKXT295WEP/89QipMohnr3
X-Gm-Gg: AZFdTZf0rvQt/zENdovnKCNOUomsLZvSWQV5F4W6O6XtGr65mQdIl2D6cK8pHFVVTMn
	9Z7lABWxvxbiTKfKe0vbltOAmcC6hsOvjK72+9DsEfwmgdfxqUua1s3c8vZxir424JQP+WYfkVZ
	Z5i0t1MiD8Kf/jVo9kPtjBaH4Gvfq+b5NlRleEV1EJ+oGd8t/h7EQOr1/d5BLcGLTf5uS1UHb0D
	UIt4z/GLDsDnxIBAdgN5LAYOJ27yqKrR2Bd/4c9zP5/Yd60Dksc6uedP2dJpgllVP1jTU6zv8aK
	c6FxxkgZQl8JJwhj5afEaa60NJZBMoUFUS0ngVuOwvaS7URtpgHlaBKGRFp0tqZNsrHxe/BM5t+
	7ywD0dkS9/lss4HpTh1T2wFjszXmhU6XDIc49HeKODVN+Wq+bzl/SsWRD9amUnbQnG+P+opwkWF
	aku29a5Lp28oQhD1JmWHuTJxXau4wynVH08rLPXicsxcSIROEPzd6KV5cZzaFhfmB4FsVxoncpT
	ClZ/FKS9ZR+vUklURozbFFDJoAC6kfnne78/2L6XY7kPIBB7TFpWEqgU/t5JtqrssBmIOHehAB2
	BMiwFpF7lll+oZ6Zpq3JXj4PdLvfFC7GK5jAyaqq8qoGaVJk2QcgyIOvkkrsKM32fYTrYcVePQ=
	=
X-Received: by 2002:a05:600c:c83:b0:4bd:b4af:d1ff with SMTP id 5b1f17b1804b1-4bdcf80d0d7mr38452525e9.0.1797945412553;
        Tue, 22 Dec 2026 05:16:52 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm300510705e9.0.2026.12.22.05.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:16:52 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v7 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
Date: Tue, 22 Dec 2026 16:16:44 +0300
Message-ID: <20261222131647.1441-1-fleyah33x@gmail.com>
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
of a MAXIMUM_ALLOWED result that the VFS refuses and that the request
does not name, so that they do not fail the open. An overwrite counts as
naming FILE_WRITE_DATA, since it writes: without the write right the
open would pass the VFS check with MAY_READ, break the other clients'
oplocks and only then fail to truncate, or open an existing named stream
that the caller may not write. Ask the VFS once for all that the open
needs, right by right only if it refuses that, and do not repeat the
check later in smb2_open(). On a file, FILE_EXECUTE goes with read
access, as ksmbd reads with either right and the open does not check
MAY_EXEC. When neither a read right nor, on a file, a write right is
left and the VFS refuses read, keep only FILE_READ_ATTRIBUTES and
READ_CONTROL besides what was requested explicitly. Refuse the open if
the result has no right.

This applies to the whole result, not only to rights from group ACEs:
where the DACL grants more than the VFS allows, a MAXIMUM_ALLOWED open
that was refused may now succeed with the read, write, execute and
DELETE rights that both allow. Other rights, such as WRITE_DAC, come
from the DACL as before. A deny ACE for the owner's group now also
limits the owner's MAXIMUM_ALLOWED result, as deny ACEs for Everyone or
for the owner already do. No deny ACE takes READ_CONTROL and WRITE_DAC
from it any more, unless the DACL has an OWNER RIGHTS ACE: the owner has
both implicitly (MS-DTYP 2.5.3.2) and already gets them when it asks for
them. Otherwise a deny ACE for the owner's group would now refuse the
owner's MAXIMUM_ALLOWED open.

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
is granted the rights ksmbd maps the entry to, what group ACEs grant
unless the DACL has an object deny ACE, and the owner's implied rights.
An explicit request is checked against the same mapped rights there. For
a read entry these include WRITE_DAC and WRITE_OWNER
(SET_FILE_READ_RIGHTS). Before, such a MAXIMUM_ALLOWED request got no
right from the entry: smb2_open() would now refuse the open and report a
zero MxAc result.

With an object deny ACE, which ksmbd does not parse, leave group grants
out of a MAXIMUM_ALLOWED request that is not strict, as before. Group
deny ACEs are counted, and a deny ACE that follows such a grant still
denies.

Do not take the MAXIMUM_ALLOWED bit (0x02000000) from an ACE's mask as a
right. In the result it told smb2_open() that the object has no DACL, so
that the open got what the VFS allows, whatever the DACL denies. This
already happens with an ACE for Everyone, and counting group ACEs would
extend it to them.

Found, and the fix written, with an AI coding assistant (Claude); I
reviewed and tested it.

Fixes: 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER RIGHTS ACEs allow")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v7 (after Sashiko's review of v6):
- Refuse an overwrite with MAXIMUM_ALLOWED before it breaks oplocks when
  the DACL gives write and the VFS does not. Reproduced with a group
  FILE_ALL ACE on a mode 0774 file: another client's level II oplock was
  broken and the open then refused with v6, and FILE_OVERWRITE of an
  existing named stream of that file opened. Both are refused at once
  now, as without the series. When the DACL does not give write either,
  the oplock is still broken before the refusal; "ksmbd: check the DACL
  for the access an overwrite needs" (v2, sent separately) covers that,
  tested with both applied.
- Keep the owner's READ_CONTROL and WRITE_DAC whatever a deny ACE says,
  unless OWNER RIGHTS applies. Reproduced with a deny ACE for the owner's
  group, then Everyone read: the owner's MAXIMUM_ALLOWED open worked
  without the series, was refused with v6, and gets these two rights now.
  Sashiko suggested to deny them in the other path too; I did the
  opposite, because an explicit request for them is granted there.
- Move the VFS checks to smb2_limit_max_access() and do them once.
  inode_permission() calls in smb2_open() for one MAXIMUM_ALLOWED open,
  without the series, with v6 and now: 2, 6, 2 for a file with Everyone
  full access; 1, 5, 1 with Everyone read; 0 (refused by the DACL
  check), 6, 4 where a group ACE gives more than the VFS allows. I also
  compared the function with the v6 logic in user space for all
  combinations of eight rights, requested or not, and two POSIX ACL
  entries: same result and rights. On a directory where the VFS refuses
  write and execute it can make one call more than v6.

Changes in v6 (after Sashiko's review of v5):
- Drop the MAXIMUM_ALLOWED bit from ACE masks. Reproduced: with a deny
  ACE for Authenticated Users' FILE_READ_DATA, then an ACE for the
  caller's group with 0x02000080, then Everyone read, a MAXIMUM_ALLOWED
  open could not read without the series, read with v5, and cannot now.
  With the bit in the Everyone ACE instead, it reads without the series
  too, and cannot now.
- Compute the granted rights anew when the POSIX ACL entry decides.
  Reproduced: with <domain>-513 read and a group ACE for 0x01000000
  (ACCESS_SYSTEM_SECURITY), MAXIMUM_ALLOWED | FILE_READ_DATA reads
  without the series, was refused with v5, and reads now. The owner
  keeps its implied rights there.
- With an object deny ACE, let a later deny ACE deny what a skipped
  group grant allowed first, as without the series. v5 changed that. From
  reading only, see v5 below.
- Do not query the VFS when the result has only FILE_READ_ATTRIBUTES or
  READ_CONTROL. For other results the inode_permission() checks later in
  smb2_open() stay, because they also cover the rights that the request
  names.
- Stop looking for an object deny ACE at the first one. The scan still
  runs for every request, since obj_deny is used for all of them after
  the loop.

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

v6: https://lore.kernel.org/all/20261222120441.229-1-fleyah33x@gmail.com/
v5: https://lore.kernel.org/all/20261222111538.730-1-fleyah33x@gmail.com/
v4: https://lore.kernel.org/all/20261211161535.1372-1-fleyah33x@gmail.com/
v3: https://lore.kernel.org/all/20261211120745.1171-1-fleyah33x@gmail.com/
v2: https://lore.kernel.org/all/20261211075125.151-1-fleyah33x@gmail.com/
v1: https://lore.kernel.org/all/20261210184233.287-1-fleyah33x@gmail.com/

The AI assistant was Claude (models claude-opus-5-5 and, for the MxAc
change in v5 and since v6, claude-opus-5-6).

Based on ksmbd-for-next 14be9d75aaad. smbacl.c has not changed there
since 4f1fc2af62f5, and the smb2pdu.c changes in between are outside
smb2_open(). The tests below were run with the patched smbacl.c and
smb2pdu.c of 14be9d75aaad inside 4f1fc2af62f5. I did not build the rest
of 14be9d75aaad.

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
Another authenticated user, group ACE for that user's Unix group:
  deny Authenticated Users FILE_READ_DATA, group
  0x02000080, then Everyone read:                READ refused
                                                 -> READ refused
  deny Authenticated Users FILE_READ_DATA, then
  Everyone read | 0x02000000:                    read   -> READ refused
  <domain>-513 read, group 0x01000000, SD group =
  the user's, MAXIMUM_ALLOWED | FILE_READ_DATA:  read   -> read
With v5 the first of these three reads and the last is refused.
With v1 alone the first two are refused. With v2 the directory is
refused and the group FILE_READ_DATA file opens with no rights. With v4
the two rows that deny group FILE_WRITE_DATA and the <domain>-513-only
row are refused, and the row that denies FILE_EXECUTE reads with
FILE_EXECUTE. No KASAN reports.
The ksmbd KUnit tests (ksmbd-smbacl, ksmbd_secdesc) pass on UML with
the series on 4f1fc2af62f5.
Not run: smbtorture, anonymous sessions.

 fs/smb/server/smb2pdu.c | 134 +++++++++++++++++++++++++++++++++++++++-
 fs/smb/server/smbacl.c  |  88 ++++++++++++++++++--------
 2 files changed, 194 insertions(+), 28 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955..1803d32 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3466,6 +3466,108 @@ static int smb2_create_open_flags(bool file_present, __le32 access,
 	return oflags;
 }
 
+/*
+ * A DACL can give a MAXIMUM_ALLOWED request read, write, execute or DELETE
+ * rights that the VFS does not, for example through a group ACE. Drop those
+ * from @daccess, except the ones in @asked, so that they do not fail the open.
+ * FILE_READ_ATTRIBUTES and READ_CONTROL are not checked against the VFS.
+ *
+ * Return:	0 if the VFS allows what is left, so that smb2_open() need not
+ *		check it again, otherwise error
+ */
+static int smb2_limit_max_access(const struct mnt_idmap *idmap,
+				 struct dentry *dentry, __le32 asked,
+				 __le32 coptions, __le32 *daccess)
+{
+	struct inode *inode = d_inode(dentry);
+	bool dir = S_ISDIR(inode->i_mode) || coptions & FILE_DIRECTORY_FILE_LE;
+	__le32 basic = FILE_READ_ATTRIBUTES_LE | FILE_READ_CONTROL_LE;
+	__le32 read = FILE_READ_DESIRED_ACCESS_LE;
+	__le32 data = FILE_READ_DESIRED_ACCESS_LE;
+	__le32 access = *daccess, extra;
+	int may, want, ok = 0, rc;
+
+	if (!dir) {
+		/* Reading a file needs FILE_READ_DATA or FILE_EXECUTE */
+		read |= FILE_EXECUTE_LE;
+		data |= FILE_WRITE_DESIRE_ACCESS_LE;
+	}
+
+	if (access & FILE_DELETE_LE) {
+		struct dentry *parent = dget_parent(dentry);
+
+		rc = d_inode(parent) ?
+			inode_permission(idmap, d_inode(parent),
+					 MAY_EXEC | MAY_WRITE) : -ENOENT;
+		dput(parent);
+		if (rc && asked & FILE_DELETE_LE)
+			return rc;
+		if (rc)
+			access &= ~FILE_DELETE_LE;
+	}
+
+	if (!(access & ~basic))
+		goto out;
+
+	/* One check is enough if the VFS allows everything */
+	extra = access & ~asked;
+	smb2_create_open_flags(true, access, FILE_OPEN_LE, &want, coptions,
+			       inode->i_mode);
+	if (extra & FILE_WRITE_DESIRE_ACCESS_LE)
+		want |= MAY_WRITE;
+	if (extra & read)
+		want |= MAY_READ;
+	if (dir && extra & FILE_EXECUTE_LE)
+		want |= MAY_EXEC;
+	if (!is_power_of_2(want & ~MAY_OPEN) &&
+	    !inode_permission(idmap, inode, want))
+		goto out;
+
+	if (extra & FILE_WRITE_DESIRE_ACCESS_LE) {
+		if (inode_permission(idmap, inode, MAY_OPEN | MAY_WRITE))
+			access &= ~FILE_WRITE_DESIRE_ACCESS_LE | asked;
+		else
+			ok |= MAY_WRITE;
+	}
+	if (dir && extra & FILE_EXECUTE_LE &&
+	    inode_permission(idmap, inode, MAY_OPEN | MAY_EXEC))
+		access &= ~FILE_EXECUTE_LE;
+	/*
+	 * With neither a read right nor, on a file, a write right, any right
+	 * besides FILE_READ_ATTRIBUTES and READ_CONTROL makes the open check
+	 * MAY_READ. If the VFS refuses it, keep only those two and the rights
+	 * requested explicitly.
+	 */
+	if (extra & read || !(access & data)) {
+		if (inode_permission(idmap, inode, MAY_OPEN | MAY_READ)) {
+			access &= ~read | asked;
+			if (!(access & data))
+				access &= basic | asked;
+		} else {
+			ok |= MAY_READ;
+		}
+	}
+
+	if (access & ~basic) {
+		smb2_create_open_flags(true, access, FILE_OPEN_LE, &may,
+				       coptions, inode->i_mode);
+		/*
+		 * Two POSIX ACL entries can allow read and write separately
+		 * but not together.
+		 */
+		if (!is_power_of_2(may & ~MAY_OPEN) || !(may & ok)) {
+			rc = inode_permission(idmap, inode, may);
+			if (rc)
+				return rc;
+		}
+	}
+out:
+	if (!access)
+		return -EACCES;
+	*daccess = access;
+	return 0;
+}
+
 /**
  * smb2_tree_disconnect() - handler for smb tree connect request
  * @work:	smb work containing request buffer
@@ -4715,6 +4817,7 @@ int smb2_open(struct ksmbd_work *work)
 	int rc = 0;
 	int contxt_cnt = 0, query_disk_id = 0;
 	bool maximal_access_ctxt = false, posix_ctxt = false;
+	bool maximal_set = false;
 	bool aapl_ctxt = false;
 	bool durable_rsp = true;
 	__u64 aapl_req_bitmap = 0, aapl_client_caps = 0;
@@ -5043,6 +5146,7 @@ int smb2_open(struct ksmbd_work *work)
 resolve_path:
 	file_present = false;
 	maximal_access = 0;
+	maximal_set = false;
 	rc = ksmbd_vfs_kern_path(work, name, LOOKUP_NO_SYMLINKS,
 				 &path, 1);
 	/* The share root must never be removed. */
@@ -5261,12 +5365,38 @@ resolve_path:
 		if (rc)
 			goto err_out;
 
+		/* Limit the result to what the VFS allows or was requested */
+		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
+		    !(daccess & FILE_MAXIMAL_ACCESS_LE)) {
+			__le32 asked;
+
+			asked = smb_map_generic_desired_access(req->DesiredAccess);
+			/* An overwrite writes, so the VFS must allow that */
+			if (overwrite)
+				asked |= FILE_WRITE_DATA_LE;
+			rc = smb2_limit_max_access(idmap, path.dentry, asked,
+						   req->CreateOptions,
+						   &daccess);
+			if (rc)
+				goto err_out;
+			already_permitted = true;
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
 
@@ -5280,6 +5410,8 @@ resolve_path:
 			if (maximal_access == FILE_MAXIMAL_ACCESS_LE)
 				ksmbd_vfs_query_maximal_access(idmap, path.dentry,
 							       &maximal_access);
+			/* A DACL can deny every right */
+			maximal_set = true;
 		}
 	}
 
@@ -5900,7 +6032,7 @@ resolve_path:
 	if (maximal_access_ctxt) {
 		struct create_context *mxac_ccontext;
 
-		if (maximal_access == 0)
+		if (!maximal_set && maximal_access == 0)
 			ksmbd_vfs_query_maximal_access(idmap,
 						       path.dentry,
 						       &maximal_access);
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c..2746cf0 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1122,7 +1122,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	const struct ksmbd_ace *ace;
 	int i, found = 0;
 	unsigned int access_bits = 0, denied = 0, grp_granted = 0;
-	unsigned int grp_allowed = 0, grp_denied = 0, bits;
+	unsigned int grp_denied = 0, implied = 0, bits;
 	const struct ksmbd_ace *others_ace = NULL;
 	bool or_ace = false, obj_deny = false, au_ace = false, member, counted;
 	bool grp_ace = false;
@@ -1132,8 +1132,8 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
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
@@ -1195,8 +1194,14 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		ace = &sd->aces[i];
 		if ((ace->type == ACCESS_DENIED_OBJECT_ACE_TYPE ||
 		     ace->type == ACCESS_DENIED_CALLBACK_OBJECT_ACE_TYPE) &&
-		    !(ace->flags & INHERIT_ONLY_ACE))
+		    !(ace->flags & INHERIT_ONLY_ACE)) {
 			obj_deny = true;
+			break;
+		}
+	}
+
+	for (i = 0; i < sd->num_aces; i++) {
+		ace = &sd->aces[i];
 		/* An object ACE or a SID with no sub-authority matches no one */
 		if (ace->obj_len || !ace->sid->num_subauth)
 			continue;
@@ -1228,27 +1233,30 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 		    !smb_sid_is_owner_rights(ace->sid))
 			continue;
 
-		bits = ace->mask;
+		/*
+		 * MAXIMUM_ALLOWED is not a right. Left in *pdaccess, it tells
+		 * the caller that the object has no DACL.
+		 */
+		bits = ace->mask & ~MAXIMUM_ALLOWED;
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
+			/*
+			 * An object deny ACE, which ksmbd does not parse, could
+			 * deny what a group grants, so MAXIMUM_ALLOWED requests
+			 * that are not strict do not count group grants then.
+			 */
+			if (!(open_max && member && obj_deny))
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
+			denied |= ~access_bits & bits;
 			break;
 		}
 	}
@@ -1257,16 +1265,23 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 	grp_granted &= GENERIC_ALL_FLAGS & ~grp_denied;
 	if (maximal) {
 		if (is_owner && !owner_rights)
-			access_bits |= READ_CONTROL | WRITE_DAC |
-				FILE_READ_ATTRIBUTES | DELETE;
+			/* A deny ACE does not take these two from the owner */
+			implied = READ_CONTROL | WRITE_DAC |
+				  ((FILE_READ_ATTRIBUTES | DELETE) & ~denied);
 		access_bits &= ~denied;
+		access_bits |= implied;
 		/* An object deny ACE could deny the parent's rights */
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
@@ -1303,13 +1318,17 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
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
@@ -1337,9 +1356,24 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 					 * here. The POSIX ACL entry does not
 					 * grant an explicitly requested right
 					 * that they deny first in DACL order.
+					 * For a MAXIMUM_ALLOWED request that is
+					 * not strict, it grants no right that
+					 * they deny. Such a request also gets
+					 * the owner's implied rights and,
+					 * without an object deny ACE, what
+					 * those ACEs grant.
 					 */
-					access_bits &= ~(grp_denied &
-							 requested);
+					if (open_max) {
+						access_bits &= ~(denied |
+								 grp_denied);
+						if (!obj_deny)
+							access_bits |= grp_granted;
+						access_bits |= implied;
+						granted = requested | access_bits;
+					} else {
+						access_bits &= ~(grp_denied &
+								 requested);
+					}
 					posix_acl_release(posix_acls);
 					goto check_access_bits;
 				}
