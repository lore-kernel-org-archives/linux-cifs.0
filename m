Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397420;
	b=PPKDpRwNG/Q+q80+DOFcwUDh5tRSWVKDLKtk/JNmuxPvJG1QewkPgBX/tvfrG1dgSI1X
	 OsOvY3jahuOa20MJBCQoO2co7QF9DPMxiYW+eQ30GMegs97+WRlRimdvdBxLgqaXKKF4d
	 Ri8HMynAV1xBa18OnX4fInlLA4pmrpCD3+YjzIjAl0P63Qwwm4xPKe/t2GTekDQ3/8Ae/
	 uzT/rNel0fGi6PxHJZamUCqRCzh6dwYGmHleU1aXNGLJK4UpBqv8hqKvoOXLAFzusMYd6
	 Y5tD3OpCGnO0oGsR6i5LY6XIrCCyJnmX54rn1/dCJtAOUYwudmVANAIjlp2ecDugbtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397420;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MbLK+25FZ72TeZbQnf/vq3vSg/E/PcBW0EU8y0BXLSE=;
	b=OowRA9sMYKoMGRcPDbxLCSjbsReGVpELucsuVB7YBbXZThGCbPbxqRib2oDIHlbpPOEC
	 Q/LPNB63NGTQuE76Y5fPp1BXPVZDvaWILLbJL8cDPlcX1vCVEKaIYQnXzAhNRxdf8HMWy
	 XyG7hMbsjrJ1GUA63rjNUqZJXMRJTlXBdthRm7Lr6JwSzXQ4VWHxkhAe6mUGdDNsZ4o11
	 6KW/CVmblFmEw8J2Ut8yA64ZTUbFJZcL8n1xZRCK7xH8n+P1ExKUV/CJix3a9r4UK3nE5
	 fsaVt7IprYXMGmQM/t+L3/25s4k8rxSD5s0i6oCGrzPzFtaJk+MyAFCF7sfdF6FDJkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JweYA6Pl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BDE0606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 05:03:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JweYA6Pl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 97F2F1F00936;
	Wed, 16 Dec 2026 05:03:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397419;
	bh=MbLK+25FZ72TeZbQnf/vq3vSg/E/PcBW0EU8y0BXLSE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JweYA6PlM3Xk3bYJklrl3H6h7HYTkRfGqgkDM9wyyrVYQkZgjIRw27zocH202nanv
	 JjTyx768BWcKk4AU66T/nagPF/4PuowAnmrvvacew5b0UJ8wO1BZqRGxNl12ZleigC
	 +0vByWo5rTgJkoREv1oBY4kN3yFLcHKHkNvNPfeVnIQtmIz8JNiGyX1lPf0IW99t0M
	 AQXaT3at1K7YI/nXu+yt9A2DRuhFgb+qqtv+U1kiQNHCXTsOO8Pe5AdImQusH6a8Wo
	 7tSliyB8IGertRl8V0yb09AN/5/5lQx/08NMgNaH8TRxfkUReTjNwoq85eZLMn9TIy
	 4r9VU7nuxU5ow==
Message-ID: <sashiko-outbox-272128@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 26/29] smb: client: reject EA values that
 cannot be sent
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044031.9T-ipajnkQ7R3oiJ0bFwLrf5_UCPFx_dPGDdfgtB4PA@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044031.9T-ipajnkQ7R3oiJ0bFwLrf5_UCPFx_dPGDdfgtB4PA@z>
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
Date: Wed, 16 Dec 2026 05:03:39 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] smb: client: XATTR_POSIX bypasses DAC/capability checks for
  system.* xattrs
--

commit 29981afcd96568eb5fa35127edb47734ccdcdac4
Author: Ze Tan <tanze@kylinos.cn>

smb: client: reject EA values that cannot be sent

This commit rejects EA values larger than U16_MAX with -E2BIG, prevents
empty non-removal setxattr requests from turning into deletions, and
preserves DOS attribute and creation time aliases for OS/2 xattr names.

> diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
> index a893fb6d292f7..daacc90ce5b0b 100644
> --- a/fs/smb/client/xattr.c
> +++ b/fs/smb/client/xattr.c

[ ... ]

> @@ -208,12 +203,18 @@ static int cifs_xattr_set(const struct xattr_handle=
r *handler,
>  			break;
>  		}
>  		fallthrough;
> -	case XATTR_OS2:
>  	case XATTR_POSIX:
> =20
>  		if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NO_XATTR)
>  			goto out;
> =20
> +		if (size > U16_MAX) {
> +			rc =3D -E2BIG;
> +			break;
> +		}
> +		if (size > MAX_EA_VALUE_SIZE || (value && !size))
> +			break;
> +
>  		ea_name =3D cifs_xattr_wire_name(handler, name, pTcon,
>  					       &allocated_name);
>  		if (IS_ERR(ea_name)) {

[Severity: High]
Does the XATTR_POSIX path allow unprivileged users to read, modify, or
delete arbitrary system.* xattrs without permission checks?

cifs_posix_xattr_handler (added in commit "smb: client: send
namespace-qualified EAs") registers a catch-all empty prefix with
XATTR_POSIX, so any system.* name not matched by a more specific handler
routes into both cifs_xattr_set() and cifs_xattr_get().

xattr_permission() returns 0 for system.* names to delegate access control
to the filesystem, and commoncap only checks capabilities for security.*.
Neither cifs_xattr_set(), cifs_xattr_get(), nor cifs_xattr_wire_name()
checks inode_permission(), capabilities, or a namespace allowlist.

On an SMB3.11 POSIX v2 mount without nouser_xattr, an unprivileged local
user can read, overwrite, or remove system.* xattrs on any file, including
root-owned mode 0000 files, using the mount's SMB credentials and updating
the inode ctime.

Restricting XATTR_POSIX to an explicit namespace allowlist or enforcing
permission and capability checks for system.* names would close this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D26
