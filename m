Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075942;
	b=emdE/BGwh13YDKvoZDuNqWvJGL4gNwlIZmg/788gy96RM+m4/2aKizhryVsPlhKh9I/z
	 9rsYLrOOcJQxYmxxWBy42MX82+0qfQSNtzM+wGTd2+9oPFLB63CG0WPDYIRWVDJ9AOulj
	 rIkXbPFyYk2d9HAKlMx8i+U7nxCrJIMsnWc3IUpuSnn5cLtvX7qqs7tGN1k47Ul5XXDwp
	 qfWjxi4leRWEWci6Bt5Eb34Sf9na5YzzqISMSavAm89iCS1wsHVxsgaMtC6Hx+7UUvvCi
	 MkKzaly/XVWuUrf8L9lZqUyTuVyjZkhLjE0fnE+AcacwxAq0Fu4wL4tWwziCDGKcvXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7NVpUvVnsI53MutuQNA2QXI4N+LMrBdjEf529IkfSWs=;
	b=ipcHtNia7hJIYQFQhIkuv10VD+5D/GL+Z9Ndc+XfkpM6w0xta3SFdrZe8dXwgiIDUsQW
	 qXuUUGDFaAuKrIA5zEPVM7RkrrqiGxDd0VsbqGqL5jWTmgDZiElf0vY9jz5ed5ej57tUT
	 KVg03G/ssMAiSnIPSX/YT7WwXoxZHJtgrC7svJ7Va2vI/6fUTXt9NQ1fNbhZlIn30sG3n
	 49OIZcPaf7pykgKLCOQvXZEJFz8NC+MhE7FAsIEGEgwvgYeYFpmmO+29ksVFCqwzyCREa
	 kWf/WgO5v4l08UWu6jzH9HqQD5yOwxKI236Ni/pMY5JEl4sJ8Eh4giqYo421ts+qlDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSvEnc2H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E7A3606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eSvEnc2H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9A381F000DD;
	Thu, 24 Dec 2026 01:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075942;
	bh=7NVpUvVnsI53MutuQNA2QXI4N+LMrBdjEf529IkfSWs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eSvEnc2HfEFlKBshc4WUzB+zKKlKBOzHZwdx8gEt9/B4ZvSfRBdcLTv6Qp4K+UAZj
	 AV00JnaNIQG5SO6hF31Ee6QS8PX7deiq/1tMNwCqa+nSis906Yxxm0Cgn29xYXtazL
	 vMVA49nkMwCUgUzM4dQmywyXcXAfxutL2p/UeCN7lfu4Iv9NXf05SlmXusDbMJJG/N
	 TfSU6gjUe9Z3c2lmfdYPnE9jQ/nokXWz89+VH/b2XKWMBeKcjbSGn1/TW0SxwcuhuF
	 ltU04DO/8RL1BCj8AgTmOlmQsUthYY9jQj/a589LquT+83y42RQ+xhWbF9ms9rkbQD
	 Z412ZTSgDeRlA==
Message-ID: <sashiko-outbox-286714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: charge RDMA writes for the data they transfer
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224011916.730-1-choam2426@78researchlab.com>
References: <20261224011916.730-1-choam2426@78researchlab.com>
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
Date: Thu, 24 Dec 2026 01:32:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: RDMA write credit check exceeds MS-SMB2 and risks
  breaking clients
--

commit 41d2c81b013feacd4b0db69cb1fa065fe8a8bf56
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: charge RDMA writes for the data they transfer

This commit updates smb2_write_req_len() to return RemainingBytes when
Length is zero on RDMA channels, so credit validation charges RDMA writes
for their transfer size.

> diff --git a/fs/smb/server/smb2misc.c b/fs/smb/server/smb2misc.c
> index 4103a33e6f845..5aa7d049fdefb 100644
> --- a/fs/smb/server/smb2misc.c
> +++ b/fs/smb/server/smb2misc.c
> @@ -281,6 +281,17 @@ static inline int smb2_read_req_len(struct smb2_read=
_req *h)
> =20
>  static inline int smb2_write_req_len(struct smb2_write_req *h)
>  {
> +	/*
> +	 * An RDMA write has Length =3D=3D 0 and the size of the data that the
> +	 * server reads from the client in RemainingBytes. A write with data
> +	 * inline is charged for Length, whatever Channel says.
> +	 */
> +	if (!h->Length &&
> +	    (h->Channel =3D=3D SMB2_CHANNEL_RDMA_V1 ||
> +	     h->Channel =3D=3D SMB2_CHANNEL_RDMA_V1_INVALIDATE ||
> +	     h->Channel =3D=3D SMB2_CHANNEL_RDMA_TRANSFORM))
> +		return le32_to_cpu(h->RemainingBytes);

[Severity: Medium]
Can returning RemainingBytes here break spec-compliant SMB Direct clients?

Per MS-SMB2 3.2.4.7 and 3.3.5.13, CreditCharge for an SMB2 write is computed
and validated from Length, which is 0 for RDMA writes.  With this change,
smb2_validate_credit_charge() rejects any RDMA write larger than 64 KiB with
STATUS_INVALID_PARAMETER if a client sends CreditCharge 1.

Windows and other third-party SMB Direct client behavior has not been
verified yet, so this carries a protocol compatibility regression risk,
especially with Cc: stable@vger.kernel.org.

If supported clients send CreditCharge 1 for large RDMA writes, bounding
total in-flight buffer bytes across the kvzalloc() to kvfree() lifetime in
smb2_write_rdma() would prevent the OOM without exceeding MS-SMB2 wire
credit validation.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224011916.730-=
1-choam2426@78researchlab.com?part=3D1
