Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811432;
	b=TIJOQs84nR0FgebDVAcHJAP+wPSkUaVjRZ6zVeZCLFinAIfPNVosrgYZBGJoDyrhAgiE
	 7+7WlMeqgP77/sC8UjI3/S+9bmg+TDONTEwsOQaGezXt9gQ04JKT4YtbehKzJhpndYzXM
	 BqvldwZQpH4LIGia2E7VOPOj95JYaJ4Btl3ECBSictegVMacKz+nqfPuZ81ghBfCj8eFT
	 r47phFBWUni4BG2N4hA0Yp0TjiW1r/8n7Wc7lU5cTBhWnRsxMKsVNtb0nklihvd/0IEtx
	 S1U6uxAth0Ue/2wCbXZAK9ZPvuBOzJ5BnttPsKrVY7cQjksponYdrHhMwKnzMVVxxMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811432;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TwSR7Uu5Ri7BrTBtmJRk0LvZf6uHRHR9miGQSiNPwck=;
	b=e8XkxhV6gxJRA5uutKU1EQl5q/cuwdARDl+PKQiX5pEHLUpt/GPK+uRF0RJAnW/ebak6
	 gh5XJRsG7dip7mA8ahATSyOPrFuF6JkaD9qTyqelMCnSUkR3yLgr5SRyjna5QzBxBA7Eu
	 8tov/H/TGerKM4eLSw/cwwjFThFFr8Z8qusa6U4xP6i2FK/f9wIqACufiN6WHZ2t0FTMv
	 LdIvcJC7GF4G+ZwJNPuZaDsKdkTRwbvyuRQkNal3ULQmy7kVNyJs8ZVAAijfjBumEh4y2
	 tKAiIUtN1F7z1GaQv1lW7AtWgIUBjBZVNZsiMuttOnKPAllf9WLn214Y09yMsEz1VMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJwVT0m7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54A4A606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 13:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eJwVT0m7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA4BE1F000C4;
	Fri,  1 Jan 2027 13:50:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798811431;
	bh=TwSR7Uu5Ri7BrTBtmJRk0LvZf6uHRHR9miGQSiNPwck=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eJwVT0m7T7bJyxOhiY+sxpYVF0BcJpcgYozUEi+nKSCsCmTC0e3SM8liEcvBTMQkI
	 Rwd2xCizYwQyREgXF/uVSij0wr0VSXKJjT7hOkQKWpYkbhql6ILc80ntKkLVU5J2ZJ
	 9kGtTq8qK0ioTWSNjZ1wYhIl5bVtVWC9u/FSTJFo+ytuWLi7Aa/UJ0EljdAhxwD7i4
	 HgCT9JV2hEV4vU9iSjJHUBG/lvQCYY/XI+6Sj4r+2yCH0yREguVDz0NkOb5pKusaqP
	 BtSS35iCJ154jHwNg6OxeMTqdym8yCDP8Mtd+1mz4pD54DcvYtmxbDUDzEO2nxNAO0
	 cdSOKOB9pUgPA==
Message-ID: <sashiko-outbox-294736@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: size smb2_compound_vars.io_iov for the
 padding iov
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zizhen Liu" <pointerliu@126.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101133532.3268532-1-pointerliu@126.com>
References: <20270101133532.3268532-1-pointerliu@126.com>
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
Date: Fri, 01 Jan 2027 13:50:31 +0000

> In struct smb2_compound_vars, io_iov[] should be sized to hold the
> SMB2_IOCTL request header, input data payload, and the 8-byte alignment
> padding iovec appended by smb2_set_next_command() for non-last,
> non-encrypted compound requests.
>=20
> Currently, SMB2_IOCTL_IOV_SIZE is 2. For an SMB2_IOCTL request carrying
> non-8-byte-aligned input data (such as SMB2_OP_SET_REPARSE or
> PASSTHRU_FSCTL), SMB2_ioctl_init() uses two iovecs (rq_nvec =3D=3D 2), so
> smb2_set_next_command() writes the alignment padding iovec to
> vars->io_iov[2].
>=20
> That write overflows vars->io_iov[] and overwrites the adjacent
> vars->si_iov[0] member inside struct smb2_compound_vars, matching the
> intra-struct array bounds bug fixed for qi_iov in commit 740619915257
> ("smb: client: size smb2_compound_vars.qi_iov for the padding iov").
>=20
> That write stays within struct smb2_compound_vars and si_iov is unused
> on the ioctl compound paths, so it is harmless today, but it relies on
> field ordering and would corrupt a live member if that changed.
>=20
> Increase SMB2_IOCTL_IOV_SIZE to 3 so the alignment padding iovec has its
> own slot.
>=20
> Discovered by an LLM-driven Linux kernel vulnerability discovery tool
> developed for academic research.
>=20
> Fixes: 72c419d9b073 ("cifs: fix smb3_zero_range so it can expand the file=
-size when required")
> Fixes: efac779b1c69 ("cifs: Add support for FSCTL passthrough that write =
data to the server")
> Signed-off-by: Zizhen Liu <pointerliu@126.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101133532.3268=
532-1-pointerliu@126.com?part=3D1
