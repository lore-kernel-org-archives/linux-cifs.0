Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798038272;
	b=CUHPQsyIudHGn3VzfQZiDjXEm20TfrA+aPykieYzZFH+2lOXTFrXYJFuhZzneC5IVMpm
	 cRowzd4rJJ56aeWnE9sM/SFDsCkrUt4k8qXlKvMjpdRy4VEza1SG5vB04254UPt5AzM/z
	 II2MJUcYWhcCQDuzzEq1ELUChbifq4xPvB74VvcUEM58vZteuRY9TW7A7KEemtjZpdhT4
	 Ol5eRMN0XVs4c/w2t/CbuvMWUbiSw1kCG2EGRWWt5aHrUH14xf2p60oM3/80gR31+xofn
	 st7MddkC3YkDkDr+ZFCXAszBrQu0WmqUghJsAhNSklxjy46DOW+dP6muEHCpORn1XeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798038272;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0JE7f4tKSk5dxUMsyaRp+WFI2tfYWEV4NyDAfVdup/U=;
	b=Gn9CpTOhpMQwu3pa9XxyNzE7XMzYKLOgxpxYBwX37dO1yJqY8iv15J0/fmCCCXIy1rFs
	 +iKfkVSZzllQLi4/KGefooCY45fNtVtyHxbrVMvK8B1JJx6eBP4ewNdBDykV2yzamL4Xm
	 xQ9TKUnZ+teJxAmLTutMXZ2fLdtOLdGy2JzVr9Gx4ejxY95bRGxm6o5pbR1C6hjkvkLLM
	 aSY2Lno2y7SBeY+ZMsagMu+7b1PTkri8E8GJKW021m0KSigWCOr97UV7ocISO8anFEQFV
	 7jrmI89jSo5Teg2RAnJawDNt7ht5E+WtK4MFa9PhQXad71JsVGO3tZIv7sN/qBG9PFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9YwPX5R;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D23B606A33C
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 15:04:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D23B606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F9YwPX5R
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ec860521d9so1588404f8f.3
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 07:04:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798038269; x=1798643069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0JE7f4tKSk5dxUMsyaRp+WFI2tfYWEV4NyDAfVdup/U=;
        b=F9YwPX5RQGuEU9GhwOdtiCXCElLx62x8vBDG/S8npczhRubGXtvIsdexfmHdzPUxXH
         tmDYnsnatD2L5jH0PlTgsNd3i2j9SW6aXh1NllMfO2ZCKWK5nm9hVyMk2ukje0JAamOO
         B7qlUF1tntUV3PjWykWcynWmgcMGJjU6SxEksFxLvALuHgklGYZsxjC4P0Y++E5S+FQh
         Hei3mRmnPPFINm5cwReywylHRvDV1hZh7e/szfZsUczrFwfk9Rcz70NNBUMQ6X4b0vvz
         OsNMe4zQ36Nc9qUrOY0HK4fGE5xzDiCeLin7qc4qa22s+OF7Ifj4J7jnKFTeWDklpQSf
         EMkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798038269; x=1798643069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0JE7f4tKSk5dxUMsyaRp+WFI2tfYWEV4NyDAfVdup/U=;
        b=EfAsFNPhn7DJvPSRdgrWHtWsu0k+LjHWuho8xnN26JOUZ2EE70XjbNg/dCxyi4D5Dz
         Xmgc9k+A10PucEBLVFkkEoiTrAtzxzkYM6OsLb0KtmdvaxrjcT4fj0YFgUVEIiczhIve
         fD9SLRanOmKDWU03hyinO9V2kpBZED/RAgZ9BcQ25ixstdDE6ym1gzT92UAw9P5aTPVr
         U52v8Em8ohahu1AKWQIQpWEvWny5U1SMZBfuM9+DFjCCCce4L40g/6DK3PkhurMB+w+0
         Lztp0ObwuCLJRw8/7cSuqd30RxAtqsPs7aPtmCYZIJnAPVZtixWry4ZQSLNZN7L6z4NP
         msCg==
