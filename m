Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797947785;
	b=eqVqKF81rjuMx+BGPEka9ifRA48+WoCcUZqrk3ipGg8rLjuuqWrTDKpD6Ygj3JEXqbDp
	 pkdtyR8UJbjYys/4ePDF4+l79EPPle8bphzxByCcr4pPdONlR91toduGcMcOHYQUDzNrQ
	 0/uaBV/4ZYmLGod4Jj3pQs/Y9+e8RF4lKP/F9WDZq7nAgF9p+ryowFjHy0qSwnmMzrkZS
	 /8A6gS0WNg6zC0Vy/C9Sr6LDnzyHp4g3WwYWMggqZ2zfcQZde5n0xKXbPx0kQiPi0cIrW
	 5lJmOZI/8UP0922B9GeZTK1+QWoVLIz7YD5eZNnzk9Klllq+47GFNthBrHLAKYSKrKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797947785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Me/5F6dDX1+QKFFRcsv/LLudQtpu76hL+fvFApK8w40=;
	b=PvuGhfgeCA0Ubd0hzyPcG3nH3mHfjYhLtbfb0jsjA3CBaSraGVL5Bfe4zHikjFG9izrm
	 o22VZvPsNnybQ/I020t6bqiyCL+L96N1yvgiFeAsB4CZTFCBrwTajFJP6+SL784ew0OC/
	 XmhVSIFhIiAxHw29bIkMWSEnWsQ+t/N9OATAr50skU5mnm3s4Ume2DPkgdVU+IYTRKbY4
	 8oPY48hg8DEufML2VQJvK7T0955+7PBtzqtd0FjbuL2gBsFie8OiNmNLAJJqinelVuGlw
	 akKszvQHkiWTMKi4YV5peK26kVLE8ZLtbNywAIJDP2EvXDh+YJP1PrhsSdVL2G151Dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PG/cwS1I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7ED77606A337
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 13:56:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PG/cwS1I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 09D6B1F000DA;
	Tue, 22 Dec 2026 13:56:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797947785;
	bh=Me/5F6dDX1+QKFFRcsv/LLudQtpu76hL+fvFApK8w40=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PG/cwS1I+PgDd3UIuwahYNbPzr1LcPUEs0USGe+JM1Y3pLrHELHMBxDtfH63LcOcs
	 wcQLSQT2fwukfKhuYNeliEIchJ44TWBXrihvwQ5SYgfE7po9Z61lXKfncXIFu+v/wb
	 H043QKSaJRXVoKmMwk7p7ahqRBF+7M/bRKjdoAPefpp2ORD6TzSZeJaQs04085l1Ii
	 PIZJeq6CrNBLTey0xBNkPeDUiJAYyjE45rVN22YpFCGKri3mIr1qTj1/PRvHJo9KOl
	 aPAkuLYKfpjHGkLWRgaKCPAttuNePvD7tURPUvGpSX6U3p4nBiuea1S4lUSDD7mCxG
	 woIYRvWcSsKvg==
Message-ID: <sashiko-outbox-284429@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222133936.487-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222133936.487-1-sid753855@gmail.com>
 <20261222133936.487-2-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 13:56:24 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: parse_dacl() -ENOENT drops owner, group, and
  DACL_PROTECTED
- [Low] ksmbd: Fixes trailer cites unknown commit SHA 818336c6eff7
--

commit 15238eac1edad6a7c3a54f51c44baa9f6a031e76
Author: Hyeonwoo So <sid753855@gmail.com>

> ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection
>
> smb2_create_sd_buffer() unconditionally passes posix_open=3Dtrue to
> set_info_sec(), which allows any authenticated SMB2 client to inject
> SUID/SGID/sticky bits on newly created files via the SD_BUFFER create
> context, even without negotiating POSIX extensions.
>
> When posix_open is true, parse_dacl() honours sid_unix_NFS_mode ACEs
> (ACCESS_ALLOWED, num_subauth =3D=3D 3), applies the full 07777 mask and
> returns early, leaving the ACE in sd for ksmbd_sd_encode() to persist
> in security.NTACL.  On a non-POSIX create this has four effects:
>
>   1. SUID/SGID/sticky bits reach the inode via notify_change().
>   2. parse_dacl() returns early, skipping all subsequent Windows ACEs
>      and leaving cf_acls/cf_dacls empty.
>   3. Inherited POSIX ACLs are removed by ksmbd_vfs_remove_acl_xattrs()
>      without replacements.
>   4. The NFS mode ACE is stored in security.NTACL, letting
>      build_sec_desc() return it verbatim on SMB2_QUERY_INFO so a cifs
>      client mounted with modefromsid reads back the SUID bits, and
>      smb_inherit_dacl() propagates it to children.
>
> Thread the actual posix_ctxt from smb2_open() through
> smb2_create_sd_buffer() and set_info_sec() into parse_sec_desc() and
> parse_dacl().  Add a strip_nfs_mode flag, set only when type_check &&
> !posix_open (i.e. non-POSIX CREATE), so the SET_INFO path is not
> affected.
>
> When strip_nfs_mode is set and parse_dacl() sees NFS mode ACEs, it
> skips applying the mode, strips the matching ACEs from sd->aces[],
> and -- when stripping removes every ACE -- returns -ENOENT so that
> smb2_open() takes the usual inheritance path instead of storing a
> DACL-absent SD.
>
> This was found with AI assistance.
>
> Fixes: 818336c6eff7 ("ksmbd: apply POSIX mode ACEs in security updates")
> Cc: stable@vger.kernel.org
> Signed-off-by: Hyeonwoo So <sid753855@gmail.com>

[Severity: Low]
The Fixes trailer cites 818336c6eff7 ("ksmbd: apply POSIX mode ACEs in
security updates"), which cannot be resolved in the repository; the commit
with that subject is cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security
updates").

Also, set_info_sec() already skips storing KSMBD_ACL_ABSENT SDs on create;
without -ENOENT, sd->dacl stays KSMBD_ACL_PRESENT with sd->num_aces =3D=3D =
0,
which encodes an empty (deny-all) DACL rather than a DACL-absent SD.

[ ... ]

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..3f3405fe153b5 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -499,7 +502,35 @@ static int parse_dacl(const struct mnt_idmap *idmap,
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
> +	 * return -ENOENT so smb2_open() takes the inheritance path.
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
> +			ret =3D -ENOENT;
> +			goto out;
> +		}
> +	}

[Severity: Medium]
Does returning -ENOENT here drop the client's owner, group, and
DACL_PROTECTED?

Before calling parse_dacl(), parse_sec_desc() decodes sd->owner into
fattr->cf_uid, sd->group into fattr->cf_gid, and DACL_PROTECTED into
sd->control.  If a non-POSIX create sends an SMB2_CREATE_SD_BUFFER whose
DACL contains only ACCESS_ALLOWED NFS mode ACEs, returning -ENOENT causes
parse_sec_desc() to abort and free sd, and set_info_sec() returns before
calling notify_change(), silently discarding the requested owner and group.

smb2_open() then treats -ENOENT from smb2_create_sd_buffer() as if no SD
context was supplied and falls back to smb_inherit_dacl(), which ignores
DACL_PROTECTED and inherits the parent directory's ACEs, owner, and group.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222133936.487-=
1-sid753855@gmail.com?part=3D1
