Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087978;
	b=AyIU4oqF/GiSKMciJEBP+AzSBNFXYr+odHKqARTYNdSEZaLCSu2wuRYoO4PYMuEfn7k2
	 0oSh4sIXGw/LjGmsVno6isKYW6YiKXXeU06o22godWuiZJekceuNn6LEEWmHrhIGnukJV
	 lz65lVrzxa8PVSUNVepgYtVr5nNyHTM16d2sAqS0MzfmayxmniBQ3rDYfjxGs6muHO0tU
	 DtvuDvJd+OAnVox3O39RqY0s1GpdT84omC09Ta/ZUK/65ilQ9jFvLYugyNyq371xbzeEU
	 STPv+s5OVpWFWA50cZT0TjXTuwSPmoLGC2r72+yWPIDYyepPYig1JmbNWvMchcLsJiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087978;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=KewuBFC9Ipc8IiBPkTKtzu7YDGoeoSQ+pEAGYHk+cmU=;
	b=3EPiyjWO3orYJz5251jx/cbAIHOKHFLWQp2HJdXDU2tpMtw8ZGKrXIGoSTrYNjbJ9kjL
	 x29WOvCoaUQHkkuNYnEOkFq+XPY9Ar2ZKZHjlZzVknUZOdeE2ImmuSWYHpHgjvy4R9eD3
	 lrQriKgV/lNJoFtb8pia+YWBECK/3IMH0cvchSref1jy43fHGPnLnqQpaTQi+EfrH5EBT
	 lXiHcd53Ana3j5QyLiNE3ylA+uZm1GyQP4G/eb0Q3Pou4XurMWzqs8YZbakVLnc7iuBEz
	 qnSlnoaQK6FvWomCxHnbbdu/3PyaMJquGztYhZcdSeRNAOlxH+UB49rvhfMpLj4A0DA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b="7dj/PKRD";
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF24606A31D;
	Sat, 12 Dec 2026 15:06:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FF24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=7dj/PKRD
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=KewuBFC9Ipc8IiBPkTKtzu7YDGoeoSQ+pEAGYHk+cmU=; b=7dj/PKRDnL9kPUzzIB55DDrG40
	R2DF1Abm+Xk5wXD9E0Qk2SI5NboLdaujxmi5Qj5HR726cKMm6g/Jn7lfIVS0ZL0z4BBvWD2RdD0K8
	zngfynot4DerjG1YtfQBeds9H0TfJ1Moo8tZaDTn1LwONR32QPkcLo/xGTQv/tNGgctmlVsUKG+qr
	Ck3TcHxAR0haJwePJyPjQnGpWsAgLV1HQA5iAIjFZe1OL4XKnACziRRWfbATNB0EurYxzti7bRL+t
	mUwHN3G4yPptKf8YDq2CSKNBwjN+XrHxw2uNRCILmPcbkrtsIl4MWtF8JmGUUb8Yb6IapziLudp+c
	2pob23vw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcOfq-00000000KwF-3MEo;
	Sat, 12 Dec 2026 12:06:10 -0300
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
Subject: [PATCH v4 00/12] smb: client: byte-range lock and strict write fixes
Date: Sat, 12 Dec 2026 12:05:58 -0300
Message-ID: <20261212150610.1422288-1-pc@manguebit.org>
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

 fs/netfs/direct_write.c   |  33 ++-
 fs/netfs/internal.h       |   6 +
 fs/netfs/locking.c        |  38 +++
 fs/smb/client/cifsglob.h  |  13 ++
 fs/smb/client/cifsproto.h |   5 +-
 fs/smb/client/cifssmb.c   |   7 +-
 fs/smb/client/file.c      | 476 ++++++++++++++++++++++++++++++++++----
 fs/smb/client/inode.c     |   6 +
 fs/smb/client/smb2file.c  |  34 ++-
 fs/smb/client/smb2pdu.c   |   7 +
 10 files changed, 564 insertions(+), 61 deletions(-)

-- 
2.56.1

