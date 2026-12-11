Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797029896;
	b=I1bqcd6wMjRG4pX6PbRH29LgTPoG2/xx4Lzf6s8huqQSNzdkzXLXBuvB7QIOvGil7b4y
	 R7QBn1JOAgH9MeM8HDVW3ELVROnXhrGx92PWlo9iKFguy5ed5ZKcKKHJXFlFTQGD3vRyt
	 GIeV1YCbw84rqwHa80Ijjjr4OYtzzz/icgkKzpsyiZBIqrfg1nPevd7hl4KxAx9/rowXs
	 rQ/8rpzjgbJpxtv3oIxTICTzkki9PK9O1ZuasVi4goE4QjZE/J3Y5rmpTp33cqJ07LAnU
	 uLSSfymqxqrtHdcIJZlmwQbZ5MGb+1nMV6B4xV03myM2ABLIt/MsNygNgbHd/z3iRXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797029896;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=q8ZS4DZqR6ZVPm0VlcUFeJS1FOEi5tYq66nlJ7uRysM=;
	b=0bEkWxgJJILeBIWgE5xsZAzKu2DNNlQ26dTYty1HZZoO2pCLtC+pa/g3mV5zvRJSZ/ha
	 /+U9dMWfrY3D25nfElAGgj4FN45RPawKrnazMVyUYvocCrIlz75gGJPdBOR7S+mp2A6Ps
	 lKDvbJb3M/Ma41/X3d0uNbP1ojJ62PDJIe3Eh2jW0JIg/5vMWeNYh4ZH4tUhm8hudQcHS
	 FInDBeKd+eCEIf2V8vNmlHiDz8vseVRXNBwgOq0109W0HpVuNmRqILMPd/WAhBAjelz/g
	 qApl2SVDr+fgm5ZlzCWOJheNaTKhb+QVxIfIR1RMOcBQasLgBPzGbVkCWGdFV0/sHeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExzmGqId;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C6E606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 22:58:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExzmGqId
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 392601F01562;
	Fri, 11 Dec 2026 22:58:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797029896;
	bh=q8ZS4DZqR6ZVPm0VlcUFeJS1FOEi5tYq66nlJ7uRysM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ExzmGqIdIcqcwHUlNwjekou52hP6yhZxs57FWo3U0ES5UV+indoCkzEsQzny2d/8V
	 5YX/+BELEomSuGYJtXBd3Zs4+QdZ8YfsCbjIpw+xJZXiCFTPMq+RGQ5HpjpUA8AFY8
	 fkYRjCmVXGVn3OZKNkyynDzxhKuHPoyVp8DnG5no21wg/exLRF37y1zYhkRLaF5v5O
	 actFNIUTdMc6f/D1SvuB/ydscwNy8rYw8CN3vCOogxaFL3SzXXrvJ4o4OzV/QJlpY+
	 NX4DRWsNNIwpQzN4wKkY9OGY0qHnfVme1bmsV0ljWPnYlIXmUD0B32jBmasBJTPMmt
	 ZBzbU3+M472IQ==
Message-ID: <sashiko-outbox-264708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: keep the current mount options on remount
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yifan Feng" <evanfengff@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211224017.66833-1-evanfengff@gmail.com>
References: <20261211224017.66833-1-evanfengff@gmail.com>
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
Date: Fri, 11 Dec 2026 22:58:15 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Medium] smb: unlocked ctx snapshot in smb3_init_fs_context() races
  with remount
- [Medium] smb: inherited resilient/persistent flags break remount
  option parsing
- [Medium] smb: inherited nullauth lets remount ignore username=3D change
- [Medium] smb: client: smb3_init_fs_context() inherits sloppy flag
  across remounts
- [Low] smb: client: stale uid/forceuid latches re-trigger on remount
- [Low] smb: client: stale forceuid/forcegid latches persist across
  remounts
--

commit bead2b4945007d127bfaf8ae79dfbba79e28b1ae
Author: Yifan Feng <evanfengff@gmail.com>

smb: client: keep the current mount options on remount

This commit changes smb3_init_fs_context() to initialize a reconfigure
context by copying the active non-string mount options from cifs_sb->ctx
instead of starting from defaults, while allowing actimeo=3D to override
inherited acregmax and acdirmax values.

> diff --git a/fs/smb/client/fs_context.c b/fs/smb/client/fs_context.c
> index abc29500a664b..be88a77bd7dc4 100644
> --- a/fs/smb/client/fs_context.c
> +++ b/fs/smb/client/fs_context.c

[ ... ]

> @@ -1965,6 +1972,15 @@ int smb3_init_fs_context(struct fs_context *fc)
>  	if (unlikely(!ctx))
>  		return -ENOMEM;
> =20
> +	if (fc->purpose =3D=3D FS_CONTEXT_FOR_RECONFIGURE) {
> +		smb3_fs_context_copy_no_strings(ctx, CIFS_SB(fc->root->d_sb)->ctx);
> +		ctx->rsize =3D 0;
> +		ctx->wsize =3D 0;
> +		fc->fs_private =3D ctx;
> +		fc->ops =3D &smb3_fs_context_ops;
> +		return 0;
> +	}

