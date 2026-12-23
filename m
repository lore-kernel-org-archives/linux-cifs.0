Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991168;
	b=4ALYRMHP0PhMhMSfdWa9drVEqHwHfFW+JggwuZ3rF0dplTkPrkZuIdqKs53XmvTpHMZg
	 7HoRRUQmPknlyl3xPQwMqEuniRc7uvGqYCz3l+XBoIILGhxTf5ZwejL0FnZFaRvmV1wYD
	 em7wtEkSF60hpQXAIMp1Y048eiuYTO6VpDBhWEo7go3m7XAAu7UcsvZAyfb+//z/SSxBF
	 7qGTFr7230g+EhTiaW3xM93ccn1MXuTKle/6XaDLFqBEzlG8w9ZcRYmosk5Z3d1bUrp+2
	 wyZQRs/ZgO+HS6FtNlwfi5FDUVBbqRyxRXIirTTdZNM7gQ4843Hwq9LsHwGnI+nMJFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991168;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q/IRjEEEzJUjY3Ezt/pWm0LdWgvvpT6XCiqapUkE/u8=;
	b=fNt8fZnEpGJGsZy7KZCSfHRUv0bnSorenavCNacgzmzEVg9mSodheg+axqiWNLdDaA1W
	 0qt+YCQJb7eCIr1EgkjPqH3dQ4KFZPCk288tQMVt9kbbx3ayncxdUdLyKlt7iTlBRe1se
	 HlCgBjNndBrdalZEbayiQIdQ0xkVr76U2g3QsAqANmMQULCUEYO8PYAI+ek+uaqYddkvd
	 KknS16cxNJ/ZS4lhfPeNzIkumFOKalOy0qXKBo7tIL0JaQ/l7XzvRPgZFpXQIbMoCiarV
	 +9JrcqjkdVOW65X1YLlWGBAsdFvaG1YJJhwW47/7iGjClrmSzFtG2DPq8igF3OH9DRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pcven00n;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65D89606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:59:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65D89606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pcven00n
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38acbc73b74so1666415eec.0
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797991167; x=1798595967; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q/IRjEEEzJUjY3Ezt/pWm0LdWgvvpT6XCiqapUkE/u8=;
        b=pcven00nYZCqGiNyk4qPoAISGpz9+ix9NS5pvTWVHf9UHZbzVE5n59noyh2UONI7Qg
         5bZLr26EwFdclLYaMNu+KqZAtKAXRQtOwFp1iwwSAwHy8ZTDsqXz89NX/nGU0Eo4jRGn
         mbKcEz9YTc2zmrELzVfURJ/0zSUWWVBqeEMtgJ5oFnZAFW6F+3IwvUknMDGhPs5UVouO
         L4levtW7GOqf/LsOH7Jkqe3bQeEUXAdUOUC7NbpD0vEX8JEMMXKoMBRJ29tmaoR775XW
         j+zdo2lINCc/y6Bno9L6JOoTTLiA5HJlGKXKcHKacbQ45tXm4I9VaExtx1dAqHSAAHz1
         JSGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797991167; x=1798595967;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q/IRjEEEzJUjY3Ezt/pWm0LdWgvvpT6XCiqapUkE/u8=;
        b=0uJUmKOZn3RD1n6mIufjDjf9rnQHRz+EM8C0MHxeu12+wcFBpgYS4B81N+NtkJ53W1
         J0RhCZ0uc3tFUadjwRd2AxEHRRQFcB1qob+2HRVE+9sLuYuvvtqFjnJ4B49nioWr+GOw
         3QJkLRNUWH9dXITFnMstWNwiTxjWD0phHiMSYMFaLQJzKZaaGBx4/ei3L1QomUlpDsZ4
         /DZyV1s3a/EuJxlQAS1OMRxLrTZpU3djwss6QCV/u0Z4aYVltsrfnzqNDfNvEU9WvihU
         1IfL+WYp+LcFqgqzDd9LdLYhDNBHsZts2VxhNNZ9jD1qFb6gNnd3kc+afEw84pZnUOwy
         jGHA==
