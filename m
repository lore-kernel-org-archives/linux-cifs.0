Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007050;
	b=iadgch7DjrmOoELhtN0Iy/sl9OrCko6NBoXto6fszsgdMrvMMMnO0ZqT6jamTRKuL7pC
	 b+g5VQT3/4LyfTf6JMm6668VRwbOqIoyRtRKsCSnL5hXI7W1nDDuxTMoy0cahHGq6Le9R
	 vAImXQxdxLvidHeKKuZj7P4N90hWwWlFwYYyKUKQ9MSwh7RYOQ5Y1X7MBq1JS19YNsJX1
	 9yzbhGBVG2AWk8il4j1Ke49jnDFUv2cChVINuLxNsr0/X7M0rvx9ocCm1w/qVPaxDbtoM
	 sNEv+z17mKKp2GL+ztpZZRS4BKh0RE+n4qFhw9j8L4oeUjTFplS8A88/fZ26u4qi+/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007050;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=um37IcuMZUCDgzspg0soucqy9/glYXzcDMAPNjSAf+A=;
	b=jRqZqGJ5ojZiqdgFXA4DACWc5J0u5K7KhnmqX7zYJdRQkrAXPIB3wex9X0nmaueiQmr3
	 pH8w+mQ6U9gAXOfy6VP7+yEtnwlVawyugQAPwVHnol3gglSgID8O7bneCaiJMGKqqWH1d
	 m3gjXLyz8/59/cYljq53/QR3boKK58WWeAsXZ4RnVU9lspuXvzAHg1YrSjN7/6fwvd3Do
	 FlkNNMBTEazDxBNS71U7kLERVCLbT5i4uVB+jXsAhOLxC5zRSr5p8pEUFd0PuGqWm2yLO
	 nIFaIBQYR2jLMTbgMDnCQhxDDpfkL2qajuwkQ2MuJi+dqWEfQhjco3WEsFYjJZi8iuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8j1eA6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF437606A329
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:37:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q8j1eA6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 98B6F1F01569;
	Fri, 11 Dec 2026 16:37:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007050;
	bh=um37IcuMZUCDgzspg0soucqy9/glYXzcDMAPNjSAf+A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q8j1eA6b39ZLaym5M7pmaX9n6WXwnkvzqzdqLw+jDBr/xGGQAN4DQWXH3ErWvJybv
	 2L4AwI+gIFP5GiRyXpXNiQDfobxaI88ZjonvYz/C+yPrDEILQrKbsP4+gA9XW2FRRB
	 DKrWRG+pT8iUYDR3iANs3LNzXxzFKK5UG3GVRHZNXDIPsz+JVXgosqsfPYUEploJeW
	 op3v2HfZfQC+Kpy3eBUs3ksEbpLN+mY2ijCb1JGsoENR3Oe/SBmoftwKvzrL6Ip1K5
	 k2H9B3hiXtn6hC/dlU0ZQLvTFIZjsQ7BW48f0/zW5sMOc45ejZlDjmLrFJybpUg08a
	 jZCwkBQGWnWEQ==
Message-ID: <sashiko-outbox-263982@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211161535.1372-1-fleyah33x@gmail.com>
References: <20261211161535.1372-1-fleyah33x@gmail.com>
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
Date: Fri, 11 Dec 2026 16:37:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: smb_check_perm_dacl() ignores denied FILE_EXECUTE on
  access_bits
- [Medium] ksmbd: dropping strict in smb_check_perm_dacl() breaks
  explicit MxAc opens
- [Low] ksmbd: smb_check_perm_dacl() asymmetrically skips group allows
  on obj_deny
--

commit 8788a52151758f97f727e35c6b84ede230ee41d6
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED

This commit updates smb_check_perm_dacl() to evaluate Unix group allow
and deny ACEs in DACL order for MAXIMUM_ALLOWED requests, and trims
excess VFS-disallowed rights in smb2_open() so those opens are not
rejected by inode_permission().

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..0b6471fda7b89 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1229,26 +1232,26 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  			continue;
> =20
>  		bits =3D ace->mask;
> +		/*
> +		 * An object deny ACE, which ksmbd does not parse, could deny
> +		 * what a group grants, so MAXIMUM_ALLOWED requests that are not
> +		 * strict do not count group grants then.
> +		 */
> +		skip =3D open_max && member && obj_deny;
>  		switch (ace->type) {
>  		case ACCESS_ALLOWED_ACE_TYPE:
>  			grp_ace |=3D counted;
> -			if (counted)
> -				grp_allowed |=3D bits;
> -			/* An open's MAXIMUM_ALLOWED takes no group grants */
> -			if (open_max && member)
> -				break;
>  			if (counted)
>  				grp_granted |=3D bits;
> -			access_bits |=3D bits;
> +			if (!skip)
> +				access_bits |=3D bits;
>  			break;
>  		case ACCESS_DENIED_ACE_TYPE:
>  		case ACCESS_DENIED_CALLBACK_ACE_TYPE:
>  			grp_ace |=3D counted;
>  			if (counted)
> -				grp_denied |=3D ~grp_allowed & bits;
> -			/* nor group denials */
> -			if (!(open_max && member))
> -				denied |=3D ~access_bits & bits;
> +				grp_denied |=3D ~grp_granted & bits;
> +			denied |=3D ~access_bits & bits;
>  			break;
>  		}
>  	}