X-Forwarded-Encrypted: i=1; AL+hErGeLAqD8n0wsNVNT15cri0uXXz7dLNDggcLSFevSHMxHYOVORFEFQ+h/xPwvVILgD9q5LXI/DjrZOWD@vger.kernel.org
X-Gm-Message-State: AB4q+uH+v5BdmHlHX7cpWAP+ChO1YIKfn4+YRj6utl9Q2Sfez+ZnphKr
	MXvXS8vfVsyv8vEcwdaevJzUcU4MySiU8xYahKYIg5Je+lWvhMYcTIgqypPL+pJE
X-Gm-Gg: AZFdTZfQQMV/Wx0m1H5WKN2EBZMbOBsY//KyCYUy0ntrDI571wy3deGWzqoIqKKMh3w
	Hwkh7+otgnforssWoOfQ8Uetjao54AaqvQsoDz4D2GVl4yypHJbwPlI+VRxnZQmiW7gwpSNEgCK
	On6mW6VN5rVxfvoyLDkYcTwvybEcSnyZUAYKyDw2fmsAUNKWcqA5OLbe24Tn39znMas6dJLB8RH
	0+O/Q8d+MFzLwDbK21fKkl2Shp7JvRbE41FajHUIi7g0BddIqeyQe4vFQR5CwH9QwRpXTEfc4BN
	ftDjf1ZYvAi10aYdPWF+IWsYWt8f3/tO/SHrf+IigSLaBzcPhqP24uQMlACJH0Ou/73ChkNWssW
	5nAB/N2rnAwlGwIiE2Tv4ZM0qC5MYpF3VhuWIallHu/httR/0KqWJ7tOzS7ZPuQALa8t/bXpED2
	pSjLIbn8MaKxrD39GrNlVsHPjD/L8F7Tg+FL0LsxCpWbYM/ngUDfh1CCFoKjSrRetFWYe+HufbR
	zxPuktMs2Y5cAHnwwRepFv2N7/pCP436rPv49Gv7IFpkzh5kzDUgnEDSXXys03ckQmxfWnehsUQ
	A6T8Ux3rzifTESTwxg6c8IyxgqINEqvVZYeNMgriqmCZeKaEIIHP01VcWTv3jZwW+/1H4DThMw=
	=
X-Received: by 2002:adf:e189:0:b0:4ed:86d:59e3 with SMTP id ffacd0b85a97d-4f00e1d50eamr10968980f8f.46.1798038268892;
        Wed, 23 Dec 2026 07:04:28 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f4612fsm32396042f8f.9.2026.12.23.07.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 07:04:28 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Hasan Flayyih Abdullah <fleyah33x@gmail.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Ian Bridges <icb@fastmail.org>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v10 1/2] ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED
Date: Wed, 23 Dec 2026 18:04:20 +0300
Message-ID: <20261223150423.1323-1-fleyah33x@gmail.com>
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
does not name, so that they do not fail the open. An overwrite writes
whatever its access is, so it always needs MAY_WRITE: without that check
the open would pass the VFS with MAY_READ, break the other clients'
oplocks and only then fail to truncate, or open an existing named stream
that the caller may not write. Ask the VFS once for all that the open
needs, right by right only if it refuses that, and do not repeat the
check later in smb2_open(). If two POSIX ACL entries allow read and
write separately but not together, drop the one that was not requested,
write first unless the open needs it. On a file, FILE_EXECUTE goes with
read access, as ksmbd reads with either right and the open does not
check MAY_EXEC. When neither a read right nor, on a file, a write right is
left and the VFS refuses read, keep only FILE_READ_ATTRIBUTES and
READ_CONTROL besides what was requested explicitly. Refuse the open if
the result has no right.

smb2_create_open_flags() does not count FILE_EXECUTE as read access.
With FILE_EXECUTE from an ACE for Everyone and FILE_WRITE_DATA from a
group ACE, the file would be opened write-only, and a read that works
today would fail. Open the file for reading too in this case. If the VFS
does not allow both, drop write or FILE_EXECUTE, whichever was not
requested. An explicit request for both is opened as before, since the
VFS may allow only write there.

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

smb2_handle_app_instance_id() also counts group ACEs now. It still
requires read access through the VFS.