[Severity: Medium]
Can this unlocked copy of cifs_sb->ctx race with a concurrent remount?

do_remount() and sys_fspick() call fs_context_for_reconfigure() without
holding sb->s_umount, while smb3_reconfigure() modifies and overwrites
cifs_sb->ctx in place under sb->s_umount:

CPU0                              CPU1
do_remount()
  fs_context_for_reconfigure()
    smb3_init_fs_context()
      memcpy(ctx, cifs_sb->ctx)   smb3_reconfigure()  [holds s_umount]
        <-- data race               smb3_cleanup_fs_context_contents()
                                    memcpy(cifs_sb->ctx, new_ctx)

This unsynchronized memcpy() can produce a torn copy of struct
smb3_fs_context, including its ops/vals pointers or bitfields.

Even without tearing, a task that snapshots cifs_sb->ctx (for example
through fspick() or an overlapping remount) and commits after another
remount will overwrite the intervening update in smb3_reconfigure(),
reverting options such as file_mode or undoing multichannel changes.

smb3_init_fs_context() cannot take sb->s_umount directly because
do_umount_root() already holds it for write.  Recording parsed options
and applying them onto cifs_sb->ctx inside smb3_reconfigure() while
sb->s_umount is held would avoid both races.

[Severity: Medium]
Does inheriting ctx->resilient break mount(8) remounts on Continuously
Available SMB3 shares mounted with resilienthandles?

On a Continuously Available share, cifs_get_tcon() enables
tcon->use_persistent without clearing cifs_sb->ctx->resilient, so
cifs_show_options() prints persistenthandles in /proc/mounts.  When
mount(8) passes persistenthandles back during remount,
smb3_fs_context_parse_param() sees both the inherited ctx->resilient and
persistenthandles and fails with -EINVAL ("persistenthandles mount
options conflict").

Because Opt_persistent and Opt_resilient never clear opposing flags
inherited from cifs_sb->ctx, toggling between persistenthandles,
nopersistenthandles, and resilienthandles on remount is also rejected
with -EINVAL.

[Severity: Medium]
Will inheriting ctx->nullauth let a remount silently ignore a username=3D
change on a guest or anonymous mount?

When ctx->nullauth is copied as 1, smb3_fs_context_parse_param() hits
"if (ctx->nullauth) break;" in Opt_user and leaves ctx->username as
NULL.  smb3_verify_reconfigure_ctx() only rejects username changes when
new_ctx->username is non-NULL, so "mount -o remount,username=3Dalice /mnt"
now succeeds while keeping anonymous access instead of returning
-EINVAL.

[Severity: Medium]
Should ctx->sloppy be cleared for FS_CONTEXT_FOR_RECONFIGURE?

There is no nosloppy option, so a share initially mounted with sloppy
keeps ctx->sloppy set in cifs_sb->ctx.  On a later remount without
sloppy, smb3_fs_context_parse_param() returns 1 instead of -ENOPARAM or
-EINVAL for unknown or malformed options.

Under fspick()/fsconfig() that silently ignores the bad option; under
mount(2), if the bad option is last, smb3_fs_context_parse_monolithic()
returns 1 and causes do_remount() to skip reconfigure_super() and return
1 instead of -EINVAL.

[Severity: Low]
Is it intentional that inherited uid_specified and forceuid_specified
latches re-trigger in smb3_handle_conflicting_options() on every
remount?

Unlike multichannel_specified and max_channels_specified, these flags
remain set in cifs_sb->ctx after initial mount.  On a share mounted with
uid=3D or gid=3D without explicit forceuid/noforceuid, every subsequent
remount re-enters smb3_handle_conflicting_options() and logs the
implicit forceuid/forcegid pr_notice again.

Conversely, if an initial mount passed forceuid without uid=3D and had it
ignored, forceuid_specified stays true in cifs_sb->ctx and suppresses
implicit forceuid when uid=3D is later supplied on remount.

[Severity: Low]
Does smb3_handle_conflicting_options() leave forceuid_specified and
forcegid_specified out of sync with override_uid and override_gid across
remounts?

After implicitly enabling override_uid/override_gid, forceuid_specified
and forcegid_specified remain false, so subsequent remounts keep logging
the pr_notice message.

After ignoring forceuid/forcegid without uid=3D/gid=3D, they remain true and
block implicit override_uid/override_gid if uid=3D/gid=3D is later passed on
remount.  Updating them in both branches avoids both regressions while
keeping uid_specified and gid_specified intact for fs_context_set_ids().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211224017.6683=
3-1-evanfengff@gmail.com?part=3D1