[Severity: Low]
Should denied |=3D ~access_bits & bits also be guarded by !skip?

When obj_deny is set anywhere in the DACL, skip prevents an earlier
group allow ACE from setting access_bits, while a following group deny
ACE still adds those bits to denied because access_bits is 0.

With a DACL containing a group allow for FILE_READ_DATA, a shadowed
group deny for FILE_READ_DATA, an Everyone allow for FILE_READ_DATA,
and a later object deny ACE, access_bits &=3D ~denied strips the Everyone
grant and smb2_open() fails the MAXIMUM_ALLOWED open with -EACCES.

> @@ -1264,9 +1267,14 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, c=
onst struct path *path,
>  		if (!open_max && obj_deny)
>  			access_bits =3D 0;
>  		if ((raw_daccess & FILE_GENERIC_EXECUTE_LE) &&
> -		    S_ISREG(d_inode(path->dentry)->i_mode) &&
> -		    (access_bits & GENERIC_READ_FLAGS) =3D=3D GENERIC_READ_FLAGS)
> -			access_bits |=3D FILE_EXECUTE;
> +		    S_ISREG(d_inode(path->dentry)->i_mode)) {
> +			if ((access_bits & GENERIC_READ_FLAGS) =3D=3D
> +			    GENERIC_READ_FLAGS)
> +				access_bits |=3D FILE_EXECUTE;
> +			if ((grp_granted & GENERIC_READ_FLAGS) =3D=3D
> +			    GENERIC_READ_FLAGS && !(grp_denied & FILE_EXECUTE))
> +				grp_granted |=3D FILE_EXECUTE;
> +		}
>  		granted =3D requested | access_bits;
>  	} else if (!obj_deny) {

[Severity: Medium]
Should the access_bits branch also check !(denied & FILE_EXECUTE), as
the grp_granted branch right below it does?

Because GENERIC_READ_FLAGS does not include FILE_EXECUTE, an explicit
deny ACE for FILE_EXECUTE is cleared by access_bits &=3D ~denied and then
re-added here.

On a readable regular file with a group deny for FILE_EXECUTE, a group
allow for GENERIC_READ_FLAGS, and an Everyone FILE_READ_ATTRIBUTES ACE,
a MAXIMUM_ALLOWED | FILE_GENERIC_EXECUTE open now grants FILE_EXECUTE
despite the deny ACE, whereas it previously failed with -EACCES.

> @@ -1303,13 +1311,13 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  		posix_acls =3D get_inode_acl(d_inode(path->dentry), ACL_TYPE_ACCESS);
>  		/*
>  		 * An Authenticated Users ACE keeps the POSIX ACL from deciding,
> -		 * also for sessions that it does not match. For a strict
> +		 * also for sessions that it does not match. For a
>  		 * MAXIMUM_ALLOWED request, ACEs for the caller's groups or
>  		 * OWNER RIGHTS decide before the POSIX ACL, unless the DACL has
>  		 * an object deny ACE, which ksmbd does not parse.
>  		 */
>  		if (!IS_ERR_OR_NULL(posix_acls) && !found && !others_ace &&
> -		    !au_ace && !(strict && maximal && grp_ace && !obj_deny)) {
> +		    !au_ace && !(maximal && grp_ace && !obj_deny)) {
>  			unsigned int id =3D -1;
> =20
>  			pa_entry =3D posix_acls->a_entries;

[Severity: Medium]
Can dropping strict here break explicit opens that include an MxAc
create context?

This path is reachable over SMB because set_info_sec() writes the POSIX
ACL via set_posix_acl() before ksmbd_vfs_set_sd_xattr() hashes it.  An
SD granting Alice GENERIC_ALL and denying bob's group FILE_WRITE_DATA
(with bob's uid =3D=3D gid) stores ACL_GROUP r-x with a matching SD hash.

When bob opens that file with FILE_READ_DATA and an MxAc context, the
explicit check in smb2_open() succeeds via the POSIX ACL fallback, but
the maximal_access_ctxt query skips it since grp_ace is set, sees
grp_granted =3D=3D 0, and returns -EACCES, failing the entire open.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211161535.1372=
-1-fleyah33x@gmail.com?part=3D1