The MxAc query names no right, so smb_check_perm_dacl() does not look at
the parent directory's DACL, which can be all that grants an explicit
FILE_READ_ATTRIBUTES or DELETE. When no ACE of the object matches the
caller, the query fails an open that the check of the request allowed.
This happens today when the DACL has only the owner's ACE, and the next
patch would extend it to guests on a file with an Authenticated Users
ACE. Let the open succeed and report the failure in the QueryStatus of
the response instead. Do the same when the query gives no right, which a
group deny ACE can now cause: smb2_open() took zero as not computed and
reported what the VFS allows. Limit the query's result to what the VFS
allows as well, or it would report the write access that a group ACE
grants on a file that the caller cannot write.

Add FILE_EXECUTE for GENERIC_EXECUTE to what group ACEs grant, as
for the other ACEs, unless a group ACE denies it, so that a
MAXIMUM_ALLOWED request with GENERIC_EXECUTE is not refused when
only group ACEs apply. Do not add it to the result of the other ACEs
either when a deny ACE denies FILE_EXECUTE. That deny was undone before,
and with group deny ACEs counted it would undo those too.

Where a POSIX ACL entry decides, it still decides only on the rights that
a MAXIMUM_ALLOWED request names. Such a request, when it is not strict,
now also gets what group ACEs grant, unless the DACL has an object deny
ACE, and the owner's implied rights. It gets no other right from the
entry, as before: parse_dacl() makes the entry from the ACE for the SD's
group or for Domain Users and inverts a deny ACE, so the entry can allow
what no ACE grants. When nothing is left the open is refused; before, it
got a handle with no rights.

With an object deny ACE, which ksmbd does not parse, leave group grants
out of a MAXIMUM_ALLOWED request that is not strict, as before. Group
deny ACEs are counted, and a deny ACE that follows such a grant still
denies.

Keep only file rights in the result of a MAXIMUM_ALLOWED request. A
generic bit in an ACE's mask is not covered by a deny ACE for the rights
it stands for; ksmbd maps generic bits when a client sets a DACL, so
this only matters for a descriptor that something else stored. The
MAXIMUM_ALLOWED bit (0x02000000) is stored as it is. In the result it
told smb2_open() that the object has no DACL, so that the open got what
the VFS allows, whatever the DACL denies. This already happens with an
ACE for Everyone, and counting group ACEs would extend it to them.

Found, and the fix written, with an AI coding assistant (Claude); I
reviewed and tested it.

Fixes: 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER RIGHTS ACEs allow")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Changes in v10 (after Namjae's review of v9 and of "ksmbd: check the
stored DACL for delete-on-close opens" v3):
- Open a file for reading too when a MAXIMUM_ALLOWED result has
  FILE_EXECUTE and a write right but no FILE_READ_DATA. Reproduced with
  Everyone 0x001200a0 and a group ACE for FILE_WRITE_DATA, on a share
  where the VFS allows both: MAXIMUM_ALLOWED reads without the series,
  the read failed with v9, and works now, as does a write. I did not
  count FILE_EXECUTE in smb2_create_open_flags() itself, because an
  explicit FILE_WRITE_DATA | FILE_EXECUTE open would then be refused
  where the VFS allows only write. That open is still write-only, with
  and without the series.
- Apply smb2_limit_max_access() to the MxAc result. Reproduced with a
  group ACE for FILE_WRITE_DATA on a mode 0774 file, for a caller who is
  neither the owner nor in the file's group: 0x00120089 without the
  series, 0x0012008b with v9, 0x00120089 now. On a directory with
  Everyone 0x001200a9 and group FILE_ALL that the caller cannot write:
  0x001200a9, 0x001f01ff, 0x001f00e9. Where the VFS allows write, MxAc
  still reports it.
- When the MxAc query is refused or gives no right, let the open succeed
  and set QueryStatus to STATUS_ACCESS_DENIED, with MaximalAccess 0. v9
  reported the open's own access with STATUS_SUCCESS, which can be less
  than the caller's maximal access. The same when the VFS leaves nothing
  of the query's result.