X-Forwarded-Encrypted: i=1; AL+hErFeuYMI6WVkMve5L/aXAcse+KHNjlcBEUMTBAnh091ShkUTTqQ4ViUQsro5bM1wG1eaHOQMdzoLne2D@vger.kernel.org
X-Gm-Message-State: AB4q+uEk26R5IP0D/0VLiybEGw7Rk69aFB56SUKPcSm7Y/gjrO6jwlJv
	d4VKcUJgmMqGuTJfu+kwWBIfM1aJME83SroJbGf40Yroxjy6ekVaC2uZEtZA+XUTyL8=
X-Gm-Gg: AZFdTZcmXUpN1dcz7c7h7XoiXdwNQ+qE4lCPtskFwv6/eUyyzEpzYDicMhoXLFl/wrM
	cmr6xXWAe+hdhwvR1S8c6qolaPOH1TI0A4P61FS8vxIp0DDCkkykBYTodx5AskOH7aQPBlToBsV
	v6dWXVRck3HUYTfthhBkFcQDD+8Itwo+kSul3oqOFmrAK78oVn1BWHK6VJ+tZR0Zi/g7PyMcGnA
	FbK1FHZ0zUW6sjXPX6R3guQM/vLdeVhMIQ4dzCneVGyrHLT2BqLllTkWHm3SosNqzQ2mGBSQxgG
	2lDArU63L47XJ6wR0EE8Nbk+o9SX47dFHW+zFa/ONXL8x9BeUPVxFcBTKu6quOSEybBFpxEg8cz
	h54zKlgY7/Z/4O+IoMXMgOuSszcntAChJM2ZDj2CgPb17W7afh4KW0BIZPyjQpSNifKix3AjYXT
	449t++K6P5G3IY1BzZt2lft8/hw1arTjtgt6oKlpGIwd3a5vtVXXK7uGiJuSFNZUPGA6HjdYv8O
	9GMli5wieHhJtDUb3utUVGtjNkGah2v82HcJZB7Wdf1SLD9RhHO3JsYn+kIfEs7ZhGDtqWJbf5n
	yLz8v/PYlPCu02kSMfrf6oBHtL3jKTJ4varEMcQoIcLc5DTKCCtvPoFifN5DMZnKvvBKfDeYWQy
	ZGg1Hm78H/vCSAxV2v7u7Aw==
X-Received: by 2002:a05:7301:2f85:b0:38a:9ce4:6c9 with SMTP id 5a478bee46e88-38b27905209mr6153541eec.8.1797991167341;
        Tue, 22 Dec 2026 17:59:27 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a300b51sm37617758eec.8.2026.12.22.17.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:59:27 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	Ze Tan <tanze@kylinos.cn>,
	Shawn Shao <shawnq1@163.com>,
	Jan Koester <jan.koester@tuxist.de>,
	Hyeonwoo So <sid753855@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [BUG] ksmbd: parse_dacl() grants more than the DACL it maps
Date: Wed, 23 Dec 2026 10:59:16 +0900
Message-ID: <20261223015917.18369-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

Hi,

When a client sets a security descriptor with SMB2 SET_INFO, ksmbd
maps the DACL to the POSIX mode and the POSIX ACL of the file in
parse_dacl() (fs/smb/server/smbacl.c). On a share without
"vfs objects = acl_xattr" (the example ksmbd.conf of ksmbd-tools
leaves "vfs objects" empty), nothing else of the DACL is stored
(from the code), and in my tests later SMB opens followed the mode
and the ACL. In several ways the mapping gives users more access than
the DACL does.

I am reporting this without a patch. My attempts to fix it ran into
the design questions at the end, and parse_dacl() is also being
changed by other series, so I would like to ask which direction you
prefer first.

Who is affected: only a user who may set the DACL of a file can do
this (in my tests the owner; from the code, the mode and ACL changes
need ownership of the inode), and the user who gains access does not
need to do anything. The result is more access than the DACL gives,
in some cases to the very user the DACL denies.

