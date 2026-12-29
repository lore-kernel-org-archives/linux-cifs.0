Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798545392;
	b=oRtUf5vPX0OCxa9z162FmuzXYXZGCQwmEqYCr9NGKZH+1431oT3cTBxbLbm8OqpwBrhl
	 3790OlUOE2/luWJm3gvgB+f0zqMFj1ddFVNHKIOTZJnH3jYH4dXVlMatS4FnM8ZFfUCW4
	 8FjFE4BCc/7VgbgbYHUVwtmFxBkkISmRMLZGyiKRTubwY2n+aJN9kP0aHD8xW5FuEWK5W
	 Cjea9KLZgSeEHhor4YPaqfFcGJf3RweDC5oaBEBFzdSY3c6Qzp3gtuQNMFBFK2l/dt7bv
	 8ZqZwsfbfo7HolfUa+HzD8Su5tBkrhIhOVnuTLFHUKN7AmyF2DOi5HB5rdGjTyi1NDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798545392;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=87t8G4BylLk/CxvQ0NS329H1LK22D2o8IzmAhc19l+w=;
	b=mBtKomfuTLq2oy1D1GXQwMutt1uza//oXkTeOd06Pcw6K0/r29fNcNhMT54zQ6y3+Rmt
	 5olqWtWUFIl6noVrS5rwfpMgXLnjZe6DfG6SPnWd4Dx1HcXgEZT28UtpRgE6mnryVbmJH
	 l19jWxlM8ouVm/iLIlTf6Mq7SOWeKfp2xyLggsJ+4sDvzJYBkRzdm2Qu7Vqmjx64BXoOC
	 ZCtAvKfldF8V2RdMYOAaO4DDF76Uf3vUXjBfoGsOo4C8RxuV4H+RXQTgUwpU1mCfhSMXw
	 LQHhKOBB0Tn4D7MLJT3DZHTTp60ALqJhFwrLs8uX6q/3v4i6Gic345+AxmVVxvmOQYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7xifF+S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35805606A335
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 11:56:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c7xifF+S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA00A1F000DA;
	Tue, 29 Dec 2026 11:56:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798545392;
	bh=87t8G4BylLk/CxvQ0NS329H1LK22D2o8IzmAhc19l+w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c7xifF+SKnE2UNuwokgMjkZTMDoCADLW571iFD/4a5eF3L9JaCvsdhRdDxQ/PnOi4
	 gh9FEgUPRlxvS8jiqtPD5eTRKsepj0m37pIHKbMwn4YUT5MQhiH8jM0kaX2i3fGWHK
	 BjWkP5bKqZT/cMBD8POIY5jM5htJEu/Esw7MpRgQaGGk88zk6PTLR9PFrIAe8D5EyJ
	 gytMQhKFAKqzft7bCP2XMkVwE1dbIjspRG0hmRlDgrS1KQkfar/qHwsw956/hSRcle
	 KsG6IAUz5/sLE/iKu6M9Ss9pbjqmh6tujHt+bHOy00JQrBQlUuuPAQcfrkdSZk1PmA
	 DrvDLrfMmafZQ==
Message-ID: <sashiko-outbox-291471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: raise netfs zero_point when server EOF
 grows
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zong Cao" <zong.carry@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261229114345.695032-1-zong.carry@gmail.com>
References: <20261229114345.695032-1-zong.carry@gmail.com>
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
Date: Tue, 29 Dec 2026 11:56:31 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] smb: client: reopen bypasses cifs_fattr_to_inode() under
  stale read lease
- [Medium] smb: client: unconditional zero_point raise in
  cifs_fattr_to_inode()
--

commit 79d54b524960949bf0f63dad1689135de2089c8a
Author: Zong Cao <zong.carry@gmail.com>

smb: client: raise netfs zero_point when server EOF grows

This commit updates cifs_fattr_to_inode() to raise netfs's zero_point to
fattr->cf_eof on non-readdir attribute updates whenever cf_eof exceeds
the current zero_point.

> diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
> index 2027f951d0257..d72140565e83b 100644
> --- a/fs/smb/client/inode.c
> +++ b/fs/smb/client/inode.c
> @@ -234,6 +234,12 @@ cifs_fattr_to_inode(struct inode *inode, struct cifs=
_fattr *fattr,
>  		clear_bit(CIFS_INO_DELETE_PENDING, &cifs_i->flags);
> =20
>  	netfs_write_remote_i_size(inode, fattr->cf_eof);
> +	/*
> +	 * If the server reports a larger EOF than netfs's zero_point, raise
> +	 * zero_point so netfs does not zero-fill existing server data locally.
> +	 */
> +	if (!from_readdir && fattr->cf_eof > netfs_read_zero_point(inode))
> +		netfs_write_zero_point(inode, fattr->cf_eof);
>  	/*
>  	 * Can't safely change the file size here if the client is writing to
>  	 * it due to potential races.

[Severity: Medium]
Does raising zero_point whenever fattr->cf_eof exceeds it clobber
intentionally lower zero_point values when the server EOF did not grow?

In netfslib, zero_point is allowed to stay below remote_i_size for tails
known to be zeroes.  Extending truncate in cifs_resize_file_locked(),
smb3_zero_range(), and smb3_punch_hole() all rely on this invariant.

Because this check only compares cf_eof against zero_point, any non-readdir
attribute refresh resets zero_point to cf_eof even when remote_i_size did
not change.  For example, cifs_llseek() on SEEK_END clears cinode->time
and calls cifs_revalidate_file_attr() even while holding a read lease.

That disables local zero-filling in netfs_read_to_pagecache(), forcing
server reads for zeroes, and in netfs_perform_write(), where partial-folio
buffered writes fall back to server prefetch or write-streaming flushes
(contrary to the commit message's claim that only reads are affected).

Only raising zero_point when cf_eof exceeds the previous remote_i_size, as
afs_apply_status() does on unexpected remote changes, would preserve these
ranges.

[Severity: Medium]
Is cifs_fattr_to_inode() actually reached on SMB2/SMB3 reopen in the
stale-lease reconnect scenario described in the commit message?

cifs_reopen_file() calls cifs_get_inode_info() or
smb311_posix_get_inode_info() with data =3D=3D NULL before set_fid() updates
cinode->oplock.  While the stale CIFS_CACHE_READ() lease and non-zero
cinode->time remain set, is_inode_cache_good() short-circuits both calls.

Reads on the existing handle under cache=3Dstrict also take
cifs_strict_readv() -> netfs_buffered_read_iter() with stale i_size =3D=3D 0
and return EOF without reopening.  This change therefore only covers fresh
open() calls, leaving SMB2/SMB3 reopens and existing-handle reads broken.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229114345.6950=
32-1-zong.carry@gmail.com?part=3D1
