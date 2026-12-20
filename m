Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797810221;
	b=cg+O47SxfT2FkdnwhHJ+5mr0+Ev/Lh0U+EwcWoxnLiK8LplcQvQYCJgoXwqNGUUPIhr4
	 1sJsQ/9o9uAOEaJYaDjQWmjoJFQDBO/PIaNcIco0U3L4QHgttiUcFmO88cCl7MUkeaGkl
	 XG1mmknaaejN+ExmplF5jzDFunotjtDnsXYFSARb/FqdoBsYX4kxbPPKqdj05O2mJu0YC
	 xOE2wG+7kJcWlAgdTLS88cqrwbCbryQZpPgoWV4WpyNxnNQD4AhjUb/D33jXVlbCxfK6j
	 WIJhZbaC6iGKsI6C7Rjl7srNQ4pnVxGMSRoSv9PSC0oby+wayZ4x6kyHNrlTI122bKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797810221;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 Date:MIME-Version:Content-Type;
	bh=llnAY2A/n936aKMFkvGGdFxMZ7dNrjRRZbs8LKqb4Uo=;
	b=byXiu3+8vlh6qPDn97GChkdQHCCCab+jqhfFQW3F6XuoIR6STEV2Bc8IT2uZIqBbjcvv
	 LFJ2pHKqtraogaYt8qzwWUBfaiFQizmwXQLEkf5R8qYeVnUzUfvURCvTTv4Av9L18L3+I
	 wRsLuw3447ciN+ETep3Q2YWJD/bmfDTNXyBcPROWq+ha7h1oK5e5FknrLrmSnr9Z9jtg1
	 +L23xtVJbEA3Iuz0s5wqh/f2BOaz/eX9Udny0mI43VFPL9zsKhcoYMkLKrOosCI3vMoHR
	 pPzRVV/ItL85Vs1HHYvrZK5K6qzeK/PasomjGHjGl6Ipno7/i78NOlxx66wQ9B5QkMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=K1cytJPN;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DF35606A31A;
	Sun, 20 Dec 2026 23:43:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DF35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=K1cytJPN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:Subject:Cc:To:From:
	Message-ID:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=llnAY2A/n936aKMFkvGGdFxMZ7dNrjRRZbs8LKqb4Uo=; b=K1cytJPNnwdfjk+XfHr9ihiJ6y
	qSigDqbsBz5upK9LFOiGSbGUB3I0xJ4Tn/GiRayqoWbJGy7jhEOb/p+0Rm/y8Qb0GnEWs68yvzbrd
	Q4P4dmH58Wdf8E2WKp2M7jts6AfnMRJFFvYCjA+RLVnlMM4y4ZO/9et2jC5ApnyS1lbESIObxyb8e
	lqbabumEl1RnewesOBU50Bdqp8O12ifceSU99a1PhU2bsO5MP+I1pxMeLBPCMhU9snQWBi/iBNn6e
	3S5E3kgaiCeff0LP8qqV55IbQzA4V01Y6r8lAS0CPjVYNY3T7YqwL0JBlmVBCMs8VZ+J8EZSFcl2f
	00zOBhLg==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xfQYu-000000014Pd-2AoJ;
	Sun, 20 Dec 2026 20:43:32 -0300
Message-ID: <c6d9084cf80fa3f504f50ef41b0ce2be@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [GIT PULL] smb client changes for 7.5
Date: Sun, 20 Dec 2026 20:43:32 -0300
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Linus,

Please consider pulling these smb client changes for v7.5.

Thanks,
Paulo

----------------------------------------------------------------
The following changes since commit c7e6e95444f8ce006354c276220cbcf1948d086a:

  Merge tag 'ksmbd-for-7.4-rc7' of git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb (2026-12-11 15:43:23 -0800)

are available in the Git repository at:

  https://git.manguebit.org/linux.git tags/cifs-for-7.5

for you to fetch changes up to c1a388a3cbab277bd5751f6782b075611de59fc2:

  smb: client: release master_tlink last in cifs_umount() (2026-12-18 23:19:07 -0300)

