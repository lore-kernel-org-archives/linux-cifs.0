Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798079357;
	b=IaPVBZ7iikDYZOABObe96excqj9/rwyp8BbmO/37fST4VPURVTauwrVn1RqfRta5xJUr
	 Ys17ORhDChV3KAAhp2EmrjvQRe6rs+mNrmmLKGchxKjJ2ifYHfY3ymWqcCqHHD5I6NH2t
	 rRz6qKf0r9f2o1wQ5iRx29eJY/AXQ6/8uk8TJh1kpF8QKwkH4bcGA394nyL7IzBDuxkSh
	 8Yx+XMAWK51BfLYHBb4NQ+lEYF3LfAVfuiwgYAcmEM4EUpWSlTz+cKLs9PeTBFRbltY8n
	 J1D9vcIE5L4KTw4Pzkae/ydvTa4gABANWEWk+HR3hDn11cGZL9ev3g9SuhwdYHz2pIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798079357;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eNLtpmzASrs4AYS5yj+KS7DmM638T5zvGqajUPBYLWk=;
	b=qPG74VABkcOL7CqbA5ymZfwEA0oRpxoEdhSGe+uyEFtC62q9iDm5skM9YOdS5U7wEhHA
	 eXX/XH16HH9i1wOyNCb9DeR47YuzOp1bNE8CkjwfVA/PbpUgaRQjTP/mdZ9aqfbHI2ILE
	 9fyi13ZwQMHXfqdpkstsrgn4OpBIQvt4vPnxlFa2YDzSn8atytBeeFhttNzSOVFaEm8Sa
	 F3L6pv/zXrazYhH48y8DLN+VkEiJXWNhoLR0Jn6wDZ7Fad/hbiHPdhsBd9yekk0eioq4e
	 +b7l+CfH1IwJFbXE87CgYgcDDpn6xEtoT0wtEuIEsqEDs0/J5VI69DtBcbMXDzLiNKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEVkAPNl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89DAF606A333
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MEVkAPNl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 519041F000DA;
	Thu, 24 Dec 2026 02:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798079357;
	bh=eNLtpmzASrs4AYS5yj+KS7DmM638T5zvGqajUPBYLWk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MEVkAPNlJ03e3zP3ztCj+jozKOfrfKxsrnYs/im+iz8OdC4HZuTLK6n8jbWW9mhpI
	 yDdOUEj+r3z0hGJD4h1zpkw+h+msEpVgXbQvIHGm/drunKnVghPgMqRXuUkUKLfBq2
	 Zdt+hazUsRTOG812NnoVNl7Cgwwfqi3Zz1XavR9+PVIdNNYAf6I4XrhgqNof2vlW4c
	 sVUFRBeevzrfvkPiBCJXzZsCfKX7WbjTfFjthVxIQKixdXQImyClaxXXYPb63tlQDD
	 ESgRsGe5fAy+Q8jN/EJ6EWHiMF5iZe2HxiTnf/Gx4tEf9a8kvk3M+2aYWzA37W5xOr
	 jg21TkYqhpAeg==
Message-ID: <sashiko-outbox-286757@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] smb: client: use the rights that the mode means in
 chmod with cifsacl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224-cifs-chmod-v1-1-zakinko@snowrabbit.org>
References: <20261224-cifs-chmod-v1-0-zakinko@snowrabbit.org>
 <20261224-cifs-chmod-v1-1-zakinko@snowrabbit.org>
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
Date: Thu, 24 Dec 2026 02:29:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: populate_new_aces() misorders group DENY ACE
  before owner ALLOW
--

commit 74dfebf772b8de030b8dec0ea2d2f4afe4b8d5f5
Author: Showta Ishizaki <zakinko@snowrabbit.org>

smb: client: use the rights that the mode means in chmod with cifsacl

This commit narrows the NT access flags granted to group and everyone
ACEs during chmod on cifsacl mounts and masks deny ACEs against what
each class is allowed.

