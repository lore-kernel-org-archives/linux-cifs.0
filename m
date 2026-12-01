Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159299;
	b=ufVONjtdpOymwB5LvTj9E6AIhYmeJuvj4mnwR4M36IfVoHZKDlKTCkMDdZGkCLytTFpE
	 wPg4X2BMvxqhAjaS3xhfbcLyskPY/9lRbAlTDkZ31LnJ204moSkvH0lHT+g5l23IXspcI
	 fojbojfOgaHJcUIXQwzrH+Q0dE+DBk+3mpwsFvIGpCFAwaL1LNFNqvVrcIf6yGtEDGft6
	 1eTOEmbxnuW8NkDFNLl3tbNR4+qmN/6Iqq/N18HCJK+xCI0Bexlv9JaVwwJyMcny7rCwz
	 6ikJoqf0zsgV0JUX1SQPTb2BeQuyvuewGio5z3QFGWOih3vu8g2yjpf09PVF7KNV0Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159299;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=4HfvxMjZcS/iQrIPgxQvZZpY5jL5Ra6HCX/WiPsAJOc=;
	b=F+n4quaIN+Kk1856M0pc23o+1K7KZrUiTkpPzvqickyjcjujJpibSbBN1elOHeW3hmFP
	 fWB+yom+qFEarD2sIMqPimpdL9GlJP3lf/sHIEHe4zPS815YPDWa1h9iyHNwikKjLxEIH
	 dly7GxL76gxySETstRe5A5wx1j4OZBT09lQJ8NpKPhVWblXPlh98jVoMjm1Rf10g8nCps
	 AHmqzSnKp/KQp5G/ewubASXOQEhW35VVdrHrjJlQsxTgsoETg21GY+yZtRrlsqteSoEKe
	 mj7NwpfQy8MGTNDLwdtjrpTv1j01wII0R/FVbJXBsdlq59FC4qsufPaX99+x9lv+y3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=xcjM7b8j;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE245606A31A;
	Tue,  1 Dec 2026 21:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE245606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=xcjM7b8j
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=4HfvxMjZcS/iQrIPgxQvZZpY5jL5Ra6HCX/WiPsAJOc=; b=xcjM7b8jGsRGHIImaodtFMzOTz
	8GCyzwUA8Ba9FuAlOCc+PpUdxI2UfaJcKBRe96J3+fTgpDWAYgEOWNkj8qGaUxJKJF4VVW0quyxiR
	E1VdISkXunf1qK7JZMb8oiLkXEcBQiYzEUmPYAvukxF6kFYqP9BzQ3ne6IglWYP1D/AIkCvhfLx8y
	EFY23Ud/nqOwxnj23CqRLsGWHcEz4TnVmXc7hJsl4nnvhiPLKnuB4woLxdPTvovLCTS4g3RbvnezG
	EbhZj9fUtPyKAuvgo2Zt2Th3tQLZM3oRlysMlddHG3nD5eOOl3BSwMZnGdgZjrnlGZ6spd7rEh/iJ
	2BMfrU3g==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xYV5A-00000001QNv-1Kfk;
	Tue, 01 Dec 2026 18:08:12 -0300
Message-ID: <ddbc20e638ae06ff141703327fcb23ae@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Mark Bundschuh <mkbund@amazon.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <smfrench@gmail.com>, Ronnie Sahlberg
 <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, Tom
 Talpey <tom@talpey.com>, Bharath SM <bharathsm@microsoft.com>, David
 Howells <dhowells@redhat.com>, Diego Oliva <diego@bynar.io>,
 linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
 linux-kernel@vger.kernel.org, Mark Bundschuh <mkbund@amazon.com>,
 stable@vger.kernel.org
Subject: Re: [PATCH] smb: client: handle zero DataOffset in CIFSSMBRead()
In-Reply-To: <20261201200639.339917-1-mkbund@amazon.com>
References: <20261201200639.339917-1-mkbund@amazon.com>
Date: Tue, 01 Dec 2026 18:08:11 -0300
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

Mark Bundschuh <mkbund@amazon.com> writes:

> commit 5be5bdda5863 ("smb: client: reject out-of-bounds DataOffset in
> CIFSSMBRead()") rejects any reply whose DataOffset points inside the
> READ_ANDX header, including a DataOffset of 0. Windows sends a DataOffset
> of 0 for a read at or beyond EOF, which cifs_readv_receive() and
> SMB2_read() both accept by treating the data as starting right after the
> header.
>
> Handle it the same way in CIFSSMBRead() rather than rejecting it, and
> keep the check that DataOffset + DataLength lies within the received
> response.
> ...

Applied.
