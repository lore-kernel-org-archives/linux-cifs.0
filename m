Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396885;
	b=S5I6hdQoKbfVshrGBbRsVE6BSFrnTOIRKMYSViaIAHtNqeCtcutToiTy6ur1wcMNb5w9
	 xErwJERAR/bGr2/JWR1JGbt+XOdu7G6uHJXem96G2KcQYffHT+YedT86joKtXlRSA0jSs
	 MW8zIDA9svKAfV1Zach9/4dQaPQjRSq8MXHnyh2Qcdb/SaNOeDrC3DCLVMy8Km/V/Nzwz
	 FeC83/1A6P4xQZLMEmeC0cI9KdcD6olzupLANWidKPcc3GrGkBe8Y3Jxj4fFQJ25QIwaX
	 v8+ha36QbxOJjUqXYxnulk/9BGmLEp1XWSU6uQmFl5umhgCbKMogoD+3VjYPsFV6KGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396885;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XDf0/aVxxkg9fB+96p2WeaAPffesiZ+/yl/EWwO4Jm4=;
	b=pxsmOdcU5f27v8EKMiyAsumDxtLVm6Kt9CJ104nSCxqCt8lHyDykSHFGikqJZZ5Ls71I
	 rDSLgmGmSMVjzDwMtKKSkwTU/7SBWJ973zUc9Pd263dLha/UEX1xny76S/xCvIO+qvx22
	 6pKaTEIVISuPhHnhwe26wQqed6OPBO+wcz+P1CZ33cNIjhpX4T+X+leo5fKQlwu3EjACh
	 71zg4opQbuNnsega1xUSBL88bk+9cMkFLFIg/fwap7OVtE2PtDltvADj4iUq5amyh6K8E
	 cejffZb+WCrCbFEqb/vhAg3jEHMMBeMVOMH52Snznw9T46WlaYx/34ep69CPUSy7p7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ht+zJyYD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5133F606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:54:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ht+zJyYD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 187B31F00936;
	Wed, 16 Dec 2026 04:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396885;
	bh=XDf0/aVxxkg9fB+96p2WeaAPffesiZ+/yl/EWwO4Jm4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ht+zJyYD4B07ZmF57DRUyCn5wUeB7MylnTLWxTc6CASPYSsFJtES+WDggB3gaYp5I
	 aMVT/ivRlHxePDoLBBFa+Gk11ODFeok2bEWtB2CWDAE2QgYu29m3ywoxFGQue4y8VF
	 TapmQcWYK+viHp/o/wI6pY3o5ir5kogD/Ni8fqKQ0NbA44jPn7EOrxBX2/rWBILgWl
	 kt+WRflC694JbsE0A+BWtI2ttG/9i+i8Ztkw1AGqagw9XjzUF2fYFRUUxm7Ze610EH
	 ukUXf88WeIM6qo2DtB91OKCEq1m+29+x0IWpROpfpvj4bhNQ2p5ev3lWim2EKdy4yz
	 /M8vYT69btHFg==
Message-ID: <sashiko-outbox-272112@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 05/29] ksmbd: handle empty and disappearing
 EAs
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044010.F9HIxjvqb4G62uAA3zfeDuUi_4ED2WydPh5_Pg5-3fU@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044010.F9HIxjvqb4G62uAA3zfeDuUi_4ED2WydPh5_Pg5-3fU@z>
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
Date: Wed, 16 Dec 2026 04:54:44 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: smb2_set_ea() can remove wrong case-variant xattr
--

commit 38ade7eac3bf73ceaf19dd49f3d37de039a7828e
Author: Ze Tan <tanze@kylinos.cn>

ksmbd: handle empty and disappearing EAs

This commit updates EA enumeration to return empty values on POSIX opens
and skip disappearing entries, and updates legacy EA removal to look up
and remove the full backing xattr name using its stored case.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index f876417d3343e..a363f5d6e34fc 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -3800,28 +3800,16 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf=
, unsigned int buf_len,
>  		value =3D (char *)&eabuf->name + eabuf->EaNameLength + 1;
> =20
>  		if (!eabuf->EaValueLength) {
> -			rc =3D ksmbd_vfs_casexattr_len(idmap,
> -						     path->dentry,
> -						     attr_name,
> -						     attr_name_len, NULL);
> -
> -			/* delete the EA only when it exits */
> -			if (rc > 0) {
> -				rc =3D ksmbd_vfs_remove_xattr(idmap,
> -							    path,
> -							    attr_name,
> +			rc =3D ksmbd_vfs_casexattr_len(idmap, path->dentry,
> +						    attr_name, attr_name_len + 1,
> +						    attr_name);
> +			if (rc >=3D 0)
> +				rc =3D ksmbd_vfs_remove_xattr(idmap, path, attr_name,
>  							    get_write);
> -
> -				if (rc < 0) {
> -					ksmbd_debug(SMB,
> -						    "remove xattr failed(%d)\n",
> -						    rc);
> -					break;
> -				}
> -			}
> -
> -			/* if the EA doesn't exist, just do nothing. */
> -			rc =3D 0;
> +			if (rc =3D=3D -ENOENT || rc =3D=3D -ENODATA)
> +				rc =3D 0;
> +			if (rc < 0)
> +				break;
>  		} else {
>  			rc =3D ksmbd_vfs_setxattr(idmap, path, attr_name, value,
>  						le16_to_cpu(eabuf->EaValueLength),

[Severity: Medium]
Can this remove the wrong xattr when an inode holds case-variant names
such as user.Foo and user.foo?

Non-empty EAs are written with exact case via ksmbd_vfs_setxattr(), so a
file can hold both user.Foo and user.foo.  ksmbd_vfs_casexattr_len() scans
xattr_list in filesystem order and breaks on the first case-insensitive
match, overwriting attr_name with it without preferring an exact match.

If user.Foo precedes user.foo in xattr_list, deleting user.foo removes
user.Foo instead and leaves user.foo intact.

Trying ksmbd_vfs_remove_xattr() with the exact attr_name first and falling
back to ksmbd_vfs_casexattr_len() on -ENODATA would preserve exact-case
removal without breaking case-insensitive legacy deletion.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D5
