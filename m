Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246878;
	b=yjvZ32MEedkF1j6hK/4/sClkC6PBcvwaeSv+Hxoc/BnquG5cii903f/JwZ2dcv2pa7Qh
	 Fkkk4UB0uHI6G32dZQgJiXZf1v5UT4A4Bgx/2z+1TDC/Pz2yRgHNOQSLGxm+T9yKe3v1u
	 sLTwdhf8TDOdfd8OYxt0qNHcXoUWlpivf58HUZiW/pSUc2ivG8Bq3gSFZz1V4npKWFFje
	 xCCqMx5d8KryIG0BoX30FQUJZO3m2CTAwLROkq0lvfEzkCn5NjvoGmyGg1VuCKm9WgiD4
	 gAVwgrc1RVMOnowga+HLXM0HE71HDHhVVrWy2VKMcfTOUuElDmy0rM7gtvawm+eZbHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246878;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+SaDoa7Vs/3K07UuuKLVw+9EdcXM/4BmNDw9UUrk284=;
	b=egfkoKxWCKrLKO94UH0GcvCL03i0ipOj0GF9YQirE3o9RKXKJJ7bpWf5deMv42DRwp0/
	 V4kY6ipZ32mrzMhwio4uCn/Hvys0uF8lec6QvsPEb9YzMGZXVTCV3iktcs725vix8rTR+
	 Kmo+4mopyD+88pTEmdjTum4pEMvU2iST0eQcI9jh/E2k9SD4epqAPlqs9w7Oq/t3pXiBZ
	 x3ks13YsqeGHKpJJRVecNSjQ8OrxyY7rK1ewWoniEzAP7ixymDpWV/XFxG/eqXkqww7qs
	 tUF2v3VptkJdz9t9D1CFgEmLbt1dNJzTu81tVJTOqMf7yngeKPhsyiwGu+/34v7pN6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6FerlLO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA985606A699
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 11:14:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l6FerlLO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 71A331F00936;
	Mon, 14 Dec 2026 11:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797246878;
	bh=+SaDoa7Vs/3K07UuuKLVw+9EdcXM/4BmNDw9UUrk284=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=l6FerlLOs5XsyOb2+ATMXnR0j9mmwy6dB6AZbbpryHOrq7YLpFbtl3VczFxqDVeru
	 ttN+803NxIXdmuUP2jPZDHYYPTGpxuQRxgikgv8mmLtxY09NIIYyXij2IwBnt20aGH
	 vYU+wGxWAjx7b1nVpaGSSw2vBnOfyQD5Yw5+zCekPHEhOl/ypW45LInmfdXgBuvF5l
	 iSug+h/Og8lRutnb1qh8c6TUL2hsy4s+XDZCgKWBtLD0tY9LI2zOBX+S2PN53dV84/
	 HO2ftYNfplMcg2097x3ELno6OHxwg4zR9xgcODszbDEL+IuPNA6Ne3U0HIVTH9MMBz
	 76uWrXy2vzSfQ==
Message-ID: <sashiko-outbox-268411@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] smb: client: clamp SMB1 reparse point buffer to the
 response length
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdifatah Suruur" <suruurism@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261214110014.89427-1-suruurism@gmail.com>
References: <sashiko-outbox-268318@kernel.org>
 <20261214110014.89427-1-suruurism@gmail.com>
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
Date: Mon, 14 Dec 2026 11:14:38 +0000

> cifs_get_reparse_point_buffer() takes the buffer start from the
> server-provided DataOffset and the buffer length from ByteCount.  The
> only bounds check in cifs_query_reparse_point() is that the fixed 8-byte
> reparse header fits between DataOffset and the end of the response, and
> that end is derived from the fixed response layout.  WordCount is
> server-controlled, so &io_rsp->ByteCount + 2 + BCC can point past the
> bytes actually received; DataOffset can then be up to 512 and ByteCount
> up to 65535.  parse_reparse_point(), and the NFS/WSL parsers which use
> ReparseDataLength and never receive plen, can read past the response and
> past the cifs_request allocation.
>=20
> Use the received length (io_rsp_len) as the end of the response, clamp
> ByteCount to what is available after DataOffset, and validate
> ReparseDataLength against that clamped length.  Also return a zero
> length from cifs_get_reparse_point_buffer() when DataOffset is already
> outside the response.
>=20
> This completes the validation started by 56e84c64fc25 ("cifs: Fix
> validation of SMB1 query reparse point response") and the subsequent
> CVE-2026-98168 fix (5f0306e731e2), which only checked the 8-byte header.
>=20
> Fixes: ed3e0a149b58 ("smb: client: implement ->query_reparse_point() for =
SMB1")
> Cc: stable@vger.kernel.org
> Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214110014.8942=
7-1-suruurism@gmail.com?part=3D1