Test setup: mainline db76e4b3b62c (7.4.0-rc7+, KASAN,
CONFIG_FS_POSIX_ACL=y) in a QEMU/KVM guest, ksmbd-tools 3.5.3 with its
example ksmbd.conf plus one share on ext4 ("read only = no", nothing
else). alice owns the files and sets the DACLs over SMB; bob is
another user; carol's primary group is alice's group; dave is in no
ACE. For each example alice created a file, its mode was set on
the server, and alice sent SET_INFO with DACL_SECINFO, and with her
owner SID and the group SID (S-1-22-2-<gid>) where noted. ACEs for
bob use the SID that ksmbd reports as the owner of bob's files. I
then checked access(2) on the server as each user, and SMB opens for
FILE_READ_DATA and FILE_WRITE_DATA by alice, bob and carol; both gave
the same answers. Every SET_INFO returned STATUS_SUCCESS, and no
KASAN report, BUG or WARNING appeared. "Expected" below is the
MS-DTYP 2.5.3.2 access check of the DACL (ACEs in order, inherit-only
ACEs skipped, a deny ACE never grants, a callback deny ACE denies and
a callback allow ACE grants nothing). The examples marked (5x) were
also run 5 times with a separate reproducer (file mode 0770, bob
opens, reads and writes one byte), with the same access for bob each
time. In each part below, the first paragraph is from reading the
code and the examples are what I observed.

1. Inherit-only ACEs are applied to the object itself

parse_dacl() does not look at ace->flags, so an ACE with
INHERIT_ONLY_ACE is mapped like any other.

- Mode 0700, [allow Everyone FILE_GENERIC_READ, OI|CI|IO]: mode 0704,
  bob and dave can read. Expected: nothing. (5x)
- Mode 0770, owner and group SIDs, [allow <group> FILE_GENERIC_READ,
  OI|CI|IO]: the group entries of the ACL are r--, carol can read.
  Expected: nothing.
- A directory, without an owner SID, with [allow alice full access,
  OI|CI; allow Everyone FILE_GENERIC_READ, FILE_WRITE_DATA and
  FILE_EXECUTE, OI|CI|IO; allow Everyone FILE_GENERIC_READ]: the
  directory itself got mode 0777. Expected for the directory: read
  for others.

2. One ACE per class, and deny ACEs become the complement

For the owner SID, the group SID and Everyone, only the first ACE
counts (the "if (!owner_found)", "if (!group_found)" and
"if (!others_found)" checks), and access_flags_to_mode() returns
~mode for ACCESS_DENIED_ACE_TYPE, so a deny ACE grants everything it
does not deny. Later ACEs of the class are dropped, and Everyone ACEs
are not applied to the owner and group classes.

- Mode 0700, [deny Everyone DELETE]: mode 0707, bob and dave can read
  and write. Expected: nothing. (5x)
- Mode 0700, [deny Everyone DELETE; allow Everyone FILE_GENERIC_READ]:
  mode 0707, bob and dave can read and write. Expected: read. (5x)
- Mode 0700, [deny Everyone FILE_READ_DATA]: mode 0703, bob and dave
  can write. Expected: nothing. (5x)
- Mode 0770, owner and group SIDs, [deny Everyone FILE_GENERIC_WRITE;
  allow <group> full access]: mode 0775, carol can read and write,
  bob and dave can read. Expected: carol read, bob and dave nothing.

3. ACE types other than deny are mapped as allow

Apart from the NFS mode ACE, parse_dacl() does not check the ACE
type, and access_flags_to_mode() treats every type other than
ACCESS_DENIED_ACE_TYPE and ACCESS_DENIED_OBJECT_ACE_TYPE as allow.
smb_check_perm_dacl() treats callback deny ACEs as deny and ignores
callback allow ACEs (from the code).

- Mode 0700, [callback deny (0x0A) Everyone FILE_GENERIC_READ]: mode
  0704, bob and dave can read. Expected: nothing. (5x)
- Mode 0700, [callback allow (0x09) Everyone FILE_GENERIC_READ]: mode
  0704, bob and dave can read. Expected: nothing, as ksmbd does not
  evaluate the condition. (5x)

4. ACEs for other users

An ACE whose SID sid_to_id() maps to a local user adds an ACL_USER
entry with the rights of that one ACE, converted by
access_flags_to_mode() (a deny ACE gives the complement), plus read
("| 0004"). Every such ACE adds its own entry; Everyone ACEs and the
order are not taken into account; and each one also sets the owner
entries of the access and default ACLs (acl_state.owner.allow) to
its rights. Files with mode 0770, so the ACL mask is rwx, without
owner and group SIDs:

- [deny bob FILE_READ_DATA]: user:bob rwx, bob can read and write.
  Expected: nothing. (5x)
- [callback deny bob FILE_READ_DATA]: user:bob r--, bob can read.
  Expected: nothing. (5x)
- [allow bob FILE_WRITE_DATA]: user:bob rw-, bob can read and write.
  Expected: write. (5x)
