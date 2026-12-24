Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077577;
	b=y+CfYECREf+XMlRkHGEd4llejtMnLOVMZQPZPneRgvWpStm5UOGVJbENI0n/Z7lbjXHs
	 eAHEyk+U1ydk54UTuZNfjGFZexY6ZZJVrC3ICn+FnlQzgQzqNATq0AVPZuJXFQvvFNmX/
	 to1IpCHWM/QOgiBivQRwn0y8+1y3wb1O7JnyyvlkQVOV0ym2jOz4KVW3ik5sHgYpGDnoG
	 K6VrHm5vkp4D6L1WZfr30iMVn0cDnfLuqodgzDX+khvnS+p46p1gxHaumpwqgp1O2CwS7
	 0QubG9FRDA7EeCMtYTMH08Fp5W/W04SEc4xXNRSzVZQ3WgcR/LZUiVpYZ5EhLdOrZCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=D63BGRp0YcWr37VEzRJRJRFaLljEz+MC7xNFddF91h0=;
	b=IgrOoZV+d2hFB5+6/oAvMCjcS6BiNry7XuCm435JkFpSHwhQqKmtubyZo9I8WJzAGYY2
	 AzczpHmYuuxG6vOkHTrZdW4JcIWcHT8DV3E3cBU9GaFc6pPyvbAN7TdvYiIP22R5ZUKKo
	 3zYDP93tZdzhHzdxBO42Pb7yie+Z1ECmQhQzlzoQUfhWNvtUjMJEq+rZoecnPrKsdliR+
	 RtTrBjJZ5nmooFgc/YZr0d88NUdY5zz5Aco1nhPMrLkb4AEuhUh0ySn3GZR1DKrd9r3ri
	 DgYW31USXGdk7jH8hOli1GMdsYMrzAWnryMaHeQGwJ2yiguVb9CcgRnmftK9G3HlDzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzrZ6Z7R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37332606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JzrZ6Z7R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CECB1F000D9;
	Thu, 24 Dec 2026 01:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798077576;
	bh=D63BGRp0YcWr37VEzRJRJRFaLljEz+MC7xNFddF91h0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JzrZ6Z7Rwp6qsp82TuCXwZV8HY9j1M62l7jC4IF5s73dS69i4kddQrNavE2SmxWSW
	 teLldMeV1KIYRXOE2+itwesM1609cG95UWUnWoozjKBWrW0x0T6nFPS7CHrviBOiNG
	 kCZE5dK+KYXCs6+MPHtnzE/KOkful1to/bYfcmEnX2keOnc01zjyWjwt89Fdk6SEeb
	 +6GP0/XIgq/AeFw/oKTW1n2XnOWOitJKOIvCzWevSVtAtYFt+pHoy5dbu44uZOD85b
	 9dXGcB+/EKKH6L9jOB+lwYmrtqNpAfa46bV4Efc8zT5knyFlQl5EYmFk9WojknDHDo
	 abiq7Fd26Nu3Q==
Message-ID: <sashiko-outbox-286744@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v12 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs
 to block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224014048.500-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261224014048.500-1-sid753855@gmail.com>
 <20261224014048.500-2-sid753855@gmail.com>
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
Date: Thu, 24 Dec 2026 01:59:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: set_info_sec() early -ENOENT drops owner, group, and
  DACL_PROTECTED
--

commit 87d09d70531a99c4cf4a54a884caff1d8c34ceaa
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads posix_ctxt from smb2_open() into set_info_sec() and
parse_dacl() so that ACCESS_ALLOWED NFS mode ACEs are stripped from
security descriptors on non-POSIX creates, preventing special mode bit
injection and persistence in security.NTACL.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..ac6bca9f85958 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1486,7 +1519,20 @@ int set_info_sec(struct ksmbd_conn *conn, struct k=
smbd_tree_connect *tcon,
>  		fattr.cf_mode =3D inode->i_mode;
>  	}
>  	if (fattr.cf_posix_mode && !posix_open) {
> -		rc =3D -EOPNOTSUPP;
> +		if (!type_check) {
> +			rc =3D -EOPNOTSUPP;
> +			goto out;
> +		}
> +		fattr.cf_posix_mode =3D false;
> +	}
> +
> +	/*
> +	 * On CREATE, if stripping removed every ACE and the DACL is now
> +	 * absent, return -ENOENT before touching ACLs or the mode so
> +	 * smb2_open() takes the normal inheritance path.
> +	 */
> +	if (type_check && sd->dacl =3D=3D KSMBD_ACL_ABSENT) {
> +		rc =3D -ENOENT;
>  		goto out;
>  	}

[Severity: Medium]
Does this early -ENOENT return silently drop client-supplied owner, group,
and DACL_PROTECTED when stripping NFS mode ACEs empties the DACL?

When a non-POSIX create sends an SMB2_CREATE_SD_BUFFER with owner, group,
or DACL_PROTECTED and only ACCESS_ALLOWED NFS mode ACEs, parse_sec_desc()
decodes them into fattr and sd->control before parse_dacl() sets sd->dacl
to KSMBD_ACL_ABSENT.

Jumping to out skips notify_change(), and smb2_open() treats -ENOENT as a
missing SD context, calling smb_inherit_dacl() which ignores DACL_PROTECTED
and overwrites ownership and ACEs from the parent.  This also contradicts
the commit message, which states that client-set owner/group still apply.

The same check also matches create SDs where DACL_PRESENT was originally
clear, changing set_info_sec() from returning 0 to returning -ENOENT and
running parent DACL inheritance.  In addition, the identical condition in
store_sd immediately below becomes unreachable dead code.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224014048.500-=
1-sid753855@gmail.com?part=3D1
