Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797703190;
	b=pB9wLuDx+TeeIz0v7Nt4h8a/mx0XMPmVOabLch5wShzrc7pE1519G+cDWiGfHKud9n9K
	 N2Vs2VvQfpr1XiLQEVm61E+ClL7sg/WH7uA9qHFwbPA+F0LQDLrCs83KW1nAP9s027e7f
	 bHXCZslX3Ioc/X4QvZiY91gvAZwrVYFns47AKr2U7EdLzHoQikKnvcUAfgzzChuPPQNPd
	 Q8jXjpkoIANoTyhtxIiUUQV1Dqbe5YtGCp40AD9l0l2hRRswx4d3R0CqIQ46hTDcMMpvl
	 EyQnnAbSkb5emjcyAlbneQaylENUVdaTrZyFnpc+gqvI1ezv+S/Pip+uWKXjt4isx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PXaoeChe3SzQorHb4xAEtptz1GC4CW/2Bm+0FZ5HrUQ=;
	b=mQ4chXMmER0jZqgy/6H8OXkOGsak5peSw9PIF8VY46Bi+H7dXLFoxFOFJYiLCizHDpC1
	 ifGp3XkY2FlGKXHxm+tyI6KzrB2e1NWbwO8Bl9DqSdsHwxFHb7mBM6HQhPNNt93XLN0kE
	 QuFKf/EYhfs+N/nj70nan5WR/M7LORFiyX5Sg5/gSRuHM0pWq9SvWiCvIgVjsuQGJVMoP
	 r887fZlNJbxprC5Jy1kZtQcySfuuf6eOjmjjrm3QvcRCmv47fnzDTs+iUpFzZ4REb287M
	 v+lEp3Tz2emQPzS94wG7Vul9gwXR0pgk8JCQJzRXmNnifFJT0XGRpqQungJe6bA3Jdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaRMK0Pt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB14606A32F
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 17:59:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaRMK0Pt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D37391F000D9;
	Sat, 19 Dec 2026 17:59:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797703189;
	bh=PXaoeChe3SzQorHb4xAEtptz1GC4CW/2Bm+0FZ5HrUQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eaRMK0PthwQq/2m5zLk5/m22rfSz/z83G8ryALzx28ZhhkeiBavDWjHiVFB73wHCz
	 RleBsZFyJX+v2hF6bg36Fzbw/pGXRDX+g4qjvgivVGUmPuXGdfllLu7kheSuoesdtP
	 /yll7IKiIJDOekhevuGrV02OD9ECyz2B2188jMMi2PhZ9RjoxJoEpgbWpuihw+BrKE
	 5vBMYbR4WoHMOy7aaaLeZkejtqw/N3ZKPaklZQxTbfowwkWo3KIDXTWbdn6MfGpA5x
	 OB/4JQ4R03E/BunEgXY308p9VmQVNEXkJvOTNvAKj9LxSRXYiNeBdalMqwTPME/zTZ
	 bqM9ix+VytjkA==
Message-ID: <sashiko-outbox-279725@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH] smb/client: resume cached directory scans without
 serializing readers
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261219174903.707986-1-chenxiaosong@chenxiaosong.com>
References: <20261219174903.707986-1-chenxiaosong@chenxiaosong.com>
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
Date: Sat, 19 Dec 2026 17:59:49 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] smb/client: shared resume hint thrashes and bounces in
  emit_cached_dirents()
- [Low] smb/client: undisclosed tlink lifetime fix bundled in
  cifs_readdir() commit
--

commit 5181e75b22326b128ba2d1e8948f377c643c6b21
Author: ChenXiaoSong <chenxiaosong@kylinos.cn>

smb/client: resume cached directory scans without serializing readers

This commit saves a resume pointer on struct cached_dirents so subsequent
getdents64() calls can continue without restarting from the head, and
releases de_mutex before emit_cached_dirents() so readers can walk the
completed list in parallel.