- [deny Everyone FILE_WRITE_DATA; allow bob full access]: user:bob
  rwx, bob can read and write. Expected: read. (5x)
- [allow Everyone FILE_GENERIC_READ; deny bob FILE_READ_DATA]:
  user:bob rwx, bob can read and write. Expected: read. (5x)
- [deny bob FILE_WRITE_DATA; allow bob full access]: two entries for
  bob, r-x and rwx; bob could read but not write, which is expected.
  (5x)

The owner entry goes the other way: a directory with only [allow bob
FILE_GENERIC_READ, OI|CI], without an owner SID, got a default ACL
whose owner entry is r--, and files that alice then created in it
had mode 0440, so alice could not open them for writing again
(STATUS_ACCESS_DENIED, 3 of 3 runs).

5. Attribute and EA rights become r and w

access_flags_to_mode() gives r for any bit of FILE_READ_RIGHTS and w
for any bit of FILE_WRITE_RIGHTS, which include FILE_READ_ATTRIBUTES,
FILE_READ_EA, FILE_APPEND_DATA, FILE_WRITE_EA and
FILE_WRITE_ATTRIBUTES.

- Mode 0700, [allow Everyone FILE_READ_ATTRIBUTES]: mode 0704, bob
  and dave can read the data. Expected: nothing.
- Mode 0700, [allow Everyone FILE_WRITE_ATTRIBUTES]: mode 0702, bob
  could open the file for FILE_WRITE_DATA. The same with
  FILE_WRITE_EA alone and with FILE_APPEND_DATA alone. Expected: no
  FILE_WRITE_DATA.

6. What the DACL does not set is kept from the mode

parse_dacl() changes only the "other" bits of the mode, and only when
the DACL has an Everyone ACE. set_info_sec() then applies the mode
with notify_change(), which also resets the owner, mask and other
entries of the POSIX ACL (from the code). Parts 5 and 6 may be the
intended approximation; I list them because they decide what a fix
of parts 1-4 has to keep.

- Mode 0700, owner and group SIDs, [deny alice FILE_GENERIC_WRITE]:
  alice can still read and write. Expected: no read or write of the
  data.
- Mode 0777, [allow Everyone FILE_GENERIC_READ]: mode 0774, carol can
  still write. Expected: read.
- Mode 0777, owner and group SIDs, [allow alice full access; allow
  <group> FILE_GENERIC_READ], no Everyone ACE: mode 0777, bob and
  dave can read and write. Expected: nothing.
- Mode 0777, a DACL without any ACE: the mode stays 0777.
  Expected: nothing.

