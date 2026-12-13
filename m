Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178534;
	b=HuFpc6+BeVeXs8otcZ5fofva+ooxQur/x/aGF6QZQPu255pzgoGf6jnFpDAkPIxOP/z0
	 Gia7IeMElwNd9itsUAPtKFvMqjc19Iw3zbgZwcw2btKdXyWjay12MKjX2Oa3HY/uyWnqe
	 zao+rjp7bWGbFl/0I43qkz+37XOlGwb4BXwLNOuQ59ka5N7zEIWl7/yya2gKiHr8l29tU
	 f9is6NhUuILdA0ozmKYiryxuikHzfkp5C1q2jGWKDkhh4H2DXiARkPlxQkPPbywVGqKq6
	 c53mJjMX+uctze056p5AcxL31Fy4I4ymWL0IpaaIDZUmyKjORjWJKXRaYjah7h/J3Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178534;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rgO7EJ8bRT0MgqL/zfnx07cVGSqIk104FdyuQiEPELE=;
	b=Ay0H72GUtfJYfPg+FARHgYvtd0anPbXoxkUzq3odTQkjHbkj/N2xCDsEzSzzpWpegjGU
	 s94lMtn/z9i/H4TUU3Tcgoln89iEKAO7LSq/VzwTnlvGdW8dRmfCklnWOO6548PN6cdjZ
	 +3Qrw8n0T9wjvzEXhAYUkt3TKCAWZTPdSXTAHSoSMFus8iOu3KC5z+p6h2AR85fHmDulX
	 dVIXH1zrMVmQ2/Rv+iYLzEq6dP0v5zIDTdugm6Ai9jiqThP4b1PmI+Qm7k7mzhjwnmh8o
	 aBAmXwnfZ2FtulamGSxfVgqvhog7omg5aghatQrGmD9S7yDSp+R8qDO/kp13DcmjD1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=31HZMwHF;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25EFE60A262F;
	Sun, 13 Dec 2026 16:15:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25EFE60A262F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=31HZMwHF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=rgO7EJ8bRT0MgqL/zfnx07cVGSqIk104FdyuQiEPELE=; b=31HZMwHF9K5cNFCRKtgN50W+Jg
	NEwVazGzI7MbCDsBOqWZtDk6K/JpEljUrZztmOCrz0O6W7m4F+dGhJCV5X5v+JSmH0rMjbbbE6v4S
	PUwb7m105N+Zqo2dFmiZs6efcUttk8mThi5nZusMiunCb7JoMyi/J7/W2Dfq/9SAqj+tnm/W8vIt2
	a5zB0KfzWBNWyt8ydoqUmDqfLRJE2djdj0iSDvGgZw5Ho4Af3TAYmnjv/zOsEJTfwO58gKfZbrfs9
	xOocf3CQbUMJi2aIRxHCzmwcZeNQSdGYVxVQX1bIw2RlA3ybUd1W5rfdJJ9T39a18jTbCxYX4Ye7p
	yI9APsLQ==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcmEK-00000000PPv-3uTr;
	Sun, 13 Dec 2026 13:15:20 -0300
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
Subject: [PATCH v5 00/12] smb: client: byte-range lock and strict write fixes
Date: Sun, 13 Dec 2026 13:15:08 -0300
Message-ID: <20261213161520.1603884-1-pc@manguebit.org>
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

Patch 7 fixes EIO/EACCES and lost writes with cache=strict when several
processes write byte-range locked regions of a file without an oplock or
lease.  Since the switch to netfslib, such writes go through the page
cache and get written back as larger ranges, overlapping regions locked
by other handles.  It now sends the write straight to the server, as
before the switch, through netfs_unbuffered_write_iter().

Patches 1-5 are netfs fixes that the strict write then relies on, and
that also matter for cache=none and O_DIRECT on cifs, 9p and afs:

- advance the iterator by what a synchronous unbuffered write sent, so a
  short write can be retried;
- flush and invalidate the range the data actually lands in for O_APPEND;
- serialise unbuffered O_APPEND writes, which otherwise race on the file
  size and overwrite each other;
