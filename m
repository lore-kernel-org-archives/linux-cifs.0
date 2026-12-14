Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206782;
	b=HDtRA/DcS1ijEtw3eI7sZit0/pEBXL8+TM/H2VTz4hYiqat0iOa//X30zkR77uo55HP6
	 Mftvrq+OlAljysziNv8S5Wnbct5HdbHFjk0qpXAcGjineHG/XPfzZseRNH97Ye3NMp+fu
	 k14m+0JukY57Km+MtL2qAqNGdJwRK25ZhRm3GE+kUYvDV7klhnS7KfDZXKH26eP2xNumJ
	 xnDG9iLXnuNIndKGbf1jwkAiwq2kp7rI8m/BUdy1JLOI9JHKDmIPpIHrkM9yeWAffpNkl
	 obIkAEtIXOLabVNWjbjSD4qXYbEld8/HnrF5s85IeTMOCVA1ffVK3lg+Xc4U7Hzip6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206782;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JMN6mg6ibzhct6fNEPXE6BHtsIDZaHw7ICVntZbGTYc=;
	b=qzwDrzYQTC/g4ECrFrXuMS6alnJodk1bkvyfktFIuganffqA6tMbxQF4WFbbZMhVLRZ2
	 zCNpoTJtFZs1Ni6W8bnJZS3Zvswq0LqhFnQ4m4nCDTJNf1K5TBDlyo9jrNFcHwIOOeMRD
	 +wfKXNE5A/Wp8+O+xEvVc1ihKvKMjQgk7kd05JaBVwxaJlDAE+RwI97OQhoKyJZIMZaXh
	 0XJyXkyqcDoBPNDDLo8AhhiYhUxxlyy+FQxZzrV2IWaH7yC9p+Is7tO7byAgDbv+LFLpM
	 13IEJOjXa4NRT/Souws4xu1Af39xV9InHTEI7c8PjqJ1ymw0WK+S4BWKMhv/7Dgoypg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tx8W4UJ6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF17606A31D
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 00:06:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tx8W4UJ6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894591F00936;
	Mon, 14 Dec 2026 00:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797206782;
	bh=JMN6mg6ibzhct6fNEPXE6BHtsIDZaHw7ICVntZbGTYc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Tx8W4UJ6jIYYNBpIIoFpZpPiIMamVa3Qg2mp6V3LW9DXejWgSUzUb6wgl+JTgLVrR
	 naxTpO31w21TUD8/NgqTIWYM7hQcHxm9+hQ+XNI4ahPr0uvvP5akPeszhND5jo+NrJ
	 2IEn4fukpR6lACvPYUkZ/7Ir0UoHs7pzRhZGYWZkA+7N1nCPiVWxIZYrRSOVt6P5ib
	 yRa1atCdW00Suy4VaJgqQr+MqcwHuwXfR4s0my9jqK7rpaO+NVjYacjcObMiR1p+Ww
	 /D2EJ60iq3zZKrlMpTsZrDL60PUKdV7qkMVKQKoy2Dmlc7F/r2WX8MpqVCj+WolgYa
	 EKnl8pBALFNcA==
Message-ID: <sashiko-outbox-267464@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 01/15] quic: add frame encoder and decoder base
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xin Long" <lucien.xin@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <ef047a55f90e2ba56bed55a698747278db4a6587.1797120240.git.lucien.xin@gmail.com>
References: <cover.1797120240.git.lucien.xin@gmail.com>
 <ef047a55f90e2ba56bed55a698747278db4a6587.1797120240.git.lucien.xin@gmail.com>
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
Date: Mon, 14 Dec 2026 00:06:22 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] quic: missing QUIC_A_0 flag for RETIRE_CONNECTION_ID in
  quic_frame_ops
- [Low] quic: missing __GFP_ACCOUNT for frame->data in
  quic_frame_alloc()
--

commit f3b1af119d918f95d3af2e8a7a43d7bcfb938186
Author: Xin Long <lucien.xin@gmail.com>

quic: add frame encoder and decoder base

This commit adds the core quic_frame and quic_frame_ops infrastructure for
creating, processing, acknowledging, and reference-counting QUIC frames,
along with a dedicated quic_frame_cachep slab cache.

> diff --git a/net/quic/frame.c b/net/quic/frame.c
> new file mode 100644
> index 0000000000000..b49b8f815361c
> --- /dev/null
> +++ b/net/quic/frame.c

[ ... ]

> +static const struct quic_frame_ops quic_frame_ops[QUIC_FRAME_MAX + 1] =
=3D {

[ ... ]

> +	quic_frame_create_and_process_and_ack(new_conn_id, QUIC_A__PR__01),
> +	quic_frame_create_and_process_and_ack(retire_conn_id, QUIC_A___R___1),
> +	quic_frame_create_and_process_and_ack(path_challenge, QUIC_A__P___01),

[Severity: Medium]
Should retire_conn_id use QUIC_A___R__01 instead of QUIC_A___R___1?

RFC 9000 Table 3 permits RETIRE_CONNECTION_ID frames in 0-RTT and 1-RTT
packets.  Without QUIC_A_0, quic_frame_process() rejects them in 0-RTT
packets via quic_frame_level_valid() with PROTOCOL_VIOLATION (-EINVAL),
aborting the connection.

[ ... ]

> +struct quic_frame *quic_frame_alloc(u16 size, u8 *data, gfp_t gfp)
> +{
> +	struct quic_frame *frame;
> +
> +	frame =3D kmem_cache_zalloc(quic_frame_cachep, gfp);
> +	if (!frame)
> +		return NULL;
> +	if (data) {
> +		frame->data =3D data;
> +		goto out;
> +	}
> +	frame->data =3D kmalloc(size, gfp);

[Severity: Low]
Does this kmalloc() need __GFP_ACCOUNT to match quic_frame_cachep?

quic_frame_cachep is created with SLAB_ACCOUNT in quic_init(), and other
net/quic allocators such as quic_pnspace_grow() and quic_stream_add() add
__GFP_ACCOUNT to caller-supplied gfp flags.  Passing gfp | __GFP_ACCOUNT
here keeps frame->data charged to the memory cgroup consistently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797120240.gi=
t.lucien.xin@gmail.com?part=3D1
