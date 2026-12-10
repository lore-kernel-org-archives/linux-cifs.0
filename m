Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912695;
	b=ZJEVCoE+D6VNFvSqgFoNE1Py88TEHnPHe3Y2kuMTZCYKZMVv6LuPGnHvzN6Ik8SJ8Yvm
	 lGqoohmyUae3G6VihwLbRI+f2T+sVDT0OkOqJ04nz5anxvYeMouwHgwCHdklDQektc0xC
	 WydcaBAXsNi1Dh1mfEDr+gZ0A3khxNoR0BBSj4hT+wreF67DOtJOJKoWiCU15zcq/xrYu
	 D61Lc2ma65oCg68U009LvwljGlSOau+xwzN0in57XXV35aXbPpiw/ge3q1J6oUVOujjTl
	 FOgDm45ZanazTe5hIsRt8WXF9jZ2HSRMglxIusBsIIZAHPrqufAzheh/6byM76U1qUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912695;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=SslduV1YfGAgN7Wimhl0v9OTDva/OkO5veBbuGKBWv4=;
	b=xEMe4krzJUcuah8O3YLYNprK7DuTz2YlK4x+pJrtj59kpxY+gcpoIuN/rbIX46FEfLek
	 cncMTuN7F11LKacQIBv9NNZNMjJucJJuEmHW5TLfR7JCHmyElYZkUcZEGb7Z8vtxqqWO4
	 GC3wLkMNpeMLgL5FaY+xnGeXX/j5ExAqa+9BMqBAmEcxLNuk/ouMblovqrBT6z+B0QBdy
	 58AGOtqKd4QVjWTE7yCyecTso/NDTi4WwjzMDaFHhBe9pWoTefWA2olop3VRDh696F7IT
	 PU1Lct1vCleQVsoM2dgaEHJ/IyubB+qpy6VUQiRKosJQSY1kaujuaFxwADEsHw9ab5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=iLObsVZK;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D253606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 14:24:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D253606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=iLObsVZK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Transfer-Encoding:MIME-Version:Message-ID:
	Date:Subject:Cc:To:From:Sender:Content-Type:Reply-To:Content-ID:
	Content-Description:In-Reply-To:References;
	bh=SslduV1YfGAgN7Wimhl0v9OTDva/OkO5veBbuGKBWv4=; b=iLObsVZKSxSQ57SpohS6JuMeY+
	ILLjTzWMo1Hkxk1g2gWGKlind6GSk3pwshAgNAcN73tOYFqFwSnUnp2qVd2Rfy6UNbp3viI7QbUcQ
	vJ0xQ8LLPjFCNdIFrW7H2zZL72Fyr06PV6Z7w/YF5Ck+8X4ob/00YrCMYeznvwoD3TdLMTj4G/zlN
	USF7x3NSNgZfLaUaMh9v/iC8x5bRMT7gMpDGMT8AXBJgO4AXxwAD0sb3nIwnCz2qrUuoMN++0OeyU
	v5WmtQYN6zKlLUQRrMAa3+87vVWcWuv4ePDaXjh/J+W2dTQntzODOt1/npfzbh2a0RB8MMpBSVkpO
	wD00R08A==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xbf4j-000000009Wk-01v9;
	Thu, 10 Dec 2026 11:24:49 -0300
From: Paulo Alcantara <pc@manguebit.org>
To: linux-cifs@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Rob Swindell <rob@synchro.net>
Subject: [PATCH 0/5] smb: client: byte-range lock and strict write fixes
Date: Thu, 10 Dec 2026 11:24:43 -0300
Message-ID: <20261210142448.733335-1-pc@manguebit.org>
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

[1] https://lore.kernel.org/r/7a4fe014-a4c8-469c-83bf-17f3b8669920@synchro.net

Paulo Alcantara (5):
  smb: client: send non-cached strict writes directly to the server
  smb: client: match byte-range unlocks by lock owner
  smb: client: compare lock owners in byte-range lock conflict checks
  smb: client: drop the byte-range lock if the VFS rejects it
  smb: client: don't drop own exclusive lock when testing for conflicts

 fs/smb/client/cifsglob.h  |   2 +
 fs/smb/client/cifsproto.h |   3 +-
 fs/smb/client/file.c      | 109 ++++++++++++++++++++++++++++++++------
 fs/smb/client/smb2file.c  |   9 +---
 4 files changed, 98 insertions(+), 25 deletions(-)

-- 
2.56.1

