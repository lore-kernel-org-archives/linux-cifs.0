Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798113603;
	b=fWZo9g96rpvPgk3I64QGUIVjzmbPW2RQs0kKMabGmo6tclPqzz3c9wA0N8Zmg3U5qqfw
	 Y8VsDyXqrg+5Ou/JdZmmIW8dIq2lIy8BQ2dizkBqzL+CXbSay73eno3mNYn+ewyK7Y+zb
	 TlSUPRByF98U9gdOh7JyTcq27ekOX/EZ92xikY9RXynitsju9uChvrRA6KD+Ux53D2RJg
	 wyuhR+ymbIIWYOlrhL0rOI47YnOZMq7C06EF2a9+9xoiUyOgV/aB4VztCJwGHQLusfRvT
	 /sO0ZCF/bpxi85UDrobFf2QPm86LonNu3TtoUt7EDrda7OEBOwtYkSpSOVUP3esKDhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113603;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nCcCOQWNnOikvEla6CGE/5Y8nC0eDVu4o4husKQGYjc=;
	b=ktmF9aOtLghOEcF/45377Ntp/akl0Td1bC0nffQ/Zg70qh/ALxGo0wz6gtpONhqRafN/
	 w2VSYAsKexjhLM66GcEp+Rb2w7KILXxVxtpcCWsKjNB5Jf8rEp8Tn4MZ+C8CkvnbZgvwB
	 trnyAdy7pU25jlhKt17n31/fm7ouZOmXUzNm+hsydWvRpbeMTqXaUKC+u4xUkmi/fgJtx
	 WHdPu36L+QpcxhKdU2u+qn8EwI3wxT9SMr305AQghz9+DVkkfCrj0ML1zakF1knIZdf4e
	 3TWBun5DI8kVa28HlvORDZwKt5mU8ZvAeAOpO9DC4d6o2ZjgGwhzp4GE9b9yQ5HYhEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaKzd2kJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40CE3606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 12:00:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eaKzd2kJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 056361F000DA;
	Thu, 24 Dec 2026 12:00:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113603;
	bh=nCcCOQWNnOikvEla6CGE/5Y8nC0eDVu4o4husKQGYjc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eaKzd2kJ52HY1XEg8UL46GaXSUhInP6hqIthFqtKSKCG5hG0yPm5nmEL0UZEVMG2S
	 OQCyNcIs8KgnTCeJXQpnJ7fyORTvMnLZcBUYBf5hrFtLQTridTcCbeX5ypLIAI8enG
	 KWw0dJawbucDZfDBE3j+7Xdx2L+tku/KuVP8oIjMxhkTCN0zgF9kN5XEh7+71v4ZH2
	 AgZg/rqO4pyfmxoCipXnWj45GsLxEyckovC1UiI5uiVXYe5XcxOgI7SwiTNSXaR/Ru
	 TN3DCaVzUUnF43QALdwyagSgOeSTNznqZvBn6k1jXkLWeZLvnZI9urQX4ZiAnn62Ae
	 yOVkFvguVW8MQ==
Message-ID: <sashiko-outbox-287266@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/3] smb: client: show the group bits if owner and
 group have the same SID
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224-cifs-chmod-v2-3-zakinko@snowrabbit.org>
References: <20261224-cifs-chmod-v2-0-zakinko@snowrabbit.org>
 <20261224-cifs-chmod-v2-3-zakinko@snowrabbit.org>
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
Date: Thu, 24 Dec 2026 12:00:02 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] smb: client: parse_dacl() widens group perms when cf_gid is
  fallback or forced
- [Low] smb: populate_new_aces() checks stale nmode for sticky_set
--

commit e57437921e127fc251ff047c65117f3f2cc92ffe
Author: Showta Ishizaki <zakinko@snowrabbit.org>

smb: client: show the group bits if owner and group have the same SID

This commit updates parse_dacl() to also apply owner ACEs to the group
mode bits when the owner and group SIDs are identical, and adjusts
sticky-bit handling in parse_dacl() and populate_new_aces() for that
case.

> diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
> index d80eea9a7b28a..a04e25878e272 100644
> --- a/fs/smb/client/cifsacl.c
> +++ b/fs/smb/client/cifsacl.c
> @@ -985,6 +985,8 @@ static void parse_dacl(struct smb_acl *pdacl, char *e=
nd_of_acl,
>  		umode_t denied_mode =3D 0;
>  		umode_t mount_sticky =3D fattr->cf_mode & 01000;
>  		bool exact_mode =3D false;
> +		bool same_sid =3D pownersid->num_subauth =3D=3D pgrpsid->num_subauth &&
> +				compare_sids(pownersid, pgrpsid) =3D=3D 0;
> =20
>  		ppace =3D kmalloc_objs(struct smb_ace *, num_aces);
>  		if (!ppace)
> @@ -1018,6 +1020,18 @@ static void parse_dacl(struct smb_acl *pdacl, char=
 *end_of_acl,
>  							&fattr->cf_mode,
>  							&denied_mode,
>  							ACL_OWNER_MASK);
> +					/*
> +					 * The SID can stand for the group as
> +					 * well. FILE_DELETE_CHILD is that of
> +					 * the owner then.
> +					 */
> +					if (same_sid)
> +						access_flags_to_mode(ppace[i]->access_req &
> +								~cpu_to_le32(FILE_DELETE_CHILD),
> +								ppace[i]->type,
> +								&fattr->cf_mode,
> +								&denied_mode,
> +								ACL_GROUP_MASK);
>  				} else if (compare_sids(&(ppace[i]->sid), pgrpsid) =3D=3D 0) {
>  					access_flags_to_mode(ppace[i]->access_req,
>  							ppace[i]->type,
> @@ -1050,7 +1064,7 @@ static void parse_dacl(struct smb_acl *pdacl, char =
*end_of_acl,
>  		 * write. That does not make a sticky bit. Keep one that comes
>  		 * from file_mode or dir_mode.
>  		 */
> -		if (!exact_mode && !(fattr->cf_mode & 0022))
> +		if (!exact_mode && !(fattr->cf_mode & (same_sid ? 0002 : 0022)))
>  			fattr->cf_mode &=3D ~01000 | mount_sticky;
>  	}

[Severity: High]
Can this expose a user's private files to other local users when
fattr->cf_gid is a shared fallback or forced GID?

In parse_sec_desc(), fattr->cf_gid stays set to the mount's
cifs_sb->ctx->linux_gid whenever CIFS_MOUNT_OVERR_GID is active (the
default when mounting with gid=3D without noforcegid) or when sid_to_id()
cannot map a Windows user SID as a group and falls back to linux_gid.

On a shared cifsacl mount, a private file whose Windows owner and group
SID are the same user SID then has its mode widened from 0700 to 0770
here, and S_ISVTX is cleared on directories.  Other local users in
linux_gid then pass cifs_permission() -> generic_permission() and gain
access to the owner's private files.

[ ... ]

> @@ -1184,6 +1199,7 @@ static void populate_new_aces(char *nacl_base,
>  		 */
>  		user_mode =3D nmode & (nmode << 3) & 0700;
>  		group_mode =3D nmode & (nmode >> 3) & 0070;
> +		others_write =3D 0002;
>  	} else {
>  		user_mode =3D nmode & 0700;
>  		group_mode =3D nmode & 0070;
> @@ -1201,7 +1217,7 @@ static void populate_new_aces(char *nacl_base,
>  	 * If only the owner can write, a sticky bit changes nothing, and the
>  	 * ACL is the same with and without it.
>  	 */
> -	if (!((group_mode | other_mode) & 0022))
> +	if (!((group_mode | other_mode) & others_write))
>  		*pnmode &=3D ~01000;
> =20
>  	/* This tells if we should allow delete child for group and everyone. */

[Severity: Low]
Should the check right below this test *pnmode & 01000 instead of
nmode & 01000?

When pownersid and pgrpsid match and only owner and group can write,
this clears 01000 from *pnmode, but the following "if (nmode & 01000)"
still sets sticky_set.

As a result, chmod 01775 omits FILE_DELETE_CHILD from the group ALLOW
ACE in class_access_flags() while chmod 0775 includes it, sending a
different wire DACL despite the comment above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-cifs-chmod=
-v2-0-zakinko@snowrabbit.org?part=3D3
