Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244602;
	b=ScwoSERU4nUfC6/GyuyHcLQwaLjsV0ab4X2HRD3NZSrkFFHGvVyuE5Y54MvX/0K02zek
	 FrqnAhqFy82uCKjN/A45LSnnpg9foF58i0iv0P00+beQqy26nC148E4MRRW5YxmaBTnFX
	 61YZNKN1gMFTqS5Kyx7HbNlOgtHsacx3vChe5VazoJpHYTs6s9CWT6vS/1Mj40ctpdKIO
	 DriCRUlj7frMs4XWAne2+5cReEz3aajz/6wpxUYdTvP53qmdvsHjBO5hBqfKs9DHYDzFv
	 RyqQq1UUqKJbw9LWjInKuGouOWVVqgHaZbhNNM2A7gNLbO+SyuzLOHCONowM4XqQWOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244602;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MmRmwMA35KK9V1kez34E4YqTZh6QgDtj6eS0m8OMZKs=;
	b=4fsN/GFKYdHIr5uQiCauQTGELmBflVVavJJ0C6k5rvG/lxCf9ByxOZxj6n3W1CirTeui
	 MisrV+l2Z5/xSEW4dLgvxwRocC0idJ3nKzNFHYVOriR45/lzXRbIB545Id/1X9URU4CgN
	 lhEjxyg2vF9cUmtL3x2QgAlhTvnZsI/leVzqXkIiAHkJtMmU9+xvO1aPRftM0VwtMyL22
	 6s+u1wmP2W1w9pb1yTX5n5qb5fN7bvB6DSEUQvLHusXPP9R0gWE/4ang8864KnZgojg28
	 hBlUJo6Rl9y7WpUliaclDsbLvCM3aAupAQ3nQ4M1P6KxWH9WP6liF4Q512rocJv5d3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtuMs38W;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A36606A327
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 10:36:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NtuMs38W
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C26F1F00936;
	Mon, 14 Dec 2026 10:36:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797244601;
	bh=MmRmwMA35KK9V1kez34E4YqTZh6QgDtj6eS0m8OMZKs=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=NtuMs38WUF3WO6Bo/lOjjMCJAVrl5oTa0r6HDeTw5pFMgsaodWRgRCE3fAffeHYpK
	 jdPHOJvWREdTZKpSM9SDfK107vLw6oRIHomxNenjvHSEeH+vU1hDdBbcEaiTvvXqcE
	 EfM4BBeek2VRXcGyWT0ry1V4DxKJpscNbhWxur1ZHP4xXlJbZI6NUccTdP7i02qkq4
	 BhEjb+jrKC2K5vYWUBQVllm9kSzRPF71hPOoRoxuK+BnmkyRDpLAlk+ZI4YrHyanq6
	 3z9lk80fwKoAKx2psmW1D1XtbhfgxgcmFGHO+RUUpCMxbOEzlWH8ueQkmr+F6LRAXD
	 qNChKODE9cfpw==
Message-ID: <sashiko-outbox-268320@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 3/3] smb: client: bound SMB1 TRANS2 data area in POSIX
 ACL query
Reply-To: sashiko-reviews@lists.linux.dev
To: "Abdifatah Suruur" <suruurism@gmail.com>, linux-cifs@vger.kernel.org
In-Reply-To: <20261214102352.73068-3-suruurism@gmail.com>
References: <20261214102352.73068-1-suruurism@gmail.com>
 <20261214102352.73068-3-suruurism@gmail.com>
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
Date: Mon, 14 Dec 2026 10:36:41 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: duplicate TRANS2 bounds check instead of fixing
  validate_t2()
--

commit ca40205ec216b3f90a3b4f0259a55cb547590d01
Author: Abdifatah Suruur <suruurism@gmail.com>

smb: client: bound SMB1 TRANS2 data area in POSIX ACL query

This patch checks that the SMB1 TRANS2 DataOffset and DataCount fields fit
within smbCalcSize() in cifs_do_get_acl() before passing the response
buffer to cifs_to_posix_acl().

> diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
> index 28181b0f005d9..d08d0474a62f7 100644
> --- a/fs/smb/client/cifssmb.c
> +++ b/fs/smb/client/cifssmb.c
> @@ -3556,9 +3556,18 @@ int cifs_do_get_acl(const unsigned int xid, struct=
 cifs_tcon *tcon,
>  		else {
>  			__u16 data_offset =3D le16_to_cpu(pSMBr->t2.DataOffset);
>  			__u16 count =3D le16_to_cpu(pSMBr->t2.DataCount);
> -			rc =3D cifs_to_posix_acl(acl,
> -				(char *)&pSMBr->hdr.Protocol+data_offset,
> -				acl_type, count);
> +			unsigned int rsp_len =3D smbCalcSize(&pSMBr->hdr);
> +
> +			if (data_offset > rsp_len ||
> +			    count > rsp_len - data_offset) {
> +				cifs_dbg(VFS, "%s: data area offset %u count %u past response length=
 %u\n",
> +					 __func__, data_offset, count, rsp_len);
> +				rc =3D -EINVAL;
> +			} else {
> +				rc =3D cifs_to_posix_acl(acl,
> +					(char *)&pSMBr->hdr.Protocol+data_offset,
> +					acl_type, count);
> +			}

[Severity: Low]
Should this DataOffset and DataCount bounds check live in validate_t2()
instead of being duplicated in cifs_do_get_acl()?

validate_t2() is static to fs/smb/client/cifssmb.c, already has the
smb_hdr needed for smbCalcSize(), and is shared by 21 TRANS2 handlers.
Several callers (such as CIFSSMBPosixLock() and CIFSFindFirst()) already
duplicate this check, while over a dozen others remain unguarded.

Moving the smbCalcSize() check into validate_t2() (while taking care with
zero-count responses if legacy servers leave stale offsets) would protect
all TRANS2 callers in one place.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214102352.7306=
8-1-suruurism@gmail.com?part=3D3
