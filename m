Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991765;
	b=IVRfWP/r6g7wMjZGLFCllIGJlhSIXgD0G86hBb+wHulvZj2sWV6nJYjfvjUpl/emfmBa
	 RNqH37f4Pf1bdXSjYZ7Q/PNSiES7dwXoFFqvd/y1gQPbFxpHkSSKyJZnEEgsIJV+62TwH
	 2ZRQj02sxzOuyxVZ55hdq49vHN2l/QMlYYnP+O1ImI5QrmYciwTz07Lq1h+aMl+V7yoGX
	 sO3EeUYhk2u5qRIkzNayf5rfsjCTZzeiPWgbOnVkIaeuxWHS9sJmjxfFLSwaLOkWhizVS
	 tiF8Iw0CM0FZe0Gn1/AXz/AMSsT/LU5RPZ1JwxmBHL/4Q5K3AYhIwAL7niyzk/1oVbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IcrR02//DfJ/dKeQqpsGrRxTrdY/Di0aoUQGtIpCaaA=;
	b=z4TvY4friTum/cXcd7qVfMFZaRAnphuqJhAarpVYUxl9ChZpZOHkmykwOQlntgPog8B9
	 w7gSU1vpiq0+b9+ueP0VLxrjFmSWE/vruaiHP6ZgpfyG3KWRYUYAnez9cfv3aMXoIWr22
	 0TPStAi6STGHoS+b+9hd6VZwkVx5GJyFC85y1GBfHMDgEPwF42Mo8b0ybC5heZvgJ3xTZ
	 3sdedazeT7J/0PY8WzBckhgchfKktkt4iVOvlW5Lz2h94ba/js7lOxLwV8I+FpAX/4exw
	 N+i07WqYsQ/vagDQ42l+OFX4jgCNDmh0mvA6PhiH28QHwq7XdQzgpCuLNXW4p1Dvmvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvBpHZva;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43DC7606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 02:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DvBpHZva
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D97D41F000D9;
	Wed, 23 Dec 2026 02:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991765;
	bh=IcrR02//DfJ/dKeQqpsGrRxTrdY/Di0aoUQGtIpCaaA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DvBpHZvaKJ4H0Ng4dSseg1baFTi+DoFabb5zLu9T8JdT756DQzW59/HlnC8CyXRA5
	 rwCgYwnsy9zvY7qBhgunU+5/Qb0YH9lZhTnfWMpzQyXAdL87yjK4n8tt7gj1zNmv88
	 pBcsGfNv5PLG182K7Uqmk/yKXIIHvQ/F1J6V18ymYIrc/4xGt/80GghP/IsA4DDVG8
	 4U5FRNGwSD/KcaC4IG7GeJ5+pOW49cbO9L4TGeEnNSjT6PFaxnyvngqWZRxwFj27TD
	 DdogvlvU7mdMtpkahrTa4Gv8BvoGO8tbpW7qoWbFNpsa4XfaQE9EbfGosYYD1b7T/E
	 gE89GzsMW86ow==
Message-ID: <sashiko-outbox-285252@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: apply the remaining byte-range lock checks per
 open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223015903.18353-1-choam2426@78researchlab.com>
References: <20261223015903.18353-1-choam2426@78researchlab.com>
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
Date: Wed, 23 Dec 2026 02:09:24 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: redundant ksmbd_vfs_copy_range_valid() check in copychunk
  loop
--

commit 4aff1af702d1829023e10d7b54ae2859fda89dfb
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: apply the remaining byte-range lock checks per open

This commit updates truncate, zero data, trim, and copychunk in ksmbd to
check byte-range locks based on each open's POSIX create context flag
rather than the tree connection's POSIX extensions flag.

> diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
> index 47681d3f3be2c..6926c284f5574 100644
> --- a/fs/smb/server/vfs.c
> +++ b/fs/smb/server/vfs.c

[ ... ]

> @@ -2207,23 +2207,23 @@ int ksmbd_vfs_copy_file_ranges(struct ksmbd_work =
*work,
> =20
>  	smb_break_all_levII_oplock(work, dst_fp, 1);
> =20
> -	if (!work->tcon->posix_extensions) {
> -		for (i =3D 0; i < chunk_count; i++) {
> -			src_off =3D le64_to_cpu(chunks[i].SourceOffset);
> -			dst_off =3D le64_to_cpu(chunks[i].TargetOffset);
> -			len =3D le32_to_cpu(chunks[i].Length);
> +	for (i =3D 0; i < chunk_count; i++) {
> +		src_off =3D le64_to_cpu(chunks[i].SourceOffset);
> +		dst_off =3D le64_to_cpu(chunks[i].TargetOffset);
> +		len =3D le32_to_cpu(chunks[i].Length);
> =20
> -			if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
> -			    !ksmbd_vfs_copy_range_valid(dst_off, len))
> -				return -E2BIG;
> +		if (!ksmbd_vfs_copy_range_valid(src_off, len) ||
> +		    !ksmbd_vfs_copy_range_valid(dst_off, len))
> +			return -E2BIG;
> =20
> -			if (check_lock_range(src_fp->filp, src_off,
> -					     src_off + len - 1, READ))
> -				return -EAGAIN;
> -			if (check_lock_range(dst_fp->filp, dst_off,
> -					     dst_off + len - 1, WRITE))
> -				return -EAGAIN;
> -		}
> +		if (!src_fp->is_posix_ctxt &&
> +		    check_lock_range(src_fp->filp, src_off,
> +				     src_off + len - 1, READ))
> +			return -EAGAIN;
> +		if (!dst_fp->is_posix_ctxt &&
> +		    check_lock_range(dst_fp->filp, dst_off,
> +				     dst_off + len - 1, WRITE))
> +			return -EAGAIN;
>  	}

[Severity: Low]
Now that this first loop validates every chunk unconditionally, can the
duplicate ksmbd_vfs_copy_range_valid() check in the copy loop further
down in ksmbd_vfs_copy_file_ranges() be removed?  Since chunks is not
modified between the two loops, that second check is now dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223015903.1835=
3-1-choam2426@78researchlab.com?part=3D1
