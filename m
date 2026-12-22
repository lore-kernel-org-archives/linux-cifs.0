Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797911217;
	b=ksAKuVKtMIp9hUNEQKWXdl8neKuewis4hH82RrUJJnRPicejkQxnGbBgndsXAAjZ0nRZ
	 Zvbpoijl6umazb3rrbtf222BaY0OlW9Z+T8DVacNb+e6nD0540Y2LHE2cE0hHUasuWkbG
	 +3yIyZwZjL04mnuq7UP+PR50sc1B+najICGLo6KlfEFS1PnyuS3MthoVKjoZ42OF/ieKL
	 IiQz4oDdpFJKhHiwEdz3IKFq9RmsXulYuVqW2YBfZyxBs1D3GggFtToqhTJaLHe2ii2wd
	 cszRMSV3YyW0OaQxYeCSUg7F6Nn8in21TT1Yv7AW3rC7STvcEz72ymXn2qQdP4SwtPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911217;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V2LYpPl0JbgCiN70YzLWh8j5ygGBxoRKqcK21yqctVU=;
	b=KcRxTKoiEX21gZ84KUZwAdid+hVsSw+tW6vvRsXxtVpHSyaOuADYbapZbP3ni7yy+j1Y
	 M1GtbwcGy1tDvs5ORWOqfhkQdbWidbV4+h6aJDrDXEjOGmuR9Mz2hOOQ8/pD73YmFL1f8
	 z0/g/DyCEbBgttL1HGRBs3kAKaHHsaEKhh6Y5tKKeNUTV4qD1yOfgrl/tmd9ENnM78F+S
	 wA5y18i5reWTonJNdJnrYf9axVonrc7xXFpFlBRwe5pPC1OcEl9iGnXeHWF3Jk1eEcTnp
	 BmDpwgIQPe/AdlFUrMQZ4ubHIRKaNNc+7XaO3rcxnCkoDRORK5RFEZk11kr5TNmhMrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0MHmaif;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBAB606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:46:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0MHmaif
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C8E1F000D9;
	Tue, 22 Dec 2026 03:46:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797911216;
	bh=V2LYpPl0JbgCiN70YzLWh8j5ygGBxoRKqcK21yqctVU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z0MHmaif29LkMrhvwAFGe78iuAnIrAK+x/PgObGs3uXdQttqgmE5YGJ/Yi4Mzhyvo
	 RogP3yy+9ACk7+OsvB9tIt3ouLbQMQpN2tE3QH7reUmLzzee6qEjTugct75w6FWtgU
	 nW46XPGqn2taX2ZI38KnOduaSOlwn0o6u8voFeHj/16mgqoD4OXRL6qKIEQ8nQif+F
	 UveEzoR2ClXHvR9l9bsjZc7avovc/8fx3xkgcr1hSbAoHKWZRDh36ZduYPJijrxhVx
	 yrXLEAG8jBo2nwFsKdHmgnlRTEFnWmv88HFGn8JW/AlEfXk5YXobBrN1TCvpJ28kI/
	 mu0cl5uf453ug==
Message-ID: <sashiko-outbox-283719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222033419.502-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222033419.502-1-sid753855@gmail.com>
 <20261222033419.502-2-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 03:46:56 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ksmbd: parse_dacl() breaks non-POSIX cifs.ko modefromsid CREATE
  and SET_INFO
- [Medium] ksmbd: parse_dacl() regresses exact 3-subauth NFS mode SID
  check on POSIX opens
- [Medium] ksmbd: stripping all NFS mode ACEs in parse_dacl() persists
  deny-all DACL
- [Medium] ksmbd: non-ALLOWED NFS mode ACEs corrupt state and persist on
  POSIX opens
--

