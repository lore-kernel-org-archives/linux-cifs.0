Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597594;
	b=oSImN5/vLcipvigbwENg9UZBmdenmLdVRWcgpCPauY/V0oTDQFeJDcUA+1Aopzbr32MS
	 XfgwMSqjNRTWY2RIMZPOjYbGW5hfPFi/HtDfNjC+zvW9I6N8bamsEroVTLTctyIKRel96
	 pucacNuA5H484u7G3UJRH4Zn94L3s8cyo6pNA+UrY1AyIwySi4Px8dq7uvM7rytDd2lsF
	 iTwGOw3Xdm6azKu6zYO0WiKcW/4wL7CpTGME3A/EyubvX37KVf3sAq/AFgRmEta8Kqmdf
	 YnC/Gt+qYCmVAEDgRjGEMH0QdwkKlCi2rH0pcf92va1oNkhMwO+GUiRf9NkRg3fBFWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597594;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PV3/PY7nUb5fXlWhl3KEPRIH5FlGS8rRitbPSBzbqQA=;
	b=QjVh0+sWQgKMEpFeQbfdSrYDV1kjiOjW3TzuKLSCAdh9X1oGpH5hoWffcCqNzZXUSiwU
	 Wk0QmWPV0baP102ZdzCrdqENdJRoUok3FBjWA2TUhESmGVnYsVt+AvGsVLwkdwYLe1Tj5
	 BLCQNgzlvBXf8OIkL6M6Yed13XDRY9WXxBNnVQmfPLzEWcAXlwJIcAteeIs0VNdlFHp6o
	 R48rfVCxhFOGWO5pPJ94t0A6K0QnyZhlxVL9mlyq8bCkCsrCS7ueRIAGVBErLZNpgsNkG
	 vr12JZub+jBiyQWtAVyl+nOPL3Mw2tThGWolGCMldC+6kCHFPYZYFnxdqVzhk65kHrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XO73Jpou;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164DE606A699;
	Fri, 18 Dec 2026 12:39:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XO73Jpou
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A3E71F000D9;
	Fri, 18 Dec 2026 12:39:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597593;
	bh=PV3/PY7nUb5fXlWhl3KEPRIH5FlGS8rRitbPSBzbqQA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XO73JpouRfIW9GKchXFYRFcLaW4Rw1UO7JY9lM/XeFFjuv68OvUlVKkqaAPvCJhTk
	 n0XZtRKPfPA5IenX7J/L1Qxwu+5QgV9myliIawJRVchR2m+UIdYvQvV+0uxWrwMZvt
	 mrD7KwNAQfGiWyVKND+dEK2xJ27wGiPk8GaFJXonQMZXn4UITyzK8feCItB6pQuE1k
	 SbTUesHsuotDRy4hDYpufZH0qr7so6fYVTfoe0X1i9Y8omp2mYeUTko9CN1quwylE7
	 qteEzyuUYgHp1vfHJbgEK07vahwPdYZop3opGppjfnn6OLpM0EAdahlQFpD9VDlotA
	 CbTUzBA1oH+VA==
Message-ID: <sashiko-outbox-277644@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] smb: smbdirect: don't expose DMA addresses as
 iova of our MRs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261218122853.2783128-1-sashal@kernel.org>
References: <2026121618-marsupial-gumminess-3231@gregkh>
 <20261218122853.2783128-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 12:39:53 +0000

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
> [ sashal: Replaced mr->mr references with smbdirect_mr->mr in smbd_regist=
er_mr(). ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218122853.2783=
128-1-sashal@kernel.org?part=3D1
