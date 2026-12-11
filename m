Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006836;
	b=497+MgoYZbbEIgHcmcnsKN9AfbhXGbN1egXCujg/+gzlHtT8imItMGr24qlKm7xeo4XF
	 Yrr8g91kvcOGhqDoFZ7I6MKvbmbzHV+ZxpfOu8OoQ5ehiwgh8Pdb1Xh0u96MCSteUpo8m
	 3untVkx5Ngf6rVWgV4FaKNY+a7bIK5jGkLOECcrNGCuaPSiEncW/Q+7dGczHCZRFioXc+
	 8OzIqnRKypYoBAMWkElL82DBjMtR3Kjl2KkYweFWyK8TxruAqAkpuQu+JecFXlA593uU6
	 AIb7qz9DKi2T2vJ7BljqK7dg8lPNklJWT9OPhACRX+CALQycQ9r522GH+9H8oh7gm8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/JzUGrgHmX6CoRD9kq66XM2LXq/Zo+lzjmRkCjetXf8=;
	b=Ctt4e4vKh5Anq/0W6vpq/8Zql5CKZUnjww86dxfYVty20PTZIFVbhzknuKp3puiVsVqu
	 UZEchDCNeOdxmEuDjZEWD83/0TRs5A3jqUDOsLec+w/GOKyio3vDEhhKm2kZ5jJYhoLcJ
	 Bh2+9Br3QTKuElhh7J70LnNJlyshBn74LTMtDeE7TbkrloLjUWk8IXarvoMyb45QpnEwU
	 yugc/pqO7WdJS9eV6EW47FDK6qTrniYSu8RNt8Gp42xBREVTXdeiuv2WjUK2YXvEvDlrG
	 tfauAzfIghzMMph/Gk3+t9Q19z0oL3CEtLNoxgd1s1+loJsSA0RvL9tAAIbK6+DJQBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BHS/4dk+";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25862606A325
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:33:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BHS/4dk+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1B111F01562;
	Fri, 11 Dec 2026 16:33:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797006835;
	bh=/JzUGrgHmX6CoRD9kq66XM2LXq/Zo+lzjmRkCjetXf8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BHS/4dk+unWz+MZ0F/SU/DlJNj0pJ35SC77Pru73T4CgtnA+5b/EMTGl9smumrWRC
	 EjxQ4glzMJZ7xnePyGG1l4RynyyFS08xrIHz9G7s5J33/aKc8wS4YSEcgLBfMAYhGs
	 i57cTPb0iUFoD3Ywuux8aMotSxpaEYG6z6kHjkBa9gZN21+Va79r0r/LKdsEMsZika
	 McKnZkl8pUwye0TwFDZBiYtVKhVklWv00AUNIHW+1LGnXEMf4QaXd/kCEx6LlaXo5j
	 VmUaCcKKqudOgmhHFM7DACGOaEJu8BIxwsPHsROr2ihwbNnptaOIaxvjovC7USucFR
	 3ZBAPdjKfUegA==
Message-ID: <sashiko-outbox-263971@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 2/2] ksmbd: do not match Authenticated Users for
 guests asking for MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211161535.1372-2-fleyah33x@gmail.com>
References: <20261211161535.1372-1-fleyah33x@gmail.com>
 <20261211161535.1372-2-fleyah33x@gmail.com>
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
Date: Fri, 11 Dec 2026 16:33:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: POSIX ACL fallback in smb_check_perm_dacl() leaves
  granted at zero
--

commit bbec9d95a2bc417a884add57222cb53f51a2a2cf
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: do not match Authenticated Users for guests asking for MAXIMUM_ALLOW=
ED

This patch drops the authusers local variable in smb_check_perm_dacl()
and checks authenticated directly so that Authenticated Users ACEs match
only authenticated sessions, including on MAXIMUM_ALLOWED requests.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 0b6471fda7b89..1a5b283e67a9f 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1300,7 +1299,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, co=
nst struct path *path,
>  		    !(ace->flags & INHERIT_ONLY_ACE))
>  			or_ace =3D true;
>  		if (!compare_sids(&sid_everyone, ace->sid) ||
> -		    (authusers &&
> +		    (authenticated &&
>  		     !compare_sids(&sid_authusers, ace->sid)))
>  			others_ace =3D ace;
>  		if (!compare_sids(&sid_authusers, ace->sid))

[Severity: Medium]
Does the POSIX ACL fallback just below leave granted at zero on a pure
FILE_MAXIMAL_ACCESS_LE request?

When no DACL ACE matches and a CONFIG_FS_POSIX_ACL entry authorizes the
caller, requested and granted are still 0, yet the fallback populates
access_bits and jumps directly to check_access_bits:

fs/smb/server/smbacl.c:smb_check_perm_dacl() {
    ...
					mode_to_access_flags(pa_entry->e_perm,
							     0777,
							     &access_bits);
					if (!access_bits)
						access_bits =3D
							SET_MINIMUM_RIGHTS;
					access_bits &=3D ~(grp_denied &
							 requested);
					posix_acl_release(posix_acls);
					goto check_access_bits;
    ...
}

check_access_bits then writes 0 to *pdaccess and returns 0.

After commit "ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED"
added if (!daccess) and maximal_set =3D true in smb2_open(), those opens
regress to -EACCES, and MxAc create contexts report zero instead of
falling back to ksmbd_vfs_query_maximal_access().

Updating granted |=3D access_bits when maximal is true before jumping to
check_access_bits would preserve the POSIX ACL rights.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161535.1372=
-1-fleyah33x@gmail.com?part=3D2
