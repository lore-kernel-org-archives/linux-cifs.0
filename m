Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935936;
	b=PlJZjBx81peuZKb3uY8lsqEnWqjGI3IdasJ6tscszRYNc1QmgMD1HCPhdYsy5u8nusIH
	 xEe1w5aVd8S6QPe79FzcXK7eQSG9kIB24TrBYtcM0BTfxOkIBmgcdEeZ9Ax/k36PwWV9h
	 szpSwIaXjeGgz9Zn3hSrP8wYsYCPEfAMRw4D9T+8JZwVO5YWiCYgwCquWBH4/qFDDPEYX
	 LKcfU+fTrYeoP3y+iSnR6Cuu33EB0bRydgcACcvfiAOAJL+2RUrPlzdTks5n2peVCCnFP
	 A+b2TrZ5+b45vHun0TVLoFv7Gh4pSfW0IwoFclGFy3b4vv7OgzONR98Umi1bnLku4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935936;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZzxIUhc5MIU5ar8hnoVbfcV+lMiS+cHV3UhNTA/y6BY=;
	b=hnPoVAw8a0AHriYsWV1c4P8gvRhdN5C0Z+2S4SKatq/zcw7XN5xbbVDgJY6elXhHDC8V
	 zAzabyBV10Qgt3fr4l44aflk4qZ3Kb1XrnrF46co6wFDMwAUhUdLeXYo2v1FyJNxij5Rx
	 Stiu4+pvhERsTe2pTAHMXzwxnPgKGdVRR42QkS68CQVydCDKqV1MmahekWaVaF/W9FWNu
	 GnZss0yfnxqiChPZ7dJ0OcDz5h7s6K3n4OoBdWuxVK4TmCotJRgYVTNnjG8fgFphl3A3y
	 53kvlo36tCJWlYE5pJ1/IBtOg7Oq0sV+zp2j5JnUaXhZyhmz+87dYCSrjPa4/+1+s6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=qhC17lLe;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8FE6606A325
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 20:52:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8FE6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=qhC17lLe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=ZzxIUhc5MIU5ar8hnoVbfcV+lMiS+cHV3UhNTA/y6BY=; b=qhC17lLe01pPRHcODGRxOko88U
	1jGxDpI0ZDLKrFILOYoXrQvA1MlINesxDXXs1wO58HpP2PcvWnimZ37kRLo3/ZtGlvN/S9TW53waU
	4qjs6tskyJL11AJuJzmf8tEWwtHr3GbrEC3INUZpsDF0d1zPyYHC4GodzbMamJj3hYOX+7YU906at
	2DtPwsZuJbXnuHEVtXbyp4f/xCZrNvvGCySmapcf0c1TjjXwKqO13MUMOm3+8isox2kZtioNPT+mv
	Rwvm/WoAexyLPLYWgfQVXBvMh+yZrtE3ZMAMwhNMcqZ1ENJz7uBEBaWnIya6fbHChBbfFTYqMMqio
	9PxrvG7A==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbl7U-00000000BEO-2r3h;
	Thu, 10 Dec 2026 17:52:04 -0300
From: Paulo Alcantara <pc@manguebit.org>
To: linux-cifs@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Rob Swindell <rob@synchro.net>
Subject: [PATCH v2 0/5] smb: client: byte-range lock and strict write fixes
Date: Thu, 10 Dec 2026 17:51:59 -0300
Message-ID: <20261210205204.811155-1-pc@manguebit.org>
X-Mailer: git-send-email 2.56.1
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

Patch 1 fixes EIO/EACCES and lost writes with cache=strict when several
processes write byte-range locked regions of a file without an oplock or
lease.  Since the switch to netfslib, such writes go through the page
cache and get written back as larger ranges, overlapping regions locked
by other handles.

Patches 2-5 fix the client's byte-range lock tracking:

- match unlocks by lock owner rather than tgid, so a close from another
  task no longer leaves stale entries that block later lockers forever
  (generic/478 hang);
- compare lock owners in conflict checks, as opens may share one SMB
  handle since deferred close;
- drop the lock entry and the server lock when the VFS rejects a lock;
- don't let F_GETLK/F_OFD_GETLK release the caller's own exclusive lock
  on the server.

Tested against Samba with oplocks and leases disabled and against
Windows Server 2022 (SMB1, forcemand), with reproducers for each issue,
Rob's brlock-torture [1] and generic/478.

Changes in v2:
- patch 1: issue the write on a synchronous kiocb, so aio and io_uring
  writes complete before generic_write_sync() and the cache invalidation
- patch 4: take the lock id before the entry is published; keep the
  entry if the server unlock fails; only keep a stacked entry when the
  same owner holds the other lock on that range

[1] https://lore.kernel.org/r/7a4fe014-a4c8-469c-83bf-17f3b8669920@synchro.net

Paulo Alcantara (5):
  smb: client: send non-cached strict writes directly to the server
  smb: client: match byte-range unlocks by lock owner
  smb: client: compare lock owners in byte-range lock conflict checks
  smb: client: drop the byte-range lock if the VFS rejects it
  smb: client: don't drop own exclusive lock when testing for conflicts

 fs/smb/client/cifsglob.h  |   2 +
 fs/smb/client/cifsproto.h |   3 +-
 fs/smb/client/file.c      | 115 ++++++++++++++++++++++++++++++++------
 fs/smb/client/smb2file.c  |   9 +--
 4 files changed, 104 insertions(+), 25 deletions(-)

-- 
2.56.1

