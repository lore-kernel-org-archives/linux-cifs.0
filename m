Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648874;
	b=S1nTJCOFIdPAcbKXhPCcOy290TyRK6zUBzuiGvGYVT5xKUhSRZGif4/Gigz97LxNIU+P
	 v3oKg8leJVr4IGn7AQ+Ix9B51P0Kpl2Wsq7GahbleCO8cgpTW7xbxMse0E28dt+1FtXdm
	 L+30dgPCpHt6YpC+mrOT9JDhDJhrHDp9abRMBX52WKrezWYrWe/94HjiotriuwWBmGk/m
	 F7pCyMRTgROeqUjeDvkiMOZK+fVYP+0K7BZPNm3rnTTfIJB7zI8ww5K+Gj5PMf8Pf6Jqw
	 n+RwYT6jueaeV2HoYpp4d4Vjyu6sNfQit/WxRPDKl1FkTnbRdNwEsxAvshlnZXTCp4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648874;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LUkdBiz76uXP35MRu8MBV+Zlrvmqd53+HG2Bd1mxIoU=;
	b=kyfgqXLL9GJTt/rDPhJ0uc7qwYs6L87mtZcKD/iPvDyKYqOAm8S7EarAvN5XqzpapvPf
	 7fTLWl8L2qaXGy7Hf3EjPpT1+vv2e8uxlSKKA7g1zrPkUWaGRtMmi/az8v6ZrSrbyprQN
	 zxRULy6Xdlmj7fclneE4g3ee3cj/evX4W6yzRAzJ/+z1HU+v6FbENxTTOOBjp69/Q7UeF
	 zgN3iYXt7XfwNj5mU5z2kr569TVqlHQiSUNx6PrKxMtdINvMzAu2UDqJ0qFUJ/YOKjy6p
	 NuQmW3vgdXDja5XxfuEwBDO2HGOwigBs7IaAO7tjhy9fthOlsbqwFl2mMUEv8i6cXrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BR3mUQz5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 691FE606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:41:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BR3mUQz5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 338D11F000DA;
	Wed, 30 Dec 2026 16:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648874;
	bh=LUkdBiz76uXP35MRu8MBV+Zlrvmqd53+HG2Bd1mxIoU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BR3mUQz53ALjgAsPC5y23uK7gVgYEPlXeEmWmWdZxwvPgK4nfiQmrCLk+kLZa50Vm
	 +Ao1t1gPCmHpFjWz4/d1hP4rH9ALpgh27YRE3BW9ba5SC0FGivxPEOG8h2a78rTvMg
	 YSCy49/8aFaN6LXvkt64r+Mxj5YOoBzCAdL7JDZ2/7iRofeXENRgqvz3p530H/4jfs
	 GHZtot6BOKRIc7j/p12SPCq6DD1/XA3eKJsoYKrvcGKcvem/d+8HxE/kS3nhb002R1
	 SYGvR1CgR1YlUqP6xT/ygTXckwQzAilEKBnimvtHBNosz8GQIWQ2HBgVdPOYvkTHO6
	 3k5GYg9Q6JVBA==
Message-ID: <sashiko-outbox-293087@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: do not extend a named stream by a write of no
 data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230163255.780967-1-icb@fastmail.org>
References: <20261230163255.780967-1-icb@fastmail.org>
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
Date: Wed, 30 Dec 2026 16:41:13 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: ksmbd_vfs_stream_write() rejects 0-byte writes at >=3D
  XATTR_SIZE_MAX
--

commit 4b6c01272829c58163461dc091287972aea0458d
Author: Ian Bridges <icb@fastmail.org>

ksmbd: do not extend a named stream by a write of no data

This commit adds an early exit in ksmbd_vfs_stream_write() when count is
zero so that zero-length writes do not extend the backing xattr.

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index b700bc6d6eeee..0c7f6dafce6a6 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c
> @@ -457,6 +457,10 @@ static int ksmbd_vfs_stream_write(struct ksmbd_file =
*fp, char *buf, loff_t *pos,
>  		err =3D v_len;
>  		goto out_revert;
>  	}
> +	/* As for a file, a write of no data does not extend the stream */
> +	if (!count)
> +		goto out_revert;

[Severity: Medium]
Does ksmbd_vfs_stream_write() still reject zero-length writes at offsets >=
=3D
XATTR_SIZE_MAX?

Earlier in ksmbd_vfs_stream_write(), the upper bound check runs before the
new !count check:

fs/smb/server/vfs.c:ksmbd_vfs_stream_write() {
    ...
	if (*pos < 0 || *pos >=3D XATTR_SIZE_MAX) {
		pr_err("stream write position %lld is out of bounds\n",	*pos);
		return -EINVAL;
	}
    ...
}

A named stream can be XATTR_SIZE_MAX bytes long, so a zero-length SMB2 WRITE
at the end of a full 64 KiB stream (*pos =3D=3D XATTR_SIZE_MAX) fails with
-EINVAL (STATUS_INVALID_PARAMETER) instead of succeeding as regular-file
writes do in smb2_write() and generic_write_checks_count().

If count =3D=3D 0 is exempted from the XATTR_SIZE_MAX check, note that writ=
e_end
is a size_t, so updating fp->stream.pos should avoid truncating *pos on
32-bit architectures (or clamp consistently with set_file_position_info()).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230163255.7809=
67-1-icb@fastmail.org?part=3D1
