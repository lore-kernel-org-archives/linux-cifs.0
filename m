Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796829115;
	b=yC8+Y7xe9EUHlhlsiFbOSACpYBeddy+JLooyyDvJfy/oB3dXVoS+4sf3EN8mdwA/tqRe
	 2xZT9xj769gTy6EPFkOfNLVPRqKANytiRv1+LbGE3ZwfV8bdl4BawsklZP0lpNTPiWD1y
	 WgHUlo0Yw653ijLJzq+UyscBq4nPwtWrWSnYuH6bloFKl8lSEe45QCoRaLhHGQKjZOKit
	 qJKTFTK3KlqZAnVEFJ2TbRWWheYzJGzVXiIYKKI8zd1/6QZ1+E5J1VdjxGdMWnfZDAaIp
	 jVWlGlO5bINhphHh8Bi3akuodm3RYEgooxtOXonf0Oh84khsoa/C4mAcbnI0tZy54uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796829115;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9yREIzRQ1d4fAMH1/84EDRFHHkMO0hhmcedlLRQDgKY=;
	b=QYIvEH5To1rwpfaCfKm06iT2nEW2KbxuOHBuvJjxQbM9Ytmi+7YfaNObuTSFqUxGpW/L
	 xxz2tF4zDdKpWLxG92wSrFsr+9OCvV3d9H3mS5rMY0b+INKIp7Io8hPdKnd4YVDcqLfDY
	 l6SnJTwEp1u2klJjQLl3KZ0NSY7nUIWzTvVEWIoCNYh10eX4pShYamiiEVsCfJatKxXsa
	 EI0pbulGIfoVNF73wEr3KaPIdGetmjmBGphobBk0Ojs65oyktb+KtPS3EuE3eIDdAmk0/
	 Cd//jmxm8d1iFV4WsJgvPyZHHXTM3zKFZNUfzo17+eLw0WMoUr/aZ22GzGiVhdV1KqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUEtyfXK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A291B606A31D;
	Wed,  9 Dec 2026 15:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aUEtyfXK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29BAE1F0092B;
	Wed,  9 Dec 2026 15:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796829115;
	bh=9yREIzRQ1d4fAMH1/84EDRFHHkMO0hhmcedlLRQDgKY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aUEtyfXKOMhW4Kkxtbf/tlN5lBMvN7syoW104oJmNheLbP0XC/h9Dvhw435Na8SWv
	 T+i6/hpeNYg+QAzQoYfz1YqMaNH3meqAA3PAMK5aZwpiiOK7q/4INkyDvmzZKOf5Kw
	 armBSUV4rzZTSlJCq46sSb4YnakVpWghHZCGITNtpwgr+PUkTGtxucQ7B4bbAFprJ+
	 ITjYoGHUj9bKu/pvkVN5pw3P84aY1a2Y0tEwoLcsZyDsG6LZ5BIpbR1evnBQduGlut
	 HgmCY99rWh8KzPoPeqU/2FU5RyxH8HXlRI1UhnsfdrO7SFsnIZAcPa23Oo9CWlIywM
	 qhwrfYDAArskA==
Message-ID: <sashiko-outbox-259005@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 05/12] fs: add VFS implementation of xflags masks to
 fileattr API
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261209143951.211723-6-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
 <20261209143951.211723-6-koray.fra@gmail.com>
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
Date: Wed, 09 Dec 2026 15:11:54 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fs: fileattr_set_to_masks() rejects omitted read-only flags
  in FS_IOC_SETFLAGS
- [Low] fs: fileattr_set_to_masks() drops extsize/cowextsize when xflag
  bit is clear
--

commit 8707eed3251ce653af8492c0ac3912e2ea65cc0b
Author: koraynilay <koray.fra@gmail.com>

fs: add VFS implementation of xflags masks to fileattr API

This commit adds read-write and read-only xflags masks to struct
file_kattr along with conversion helpers between legacy RMW fileattr
requests and mask-based filesystems.  It also clears masks in ecryptfs
and overlayfs .fileattr_get() callbacks.

> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index f814aed6668bf..c6eab118db4ec 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c

[ ... ]

> +static int fileattr_set_to_masks(struct file_kattr *fa,
> +				 const struct file_kattr *old_ma)
> +{
> +	u32 changed =3D 0;
> +	u32 new_rw_mask =3D 0;
> +	u32 new_xflags =3D 0;
> +
> +	if (fa->flags_valid) {
> +		/*
> +		 * Assume that if the filesystem supports masks it supports its
> +		 * writable FS_*_FL flags via FS_XFLAG_* and fsx_xflags_rw_mask.
> +		 */
> +		changed =3D fa->flags ^ old_ma->flags;
> +		if (changed & ~xflags_to_flags(old_ma->fsx_xflags_rw_mask))
> +			return -EOPNOTSUPP;
> +
> +		changed =3D flags_to_xflags(changed);

[Severity: Medium]
Does this reject direct FS_IOC_SETFLAGS callers that omit read-only flags
currently set on the inode?

XORing fa->flags with old_ma->flags sets bits for any read-only flags
present in old_ma->flags that the caller did not include, causing the
~xflags_to_flags(old_ma->fsx_xflags_rw_mask) check to return -EOPNOTSUPP.

By contrast, ext4, xfs, and baseline ntfs allow omitting read-only flags
such as FS_CASEFOLD_FL.  Once commit "ntfs: support the fileattr API masks
in ntfs_fileattr_get/set()" enables masks, non-RMW FS_IOC_SETFLAGS calls
on case-insensitive NTFS mounts will regress to -EOPNOTSUPP.

> +	} else { /* if (fa->fsx_valid) */
> +		changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
> +		changed &=3D FSX_FSXATTR_SET_MASK;
> +	}
> +
> +	new_xflags =3D fa->fsx_xflags;
> +
> +	new_rw_mask =3D changed;
> +
> +	if (fa->fsx_valid) {
> +		if (fa->fsx_extsize !=3D old_ma->fsx_extsize)
> +			new_rw_mask |=3D new_xflags & FSX_EXTSIZE_MASK;
> +
> +		if (fa->fsx_projid !=3D old_ma->fsx_projid)
> +			return -EOPNOTSUPP;
> +
> +		if ((new_xflags & FS_XFLAG_COWEXTSIZE) &&
> +		    fa->fsx_cowextsize !=3D old_ma->fsx_cowextsize)
> +			new_rw_mask |=3D FS_XFLAG_COWEXTSIZE;
> +	}

[Severity: Low]
Can this silently drop invalid non-zero fsx_extsize or fsx_cowextsize
values when their xflag bits are clear?

If a legacy FS_IOC_FSSETXATTR or unmasked file_setattr() caller passes a
non-zero fsx_extsize or fsx_cowextsize while the corresponding xflag bit
is clear in both old_ma and fa, new_rw_mask omits that bit (or stays 0).

Because fileattr_set_prepare() only checks bits in fsx_xflags_rw_mask, a
mask-aware filesystem that supports extent size hints (such as XFS once
converted) will treat this as a no-op and return 0 instead of rejecting
it with -EINVAL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209143951.2117=
23-1-koray.fra@gmail.com?part=3D5