- I compared the function with the one of v9 in user space, 25165824
  cases: it returns the same error or success in all of them, and the
  rights differ only where v9 would open a file write-only although the
  result has FILE_EXECUTE. That covers the case where two POSIX ACL
  entries allow read and write separately, which I did not reproduce
  over SMB for FILE_EXECUTE.

Changes in v9 (after Sashiko's review of v8):
- Take no right from the POSIX ACL entry for MAXIMUM_ALLOWED, except
  those that the request names. This undoes a change of v5. Reproduced:
  with owner full access and a deny ACE for FILE_READ_DATA for the
  caller's group, which is also the SD group, ksmbd stores a
  group:1001:-wx entry. The caller's MAXIMUM_ALLOWED handle could not
  write without the series, wrote to the file with v8, and is refused
  now. With <domain>-513 full access and a group read ACE, a request for
  MAXIMUM_ALLOWED | FILE_WRITE_ATTRIBUTES got FILE_WRITE_DATA with v8,
  and does not without the series or now. An explicit FILE_WRITE_DATA
  open of the first file works with and without the series; that is
  older, and I left it alone here.
- As a result, MAXIMUM_ALLOWED on a file where only such an entry gives
  the caller access is refused. Without the series it opened with no
  rights, so that a read failed. MAXIMUM_ALLOWED | FILE_READ_DATA still
  reads there. The guard of the fallback is the upstream one again.
- Report the access that the open was granted when the MxAc query gives
  no right, instead of zero (v4 to v8). maximal_set is gone.
- With two POSIX ACL entries that allow read and write separately, drop
  only what was not requested, and then what would make the open check
  read again. Reproduced with group:1001:r-x and group:2002:-w-: an open
  for MAXIMUM_ALLOWED | FILE_WRITE_DATA | FILE_EXECUTE was refused with
  v8 (and without the series) and opens now, as it does without
  MAXIMUM_ALLOWED. The overwrite case of Sashiko's comment is not
  reproduced over SMB; I checked it in user space.
- The comparison in user space now also looks for opens that are refused
  although the VFS allows what the request names: 128960 of 25165824
  cases with v8, none now.

Changes in v8 (after Sashiko's review of v7):
- Always check MAY_WRITE for an overwrite with MAXIMUM_ALLOWED. v7 did
  so only when the DACL grants FILE_WRITE_DATA. Reproduced on a mode
  0774 file with a group ACE for read and FILE_APPEND_DATA: v7 broke
  another client's level II oplock before it refused FILE_OVERWRITE, and
  opened an existing named stream of the file. Both are refused at once
  now, as without the series. The same goes for a group read ACE, which
  v7 left to "ksmbd: check the DACL for the access an overwrite needs",
  and for Everyone read, where the oplock is broken without the series
  too.
- Do not fail the open when two POSIX ACL entries allow read and write
  separately. Reproduced with group:1001:r-- and group:2002:-w- from a
  default ACL and a caller in both groups: MAXIMUM_ALLOWED reads without
  the series, was refused with v7, and reads now. MAXIMUM_ALLOWED |
  FILE_WRITE_DATA, refused before, opens for write.
- Keep only file rights in the result. I could not reproduce the case
  Sashiko describes, a deny ACE bypassed by a generic bit: ksmbd maps
  generic bits when a client sets the DACL, and GENERIC_WRITE was stored
  as 0x00120116. So this only covers descriptors stored by something
  else. A MAXIMUM_ALLOWED overwrite that the VFS allows does truncate a
  file whose DACL denies write, but with and without this series; "ksmbd:
  check the DACL for the access an overwrite needs" (v2, sent
  separately) fixes that, tested with both applied.
- The comparison with the v6 logic in user space, now with overwrites:
  the results differ only for the split entries and the overwrites
  above.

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

v9: https://lore.kernel.org/all/20261223083954.990-1-fleyah33x@gmail.com/
v8: https://lore.kernel.org/all/20261222160137.540-1-fleyah33x@gmail.com/
v7: https://lore.kernel.org/all/20261222131647.1441-1-fleyah33x@gmail.com/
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

It conflicts with "ksmbd: check the stored DACL for delete-on-close
opens" (v3, sent separately), which changes the same lines for a refused
MxAc query. I will send v4 of that patch on top of this series.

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
  explicit FILE_READ_ATTRIBUTES + MxAc:          MxAc 0x00120089
                                                 -> opens, query
                                                 denied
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
                                                 -> opens, query
                                                 denied
  only the owner's ACE, same parent and request: denied
                                                 -> opens, query
                                                 denied
  owner full, deny group FILE_WRITE_DATA, SD
  group = guest's group (POSIX group entry r-x),
  explicit read + MxAc:                          read   -> read
  same file, MAXIMUM_ALLOWED:                    opens, no rights
                                                 -> denied
  group FILE_READ_ATTRIBUTES, <domain>-513 read,
  SD group = guest's group,
  MAXIMUM_ALLOWED | FILE_READ_DATA:              read   -> read
  <domain>-513 read, SD group = guest's group:   opens, no rights
                                                 -> denied
Another authenticated user, group ACE for that user's Unix group:
  Everyone 0x001200a0, group FILE_WRITE_DATA, VFS
  allows read and write:                         read   -> read, write
  Everyone read, group FILE_WRITE_DATA, mode 774,
  explicit FILE_READ_ATTRIBUTES + MxAc:          MxAc 0x00120089
                                                 -> 0x00120089
  deny Authenticated Users FILE_READ_DATA, group
  0x02000080, then Everyone read:                READ refused
                                                 -> READ refused
  deny Authenticated Users FILE_READ_DATA, then
  Everyone read | 0x02000000:                    read   -> READ refused
  <domain>-513 read, group 0x01000000, SD group =
  the user's, MAXIMUM_ALLOWED | FILE_READ_DATA:  read   -> read
With v5 the third of these reads and the last is refused.
With v1 alone the first two are refused. With v2 the directory is
refused and the group FILE_READ_DATA file opens with no rights. With v4
the two rows that deny group FILE_WRITE_DATA and the <domain>-513-only
row are refused, and the row that denies FILE_EXECUTE reads with
FILE_EXECUTE. No KASAN reports.
The ksmbd KUnit tests (ksmbd-smbacl, ksmbd_secdesc) pass on UML with
the series on 4f1fc2af62f5.
Not run: smbtorture, anonymous sessions.

 fs/smb/server/smb2pdu.c | 195 +++++++++++++++++++++++++++++++++++++++-
 fs/smb/server/smbacl.c  |  72 ++++++++++-----
 2 files changed, 242 insertions(+), 25 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7539955..df6ebab 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3466,6 +3466,155 @@ static int smb2_create_open_flags(bool file_present, __le32 access,
 	return oflags;
 }
 
+/*
+ * A DACL can give a MAXIMUM_ALLOWED request read, write, execute or DELETE
+ * rights that the VFS does not, for example through a group ACE. Drop those
+ * from @daccess, except the ones in @asked, so that they do not fail the open.
+ * FILE_READ_ATTRIBUTES and READ_CONTROL are not checked against the VFS. An
+ * overwrite writes whatever its access is, so it needs MAY_WRITE.
+ *
+ * ksmbd reads a file with FILE_EXECUTE too, but smb2_create_open_flags() does
+ * not count it. If @exec_read is not NULL, it is set when the result has
+ * FILE_EXECUTE on a file and the VFS allows to open it for reading as well.
+ *
+ * Return:	0 if the VFS allows what is left, so that smb2_open() need not
+ *		check it again, otherwise error
+ */
+static int smb2_limit_max_access(const struct mnt_idmap *idmap,
+				 struct dentry *dentry, __le32 asked,
+				 __le32 coptions, bool overwrite,
+				 __le32 *daccess, bool *exec_read)
+{
+	struct inode *inode = d_inode(dentry);
+	bool dir = S_ISDIR(inode->i_mode) || coptions & FILE_DIRECTORY_FILE_LE;
+	__le32 basic = FILE_READ_ATTRIBUTES_LE | FILE_READ_CONTROL_LE;
+	__le32 read = FILE_READ_DESIRED_ACCESS_LE;
+	__le32 data = FILE_READ_DESIRED_ACCESS_LE;
+	__le32 access = *daccess, extra;
+	int need = overwrite ? MAY_WRITE : 0;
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
+	if (!(access & ~basic) && !need)
+		goto out;
+
+	/* One check is enough if the VFS allows everything */
+	extra = access & ~asked;
+	smb2_create_open_flags(true, access, FILE_OPEN_LE, &want, coptions,
+			       inode->i_mode);
+	want |= need;
+	if (extra & FILE_WRITE_DESIRE_ACCESS_LE)
+		want |= MAY_WRITE;
+	if (extra & read || (!dir && access & FILE_EXECUTE_LE))
+		want |= MAY_READ;
+	if (dir && extra & FILE_EXECUTE_LE)
+		want |= MAY_EXEC;
+	if (!is_power_of_2(want & ~MAY_OPEN) &&
+	    !inode_permission(idmap, inode, want)) {
+		if (exec_read && !dir && access & FILE_EXECUTE_LE)
+			*exec_read = true;
+		goto out;
+	}
+
+	if (need || extra & FILE_WRITE_DESIRE_ACCESS_LE) {
+		rc = inode_permission(idmap, inode, MAY_OPEN | MAY_WRITE);
+		if (rc && need)
+			return rc;
+		if (rc)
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
+	if (extra & read || (access & ~basic && !(access & data))) {
+		if (inode_permission(idmap, inode, MAY_OPEN | MAY_READ)) {
+			access &= ~read | asked;
+			if (!(access & data))
+				access &= basic | asked;
+		} else {
+			ok |= MAY_READ;
+		}
+	}
+	/*
+	 * The VFS does not allow read and write together here, so this would
+	 * be a write-only open. Keep the right that the request needs, or
+	 * FILE_EXECUTE if the VFS allows read.
+	 */
+	if (!dir && access & FILE_EXECUTE_LE &&
+	    access & FILE_WRITE_DESIRE_ACCESS_LE &&
+	    !(access & FILE_READ_DESIRED_ACCESS_LE)) {
+		if (!need && !(asked & FILE_WRITE_DESIRE_ACCESS_LE) &&
+		    (ok & MAY_READ ||
+		     !inode_permission(idmap, inode, MAY_OPEN | MAY_READ))) {
+			access &= ~FILE_WRITE_DESIRE_ACCESS_LE;
+			ok |= MAY_READ;
+		} else {
+			access &= ~FILE_EXECUTE_LE | asked;
+		}
+	}
+
+	while (need || access & ~basic) {
+		smb2_create_open_flags(true, access, FILE_OPEN_LE, &may,
+				       coptions, inode->i_mode);
+		if (!(access & ~basic))
+			may = MAY_OPEN;
+		may |= need;
+		if (is_power_of_2(may & ~MAY_OPEN) && may & ok)
+			break;
+		rc = inode_permission(idmap, inode, may);
+		if (!rc)
+			break;
+		/*
+		 * Two POSIX ACL entries can allow read and write separately
+		 * but not together. Keep the one that the request needs, or
+		 * read. What is left must not make the open check MAY_READ
+		 * again, see above.
+		 */
+		if ((may & (MAY_READ | MAY_WRITE)) != (MAY_READ | MAY_WRITE))
+			return rc;
+		extra = access;
+		if (!need && !(asked & FILE_WRITE_DESIRE_ACCESS_LE))
+			access &= ~FILE_WRITE_DESIRE_ACCESS_LE;
+		else
+			access &= ~read | asked;
+		if (!(access & data))
+			access &= basic | asked;
+		if (access == extra)
+			return rc;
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
@@ -4723,6 +4872,7 @@ int smb2_open(struct ksmbd_work *work)
 	char *name = NULL;
 	char *stream_name = NULL;
 	bool file_present = false, created = false, already_permitted = false;
+	bool exec_read = false, maximal_refused = false;
 	bool app_instance_id_checked = false, app_instance_closed;
 	bool stream_created = false, overwrite = false;
 	int share_ret, need_truncate = 0;
@@ -5261,12 +5411,38 @@ resolve_path:
 		if (rc)
 			goto err_out;
 
+		/* Limit the result to what the VFS allows or was requested */
+		if (req->DesiredAccess & FILE_MAXIMAL_ACCESS_LE &&
+		    !(daccess & FILE_MAXIMAL_ACCESS_LE)) {
+			__le32 asked;
+
+			asked = smb_map_generic_desired_access(req->DesiredAccess);
+			rc = smb2_limit_max_access(idmap, path.dentry, asked,
+						   req->CreateOptions,
+						   overwrite, &daccess,
+						   &exec_read);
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
+			if (rc == -EACCES || (!rc && !maximal_access)) {
+				/*
+				 * The parent or the POSIX ACL may have granted
+				 * this open's rights, which the query does not
+				 * count. Report that the query failed, do not
+				 * fail the open.
+				 */
+				maximal_refused = true;
+				maximal_access = 0;
+				rc = 0;
+			}
 			if (rc)
 				goto err_out;
 
@@ -5277,9 +5453,18 @@ resolve_path:
 			 * FILE_MAXIMAL_ACCESS_LE request sentinel instead of
 			 * a real access mask.
 			 */
-			if (maximal_access == FILE_MAXIMAL_ACCESS_LE)
+			if (maximal_access == FILE_MAXIMAL_ACCESS_LE) {
 				ksmbd_vfs_query_maximal_access(idmap, path.dentry,
 							       &maximal_access);
+			} else if (!maximal_refused &&
+				   smb2_limit_max_access(idmap, path.dentry,
+							 daccess,
+							 req->CreateOptions,
+							 false, &maximal_access,
+							 NULL)) {
+				maximal_refused = true;
+				maximal_access = 0;
+			}
 		}
 	}
 
@@ -5302,7 +5487,8 @@ resolve_path:
 		goto err_out;
 	}
 
-	open_flags = smb2_create_open_flags(file_present, daccess,
+	open_flags = smb2_create_open_flags(file_present, exec_read ?
+					    daccess | FILE_READ_DATA_LE : daccess,
 					    req->CreateDisposition,
 					    &may_flags,
 					    req->CreateOptions,
@@ -5900,7 +6086,7 @@ resolve_path:
 	if (maximal_access_ctxt) {
 		struct create_context *mxac_ccontext;
 
-		if (maximal_access == 0)
+		if (maximal_access == 0 && !maximal_refused)
 			ksmbd_vfs_query_maximal_access(idmap,
 						       path.dentry,
 						       &maximal_access);
@@ -5910,6 +6096,9 @@ resolve_path:
 		create_mxac_rsp_buf(rsp->Buffer +
 				le32_to_cpu(rsp->CreateContextsLength),
 				le32_to_cpu(maximal_access));
+		if (maximal_refused)
+			((struct create_mxac_rsp *)mxac_ccontext)->QueryStatus =
+				STATUS_ACCESS_DENIED;
 		le32_add_cpu(&rsp->CreateContextsLength,
 			     conn->vals->create_mxac_size);
 		iov_len += conn->vals->create_mxac_size;
diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c..99458e6 100644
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
@@ -1232,41 +1237,52 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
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
 
-	/* Keep only file rights, not MAXIMUM_ALLOWED or generic bits */
+	/*
+	 * Keep only file rights. A generic bit is not covered by a deny ACE
+	 * for the rights it stands for, and MAXIMUM_ALLOWED left in *pdaccess
+	 * tells the caller that the object has no DACL.
+	 */
 	grp_granted &= GENERIC_ALL_FLAGS & ~grp_denied;
 	if (maximal) {
+		access_bits &= GENERIC_ALL_FLAGS;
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
@@ -1340,6 +1356,18 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
 					 */
 					access_bits &= ~(grp_denied &
 							 requested);
+					/*
+					 * The entry can come from an inverted
+					 * deny ACE, so a MAXIMUM_ALLOWED
+					 * request gets no other right from it,
+					 * only from ACEs and as the owner.
+					 */
+					if (open_max) {
+						if (!obj_deny)
+							implied |= grp_granted;
+						granted = requested | implied;
+						access_bits |= implied;
+					}
 					posix_acl_release(posix_acls);
 					goto check_access_bits;
 				}