----------------------------------------------------------------
 - Apply traditional (non-lease) oplock breaks on SMB 3.x mounts, which
   the client ignored, so reads returned stale data and a later write
   could overwrite another client's data on servers that grant oplocks
   (such as ksmbd)

 - Stop treating a batch oplock or a NOCHANGE lease as read-only under
   forcemandatorylock, which dropped a granted oplock and sent all later
   I/O on the file uncached

 - Honour read caching and byte-range locks in splice(2) on strict-cache
   mounts, which could return stale data or a stale file size and, under
   forcemandatorylock, ignore locks held by other owners

 - Fix several busy-dentry panics and a dentry leak on unmount of mounts
   sharing a tree connection: cached directories left on the dying list
   or owned by a sibling superblock, a cancelled deferred close, and an
   unlocked dentry assignment in open_cached_dir()

 - Fix two use-after-free reads of strings that a reconnect frees and
   replaces without the lock /proc/fs/cifs/DebugData reads them under:
   the share's nativeFileSystem and the session OS, LAN manager and
   domain strings

 - Fix a use-after-free of the DFS root session when unmounting a
   multiuser DFS mount, by releasing the master tlink only after the
   secondary tcons are gone

 - Clamp the SMB1 reparse point buffer to the received response length,
   completing the CVE-2026-98168 fix so a crafted response can no longer
   be read past the response or the request allocation

 - Add the missing length checks in the SPNEGO key payload,
   CIFSSMBSetCIFSACL() and SMB2_set_info_init() that let an oversized
   key, security descriptor or extended attribute overrun the request
   buffer

 - Open secondary multichannel channels in the primary server's network
   namespace, so the extra channels of a mount made in a non-init netns
   no longer fail to open

 - Fix the inverted setuids mount option, which since the mount API
   conversion set the flag for nosetuids and cleared it for setuids

 - Send the munged fsuid and fsgid with idsfromsid instead of the raw
   kuid_t and kgid_t values, which were only correct in the initial user
   namespace

----------------------------------------------------------------
Abdifatah Suruur (1):
      smb: client: clamp SMB1 reparse point buffer to the response length

Anh Nguyen Hoang (1):
      smb: client: use the primary server's netns for secondary channels

Fredric Cover (1):
      smb: client: release master_tlink last in cifs_umount()

Jaegyun Lee (2):
      smb: client: fix use-after-free read of nativeFileSystem
      smb: client: fix use-after-free of session strings

Josef Bacik (1):
      smb: client: don't send the raw value of a kuid_t

Peter Graham (3):
      smb: client: apply traditional oplock breaks on SMB3 connections
      smb: client: do not treat batch oplock or NOCHANGE as read-only
      smb: client: check read caching and mandatory locks in strict splice_read

Piyus Kedia (3):
      smb: client: check the cifs.spnego key lengths against its payload
      smb: client: check the security descriptor length in CIFSSMBSetCIFSACL()
      smb: client: check the data length in SMB2_set_info_init()

Siddharth Chintamaneni (3):
      smb: client: drop dentries for dying cached dirs during unmount
      smb: client: fix busy dentry on unmount from cancelled deferred close
      smb: client: fix dentry leak and data race in open_cached_dir()

Yifan Feng (1):
      smb: client: fix the inverted setuids mount option

 fs/smb/client/cached_dir.c  | 70 ++++++++++++++++++++++++++++++++++-----------
 fs/smb/client/cifs_spnego.c | 12 +++++++-
 fs/smb/client/cifsacl.c     |  3 +-
 fs/smb/client/cifsfs.c      |  4 +--
 fs/smb/client/cifsfs.h      |  3 ++
 fs/smb/client/cifssmb.c     | 20 +++++++++----
 fs/smb/client/connect.c     | 16 ++++++++++-
 fs/smb/client/file.c        | 58 ++++++++++++++++++++++++++++++++++---
 fs/smb/client/fs_context.c  |  2 +-
 fs/smb/client/misc.c        | 32 +++++++++++++++++++--
 fs/smb/client/smb1ops.c     | 17 +++++++++--
 fs/smb/client/smb1session.c | 51 +++++++++++++++++++--------------
 fs/smb/client/smb2ops.c     | 16 ++++++++++-
 fs/smb/client/smb2pdu.c     | 16 +++++++++--
 14 files changed, 256 insertions(+), 64 deletions(-)
