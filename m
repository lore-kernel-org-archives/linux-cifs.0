Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099902;
	b=DcQfRUUHzdtPT61uJIFT4VfJBrJ3TU1oYSnwZZsmelNkq+ynKebgzu68od7FvJTVTzdM
	 KAF/uROFWO4PtkkotLYnm/95U58nBkgMpNlAM2tPrumJ8ZCNXg3eitYL5F9pKeXnLlaGu
	 UxkqtUjYhTAzpjOKjmQYt9NLkXY2MKv+8haK6kasThuw3VBp6HS39BgKheQwAPctnVf/K
	 dY+yDUW2Dgq5qLyCNuuIwIq1afQ86nlH0Df0psDORkFIHgjIAQKrESiumg3ZsRu33vgAL
	 dVxdNznwEwsjBd3IW888KHUrGvTWghFik/mhdMEY1n4H2/z7hSnhLMKD5LGwgb0CVIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099902;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dwwGMG5LYk159/T0rVoa91Fe9z45MEPN+V9SoW02kTs=;
	b=HFtbLiDgpeiUf9+memNZ1hjmrNlNed7aw2cbIgjDfgU6TbK5/jEsj+M7JoRydgOr9QWC
	 pd0yVacukOwI4gUUbfRTdDhKn5+07jqh3e7yXzJ4GMc1EOsm0E6hX3Oxgmn19WSkSKylO
	 +AFQse/l3i36AAuK8OcO3yyvY1+pC7yuGj1JdqlJQliSZDUTfn2yFVw3oE1JRVwN7YmHP
	 v5jnvZLv/6X9DJgk37nqwEWLem08y4Fiu4l9ritMChs172u12q0ks+Ucyll3kn5lPZahg
	 IFFiGnmjJT/ZDaKnjfpOCAKKZ3PL/4yXA8YqQ+1bKj+zwn+Pt1oThK/G1Z3MLwQqo6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cna7k7p6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3950F606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:25:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cna7k7p6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A8F6A1F00936;
	Sat, 12 Dec 2026 18:25:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099901;
	bh=dwwGMG5LYk159/T0rVoa91Fe9z45MEPN+V9SoW02kTs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cna7k7p6XGu16mc8cyyTpvLE4G2QkM499doVmIWdQAm1q5VYRlE3RATwD9H9gXFOU
	 tZX05NFtITET24AFHhEFrmevPk0e9HdqebedTMIYxXo5eFWoUXo3cPY3dLUCXAMGT+
	 9iMZEj7Ly5wCBh0XozGQ3vdisJuJ05jMuR8o9MOUN+vnL+xMJBJVLeqoXrl/pYj6sx
	 lOXdlUxlNmOiyoFYeMv92C2K7mL9DoFSV45Weh1uvyHMbEknd1sNxgSxE33iwO6duH
	 rN2CNLkmfKzHdb8WNTBHg93H/+ZpMcMP4B43uDmUynTnHiGSsqD7PPka+jLZ1kpBjp
	 ysHLJuGRZHdRQ==
Message-ID: <sashiko-outbox-265875@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] smb: client: validate absolute native symlink
 targets before NT fixups
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212181700.58995-1-ihopenre@gmail.com>
References: <20261212181700.58995-1-ihopenre@gmail.com>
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
Date: Sat, 12 Dec 2026 18:25:01 +0000

> From: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
>=20
> commit 23c240d9509e15f72e4112fc95f0160ab32ec430 upstream.
>=20
> With symlinkroot unset, an absolute target is copied without conversion
> to an NT drive path. Later code still assumes an NT prefix is present
> when modifying the target and calculating the print name length.
>=20
> For "/ab", this causes two failures: sym[5] and path[5] are written
> past their allocations, and plen -=3D 2 * poff subtracts an assumed
> 8-byte prefix from a 6-byte UTF-16 target, wrapping u16 plen to 65534.
> That underflow causes another overflow: memcpy() copies 65534 bytes
> into a 24-byte buffer. A user with write access to a mounted share
> can trigger these bugs with default settings.
>=20
> Validate the NT drive prefix, including an ASCII drive letter, before
> accessing fixed offsets or subtracting the prefix length.
>=20
> Fixes: 3363da82e02f ("smb: client: fix native SMB symlink traversal")
> Assisted-by: Codex:gpt-5
> Signed-off-by: J=C3=A9r=C3=A9my Jean <Jeremy.Jean@oss.cyber.gouv.fr>
> Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Paulo Alcantara <pc@manguebit.org>
> [ Backport: sbflags local does not exist in 6.18, use cifs_sb_flags(cifs_=
sb). ]
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212181700.5899=
5-1-ihopenre@gmail.com?part=3D1