> diff --git a/fs/smb/client/cifsacl.c b/fs/smb/client/cifsacl.c
> index d0f6a55c61cd0..224cd0eb1c922 100644
> --- a/fs/smb/client/cifsacl.c
> +++ b/fs/smb/client/cifsacl.c

[ ... ]

> @@ -1162,42 +1188,51 @@ static void populate_new_aces(char *nacl_base,
>  	if (nmode & 01000)
>  		sticky_set =3D true;
> =20
> +	mode_to_access_flags(user_mode, 0700, &user_access);
> +	user_access |=3D FILE_DELETE_CHILD;
> +	group_access =3D class_access_flags(group_mode, 0070, !sticky_set);
> +	other_access =3D class_access_flags(other_mode, 0007, !sticky_set);
> +	deny_user_access =3D denied_access_flags(deny_user_mode, 0700,
> +					       user_access);
> +	deny_group_access =3D denied_access_flags(deny_group_mode, 0070,
> +						group_access);
> +
>  	if (deny_user_mode) {
>  		pnntace =3D (struct smb_ace *) (nacl_base + nsize);
> -		nsize +=3D fill_ace_for_sid(pnntace, pownersid, deny_user_mode,
> -				0700, ACCESS_DENIED, false);
> +		nsize +=3D fill_ace_for_sid(pnntace, pownersid, deny_user_access,
> +				ACCESS_DENIED);
>  		num_aces++;
>  	}
> =20
>  	/* Group DENY ACE does not conflict with owner ALLOW ACE. Keep in prefe=
rred order*/
>  	if (deny_group_mode && !(deny_group_mode & (user_mode >> 3))) {
>  		pnntace =3D (struct smb_ace *) (nacl_base + nsize);
> -		nsize +=3D fill_ace_for_sid(pnntace, pgrpsid, deny_group_mode,
> -				0070, ACCESS_DENIED, false);
> +		nsize +=3D fill_ace_for_sid(pnntace, pgrpsid, deny_group_access,
> +				ACCESS_DENIED);
>  		num_aces++;
>  	}
> =20
>  	pnntace =3D (struct smb_ace *) (nacl_base + nsize);
> -	nsize +=3D fill_ace_for_sid(pnntace, pownersid, user_mode,
> -			0700, ACCESS_ALLOWED, true);
> +	nsize +=3D fill_ace_for_sid(pnntace, pownersid, user_access,
> +			ACCESS_ALLOWED);
>  	num_aces++;
> =20
>  	/* Group DENY ACE conflicts with owner ALLOW ACE. So keep it after. */
>  	if (deny_group_mode && (deny_group_mode & (user_mode >> 3))) {
>  		pnntace =3D (struct smb_ace *) (nacl_base + nsize);
> -		nsize +=3D fill_ace_for_sid(pnntace, pgrpsid, deny_group_mode,
> -				0070, ACCESS_DENIED, false);
> +		nsize +=3D fill_ace_for_sid(pnntace, pgrpsid, deny_group_access,
> +				ACCESS_DENIED);
>  		num_aces++;
>  	}

[Severity: Medium]
Can the group deny ACE be placed before the owner allow ACE when their
access masks overlap?

Any non-zero user_mode grants FILE_READ_EA, FILE_WRITE_EA, and
FILE_WRITE_ATTRIBUTES in user_access.  Because denied_access_flags() no
longer strips FILE_READ_EA, deny_group_access now includes FILE_READ_EA
when denying read, and FILE_WRITE_EA | FILE_WRITE_ATTRIBUTES for write.

On a mode such as 0204, deny_group_mode & (user_mode >> 3) is zero, so
the group deny ACE precedes the owner allow ACE.  When the owner is in
the file's group, that deny ACE overrides user_access and fails owner
operations requesting FILE_READ_EA (such as smb2_query_reparse_point()).

The same happens for FILE_WRITE_ATTRIBUTES and FILE_WRITE_EA on modes
such as 0402, breaking owner calls like smb2_set_file_info().  Checking
deny_group_access & user_access in both conditions would place the group
deny ACE after the owner allow ACE whenever their masks conflict.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-cifs-chmod=
-v1-0-zakinko@snowrabbit.org?part=3D1
