Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034406;
	b=N3zIug5vf/O65d5c3xxrz4fxiUYqh9C79Pcox5oWRXtsBpwhbqN3INW2TszeV3QD1iwn
	 VfEztX9wjJh4xoguU4EkFmgeDNY+ZF6EsTznKqIDryPsaAClB+HeA7wLimhmnhaOJ09+R
	 2O36/NwWy6Iaq4WP94EOe9C+ayy1baxYNzIoMKKxr2Vq1zjnUPHnvCDylD7kGp5N7abF9
	 12iXH5vZNklFcFr63lYFWS+Kk+Wgmo2k2XpUR/7cx2Chqmz3Lo43xTtktlXwssiQTt0G/
	 7gq5XkdgqmLXyaySjjHwC/PJIbZJZpBQrxsNsRYrqXq6BZcPxUPOeP8NgpDLgHrpLNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034406;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=FrXnhqLhEMIE0HdyimVaKiD6Txt3SDpv9U/2NpqYXpM=;
	b=We+FdIJknCnvURVfSp0NSVFl2y86wKa6hntBvlhD+roOkvMz+wS28kOMnWPfAp0lK6dH
	 j/WSc3hXc9Fa82KZoAsVxlO4cOT/dbNwUwbmc/HFvrotBCpFZl7Lg9WUTHF5bhVLuax7O
	 3yRTzP7DOCxdlnc0FnKD0Ci6LNWHGdNExuoCAOKG2Pq94KaCD5Nr++/8gzIDkhW1Z1Y7X
	 nGnZmrH90dgYA0uCHOqgxKEDpLd3e6tadWvuZZBiZ2AdnOpAWSidr2LEh++W7V3wAo64x
	 gUw1RnUmQKU2QtmeJzDnOmyjqNvV5Kw8VpKWB9G45UjxuD5k8mgYch6PSdFtIKmTwoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=SbV3oL7+;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC9A2606A31A;
	Sat, 12 Dec 2026 00:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC9A2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=SbV3oL7+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=FrXnhqLhEMIE0HdyimVaKiD6Txt3SDpv9U/2NpqYXpM=; b=SbV3oL7+fwIOQFmG2jJbqHsDR1
	NMgg3jrDEZhTNl2a9M0L5GrWXz8f/ifhc7hGGt61ausDx7yscsshL+bcySJJPM+xrBRXyD7TiIPBA
	6JWnoHfzfVfZ030Kg4C2oCKfCKApDCwR+EbphpDybWvBS0pOkgw1t0dQOi0fIY3VCQao5t7NfIprb
	Fa2eX4t6HJS7A1N/12IrythlvlTCE303taPoTlzxpf1/0yv117UHjVvtcfkONxZzLcdtsTR6EKXdR
	Y3u5wQleFAY2i9DdSzEeqTdcKkUKpjAX/YNId+jlqqmaappXM30ISOemGiagoCO+ZOL/KxHdyM4pE
	C1C2y9+w==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcAjo-00000000Ia6-45iP;
	Fri, 11 Dec 2026 21:13:20 -0300
Message-ID: <e5402c954e040f339c9a5d95a1c4a7c6@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Mark Syms <mark.syms@citrix.com>, stable@vger.kernel.org
Cc: Mark Syms <mark.syms@citrix.com>, linux-cifs@vger.kernel.org, Steve
 French <sfrench@samba.org>, Paulo Alcantara <pc@manguebit.com>, David
 Howells <dhowells@redhat.com>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Sasha Levin <sashal@kernel.org>
Subject: Re: [PATCH v2 6.6.y] smb: client: don't truncate the file when
 punching a hole
In-Reply-To: <20261207092125.61137-1-mark.syms@citrix.com>
References: <20261204103838.830548-1-mark.syms@citrix.com>
 <20261207092125.61137-1-mark.syms@citrix.com>
Date: Fri, 11 Dec 2026 21:13:20 -0300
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

Mark Syms <mark.syms@citrix.com> writes:

> After the hole is zeroed, smb3_punch_hole() moves the server's EOF out to
> cover dirty data whose size update the local hole punch dropped, and
> decides whether to from the netfs remote_i_size. In 6.6, cifs tracks the
> server's EOF in cifsi->server_eof and never initialises or maintains
> remote_i_size; only this function writes it. So the "extension" sets the
> EOF from a meaningless value, and for a file larger than the hole's end
> it truncates the file there:
>
> 	truncate -s 64M f; fallocate -p -o 1M -l 512k f	-> 1572864 bytes
>
> qemu passes guest discards through as punch holes, so a guest's first
> discard cuts its image short and every block allocated above the hole is
> lost.
>
> The extension has nothing left to protect: commit 216e46958605
> ("smb/client: flush dirty data before punching a hole") writes the dirty
> data in the range back before the page cache is dropped, so any size
> change it carries reaches the server first, and dirty data beyond the
> hole is left for writeback to extend the file as usual. Remove it.
>
> Only 6.6.y needs this. The extension came with the 6.6.49 backport of
> commit 416871f4fb84 ("cifs: Fix FALLOC_FL_PUNCH_HOLE support"), which
> upstream builds on commit 966cc171c8be ("cifs: Share server EOF pos with
> netfslib"). That commit made remote_i_size the maintained server EOF, so
> mainline is correct. It was never taken into 6.6.y.
>
> Fixes: 288d398df80c ("cifs: Fix FALLOC_FL_PUNCH_HOLE support")
> Assisted-by: Claude:claude-opus-5-5 checkpatch
> Signed-off-by: Mark Syms <mark.syms@citrix.com>

Acked-by: Paulo Alcantara <pc@manguebit.org>
