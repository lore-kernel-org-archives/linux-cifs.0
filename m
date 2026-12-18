Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597125;
	b=bh2YN1jfq3mpVdlB80PQv0VK/ydTgKJkOZcCObsU3tv+B42/TxG5b9Wv9/StJdpSb3DF
	 tmBvGM2GLw1/DnGXKCJYgYvvRQxz8POD1tq0S2YFXugFzICAzIdDvqhKW/0XjqGwy48rm
	 vE2N1xwzCpyecptqcVdvQMN1H0d8eQkixLiWXtGSawgFVRAh/ma3Hr46WMHBZOixP+Zji
	 CvXjKKYo3+xQEKSy3dVJ9XmknkiLBDUFBEzjXhwvSEUBOIau2915nZQGDqRzWzwURgjeC
	 krIfFND13wjXfxTtz7UGPpZTaovy58KvPQTM8C2e4o3xyaMQq+nxKVKrR3vPgvECrnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Aq0sSLZvVPNpWw2k4Es1OkytsrbVSwos5pVdOcaO6Hs=;
	b=ljpgvNzsCSjLbw/c3akT6kXgEqELwYQo0k3U9yMLC7XsbS2xRcBer/X41XIvHy8TQjnE
	 q0+y3pQgZbMun8f4bVZ7fPRz01ysdskoK9j7AL00zh2DDqbLHS899U8Gv77qwB9lE2c9V
	 bsE1o4rDv42kyVSeVtQnuXse7f+8DYf8Ww5Yxf6o1rxGeja2vzzsPXOn66icuZKeV4NCB
	 8AT/jT/ihfpd7c/RrhDkoUkq5YQhBIJ9ezxm8j1x/J0afYGZHURhrDkJbP/WsaBoC8HAO
	 3bsUw8+iIgdGhJgisuaQEIAmHnZ816xXKWnJ+dXhPD4subaNAFGJySdlLVjb3t0ilFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4kHxCem;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDEDE606A698;
	Fri, 18 Dec 2026 12:32:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F4kHxCem
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7A7AB1F000D9;
	Fri, 18 Dec 2026 12:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797597125;
	bh=Aq0sSLZvVPNpWw2k4Es1OkytsrbVSwos5pVdOcaO6Hs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F4kHxCemE8v8EOO8iltuqgxY7F1r+dLhKJVMZc3MNzlG8UBZXvJ0DfeHCegu51LLF
	 O1BB9FkE9o6m6TxSkx5c6PtGjPduSFohDjmKTOIkHIfUxryTgPGwtHyki+tTL2G+OH
	 iZGgznOXsxLlmnonqBPc0WgzKivfweN+iaJeBP74vDrwruAfHNkj0OuYHs4SEBSoKX
	 xQzs3ipHEPgGspBXW/Q8V0aYXH3vocwTfV8q3ItjyBXWe+8DJHqPjxWsBdYs7/CrWr
	 EkvT1FzYR59cMJeA5Szgi9esiLQD8xQhd1jTkeTwhzBdD9EtawEKU4YQdliUfduirz
	 xAgEKlWZoEq9g==
Message-ID: <sashiko-outbox-277630@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] smb: smbdirect: don't expose DMA addresses as
 iova of our MRs
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org, linux-rdma@vger.kernel.org
In-Reply-To: <20261218122319.2751859-1-sashal@kernel.org>
References: <2026121617-faction-unvisited-bee0@gregkh>
 <20261218122319.2751859-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 12:32:05 +0000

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
> [ sashal: Applied the changes to the client's smbd_register_mr() because =
the shared SMB Direct implementation is absent. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218122319.2751=
859-1-sashal@kernel.org?part=3D1