> diff --git a/fs/smb/client/cached_dir.h b/fs/smb/client/cached_dir.h
> index fc756836da95a..5da2f835087be 100644
> --- a/fs/smb/client/cached_dir.h
> +++ b/fs/smb/client/cached_dir.h
> @@ -27,6 +27,7 @@ struct cached_dirents {
>  	struct mutex de_mutex;
>  	loff_t pos;		 /* Expected ctx->pos */
>  	struct list_head entries;
> +	struct cached_dirent *resume;	/* First entry left by dir_emit() */
>  	/* accounting for cached entries in this directory */
>  	unsigned long entries_count;
>  	unsigned long bytes_used;
> diff --git a/fs/smb/client/readdir.c b/fs/smb/client/readdir.c
> index 5d335f12eb244..57fa65dc90cb6 100644
> --- a/fs/smb/client/readdir.c
> +++ b/fs/smb/client/readdir.c
> @@ -871,13 +871,25 @@ find_cifs_entry(const unsigned int xid, struct cifs=
_tcon *tcon, loff_t pos,
>  	return rc;
>  }
> =20
> -static bool emit_cached_dirents(struct cached_dirents *cde,
> +static void emit_cached_dirents(struct cached_dirents *cde,
>  				struct dir_context *ctx)
>  {
>  	struct cached_dirent *dirent;
>  	bool rc;
> =20
> -	list_for_each_entry(dirent, &cde->entries, entry) {
> +	dirent =3D list_last_entry_or_null(&cde->entries, struct cached_dirent,=
 entry);
> +	if (!dirent || ctx->pos > dirent->pos)
> +		return;
> +
> +	/*
> +	 * Readers share the hint.  If a seek or another reader put it
> +	 * ahead of the requested position, restart at the head.
> +	 */
> +	dirent =3D READ_ONCE(cde->resume);
> +	if (!dirent || ctx->pos < dirent->pos)
> +		dirent =3D list_first_entry(&cde->entries, struct cached_dirent, entry=
);
> +
> +	list_for_each_entry_from(dirent, &cde->entries, entry) {
>  		/*
>  		 * Skip all early entries prior to the current lseek()
>  		 * position.
> @@ -900,11 +912,12 @@ static bool emit_cached_dirents(struct cached_diren=
ts *cde,
>  		rc =3D dir_emit(ctx, dirent->name, dirent->namelen,
>  			      dirent->fattr.cf_uniqueid,
>  			      dirent->fattr.cf_dtype);
> -		if (!rc)
> -			return rc;
> +		if (!rc) {
> +			WRITE_ONCE(cde->resume, dirent);
> +			return;
> +		}
>  		ctx->pos++;
>  	}
> -	return true;
>  }

[Severity: Medium]
Can sharing a single cde->resume pointer across concurrent readers still
fall back to quadratic rescans and bounce the cacheline?

Because cifs_dir_ops registers .iterate_shared =3D cifs_readdir, multiple
open descriptors can call emit_cached_dirents() in parallel at different
offsets.  When a leading reader updates cde->resume, a trailing reader
sees ctx->pos < dirent->pos, restarts at list_first_entry(), and
overwrites cde->resume with its earlier position, which then forces the
leading reader to skip forward on its next batch.  The commit's own
4-vCPU benchmark shows this: with 4 readers, 4 KiB buffers reach 1379
scans/s (1.69x single-reader throughput), half of 32 KiB's 2762 scans/s.

In addition, cde->resume sits immediately after cde->entries, so every
partial getdents64() call dirties and bounces that cacheline across CPUs
while falsely invalidating cde->entries read by list_last_entry_or_null().

Storing per-open-file resume state or indexing completed dirents in an
immutable array or xarray keyed by pos would avoid both cursor thrashing
and shared cacheline writes.

[ ... ]

> @@ -1133,31 +1148,27 @@ int cifs_readdir(struct file *file, struct dir_co=
ntext *ctx)
>  	}
> =20
>  	rc =3D open_cached_dir(xid, tcon, full_path, cifs_sb, false, &cfid);
> -	cifs_put_tlink(tlink);
>  	if (rc)
>  		goto cache_not_found;

[ ... ]

> @@ -1273,6 +1284,7 @@ int cifs_readdir(struct file *file, struct dir_cont=
ext *ctx)
>  rddir2_exit:
>  	if (cfid)
>  		close_cached_dir(cfid);
> +	cifs_put_tlink(tlink);
>  	free_dentry_path(page);
>  	free_xid(xid);
>  	return rc;

[Severity: Low]
Should moving cifs_put_tlink(tlink) to rddir2_exit be split into a
separate commit or documented in the commit message?

When file->private_data is NULL, cfid holds no reference on tcon, while
close_cached_dir(cfid) -> smb2_close_cached_fid() accesses cfid->cfids
and cfid->tcon.  Dropping tlink right after open_cached_dir() left idle
non-master multiuser tlinks at tl_count =3D=3D 0, allowing cifs_prune_tlink=
s()
to prune the tlink and free tcon while cfid was still in use.

Splitting this lifetime fix out with Fixes: d87c48ce4d89 ("cifs: cache
the dirents for entries in a cached directory") would let stable kernels
backport it independently.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219174903.7079=
86-1-chenxiaosong@chenxiaosong.com?part=3D1
