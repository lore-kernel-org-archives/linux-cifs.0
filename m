Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796754749;
	b=YW2hgl8ZQEP2s3KZUHSwNhbhp9ufSoNkgaSTqiXaZW7rTn5dLIaa5mAo28zKRtFZhm4a
	 M6VweJ12SiVdF3NyC4dDxl1T6XLydv1VE2z7bR5FtBFGkOpA9pquBk3bYnZ9tu+3woox0
	 cuXeyt0CGYdmt7zVW0aCwyZT/hPjcXw9Ry/lI2r0JI9QSjHLskmD/xpE45RlU9vBsNVcy
	 CA81HiTmKIVCIER0nfA4+xrB/MLlCc1WzK6goyiLj4hLPLA75FKjy7/Fbs5TXt9XORoai
	 e57dqBva4/O+Lsm2v2nREHCwXkyBGNZPPyaYAhXnXZ2EW+TpMdhKr6NE9WPzK7MLeZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796754749;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=z1+poWs5YneOhXPzy4naWqvdKYoA55ar1vgbMjMrMI8=;
	b=1QzpQqQkNf8lNP4GnlKsGk/rbF3E7orbTzIy243lthZUdwrDFQ7IGzxYLYU8sL464HDC
	 Rg9E2amIpq+EcaoEviqfyuOl4UoL/bvqhRDshDtr61G8SN5sm62yDKVGzUjjrRxEEbT57
	 Gp6T3S0rPMCflQiZxyXviGA9uVoJHLhOFniCPMx+SMDfx/o5y9LoiG/36/KKL3IkXk3uV
	 gZnQuhJG+H4Vtd2JSqzD4VyZzdmIGCdj7xXQsyzhL/346dJaQxAicJ0cwxo4b/vI87ndv
	 h9LJ0GARgrRwQ6Q0RxwmLkESbRaatHm+g0O9vT18MEV7WL+FtpwTUHOOICGigCMAn/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MX9Xplus;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECEAF606A31D;
	Tue,  8 Dec 2026 18:32:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MX9Xplus
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EE5B1F0092B;
	Tue,  8 Dec 2026 18:32:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796754748;
	bh=z1+poWs5YneOhXPzy4naWqvdKYoA55ar1vgbMjMrMI8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MX9XplusY+9FbrKxf0LQ/dZAOlQOBDYBMYU/1poyb3acLaS/2+3hOEiUqj+P6BYRB
	 LVGfQPAulVH3joe9hqsxWuZYzhzslvJCAc61PGwR+8oJeyoYU+Oi3MkskiKXkgbn5L
	 G85MlLHwRTrZxfcyIZvVWGdkI6sp8jcM7WyoT6wOZowq7jmkGdd5mWuDEE83QmWSOl
	 LcmVHXlqgduNqzA1EY9s1ncJNt6TF+uDkPQ9w6XZ7CiRJkOCxwpvnNtDbCj8vpjiWT
	 E85xiA/Jret6+7Pt/JENuqxbNChoyuwl7b87st2qQAVRrEvTQq0j1KKd6fg4yIoxY+
	 kYwaQJdenMZ8w==
Message-ID: <sashiko-outbox-257255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 05/12] fs: add VFS implementation of xflags masks to
 fileattr API
Reply-To: sashiko-reviews@lists.linux.dev
To: koraynilay <koray.fra@gmail.com>
Cc: ntfs@lists.linux.dev, linux-cifs@vger.kernel.org, dsterba@suse.cz, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261208174557.468649-6-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
 <20261208174557.468649-6-koray.fra@gmail.com>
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
Date: Tue, 08 Dec 2026 18:32:27 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] fs: fileattr_set_to_masks() rejects omitted read-only flags
  in FS_IOC_SETFLAGS
- [Low] fs: fileattr_set_to_masks() drops extsize/cowextsize when xflag
  bit is clear
--

commit 5eb38a0c962876d89bf66c0d33c83d68b6c94c13
Author: koraynilay <koray.fra@gmail.com>

fs: add VFS implementation of xflags masks to fileattr API

This commit adds read-write and read-only xflags masks to struct
file_kattr along with conversion helpers between masked and legacy
read-modify-write fileattr requests.

> diff --git a/fs/file_attr.c b/fs/file_attr.c
> index f814aed6668bf..c6eab118db4ec 100644
> --- a/fs/file_attr.c
> +++ b/fs/file_attr.c

[ ... ]

> +/*
> + * Convert FSSETXATTR input format without masks, coming from userspace,=
 to
> + * input format with masks, for filesystems that already support masks.
> + */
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
> +	} else { /* if (fa->fsx_valid) */
> +		changed =3D fa->fsx_xflags ^ old_ma->fsx_xflags;
> +		changed &=3D FSX_FSXATTR_SET_MASK;
> +	}

[Severity: Medium]
Can this break FS_IOC_SETFLAGS callers that do not preserve read-only
flags from old_ma->flags?

Because changed is computed by XORing fa->flags with old_ma->flags, any
read-only flag set on the inode that a direct FS_IOC_SETFLAGS caller omits
sets a bit in changed outside old_ma->fsx_xflags_rw_mask and fails with
-EOPNOTSUPP.  By contrast, the fsx_valid branch masks out read-only bits
with FSX_FSXATTR_SET_MASK.

For example, once commit "ntfs: support the fileattr API masks in
ntfs_fileattr_get/set()" places FS_XFLAG_CASEFOLD in fsx_xflags_ro_mask,
direct FS_IOC_SETFLAGS calls omitting FS_CASEFOLD_FL (e.g., flags =3D 0) on
a case-insensitive NTFS mount regress from succeeding to -EOPNOTSUPP.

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
Does this silently drop an invalid non-zero fsx_extsize or fsx_cowextsize
when its corresponding xflag bit is clear?

If a legacy FS_IOC_FSSETXATTR or file_setattr() call without masks passes
a non-zero fsx_extsize while FSX_EXTSIZE_MASK is clear in both old_ma and
fa (or similarly for fsx_cowextsize and FS_XFLAG_COWEXTSIZE), the bit is
never added to new_rw_mask.

With the bit clear in fa->fsx_xflags_rw_mask, fileattr_set_prepare()
skips it.  On a mask-aware filesystem supporting extent size hints (such
as XFS once converted, where xfs_inode_validate_extsize() returns
-EINVAL), this turns an invalid request into a silent no-op returning 0.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208174557.4686=
49-1-koray.fra@gmail.com?part=3D5
