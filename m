Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034311;
	b=NIxXXpOrH673BSgx3xSCa6S4Ock2eO5RbHZKd/VTDzz/Uej5UndMDWNQfuRVkbJcKEL7
	 nSEH/av6ivw2pwcHMdo1XbEwa0h2Yv0PIkryo0/gaZl35bTs+P3+tBuIo9R+S9OTWEqjW
	 skoVwTYjk6J/6oGcZp6QaIk2I4oQbu6owC1lAAtQrdTfnrBWcjmNh4z0AQjFGiT7pyU80
	 ot3uleWq3ix7eH/Q8JX3CnbICrcJoCsN27RnZPnsZVo2YmEHULkAwVrlD7rtu+9WlBYrT
	 ebmilpnwzxQAjInFw1H+x3wmVwC4wDjLvl4BgWcXuilsPcVHQP02CBLmhGFOK0b4LcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034311;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=0lRsYKtMsQGmPoRePbkZbK3158U1ERNVwtYHy1y9Q0o=;
	b=1VaxE+wrmZBEdFpbc4HpOrws0VRFsHzeTxg18rIYGadtXvHxCSv+tLvD2OeGJGqzv+YH
	 ENlL54vatKDg65AjsHmVr0+qIM7b8C7LWH60jjrA1nHDCUTDH2cvgendNjc2joDtvIu58
	 UD0LbjKhtOC48O1CvXqK7xzcLUrgfAPwgV/eEvpJUQeAXGcikD5Q5aBJ5qTTGyD0fUrJ4
	 02sdu5PhiVjfD9osBnUL8il6gBO5Zmr0IJmysXGI1JvHKcGxZrqJm01c3ZFMMshXRpk9o
	 Bnjm182X/SrLjokLnn/o8GsyVsNCjHBx9h/UoGVSrPnxPxf+KfZ04ivyiWfyTPJXMng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=KQj9UJoV;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27607606A31A;
	Sat, 12 Dec 2026 00:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27607606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=KQj9UJoV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=0lRsYKtMsQGmPoRePbkZbK3158U1ERNVwtYHy1y9Q0o=; b=KQj9UJoVrEWpTEHczAmgYDZ9wt
	9QFThyll5BjvfdNOS8x02kc2F57Rxferq4h7684ZJtIcaaJbieLg1Am8YzJdNGYy8d0KZpVhZvM6i
	rSj47F2mqrSwoWrnw2pNZFeoVd5PBDkBYjOVv0Ykf8/pStBWzGb6kx1DwJ/skHOU2Th91R3TtypeW
	Fxz1O1QSsGDd7gtNVBudgnrHKmqZaIZKuGV1Og6jFJTXMZwnyAHNGLmjumzGMgzLTwFgBKxiDCHP9
	skRtbtTiPbuhCqGHHWbHa4H4EzF26PeOE7x0lvTK3drfGMGR9091eaeISurVLW6ix3SbBbVWz41Bf
	dFmRSw0Q==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcAiL-00000000IZc-2fmr;
	Fri, 11 Dec 2026 21:11:49 -0300
Message-ID: <559bed94fcb0d6a91ca342561b2d017c@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Peter Graham <petegeeg@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v2] smb: client: apply traditional oplock breaks on SMB3
 connections
In-Reply-To: <20261209212447.ee02da59030d9d13@gmail.com>
References: <20261209212447.ee02da59030d9d13@gmail.com>
Date: Fri, 11 Dec 2026 21:11:49 -0300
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

"Peter Graham" <petegeeg@gmail.com> writes:

> On SMB 3.x mounts, the client ignores traditional (non-lease) oplock
> breaks.  smb2_is_valid_oplock_break() passes epoch 0 for them, and
> smb3_downgrade_oplock() only applies a break with a newer epoch, so the
> cached oplock level is never lowered.  With a server that grants
> oplocks (ksmbd by default, or Samba with "smb2 leases = no"), reads
> return stale data after another client writes, and a later local write
> can overwrite that client's data on the server.
>
> Apply a break with epoch 0 unconditionally, as smb2_downgrade_oplock()
> does.  This covers traditional oplock breaks and lease breaks sent
> without an epoch.  Apply it as an oplock level, which clears
> cinode->lease_granted, unless the server supports leasing and the inode
> holds a lease, so later opens do not ask a server without leasing for a
> lease.  Breaks with a nonzero epoch keep the ordering check, and an
> epoch-0 break leaves cinode->epoch unchanged, so later v2 lease breaks
> are still ordered.
> ...

Applied.