- count every unbuffered write as direct I/O before dispatching it, so
  buffered I/O waits for one still in flight;
- invalidate the pagecache after any unbuffered write, not only O_DIRECT,
  so mmap doesn't keep showing stale data.

Patch 6 makes cifs copy the payload of each signed unbuffered write
subrequest before signing it, so that the caller can't change it between
signing and sending (or compressing) it.

Patches 8-12 fix the client's byte-range lock tracking:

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

Changes in v5:
- patch 6: copy into a folio queue allocated with GFP_NOFS, as done for
  encrypted requests, and free it once the request has been sent
- patch 9: only let locks stack within the same process
- patch 10: don't retry a blocking lock that was denied for another
  reason than a conflicting lock; break a read oplock before each retry;
  have waiters poll for a pending lock rather than queue on it
- patch 11: read the open generation under fh_mutex when pushing locks
  too, and don't push or wait for the mutex of an invalid handle, whose
  reopen may be waiting for the break that pushes its locks; drop a lock
  that can't be released once the server reports the range as not locked
  or the open that held it is gone, so it no longer keeps read oplocks
  off; don't trust a rejected lock while the handle is invalid; map
  STATUS_RANGE_NOT_LOCKED to -ENOLCK, so a failed unlock returns -ENOLCK
  rather than -EIO
- patch 12: hold lock_sem across the test and the probe; probe if the
  handle was invalidated

Changes in v4:
- patch 1: add the missing Fixes: tag
- patch 2: drop the dead initialiser of end
- patch 3: drop the note on racing with an extending async write, now
  handled by patch 4
- new patch 4: count unbuffered writes in i_dio_count before dispatching
  them, so an async one can't be overtaken by later buffered I/O, and
  have O_APPEND writes wait for those in flight
- new patch 6: copy signed unbuffered writes in cifs, per subrequest,
  sized by the credits obtained for it (David)
- patch 7: check the read cache again after the write, so a lease
  granted meanwhile still invalidates it; leave a queued write to netfs;
  wait for unbuffered writes in flight before changing the file size
- patch 9: let a shared flock lock and a POSIX/OFD lock of the same
  process stack again
- patch 10: let pending locks conflict on any overlap; wake only the
  waiters that can proceed; poll for blocking locks instead of letting
  the server queue them
- patch 11: track which open each lock was granted through; send locks
  and unlocks under fh_mutex; keep a lock that can't be released until
  its owner unlocks or retakes it, or the open goes away
- patch 12: probe the server unless the lock is held by the current open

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

Paulo Alcantara (12):
  netfs: Advance the iterator by what a synchronous unbuffered write
    sent
  netfs: Fix the range flushed and invalidated by unbuffered O_APPEND
    writes
  netfs: Serialise unbuffered O_APPEND writes
  netfs: Count unbuffered writes as direct I/O before dispatching them
  netfs: Invalidate the pagecache after unbuffered writes too
  smb: client: copy signed unbuffered writes before sending them
  smb: client: send non-cached strict writes directly to the server
  smb: client: match byte-range unlocks by lock owner
  smb: client: compare lock owners in byte-range lock conflict checks
  smb: client: add byte-range locks to the list before sending them
  smb: client: drop the byte-range lock if the VFS rejects it
  smb: client: don't drop own exclusive lock when testing for conflicts

 fs/netfs/direct_write.c    |  33 ++-
 fs/netfs/internal.h        |   6 +
 fs/netfs/locking.c         |  38 +++
 fs/smb/client/cifsglob.h   |  16 +-
 fs/smb/client/cifsproto.h  |   6 +-
 fs/smb/client/cifssmb.c    |  38 ++-
 fs/smb/client/file.c       | 537 ++++++++++++++++++++++++++++++++-----
 fs/smb/client/inode.c      |   6 +
 fs/smb/client/smb2file.c   |  49 ++--
 fs/smb/client/smb2ops.c    |   4 +-
 fs/smb/client/smb2pdu.c    |  25 +-
 fs/smb/common/smb2status.h |   2 +-
 12 files changed, 653 insertions(+), 107 deletions(-)

-- 
2.56.1

