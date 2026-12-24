Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138566;
	b=LGBJjbmAADzRdKhUe//JgJm6GDx4RJCDLQK1kDcTp6FTHx7699WSUXeyc61teX7lwseD
	 qrPJdPs7GrLoT+Bm71fercJ585vB9NmmZQOEBRga8nIaMm1oFwX83T0X0x0hilOPy9VjY
	 Vq/WM6p36o96Y2Cq/XNh4uiRdzwt6n1IUlPLYHkZfjE+IkaCqGIGbPdBmwiQcDzmd7lkk
	 OOKj4Sru7+wpwSXo3THRGaLzENT/6BHGAYtJorwfihrNP/nfaT7CSSL87Ji4vzS60Fqy2
	 +l/q0irbAsKlkBJ6oEulhWkO4Cxk5pj9k7J+4MzBxLlrzffDk4RITBPYVgm2ZyByCcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138566;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kYpk3qVSzdi/RDvECC3ToxmwGSmSqtRrgcpYMq/mDvs=;
	b=OGxwk+RwrklpVrY9ffT9+IiRvIPqU4joj5a/ZUD5HEkR7yqLyP887Urd4tvomXyzoXun
	 oz/ZK/EIPkVwQdHBSSMnRIZmAn4t+A6X2e2ICvg6qtA3PFlq8LFMD+R2n5ZM5OGnzqeSr
	 Bst+CIUsNhZ5+QPIEOBU2aWD4AUAQ780VfGoRKOXV8+NQDh42RXB+/xiqY+S4BYCWYBQ5
	 yKxRGFcWNOHg7kgv8j77l0zTGe3W9iaO54R6sFo4xKdBdRAv5PeiA8Ggc/zk8Mv6crXlF
	 ZBn6jNhOf/5WGmC413XXVAFhRNEPalKy/TU+Vjij9d+HYAh0tw37mavyqfmJcP4r5yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQXDsBje;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F96606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 18:56:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQXDsBje
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 595B81F000D9;
	Thu, 24 Dec 2026 18:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798138565;
	bh=kYpk3qVSzdi/RDvECC3ToxmwGSmSqtRrgcpYMq/mDvs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=hQXDsBjefxYIqUA0ngX9tjlkdp4hfbG1LkDO+Z5uITX91C2JmU4EjgY9gReK66aD6
	 gGAbvzzU1uVllhJL+12lII0UnNzXsv9zCXK3GEidK2lvKNTgqv+qncuw/iQWdBIiNs
	 zuCQAf9rgnR1/Kn96xrtTDzEG4nQD9z0tVs8mO/GutGdyy1qAT4TGNrPXmcPI10ayp
	 N6M8IRx4rgjappnqTcOFysrNXkDll1I7J3bGR4IgZWymcjRYaI+bXywvRveCmhKUiG
	 QR3I1UYRuvlNrfQHNIO6gSXszlHIO6AN+ECejShQPwbmT13W+ySGoAAOOhXww50sgE
	 t0h0+I9+m4t0A==
Message-ID: <sashiko-outbox-287608@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: check the length of RDMA read responses
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?S3VzaGFsIEtoZW1rYSAoT3BlblNlYyk=?= <security@opensec.in>, linux-cifs@vger.kernel.org
In-Reply-To: <20261224184022.251474-1-security@opensec.in>
References: <20261224184022.251474-1-security@opensec.in>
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
Date: Thu, 24 Dec 2026 18:56:04 +0000

> On an SMB Direct mount, the client believes any length that the server
> puts into a read response, even if it is larger than the request.
>=20
> For a read done with an MR, cifs_readv_receive() takes the length from
> the DataRemaining field. The bounds check that follows only covers data
> inside the response itself, so the length is added to the subrequest
> unchecked. netfs then marks folios as read that belong to later
> requests, although those requests are still in flight.
>=20
> These folios can be dropped from the page cache and reused while the
> server can still write to them by RDMA. The false length can also crash
> netfs_read_collection_worker() when it retries a read.
>=20
> Fail the read if the server reports more data than was asked for.
>=20
> Reproduced with an unmodified client on mainline, over software RDMA
> (rxe), against a ksmbd server changed to send a false length. Data from
> the server ended up in 512 private pages of another process on the
> client. In a second test, with rsize=3D65536 and rasize=3D16777216, the
> client hit a general protection fault in iov_iter_revert().
>=20
> With this patch, both reads fail with an I/O error, no private page
> changes and there is no crash. A normal file still reads correctly. It
> was not tested on RDMA hardware.
>=20
> Fixes: 74dcf418fe34 ("CIFS: SMBD: Read correct returned data length for R=
DMA write (SMB read) I/O")
> Cc: stable@vger.kernel.org
> Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224184022.2514=
74-1-security@opensec.in?part=3D1
