Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007247;
	b=YM4qKkX9Y5Cn11xnKrJJRP01uLYJkxB8FSwUsdp++LyuyTciD3hI6CepRM/MvY982v4M
	 XvZ5gEoSm1tB5xL7vN75do1YNK+OrHxBlaAuSR0sOG4eCuu9fMUzFUn+hnf/bOapB9Rqh
	 sZSNwy9xgaWCUQi3uA5q0coZmEasyAzaQyDBSq0JCqmcQABSWOMCLNGNB2h5LtOF/S7In
	 +gL5ibuFfhjGI0YFq434fYg5ZS2WalRlsyWCiQaVB1YXPVzYcLgoSCyluh7DUrIdTAKZB
	 BIWxsR8CcYO3UqKFImOeZmvRSdBTGhmC1DCdpisX8PmfD5uy5T0Us1G2TF4qnurmMeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007247;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hgyOtx029ECclrIvfNnFenNj0mGxWoZyErhgUktpXuk=;
	b=wKCI/uFllvZ/CAm9IOvcQ/QXAjy36PdDavBJqm5ljGkDU72uOT3uAn2F9Mg9kPKlozAE
	 VI4kPAq4ZR/s8u7fC4aBn/23R2/xG4uPnZK27/STsd0niOfdHxB/XwrcQgdxXGPuYbi25
	 65zmFFHcS4iebOL7m6NWU7qgnI+JV87qWWDFUB7Tqkkk74qwcHBXbEMhBUMtspXacFwtv
	 ylTYhRTMJzqV0YjD8mGFSl5PKUSqIL2DR1Sxqsf1eW1KXr0zfBKxi1jOwS8Ff/T3sIR2+
	 xbMkBIggHL4SlOTVdYBJKMOwg6Orc4XBO4IHEycUNwhxKC9S+b4KqdEgEJLE++pSz+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4QJ5pFI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED08D606A327
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:40:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U4QJ5pFI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B77B51F01563;
	Fri, 11 Dec 2026 16:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007246;
	bh=hgyOtx029ECclrIvfNnFenNj0mGxWoZyErhgUktpXuk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=U4QJ5pFIs2USfBiLk1ouNse2JvMPjrw1qd5j6lLVo0zHxRYUC2o4OQIiwbiM+dUA8
	 hum7rjOtUAISuqQNsGjjYrdXSkvLIKQ09rDGLC4mL/XhmwrY+t4KBpXuuboAl15N5R
	 I4yr8lo58qdnMbj2EnbbkCcEYILv0lAIFZC0NuQMXrv6lZop8D+NDYlCklWgA/mDqJ
	 MFbWDVzqDs2qL0NH1g9X85VP2gKgd4qcuWnfRKhaNBznfgchESkWcyt8NWQWHujoXX
	 s9c021cWV2WIqLhlaxEvJljskC5arGuLRtl6p8mFE6OsF64tec4OOUZpLdbD8I/T+3
	 qJ8YLZiZ016iA==
Message-ID: <sashiko-outbox-263987@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 02/10] netfs: Fix the range flushed and invalidated
 by unbuffered O_APPEND writes
Reply-To: sashiko-reviews@lists.linux.dev
To: "Paulo Alcantara" <pc@manguebit.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261211162743.1077989-3-pc@manguebit.org>
References: <20261211162743.1077989-1-pc@manguebit.org>
 <20261211162743.1077989-3-pc@manguebit.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 16:40:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] netfs: dead initializer for end in netfs_unbuffered_write_iter()
--

commit ae53cb940a0fd486643f5e1637b66587e6754d34
Author: Paulo Alcantara <pc@manguebit.org>

netfs: Fix the range flushed and invalidated by unbuffered O_APPEND writes

This commit re-samples pos and end in netfs_unbuffered_write_iter() after
generic_write_checks() so that pagecache flushing and invalidation cover
the updated O_APPEND write position.

> diff --git a/fs/netfs/direct_write.c b/fs/netfs/direct_write.c
> index 67e6a4ebc2fcc..c980a473948c0 100644
> --- a/fs/netfs/direct_write.c
> +++ b/fs/netfs/direct_write.c
> @@ -359,6 +359,8 @@ ssize_t netfs_unbuffered_write_iter(struct kiocb *ioc=
b, struct iov_iter *from)
>  	ret =3D generic_write_checks(iocb, from);
>  	if (ret <=3D 0)
>  		goto out;
> +	pos =3D iocb->ki_pos;
> +	end =3D pos + iov_iter_count(from) - 1;

[Severity: Low]
Does this leave the initial assignment to end at the top of
netfs_unbuffered_write_iter() as a dead store?  end is not read before
generic_write_checks(), so dropping the initializer from the declaration
avoids the duplicate calculation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211162743.1077=
989-1-pc@manguebit.org?part=3D2