commit 56888ddfe268a75b539f41aa17198329afe9db7c
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit passes the actual posix_ctxt state from smb2_open() through
smb2_create_sd_buffer() and set_info_sec() into parse_dacl(), and strips
NFS mode ACEs from non-POSIX security descriptors before encoding them
into security.NTACL.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..601982aa6653c 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -428,13 +429,14 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  		if (nfs_mode_found)
>  			continue;
> =20
> -		if (ace->type =3D=3D ACCESS_ALLOWED &&
> -		    ace->sid->num_subauth =3D=3D 3 &&
> +		if (ace->sid->num_subauth >=3D 3 &&
>  		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {
> -			fattr->cf_mode =3D
> -				le32_to_cpu(ace->sid->sub_auth[2]);
>  			fattr->cf_posix_mode =3D true;
> -			nfs_mode_found =3D true;
> +			if (posix_open && ace->type =3D=3D ACCESS_ALLOWED) {
> +				fattr->cf_mode =3D
> +					le32_to_cpu(ace->sid->sub_auth[2]);
> +				nfs_mode_found =3D true;
> +			}

[Severity: High]
Does matching NFS mode ACEs regardless of ace->type break Linux cifs.ko
mounts using the modefromsid mount option?

For non-POSIX modefromsid mounts, cifs.ko encodes file modes using
ACCESS_DENIED_ACE_TYPE in setup_special_mode_ACE() on both create and
chmod().  Previously, parse_dacl() only set fattr->cf_posix_mode for
ACCESS_ALLOWED ACEs, leaving modefromsid ACEs intact.

With this change, every chmod() (SMB2_SET_INFO) from a non-POSIX
modefromsid client fails in set_info_sec() with -EOPNOTSUPP, instead of
preserving cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security
updates").

On SMB2_CREATE, the compaction pass also strips the modefromsid ACE from
security.NTACL, silently discarding the requested file mode.

[Severity: Medium]
Should the inner posix_open branch still require
ace->sid->num_subauth =3D=3D 3?

Widening the outer check to num_subauth >=3D 3 without keeping the exact
length check here reverts b8a42a5f9de4 ("ksmbd: match SIDs exactly when a
DACL is mapped to POSIX") on POSIX opens.

An ACCESS_ALLOWED ACE with four or more sub-authorities starting with
S-1-5-88-3 is again read as an NFS mode ACE, applying sub_auth[2] and
skipping all remaining ACEs and POSIX ACL generation.

[ ... ]

> @@ -499,7 +501,25 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  				((acl_mode & 0700) >> 6) | 0004;
>  		}
>  	}
> -	if (fattr->cf_posix_mode) {
> +	/* Strip NFS mode ACEs from sd so ksmbd_sd_encode() does not
> +	 * persist them in security.NTACL.  Use a write index to keep
> +	 * this O(N) even with many NFS mode ACEs.
> +	 */
> +	if (!posix_open && fattr->cf_posix_mode) {
> +		unsigned int j =3D 0;
> +
> +		for (i =3D 0; i < sd->num_aces; i++) {
> +			if (sd->aces[i].sid->num_subauth >=3D 3 &&
> +			    !compare_sids(sd->aces[i].sid,
> +					  &sid_unix_NFS_mode))
> +				continue;
> +			if (j !=3D i)
> +				sd->aces[j] =3D sd->aces[i];
> +			j++;
> +		}
> +		sd->num_aces =3D j;
> +	}
> +	if (nfs_mode_found) {
>  		ret =3D 0;
>  		goto out;
>  	}

[Severity: Medium]
Can this compaction loop turn an NFS-mode-only DACL into a persisted
deny-all DACL?

When a non-POSIX SMB2_CREATE supplies a DACL with only NFS mode ACEs, this
loop sets sd->num_aces to 0 while leaving sd->dacl as KSMBD_ACL_PRESENT.
set_info_sec() then removes inherited POSIX ACLs with no replacement and
writes that empty present DACL to security.NTACL.

On later opens, smb_check_perm_dacl() treats a present zero-ACE DACL as
denying read, write, and execute to everyone, including the file owner.

[Severity: Medium]
What happens on a POSIX open when the DACL contains a non-ACCESS_ALLOWED
NFS mode ACE, such as ACCESS_DENIED?

parse_dacl() sets fattr->cf_posix_mode =3D true without updating
fattr->cf_mode or setting nfs_mode_found, and because this stripping pass
is gated on !posix_open, the unhonoured ACE remains in sd->aces[] and is
persisted in security.NTACL.

A cifs.ko modefromsid client later reads those mode bits without checking
ace->type, bypassing VFS setattr checks, and smb_check_perm_dacl() matches
the ACE regardless of type.

In set_info_sec(), the spurious fattr.cf_posix_mode also causes
!dacl_requested updates to reset fattr.cf_mode =3D inode->i_mode, discarding
Windows ACE mode changes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222033419.502-=
1-sid753855@gmail.com?part=3D1
