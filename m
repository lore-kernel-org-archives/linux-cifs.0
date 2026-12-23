Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797991764;
	b=sZrBqq/tAXVdZhd/o8HNtoovcYF18TOC3KWsVT+W7+9PwSR6xA1D4KA3Q7q/q8WqVacp
	 dFmZgiYxgUxealNKUBebKgwgq/GRkVIMRY94P6vaXnznMUF1TtOvChC/s/H2HU4Eow7Uj
	 FTD+ccs18+AgPQiaRgAzV8ScGkrQg8Bj7DcjIdywPwC/xH06QVyaXNbPKbLyV7/aQKWbt
	 RK1jlgdLdYYBGb/3cTSYLc4Q7QfTO6KWRFEQujj+PXFHPZ69VG+jEbR2YJY/wSvbNVgR8
	 7Jp3zJuDga1wlVOZ7LyZuKYB7ayU6eVy7OQQsobZu0c7+bpLTI8xAJmfPsypJajVYNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797991764;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CZNPbEl5YwaHlnNMYChuJH2w9nqIDenb93QyS7CXp8g=;
	b=KPMwjLwMyKzU+wiNmumxCPW8w1ltOjHnc/ay0+Q24X55HVQSjzI10rnTHX6KTK76fBx3
	 YMjDSm+TW7n+flVsaUG8qFqv8VVNEIR9oPvKMDVCAB36uzhAT8WNocMXQt+jlG1WZOPNp
	 xZQ9nKerW/67Xp0Vg4wiwkQEtwQrvUBBJTSB+4d9ANQpMKEuClnutiC7oyyulx8o1Czsf
	 ALG3BcW6IwENacDE27uW70MaxLnIhnZk/M5Gp1dVnAx35971oqFH7pwGzHwattKsvaUXs
	 6dYzoUDP5X76R0TW2zaSKA+Ps0BkY22hKxrmUKZmPcJhdjyfFF6Dg1WED1ZZiE9PSew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdE45L9u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11EE8606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 02:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kdE45L9u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0B3B1F000DA;
	Wed, 23 Dec 2026 02:09:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797991763;
	bh=CZNPbEl5YwaHlnNMYChuJH2w9nqIDenb93QyS7CXp8g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kdE45L9uvxCNXvlvh6YrwsK62X9tnBmkLdo1RJdTbQ5rmsOn+HL5dLqTLp5w4ogGS
	 LxAiy1fIqesuGdxvzXsm187U+ugt46ig3VwjlcLY0GlxEHfJj6yOi1aQdVp+qcKxLw
	 rQbpAwr3J0WmkLifzJxTAmXIE2rOga30p0oXAYc2AH7RHZdFPBnGURHxNI1FAq79wo
	 4P9970KC9I52U/tbkK9M26gqIPdHfdP0+gkLJFQhUsM8paXFmMzQcOUOsPks6VJlBr
	 ciHyj0y93NS3SMOz1ybyOKjMp1txLadAq+igZJUvQbVQ4EUDDhMpOcU3o/SVU0KCle
	 1Vqcougk+xh7w==
Message-ID: <sashiko-outbox-285250@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/2] ksmbd: match SIDs exactly in the DACL access check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261223015804.18298-2-choam2426@78researchlab.com>
References: <20261223015804.18298-1-choam2426@78researchlab.com>
 <20261223015804.18298-2-choam2426@78researchlab.com>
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
Date: Wed, 23 Dec 2026 02:09:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: redundant SID filter and stale comment in
  smb_check_perm_dacl()
--

commit 855ec853118ba64b041f78cd100fe2e60dbd69c4
Author: Yonghun Shin <choam2426@78researchlab.com>

ksmbd: match SIDs exactly in the DACL access check

This commit replaces compare_sids() with smb_sid_equal() and
smb_sid_is_owner_rights() in both DACL walks of smb_check_perm_dacl(),
keeping prefix matching only for sid_unix_NFS_mode.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..2e1f2b268b8e8 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1212,12 +1212,12 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  		counted =3D member ||
>  			  (is_owner && smb_sid_is_owner_rights(ace->sid));
>  		if (ace->flags & INHERIT_ONLY_ACE ||
> -		    (compare_sids(&sid, ace->sid) &&
> +		    (!smb_sid_equal(&sid, ace->sid) &&
>  		     compare_sids(&sid_unix_NFS_mode, ace->sid) &&
> -		     compare_sids(&sid_everyone, ace->sid) &&
> +		     !smb_sid_equal(&sid_everyone, ace->sid) &&
>  		     (!authusers ||
> -		      compare_sids(&sid_authusers, ace->sid)) &&
> -		     compare_sids(&sid_owner_rights, ace->sid) &&
> +		      !smb_sid_equal(&sid_authusers, ace->sid)) &&
> +		     !smb_sid_is_owner_rights(ace->sid) &&
>  		     !member))
>  			continue;
>  		/* Other requests count only SIDs that match exactly */

[Severity: Low]
With this change, is the !open_max check immediately below still needed?

fs/smb/server/smbacl.c:smb_check_perm_dacl() {
	...
		/* Other requests count only SIDs that match exactly */
		if (!open_max && !member &&
		    !smb_sid_equal(&sid, ace->sid) &&
		    !smb_sid_equal(&sid_everyone, ace->sid) &&
		    !(authusers && smb_sid_equal(&sid_authusers, ace->sid)) &&
		    !smb_sid_is_owner_rights(ace->sid))
			continue;
	...
}

Now that the first if-statement uses exact SID matching, the second block
repeats all five SID checks on every matching ACE for !open_max requests
just to exclude sid_unix_NFS_mode.  Its comment is also stale since
open_max requests now require exact matches for those SIDs too.

Gating the sid_unix_NFS_mode check on open_max in the first if-statement
would eliminate the duplicated block and stale comment.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223015804.1829=
8-1-choam2426@78researchlab.com?part=3D1
