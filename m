Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725127;
	b=X2KfkGRDB9wIkwQSMrRbYLbVL/ymvHirodpYWmpDgiLdvc+GdXO93dNm/RnbR0+4lm8H
	 qfG0EcUL9XvJ+nClohOBgt9kL510DQ70eHfC7BHdFd1H3ZFRA9Bg4QTTvXK6kBWm1QU8B
	 WnS5JdUPT4k5mObllwg91JHJrQrPBPiHhp9TBFspr7xr8O9nLwcSTAbnH7QKHPusFPfpL
	 3rlQ9KgXtpFD6K3D3ovzmYpOgfM4dgN8G9Fp5YuO30joc6OipvOb7aRx2Y01qYFz4WXSo
	 9ROx+oT+mHk8yjtT5h7V1A5Mlvb6I37lNxSVi8rAWA0XsIUYOaGwnw6R2M38Z9A4zEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d0L4EWbYRmS4uvD24FHMKoyaF15wNuOrIndjZyvAiF0=;
	b=5G0t3+clnGQvbpZN6OvB0OBa5gk65fOSywtSmSEZLrUsl9HOsnQDrIxzL+yBuhsP2vwU
	 LkG8NMdoKQ31iw3oodCWvqCAxTAmVNXhxqWD7NMYGz3RnFiPMhZDRV7uMk/R6ASmkj09u
	 pImnYmTXzMniAdG3Z2sQ6qnycK4YA2bsBvMA03c1gkkyG7sLMHbb6iAPm5nzpkfNuuU5S
	 TqMP99e+lOCan698QonmFUEpFEYJ0rd0HTpoAtcVKsaD44d8vZmBkdDV5fD/mqNi7Alhg
	 /nw2mGd4v6zdaOTCamcbGVcb7wBM30JssSXge9EwIvYKD3TYiJFPDWdea4FzazSVeHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkwWEkRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86692606A32F
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 00:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mkwWEkRy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 04B801F000D9;
	Sun, 20 Dec 2026 00:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797725127;
	bh=d0L4EWbYRmS4uvD24FHMKoyaF15wNuOrIndjZyvAiF0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mkwWEkRyw2AfBGK9Mdaw18/18L7O8OJ3u1nHBJAsZBPSgilBv9fW75fKv0/WmL4A/
	 4pxLWbC5AR6LpMJPpcPoyRyVhVXnQGA4dhpyroaGLkIRanM7+fIIIOmTsBj/b6rHyE
	 KttNfpWvOygbeGJzrj7e462mVylbGS0gK2fxx2OboYUVoz6K3BPXLC+qq8KHudxntR
	 wx2rgVf7b3SLPVN++dL70lnjzajoRE6M6MmQ0mjmo8iNL59+WHMcXhritNU5gnR+kT
	 u3RYrNzvZbEworGltTI4Q+o8ObVpNi35KzP7OPDeuPguKCIFb3/d3301CEERsgeTtz
	 olBhlj4h0nkuw==
Message-ID: <sashiko-outbox-279947@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: use WRITE_ONCE() for the remaining sess->state
 stores
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261219235044.3709461-1-sashal@kernel.org>
References: <20261219235044.3709461-1-sashal@kernel.org>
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
Date: Sun, 20 Dec 2026 00:05:26 +0000

> smb2_session_logoff(), the error path of smb2_sess_setup() and
> destroy_previous_session() store SMB2_SESSION_EXPIRED to sess->state with
> plain stores. The procfs files read it with READ_ONCE():
> show_proc_session() reads it without a lock, and show_proc_sessions()
> holds none of the locks taken at the logoff and session setup stores. The
> other writers of a published session already use WRITE_ONCE(), cmpxchg()
> or smp_store_release(). KCSAN with KCSAN_ASSUME_PLAIN_WRITES_ATOMIC and
> KCSAN_REPORT_VALUE_CHANGE_ONLY off reports show_proc_sessions() racing
> smb2_session_logoff() and smb2_sess_setup():
>=20
>   read (marked) to 0xff364fa6ca1e683c of 4 bytes by task 520 on cpu 5:
>    show_proc_sessions+0x201/0x2d0 [ksmbd]
>    seq_read_iter+0x187/0x410
>=20
>   write to 0xff364fa6ca1e683c of 4 bytes by task 93 on cpu 0:
>    smb2_session_logoff+0x44e/0x530 [ksmbd]
>    handle_ksmbd_work+0x66a/0xc20 [ksmbd]
>=20
> Use WRITE_ONCE() for the three stores.
>=20
> Found while reviewing a fix for a report from slockdep.
>=20
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219235044.3709=
461-1-sashal@kernel.org?part=3D1
