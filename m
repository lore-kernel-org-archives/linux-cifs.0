Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991820;
	b=omBz/OzBR7u6rd/23xO7NxTDmEVo+yQ6dtCZasO3gzDoWrkT3t/bkSidIQnVmSUi4TWc
	 E9FH89JtrUjkbwfvizkN1dkS/ScgUuxEzs0p4Q0B8/EbEEcj70EDyvkdodLQId6LBhVgo
	 SvEtU0P4u3DTRAkvkNpJh1ITK9yYerSlHvZtl++VLEhCh+tb8S2LQfcZyVtz+Ab5+Jhh1
	 KYlpu5mr3iKWZfQppdabO3V8hw/CKR7bxlU8jESoeydeFj6sjXl1TPSEY4sDml8Xmk1jU
	 h8Pu4TKncKG5zRL5gfAOCkAqVNXRcXWUTFHoota54haTPqylvx6P5arHXJMR1EgGXSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991820;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UrCjmD08k3VetzdX//Q1bp6sui31LaZVeaDrmpLOjD0=;
	b=PDDjoSjE5z2JAX5BxHs+KX7uoFfTHZfhInax2PJE9sUPAJCLvzUUvMaPaiMm57107iK+
	 3UKOkV7QretUHg41wtZj+JbLf5L0CeYQP5x0+Siu+s6tG5HjFnC/j179ewA4c5nQ9aEho
	 SBPXpFm+FYiYcdEyjZbdrz0viZRkleT+XFHD9AYPr6doF302GC8at5XoSwp7Pd+3Cz423
	 2vWUnALmkxw8xP1iUCifhH/4anZJsHvj/NBCjbWZjqA8Gl9aso92UGR6pueRfmdg4+tDb
	 OnPKyNG3//dF9divJOF2u5tzvmvnaMPxdiNUSAFeBjxop/d2XcPSWbsJJkFxqK/E91Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="bN/KU/vS";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4A7E606A689
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 02:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bN/KU/vS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DA1E1F000D9;
	Wed, 23 Dec 2026 02:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991820;
	bh=UrCjmD08k3VetzdX//Q1bp6sui31LaZVeaDrmpLOjD0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bN/KU/vSFcRqTFSX/DIE2nZVK0JSycaEYNho9iwkGOrFsW43r4Jr2me9+OFixc4wD
	 54mnbvcv8L6/lFgr+sZJQsghkIYRoRoa3DcBpwx+p9JAsoGdUGE+CeHyew8dX6V+bM
	 mxpYVuakTkd6Nmyrxpzm9CgCAQp3x/7IEjIh4i4UYQlXJTEc04K1x0XDMZTrbB/vFd
	 3idxgjV6l/KCJS0ubiA5njWbUf2Yogxt0ucKK+IKnkElUBK0Rqko9rpdAwTuRcOkwi
	 HC9xR9wZMBAj6o24vqOxt0TkF2eFVOqDmEUkwdwcA6T6YZjI85pSJzU+QVfdnQStnT
	 SmmPT3qdU8QnA==
Message-ID: <sashiko-outbox-285254@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: reject durable handle reconnects through another
 share
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223015716.18278-2-choam2426@78researchlab.com>
References: <20260926081335.1671600-1-zhangdairui@gmail.com>
 <20261223015716.18278-1-choam2426@78researchlab.com>
 <20261223015716.18278-2-choam2426@78researchlab.com>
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
Date: Wed, 23 Dec 2026 02:10:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: smb2_check_durable_oplock() misses share config
  updates via strcmp()
--

commit 0ceddb322b93389e1e52f2db1d922faddf52582d
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: reject durable handle reconnects through another share

This commit rejects durable handle reconnects in
smb2_check_durable_oplock() when the share name of the reconnecting tree
connect does not match the share name recorded on the preserved open.

Link: https://lore.kernel.org/linux-cifs/20260926081335.1671600-1-zhangdair=
ui@gmail.com/
Link: https://lore.kernel.org/linux-cifs/20261007074444.84875-1-tjdqudcks04=
24@naver.com/

> diff --git a/fs/smb/server/oplock.c b/fs/smb/server/oplock.c
> index d66baf0a8624e..debba73cf6aa8 100644
> --- a/fs/smb/server/oplock.c
> +++ b/fs/smb/server/oplock.c
> @@ -2755,9 +2755,24 @@ int smb2_check_durable_oplock(struct ksmbd_conn *c=
onn,
>  			      struct ksmbd_user *user,
>  			      char *name)
>  {
> -	struct oplock_info *opinfo =3D opinfo_get(fp);
> +	struct oplock_info *opinfo;
> +	bool same_share;
>  	int ret =3D 0;
> =20
> +	/*
> +	 * The preserved open keeps the access it was granted under the
> +	 * policy of its own share.  Do not let it be reattached to a tree
> +	 * connect of another share, whose policy (e.g. read only) differs.
> +	 */
> +	spin_lock(&fp->f_lock);
> +	same_share =3D !strcmp(fp->share_conf->name, share->name);
> +	spin_unlock(&fp->f_lock);
> +	if (!same_share) {
> +		ksmbd_debug(SMB, "Durable handle reconnect failed: share mismatch\n");
> +		return -EBADF;
> +	}

[Severity: Medium]
Can comparing only share->name miss a share configuration reload?

When ksmbd_tree_conn_connect() handles KSMBD_TREE_CONN_FLAG_UPDATE, it
unhashes the old ksmbd_share_config and allocates a new one with the same
name, which can have a different real_path or policy flags (for example,
changing a read-only share to writable).

A preserved batch-oplock handle opened on the old read-only share still
passes strcmp(), and ksmbd_reopen_durable_fd() rebinds fp->share_conf and
fp->tcon to the updated tree connect, letting the client write to a file
from the old share or outside the new share root.

Because fp->share_conf holds a reference that keeps an unchanged share
hashed in shares_table, comparing fp->share_conf =3D=3D share rejects
reattaching across a share reload without breaking normal reconnects.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223015716.1827=
8-2-choam2426@78researchlab.com?part=3D1
