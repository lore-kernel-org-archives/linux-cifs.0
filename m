Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798806924;
	b=WycsroXMMTKsKQKLe3XqXzrikPmr8wLdt7cun5CzUA/gZxwUgARD62Maz7Ez7+j4xNe3
	 oxoOOEbHFhkyWQNTaKyCj6RkZb2MAfcovnSE6VZooeFW4YVT650hxIJQPGHz6hY4dcKgh
	 uTigGUuFlwdklUGUOK2CavpC96KiZWf9pm6l9vHMhZQJ4xNi2EM2tk4Q4wzbAz26Kb9aK
	 F02ZcofmhFBcOep2kHR6uxZdZV9UqLUsobLRhnLpC3G3yzwdWeSnJpqKu+bUGTjeWBtNg
	 gite/+VjKSSNBbi/w3R0V3hP0uu95SQUbj5dnjfHgNjo36rmm72WribS+O4UJveWbCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798806924;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mAtd5G5CPIl2FFaqqMCEgPUnwe8OVKs0+s0LANkhJ4k=;
	b=Ym41iHUXDkzXGUyBCVYQSUqimVASYMnJQzsBe7VPqWUW3NnZ+Txiz6Tz3P0jLwNuKgtv
	 OrttZyo4QvmvpCAr8uSjGhPWcuj+CLA7HHq20BdLlMBL15aWPMssAyQ6yYlOyG2ly3cIA
	 W1h17KIRTfsdOMPnh48o0e4uGa0Vx1Qz2g2z8S3G+sEdEXVQlRV19W/lOQf5U+yKAeDMy
	 XuBdmtxiQs04XaYVl4vJbbJdq7gfbmM5/bJ5T51IlVmf4Oy66NUT4vSzd3izCRx5fKLCx
	 BpupknGGj1xN3UQkK6v2hNxVcmim+bDncTzbnOiXpHn2qtAh00aBYKa/uiR60RHeTag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3OHRTxz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9933D606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 12:35:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A3OHRTxz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E72B1F000C4;
	Fri,  1 Jan 2027 12:35:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798806924;
	bh=mAtd5G5CPIl2FFaqqMCEgPUnwe8OVKs0+s0LANkhJ4k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A3OHRTxzeUbbdiJ9STgF7HB+9i8V7mZP26oJtIzRsAykYdldYdFaLYDirUGUMvjtd
	 QW/K3qLGax0VQyjgOUsl9PYVs008cGz5EdUiJU37rIeUnK/YukEIXc3usfBaCLGhm9
	 pyASexW7Hn+vuiPOGjdnhHQaKL8a2ltdonMxJLvGjwXX6sjh6fkcpzmMQ9UL/KGm+G
	 QN+eTBWatkxydWWVPUZCqyjgs18O+zgcE01is9bW73Hrfx8uG0GDyYW3KavkBGH6MS
	 zIWoNQkM7vxJ5w40HszU6EHDLEPZFyicHT9UDrapant28cR4qGwC3zuYbdLDoGV/hb
	 85cmdmXOuKpKQ==
Message-ID: <sashiko-outbox-294707@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: fix 32-bit integer overflow in
 get_neg_ctxt_len()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zizhen Liu" <pointerliu@126.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101122540.3191732-1-pointerliu@126.com>
References: <20270101122540.3191732-1-pointerliu@126.com>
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
Date: Fri, 01 Jan 2027 12:35:23 +0000

> In get_neg_ctxt_len(), the negotiate context bounds check should ensure
> that nc_offset plus the minimal smb2_neg_context header array fits
> within the received frame without 32-bit unsigned wraparound.
>=20
> Currently, get_neg_ctxt_len() checks whether len is smaller than
> nc_offset + (neg_count * sizeof(struct smb2_neg_context)). On 64-bit
> kernels, sizeof(struct smb2_neg_context) promotes the expression to
> 64-bit size_t so the addition cannot wrap. On 32-bit kernels,
> however, size_t is 32-bit unsigned: a crafted 136-byte SMB3.1.1
> NEGOTIATE response with SecurityBufferLength =3D 65535 (non_ctxlen =3D
> 65663), NegotiateContextOffset =3D 0xffffff00, and NegotiateContextCount =
=3D
> 32 passes nc_offset + 1 >=3D non_ctxlen and wraps nc_offset + 32 * 8 to 0
> modulo 2^32. get_neg_ctxt_len() then returns (len - nc_offset) +
> (nc_offset - non_ctxlen), which cancels non_ctxlen modulo 2^32 in
> smb2_check_message() so that calc_len equals len and SMB2_negotiate()
> reads past the end of the 448-byte cifs_small_rq buffer in
> decode_negTokenInit().
>=20
> Use check_add_overflow() when computing the end offset of the minimal
> negotiate context array before comparing it against len.
>=20
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research.
>=20
> Fixes: 136ff1b4b65e ("SMB3: Fix length checking of SMB3.11 negotiate requ=
est")
> Cc: stable@vger.kernel.org
> Signed-off-by: Zizhen Liu <pointerliu@126.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101122540.3191=
732-1-pointerliu@126.com?part=3D1
