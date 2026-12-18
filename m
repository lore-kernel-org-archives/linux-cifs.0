Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597975;
	b=pWouKxKqrU7JQxoTdmENWF1Ut4xqOYnDMxXF+QatHq/pd9yhW23P04fh/4T0RqTAW0/G
	 sW0BEhowJGHXRNGmxmTWXK8R0SbQq6NpLbdtA2qdCMsgPVNCzYQHpseicIf4FtlLPuCKt
	 ET+rZiKCNFZMirPJdZr0SCCgg/T/MvWk3h1ys2I4Y4dRLjaziUm/4OgIXAufMKM5flPYS
	 htc4OdRLdsfP/DLQJnnAi8Tr6BJVHQlkou7g9b+A0lIww21AQFp4gw8hKvVNFFTm7hiHY
	 XbratQuYYGlyAV+UPlwq9oOcPehK42O4pO6El+xoDTmdsAD7TarW9X/POUgeBxUz4LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597975;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SiLYt2EleI0/IdIerzE1R1Pif+sKELzSY980flOix+M=;
	b=C/Y4RJ7kTBAZ8fJtR6nSTnxa2FazERpfyZyl9WKQQcBM9zzAInHYk8cxtEqWkA8FNoDj
	 CJsTF4V70yK7YTvL/uIq3Qt/vkv00yyeu2vHBg7LjTPHjWBp93c/DoBv8wINYIH/SsTna
	 4oHbAXm4apysRhKqMVPFhXN1dLKRISxZyYPvf1mFi0odLKA25ET6Z4yLClQ1igaOwCHev
	 m6hnDj4E/ey27dV0Ngljn2M82rfr2+pQEYVkZL/jZIOvS3+/kScME+iQy+PtJRDqpR21f
	 0hb/ZTjIuIVRagULZfFzlwMwz9WLa1By3I6so+Ml1I1mzhuDHfX1qQXcsjLBfrYW4sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDuxum4n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9314606A682;
	Fri, 18 Dec 2026 12:46:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mDuxum4n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C70C1F000D9;
	Fri, 18 Dec 2026 12:46:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597975;
	bh=SiLYt2EleI0/IdIerzE1R1Pif+sKELzSY980flOix+M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mDuxum4ntuhuoLAlXqx+nQqsSDAqDCUPm9MU2xTglTmkxSk3mYCJizK280b3/E+Lk
	 dCgD2mAATd8Kf5sRP/KIVgWkLhj2NM8OZ9+RPCXlP/WAWYjm0e5jV8Pq84Fqd9PfmN
	 hQbeVZwVC5Ll+apzHHNHU5MjpPQG3yIyVyaUvINEv9G6fPk2Yd8IxWUxNe7d46kIYj
	 pEBGdL1ruqObieQO3VXqu02K49W9CYO2kb1v/4FUafbN2Q/NMmUGSutsQzumhRRQeX
	 9zPueaWEfUV3//5ooZ8CfOuZ3BJWQUGu5YkUAHuCtgH+adJrKxmtuPkYrEfL7YDvjP
	 pJj9N+8gqyDvw==
Message-ID: <sashiko-outbox-277654@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] smb: smbdirect: don't expose DMA addresses as
 iova of our MRs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261218123427.2797545-1-sashal@kernel.org>
References: <2026121619-ambiance-surgical-1863@gregkh>
 <20261218123427.2797545-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 12:46:14 +0000

> From: Stefan Metzmacher <metze@samba.org>
>=20
> [ Upstream commit bb1a167d17eba1a77efe02e128424500bd956081 ]
>=20
> ib_map_mr_sg() uses the DMA address of the first page as iova of the
> MR and smbdirect sends that iova to the peer as offset of the buffer
> descriptor, so the peer learns our DMA addresses, without an IOMMU
> these are the physical addresses of the buffers.
>=20
> The peer just uses the offset as base address of its RDMA READs and
> WRITEs, so the value is up to us, the hardware only needs the offset
> within the first page in the low bits of the iova. So keep these bits,
> leave the rest of the low 24 bits zero (more for a page size above
> 16 MiB), so that the addresses the peer uses show the position within
> the MR in traces, and put random bits above them up to bit 55, which
> [ ... ]
> Reviewed-by: Paulo Alcantara <pc@manguebit.org>
> Signed-off-by: Stefan Metzmacher <metze@samba.org>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> [ sashal: replaced upstream=E2=80=99s mr variable with the existing smbdi=
rect_mr variable ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218123427.2797=
545-1-sashal@kernel.org?part=3D1