How common: I also set every DACL of one or two ACEs taken from 64
ACEs (allow, deny, callback allow or callback deny; inherit-only or
not; FILE_GENERIC_READ or FILE_GENERIC_WRITE; for alice's SID, the
group SID, Everyone or bob's SID), 3000 random DACLs of three and 29
others, each on a file with mode 0700 and on one with mode 0777, with
and without the owner and group SIDs. Of the 28752 that SET_INFO
accepted, bob, carol or dave could read or write where the expected
access does not allow it in 6262 of the 14376 on files with mode
0700, and in 13956 of the 14376 on files with mode 0777, where much
of the difference comes from part 6. alice could read and write the
file in all of them.

The code of parts 1-4 is in e2f34481b24d ("cifsd: add server-side
procedures for SMB3"). parse_dacl() in current mainline
(204d9a62039b, after the ksmbd 7.5-rc1 merge) and in ksmbd-for-next
(14be9d75aaad) has the same logic, from the code; I did not run
either.

What I ran into when trying to fix it:

- Skipped ACEs cannot just be dropped while only the first ACE of a
  class counts: the next ACE becomes the first one. With a version
  that dropped inherit-only ACEs, [allow Everyone FILE_GENERIC_READ,
  OI|CI|IO; deny Everyone DELETE] let bob read and write, where
  mainline lets bob read (expected: nothing).
- Evaluating the ACEs in order, as smb_check_perm_dacl() does, makes
  later allow ACEs count, and then the attribute mapping of part 5
  matters more. With the in-order version I tested,
  [allow Everyone FILE_GENERIC_READ; allow Everyone
  FILE_WRITE_ATTRIBUTES] on a file with mode 0700 let bob and dave
  write it, where mainline lets them only read it; the same
  with FILE_APPEND_DATA. Allow ACEs would probably have to be mapped
  from FILE_READ_DATA, FILE_WRITE_DATA and FILE_EXECUTE only; I have
  not tested that.
- The default ACL of a directory is built from the same ACEs as the
  access ACL, that is from the ACEs that apply to the directory
  itself, not from its inheritable ACEs. Both versions therefore got
  the default ACL wrong for some directories, in one case wider and
  in another narrower than mainline (examples on request). Getting
  this right needs a separate pass over the inheritable ACEs.
- Part 6 comes from parse_dacl() setting only the "other" bits and
  set_info_sec() applying the mode afterwards. Letting the DACL decide
  the owner and group bits, and giving a principal without an ACE no
  access, would change the result for DACLs that do not name every
  class, and needs a decision on what the mode should be when the
  DACL has no ACE for the owner, the group or Everyone.

Which direction would you prefer?

(a) Small fixes that keep the current structure: skip inherit-only
    ACEs and ACE types other than allow and deny while they keep
    their place as the first ACE of their class, map a deny ACE to no
    rights instead of the complement, and give a named user one entry
    without the forced read.
(b) Map the DACL in order, like smb_check_perm_dacl(), with allow
    ACEs mapped from the data rights only and the default ACL built
    from the inheritable ACEs, as one larger change.
(c) Something else, for example waiting for the series below.

Related discussion on linux-cifs that I found:

- Ian Bridges, "[PATCH v3 1/2] ksmbd: evaluate the DACL in order for
  explicit access requests", merged for 7.4-rc3, which changed
  smb_check_perm_dacl(), not parse_dacl():
  https://lore.kernel.org/r/20261108182011.1888520-2-icb@fastmail.org
- The automated review of "[RFC PATCH RESEND 19/29] ksmbd: support
  Unix well-known SIDs in sid_to_id()" noted that, for the SIDs that
  patch newly maps, an ACCESS_DENIED ACE makes parse_dacl() create a
  POSIX ACL_USER entry granting at least read permission. Part 4 is
  the same code for the SIDs mapped today:
  https://lore.kernel.org/r/sashiko-outbox-272117@kernel.org
- Ze Tan, "[RFC PATCH 20/29] ksmbd: skip zero-mask deny ACEs for the
  NFS mode SID", changes the same loop:
  https://lore.kernel.org/r/1c5996304e3d01cee11a8d1a85ac7dd558ab9e55.1797337087.git.tanze@kylinos.cn
- Shawn Shao, "[PATCH v3 1/2] ksmbd: check rights for requested
  security fields", changes which mode bits set_info_sec() applies
  after parse_dacl() and lets parse_dacl() set the owner and group
  bits, which touches part 6:
  https://lore.kernel.org/r/20261211204053.1861811-1-shawnq1@163.com
- Jan Koester, "[RFC PATCH 2/6] ksmbd: keep named ACL entries
  effective when a DACL sets a POSIX ACL", sets the group bits of the
  mode to the ACL mask when parse_dacl() builds a POSIX ACL (a v2 of
  that series was posted on 10 Nov):
  https://lore.kernel.org/r/047776d02792a6fa909ada70af538aec0f359b70.1793168155.git.jan.koester@tuxist.de
- Hyeonwoo So, "[PATCH v11 1/1] ksmbd: strip NFS mode ACEs from
  non-POSIX SDs to block SUID injection", changes the NFS mode ACE
  handling in the same loop, for non-POSIX creates only:
  https://lore.kernel.org/r/20261222145309.519-2-sid753855@gmail.com

Not tested: ksmbd-for-next, mainline after the ksmbd 7.5-rc1 merge,
stable trees, shares with "vfs objects = acl_xattr", DACLs written by
Windows clients (the examples were sent by a raw SMB client, so I do
not know which of these shapes Windows sends), the CREATE path with a
security descriptor, guest sessions, group members by a supplementary
group, directories beyond the cases above, and smbtorture. With
acl_xattr, opens are checked against the stored DACL by
smb_check_perm_dacl(), so I expect SMB access there to follow the DACL
while the mode and the ACL are mapped in the same way; that is from
the code, not tested.

A reproducer is available on request.

The problem was found and tested, and this report written, with the
help of an AI assistant (Claude).

Thanks,
Yonghun
