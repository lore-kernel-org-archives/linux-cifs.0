Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798664773;
	b=pviK8Sfwf1a9nUrQZE2eeGrMcieI/6yu0aeqG6SNwDz8laEcvUG7OL57PU5N/h/oCwYy
	 ard6DVR59Fqj6Z3A7t2VoAzotEV0Ep6I8Nqj5zPDHE4pddgMC5tnPOgt7r+YO8FTzUk2i
	 7yr23II5M3w/8MVaQ/JiZP6vKPxltx9c/wo+xx72wwtslcoDhdNtTRyT2p5yNMcAf4Z6j
	 uP/Hy+VY0Y8sLSyGJSYQ9AO9B0tw0RkTQaRBdorGrArWX8LbHirkfZHcY+kllHDanl/A1
	 VQETGJUY8LwvZeN5VX3y/bbR8kFCs1jKEt0Vh/TFyNR////GIiOh51jsC2u3XtuGHdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798664773;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pLNA4DSzIVbWl98tTNCzp9vi9XyWiIiaI6bvLAHV2rI=;
	b=q/w0eHCsguZHyd7cDxuykm98b02GyU6dlVSWPu0NQLZS4pPiSlwqSQvCFflbLZhNpH7j
	 yM5fs0Hd1O1aoblZcEZmZqokmYdofwd+9BEigJqcfDPnMHtNfyDxSA7j7/eKAjNWXote8
	 OnrqJcWveDsgOFsLoOuuzSau4/6l6UccdNV37M65i6B2jH2L9Pym/aICs2cdCdMyXUrQ4
	 qjh3Pju94mXK13O3XvpdUgEv/0MTom6kwYgQBlBWK+kHuXbxoWlhhR/Zv8N53wUVFbXLc
	 RrWmDaByGWDKaUIbgz8Eyep7GtoLeo8HVp3PuLk1oA+ekJ6s6PJuy2vUR3B3oEMpo5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpOGk8gF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E81606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 21:06:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dpOGk8gF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1D6D11F000DA;
	Wed, 30 Dec 2026 21:06:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798664773;
	bh=pLNA4DSzIVbWl98tTNCzp9vi9XyWiIiaI6bvLAHV2rI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dpOGk8gFfnTpNxY3n/R7/DOoRut5+axZ8YfVpXYefvRR07s1qve/61XZKk8OKlqEN
	 E9SZxFOoGJLxlGzGuztcDinc+4tNhaGhQOa3Or3F5dTOnLchnb9/uGVXo2YaYLoock
	 LnTTpilRxna3B/9gYfG1goDwi/1e55cbazupUDcduAMk1RI+1FVwolmMWPeD2EM7YF
	 sfNpX+P/Thy8yx06QLs+2amtTYdc0igqoPta45qlBuhFISUXOCLXpkwFCgfVfNso+v
	 y0v9M8rLh2IBB7DuF8+cZCQNgQY/tylQ+VPWpmFGnZSepfjNquPvxYuI4X4X7NMTOn
	 H3+ePJFIQZ76g==
Message-ID: <sashiko-outbox-293307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: report whether a named stream was created
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230205823.870844-1-icb@fastmail.org>
References: <20261230205823.870844-1-icb@fastmail.org>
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
Date: Wed, 30 Dec 2026 21:06:12 +0000

> The CreateAction in the response to an SMB2 CREATE tells the client wheth=
er
> the file or stream was opened, created, overwritten or superseded. For a
> named stream, smb2_open() always sets it to FILE_CREATED, even if the
> stream already existed and was only opened. A client cannot tell from the
> response whether it got a new stream or an existing one.
>=20
> Only set FILE_CREATED if this open has created the stream. Otherwise the
> stream existed, and the action follows from the disposition that the clie=
nt
> asked for (MS-FSA 2.1.5.1.2). Do not use the action that is already set f=
or
> the file. It is FILE_CREATED if this open has created the file, but anoth=
er
> client can have created the stream since then.
>=20
> An AFP_AfpInfo stream that ksmbd synthesizes for a client that opens it is
> reported as opened, because the client did not create it.
>=20
> This only corrects what is reported. An existing stream still keeps its
> data if it is overwritten or superseded, which is a separate problem.
>=20
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230205823.8708=
44-1-icb@fastmail.org?part=3D1
