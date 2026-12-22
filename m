Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952074;
	b=ikIZXJBzalGAAcHGitJ5/Catnm7JNDgRkcP3Sno5ey/2JAR0ByMGguzaG8Ka8+nGQKgY
	 rJtAqLv8ryTZE3NS3L5Wil4BHEsLgvboUIHvupm145kkuyQCkrockH2Zefzc2Ls8k7Ydw
	 DQrbhUKZ7j9m7OMf7qm0EFVMGAfOidd2rd/QsM/YyUG/43IY5mIvL8TS52NBWmLWiBg0x
	 2VxuDEA5nRxqgOA+PLHoZx+awADK/yCmrRUf4N2C8+qclP+k6/uexO+JQGA0awRt0GKlC
	 NzuwF8s+VA+iY+svIHggBNwG9vm31JUHfP/3k/IqmPtkptzRPSuIAeElF21HDFTLIQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952074;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=sVQDKJnf81MTwyGq8QoDei2b3dmL7aYD2Bu0ppuZ100=;
	b=E/cZg4CoK7HwJPM+KdUWrR2Ty4NA/T/zRAs8R0yqpjqociYtIocIpROUYDDv8zD2Nlm5
	 SIcXY4D3RQ3nOYrxTT6/+hePpk4VUx0WVxn4m8O3GwlZEGGSH875SCM3oyJv9oiFl1Xij
	 rnkMVVJdfFR6VOl2Bn+RJnFPv8kLXWu96HMf64pviDCMoa7XIrx2n3XDwYMlV8QmTs027
	 IuJkINgPCWyAFniYGQESTjnWoRpX86oviY1DV1hoeeCZ7tWAaYlQRFl0awfg9fENt7tew
	 j54hlkc6qK+Bn2DOyuJpUaELOOO63Igyfcottr4Fgdy8D3SD2aCn8vBGyYw0pI/GuYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcKkyW+1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22908606A690
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 15:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WcKkyW+1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96071F000D9;
	Tue, 22 Dec 2026 15:07:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797952073;
	bh=sVQDKJnf81MTwyGq8QoDei2b3dmL7aYD2Bu0ppuZ100=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WcKkyW+1/IZdyoHKxzDcoNdYtQhlF9cQwY0HTaweuyZaM+ffh+5v6PChV3qgWV8qn
	 e1xygb9AkAhhw7m9Ybq7fKZLyFBc8xh1odioBAX3XNusqxGhp1LOUNHckMXShPhyMY
	 +okuXo64S2G881UlOPoA6WJc7arKexU/YJz0yjA+XQGFwzIYwyHPVnPtKt2ePYuRKs
	 q+qMqKHyeF5rj43miVHBwIm55SrHRM9GB05O6ziNcOirzFa+WnCZN6d6GX9vsGf0Rd
	 DUM+101w5026pWnhl/sq/SSfntYNd9e3BDBQjwzoaXYpdSE7AK3GLulWNQ+AxTiRRL
	 BOe3K6WO/UsHg==
Message-ID: <sashiko-outbox-284501@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v11 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222145309.519-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222145309.519-1-sid753855@gmail.com>
 <20261222145309.519-2-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 15:07:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: parse_dacl() absent-DACL fallback wipes POSIX ACLs and
  skips inheritance
--

commit 4c42d45baac1d06c24ae40c6acafe1443cfc7e77
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads the POSIX create flag from smb2_open() into parse_dacl()
so that non-POSIX creates ignore and strip ACCESS_ALLOWED sid_unix_NFS_mode
ACEs instead of applying special mode bits or storing them in security.NTAC=
L.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..277bf5a11ac14 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -499,7 +502,34 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  				((acl_mode & 0700) >> 6) | 0004;
>  		}
>  	}
> -	if (fattr->cf_posix_mode) {
> +	/*
> +	 * On non-POSIX creates, strip NFS mode ACEs from sd so
> +	 * ksmbd_sd_encode() does not persist them in security.NTACL.
> +	 * Only ACCESS_ALLOWED ACEs with exactly 3 sub-authorities are
> +	 * stripped; ACCESS_DENIED NFS mode ACEs used by modefromsid
> +	 * clients are left intact.  When stripping removes all ACEs,
> +	 * mark the DACL absent so set_info_sec() skips storing it.
> +	 */
> +	if (strip_nfs_mode && fattr->cf_posix_mode) {
> +		unsigned int j =3D 0;
> +
> +		for (i =3D 0; i < sd->num_aces; i++) {
> +			if (sd->aces[i].type =3D=3D ACCESS_ALLOWED &&
> +			    sd->aces[i].sid->num_subauth =3D=3D 3 &&
> +			    !compare_sids(sd->aces[i].sid,
> +					  &sid_unix_NFS_mode))
> +				continue;
> +			if (j !=3D i)
> +				sd->aces[j] =3D sd->aces[i];
> +			j++;
> +		}
> +		sd->num_aces =3D j;
> +		if (!j) {
> +			fattr->cf_posix_mode =3D false;
> +			sd->dacl =3D KSMBD_ACL_ABSENT;
> +		}
> +	}
> +	if (nfs_mode_found) {
>  		ret =3D 0;
>  		goto out;
>  	}

[Severity: Medium]
As reported by Namjae Jeon on v8 [1], when stripping removes every ACE here,
does set_info_sec() still wipe the inherited POSIX ACLs and skip DACL
inheritance?

On a non-POSIX create whose SMB2_CREATE_SD_BUFFER DACL contains only
ACCESS_ALLOWED sid_unix_NFS_mode ACEs, parse_dacl() returns 0 with NULL
cf_acls and cf_dacls.  set_info_sec() skips security.NTACL, calls
ksmbd_vfs_remove_acl_xattrs() with no replacements, and returns 0.

Because smb2_create_sd_buffer() returns 0 instead of -ENOENT, smb2_open()
skips smb_inherit_dacl() and default ACL/SD creation, leaving the new file
without inherited POSIX or Windows ACLs.

If the stripped mode ACE was the only information in the SD, returning
-ENOENT before removing any ACLs would let smb2_open() follow the normal
inheritance path.

[1] https://lore.kernel.org/r/CAKYAXd8FOJaw_c6RfYSto444Uj1VXUQ=3D46TFzM5-iH=
Qn3+iYqQ@mail.gmail.com

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222145309.519-=
1-sid753855@gmail.com?part=3D1
