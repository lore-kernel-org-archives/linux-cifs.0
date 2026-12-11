Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006469;
	b=uR6wEMDFVjs3WPxDGISRBBgN/zHySmi9R2cmkTBciUy48VNjB88ctnFvPuyfvAv0dzvA
	 DMoeGn40Y17vosXsqPwuCD+BWyY27Y6IMDaPp6nSRyiCbhmRplp1rh2QzNC4rgAxw5nVQ
	 x1G351M8TDwsKV8MaXZ/9x328fup4GhXJpx8QN1dPIAkcM3anIOMYU+xvH+8wqEdieCA8
	 ITJkqsCh7LgRd56Dc/njDgoQUguGrTLojt8tKyVHXmy6rUtISPK9QE7bia5Un7naKdA7k
	 qaERDWZsZQftXIW19rt/fGkqjw9xm+EugqHlWylFouenQO3IVoPUOYP7cvi4l+iCs+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006469;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=S0YYbtKoBZE32ohuyr38lfrhZEihEvM8IKrPW6GQkn4=;
	b=Lb1dHri9SI54LxF0g98Hlzn/ELtOQWRQnwwQmqRCMKvM6oFAzP7gpa2OrOkLiMmyQUM1
	 SWj1OlyDiAaYhGQqpWU+6ol8mZwn2t3zq5sB9SeXQnLUOjBMBrHWMe0FrlDdJgAtuzYLe
	 Dn4iqHZjmfSSY2WA0+u4rH2Cx5A5VEIhFIBUPK31zWjYYHLkvIynEAWL2aBHsqDfFZ/hn
	 jutvOA8XhBJq3AHPdUASgm44CpDCiws5rbjG6Y1KBDIG/fcX3HsGfiR7jQFXcftYFhmhK
	 /aXh2TKYxl3YlHhe4xe0AEJoTboHgfjxR8nlLAhJUpDETrJb2G+K4oWJSUe/J7nl8Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=zZZqiQg2;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AABA1606A335;
	Fri, 11 Dec 2026 16:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AABA1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=zZZqiQg2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=S0YYbtKoBZE32ohuyr38lfrhZEihEvM8IKrPW6GQkn4=; b=zZZqiQg2ICM1kLDcuN511SE0SW
	RZmV/v83AQkjLwyTI5dikA+GyxuzSDus0+vxygc3r92+gkuAJazGcS624VxBTc8aZxVv+xNXsnC3X
	ArTP/47vd8lTZYVQ+X7Z5gSWEfH68Po0fSqsuOM4zTmJeNqEpUgAL8NxqOvyg0oYnDm8gkxbqnmk6
	vp2IaLd/wJ6AHkWWFd9nCg8I7UgsvUFFI9TSaOKydY8iLFRzIVn/hbenBd4848z7TtttRZvwAmb7e
	cxD9Gu3K7K0wtyaV2bYfxQJwDpn1Ld310gYTeEnUNKTeCsfL5QXUlRrJJOXAOvt8PMM+Wo3qzSJ8g
	+NeuAZ2g==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xc3TD-00000000GKS-3B1k;
	Fri, 11 Dec 2026 13:27:43 -0300
From: Paulo Alcantara <pc@manguebit.org>
To: linux-cifs@vger.kernel.org,
	netfs@lists.linux.dev
Cc: David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Rob Swindell <rob@synchro.net>
Subject: [PATCH v3 00/10] smb: client: byte-range lock and strict write fixes
Date: Fri, 11 Dec 2026 13:27:33 -0300
Message-ID: <20261211162743.1077989-1-pc@manguebit.org>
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

Patch 5 fixes EIO/EACCES and lost writes with cache=strict when several
processes write byte-range locked regions of a file without an oplock or
lease.  Since the switch to netfslib, such writes go through the page
cache and get written back as larger ranges, overlapping regions locked
by other handles.  It now sends the write straight to the server, as
before the switch, through netfs_unbuffered_write_iter().

Patches 1-4 are netfs fixes that the strict write then relies on, and
that also matter for cache=none and O_DIRECT on cifs, 9p and afs:

- advance the iterator by what a synchronous unbuffered write sent, so a
  short write can be retried;
- flush and invalidate the range the data actually lands in for O_APPEND;
- serialise unbuffered O_APPEND writes, which otherwise race on the file
  size and overwrite each other;
- invalidate the pagecache after any unbuffered write, not only O_DIRECT,
  so mmap doesn't keep showing stale data.

Patches 6-10 fix the client's byte-range lock tracking:

- match unlocks by lock owner rather than tgid, so a close from another
  task no longer leaves stale entries that block later lockers forever
  (generic/478 hang);
- compare lock owners in conflict checks, as opens may share one SMB
  handle since deferred close;
- add the lock to the list before sending it, so a second owner on the
  same handle can't race it onto the server and confuse unlocking;
- drop the lock entry and the server lock when the VFS rejects a lock;
- don't let F_GETLK/F_OFD_GETLK release the caller's own exclusive lock
  on the server.

Tested against Samba with oplocks and leases disabled and against
Windows Server 2022 (SMB1, forcemand), with reproducers for each issue,
Rob's brlock-torture [1] and generic/478.

Changes in v3:
- add the four netfs patches (1-4) the strict write depends on
- patch 5: only clone a synchronous kiocb when the write is synced or the
  read cache is invalidated, so steady-state aio writes aren't serialised
- patch 9: add the lock to the list before sending it; record on each
  entry whether it reached the server instead of trusting can_cache_brlcks;
  run the server unlock from a worker without holding lock_sem, and drop
  the entry when the handle is lost on reconnect

Changes in v2:
- patch 5: issue the write on a synchronous kiocb, so aio and io_uring
  writes complete before generic_write_sync() and the cache invalidation
- patch 9: take the lock id before the entry is published; keep the
  entry if the server unlock fails

[1] https://lore.kernel.org/r/7a4fe014-a4c8-469c-83bf-17f3b8669920@synchro.net

Paulo Alcantara (10):
  netfs: Advance the iterator by what a synchronous unbuffered write
    sent
  netfs: Fix the range flushed and invalidated by unbuffered O_APPEND
    writes
  netfs: Serialise unbuffered O_APPEND writes
  netfs: Invalidate the pagecache after unbuffered writes too
  smb: client: send non-cached strict writes directly to the server
  smb: client: match byte-range unlocks by lock owner
  smb: client: compare lock owners in byte-range lock conflict checks
  smb: client: add byte-range locks to the list before sending them
  smb: client: drop the byte-range lock if the VFS rejects it
  smb: client: don't drop own exclusive lock when testing for conflicts

 fs/netfs/direct_write.c   |  28 +++-
 fs/netfs/internal.h       |   6 +
 fs/netfs/locking.c        |  36 +++++
 fs/smb/client/cifsglob.h  |   4 +
 fs/smb/client/cifsproto.h |   3 +-
 fs/smb/client/file.c      | 283 +++++++++++++++++++++++++++++++++-----
 fs/smb/client/smb2file.c  |  28 ++--
 7 files changed, 338 insertions(+), 50 deletions(-)

-- 
2.56.1

