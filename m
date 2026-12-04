Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796394239;
	b=dhER1w1c6Gdm58RXo7mfYnTRI7nYkYK0W4POAl1VFdzWvn9hP82OuIHx1pOZNEP4g0wa
	 zQJkgvw4boLDBtKBrqK0nTz7y5Yx+wLu/drK/l5ypWlmHn6MClbAgJLe3sAEGxbG+a/uE
	 GT+EPUhYkPFBtPQ+DT9sYSAV5pz2l6fBW06q4+58NtTXf5+eZp0m3sJ9tsUPgjxnxFeqC
	 mknMHA5IHGybvkAty53nHxsid4zaEwt3Xdt6dZixM9+mpXpEJ+nyBnEsw7vaVLgSFJss4
	 tC69vO49I5+HUF/ruOpX/e1xmGI55qEI3BbNdNifvyLTcUrG9+TihjjXvnMkcmJU34A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796394239;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=MQN1V3eBzCzOu8KwHIt+zWZGRAhzV+EQ0gPu+gFLg3U=;
	b=eIc2cuntd/n6mW2dkBhqaKxeaxJ27l68gXhYV5Z1UJK1Bxjq4LtjZen3U302RXF2zD7M
	 x4baahgsUll+htA8PiQqxDHD4R1kWk8wq3DmiDZHGyoPVlCUK+HaxctZWgoxJIjozyRBp
	 pa/nqbDVM9tfE0H/pOrGAad66+x3ifHJTs0Fn+W+PVyUFv6HU/sS8OXqUiS01oSVJ/JBA
	 2K8nmr82rm/Te3zKppNa8O8gwWvgPNPvJqRHjNC3jESm4UnDJrKtjcaRT5zhL4VegtH80
	 f4qdEztrRAeKy2VKJulHmoBTDWuk2blkTyo979mg+GdN4d2YFyW/6pKYnbDb6VJ/7/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=gdcFllLi;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EECB606A330
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 14:23:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EECB606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=gdcFllLi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=MQN1V3eBzCzOu8KwHIt+zWZGRAhzV+EQ0gPu+gFLg3U=; b=gdcFllLi6g6tzTlKRICS3HEuCR
	mqxDEkN3yvSCXLqpy2CG8GFezYwM7oCUmdR3vrBzhkpBO16tX0qwW9EYJwzw7T5YTg72fbG7l5yVe
	JPQgZi7j4WeiVcoibcDTFFlDRxR2/rkiJwvoEnqEEzJVHjxLjtFvcv/biru13ryA/AJzSwgYe+7pe
	2igNga2aBSMzFqpVRa/PPcj58joF0gVLN0FkB54fApOFbsHIEU+NBB8h7HYgkuKn4vY0zsiHtgt3p
	9QLkzyrTPjgJyF4muR7f3AJGB13zUIOjrIgcqwGTNS/6MeMlzIvuSOSL9MvhhgpT21p4YjvAFBLmO
	WG+tuwSw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xZUCU-00000001gbO-1pDm;
	Fri, 04 Dec 2026 11:23:50 -0300
Message-ID: <d752ba79548051ae2c2e3cc0069a3676@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
 linux-cifs@vger.kernel.org
Cc: linkinjeon@kernel.org, ematsumiya@suse.de
Subject: Re: [PATCH] smb: compress: fix LZ77 match length on big-endian
In-Reply-To: <20261203215013.32005-1-mike.michalo@gmail.com>
References: <20261203215013.32005-1-mike.michalo@gmail.com>
Date: Fri, 04 Dec 2026 11:23:50 -0300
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

Michail Andreas Michalopoulos <mike.michalo@gmail.com> writes:

> lz77_match_len() XORs two 64-bit words read with get_unaligned() and
> takes count_trailing_zeros(diff) >> 3 as the number of equal leading
> bytes. That is only right when the words are read little-endian. On a
> big-endian machine the lowest bits hold the last byte of the word, so
> the result counts equal bytes from the wrong end and can be longer or
> shorter than the real match.
>
> A longer result makes the compressor emit a match that is not in the
> data. A shorter one is worse. smb_lz77_compress() only checks that the
> first four bytes match, so when one of bytes 4-7 differs,
> lz77_match_len() can return 0, 1 or 2, and lz77_encode_match() computes
> len - 3, which wraps. A length of 0 leaves @srcp where it is, the next
> lookup finds that same position, and the rest of the input is encoded
> as one match at distance 0. A length of 1 or 2 is encoded in 9 or 10
> bytes while the input advances by 1 or 2 bytes. The main loop does not
> check @dstp against the end of the buffer, because
> smb_lz77_compressed_alloc_size() is meant to cover the worst case, so
> input that hits this often writes far past the buffer.
>
> ksmbd compresses READ responses, SMB2 header included, for any client
> that negotiates LZ77 and sets SMB2_READFLAG_REQUEST_COMPRESSED. On a
> big-endian server the header alone usually produces such a match, and
> the response does not decompress to the file data. Most of the header
> fields involved are copied from the request, so a user who can write a
> file can choose them so that the compressor reaches the file data and
> overflows a kernel heap buffer. The SMB client compresses WRITE data
> with the same code.
>
> Read the words little-endian. Little-endian builds are unchanged.
> ...

Applied.
