Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798003942;
	b=Q6vru1aYgv9pDpUD4CvbnMBCJ7i/ckiVsnqG1X8Zk2CJjhdcdi6yS1QchRN5iPO+NNxw
	 2QVOLFUqRjK/AuLv8nZcdzJdI7yJRcArTVYImyCV8WKYLnUcGQuSjjLKWfiyiuNnVVYa8
	 Q4/QjYsnfnE10aaTrB7eCc1hqvTxm+/kwcdI/0F22H1LAGiJmUXCTSl6/Mblh88Y6ogpj
	 bdzegJeS7KJmde8FWd28YHvIFUtrLyS98V3fIeIdJypK4Ff8iuNhA9ewfV4BfT4KWNcIP
	 XkdatXe9JcLj/rbzA11oSNPJz3WItw7crHMhXdvtLbhPpuO/JoN8MU7O6MaxjUcdYEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798003942;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=p3gP49YT6lpw1vxiaSvGQAgcaYG6G7kGT8AY8Dv1FZ4=;
	b=ygjmOjcCaWZClmRxHlHaP45UE/4B4NKouFHzTaEkXQ04eES6XZ6e/3fVgQQOzXt4a/wB
	 /WoBz+lII4yohiksjJ8kbDLdXEPLmpoOa+FtpH3e10CLc1bnYZFrttH/fIOvzPjKWoOgC
	 GgQdYmJmifn4pskJIuQpmTidSDGvE7gG2nw81B86oqGFCVOt6uLBrcCzIeZ6O8LZqt5oc
	 Rj5+tSphsTdG/mi8mzT0l9GFJubB4WC31oZSYucGGjCh3GEjhF/frqel9DyCnvg3SGeOl
	 Au5QaW6wRXKy4Hi9/uH699P43nSMTbTfUzSmHKwjbSBzdyONX+CXh0yMnqNuop/2tcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTmN5IqB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7247A606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 05:32:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UTmN5IqB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7A221F000D9;
	Wed, 23 Dec 2026 05:32:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798003942;
	bh=p3gP49YT6lpw1vxiaSvGQAgcaYG6G7kGT8AY8Dv1FZ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UTmN5IqBeMmPi93LwmsLbI9nkxbjhhrqlU2SGOXBER1glQiOSVzOWrhd2IcfXacpy
	 K0GHKIagFzhcUqTzReHlJtbCLbrlF89bVomzgRSqVsCFKOXpHNyywNjIj8iDA48mkl
	 EmVEz3bDqTa5kZ+FXU1/PixTEZDbN+bNLjgXAv21ZQa2yN2ES3N05e6/t5Imf3oWzn
	 B1d3BVERFGb/6M3bMGT4qlYoP//DYZ/rgkuA50Tpg0GfIxJanuCsrWYRbF/T3tMnyB
	 grmgtWn3xcGPMt+oNLknptdEPwMj6E00ek77RUYMS9k8LuyOF2005ER9cyC1uHhl6h
	 fSHxDI7Pk6RFQ==
Message-ID: <sashiko-outbox-285580@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222160137.540-1-fleyah33x@gmail.com>
References: <20261222160137.540-1-fleyah33x@gmail.com>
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
Date: Wed, 23 Dec 2026 05:32:21 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] ksmbd: smb_check_perm_dacl() POSIX fallback bypasses DACL for
  MAXIMUM_ALLOWED
- [Medium] ksmbd: smb2_limit_max_access() fails valid opens on split
  POSIX ACLs
--

commit 4f771756ac5a31b5d4ff80967ad9f8ac1be0f178
Author: Hasan Flayyih Abdullah <fleyah33x@gmail.com>

ksmbd: count group ACEs in DACL order for MAXIMUM_ALLOWED

This patch counts Unix group ACEs in DACL order for MAXIMUM_ALLOWED
requests in smb_check_perm_dacl(), limits the resulting open access
against VFS permissions in smb2_limit_max_access(), and updates the
POSIX ACL fallback and MxAc handling in smb2_open().

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 7539955cc294c..df01ef27d96c7 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -3466,6 +3466,127 @@ static int smb2_create_open_flags(bool file_prese=
nt, __le32 access,

[ ... ]

> +	if (extra & read || (access & ~basic && !(access & data))) {
> +		if (inode_permission(idmap, inode, MAY_OPEN | MAY_READ)) {
> +			access &=3D ~read | asked;
> +			if (!(access & data))
> +				access &=3D basic | asked;
> +		} else {
> +			ok |=3D MAY_READ;
> +		}
> +	}
> +
> +	while (need || access & ~basic) {
> +		smb2_create_open_flags(true, access, FILE_OPEN_LE, &may,
> +				       coptions, inode->i_mode);
> +		if (!(access & ~basic))
> +			may =3D MAY_OPEN;
> +		may |=3D need;
> +		if (is_power_of_2(may & ~MAY_OPEN) && may & ok)
> +			break;
> +		rc =3D inode_permission(idmap, inode, may);
> +		if (!rc)
> +			break;
> +		/*
> +		 * Two POSIX ACL entries can allow read and write separately
> +		 * but not together. Keep the one that the request needs, or
> +		 * read.
> +		 */
> +		if ((may & (MAY_READ | MAY_WRITE)) !=3D (MAY_READ | MAY_WRITE))
> +			return rc;
> +		if (!need && !(asked & FILE_WRITE_DESIRE_ACCESS_LE))
> +			access &=3D ~FILE_WRITE_DESIRE_ACCESS_LE;
> +		else if (access & read && !(asked & read))
> +			access &=3D ~read;
> +		else
> +			return rc;
> +	}

[Severity: Medium]
Can this retry loop in smb2_limit_max_access() fail valid opens with
-EACCES when split POSIX ACL group entries grant MAY_READ and MAY_WRITE
separately?

On an overwrite open (need =3D=3D MAY_WRITE) where the DACL grants read plus
unrequested non-basic rights (such as GENERIC_READ_FLAGS | DELETE for
FILE_SUPERSEDE) without usable write rights, the MAY_OPEN | MAY_READ
check succeeds via the read ACL entry and skips the narrowing block.

The loop then runs access &=3D ~read without applying access &=3D basic |
asked when !(access & data).  Unrequested non-basic bits remain, so
smb2_create_open_flags() falls back to MAY_OPEN | MAY_READ, and combining
with need fails with -EACCES (or immediately if no read bit was set).

Separately, on a regular file where read includes FILE_EXECUTE_LE,
testing !(asked & read) prevents stripping unrequested read bits on a
FILE_MAXIMAL_ACCESS_LE | FILE_WRITE_DATA_LE | FILE_EXECUTE_LE open, even
though smb2_create_open_flags() only needs MAY_OPEN | MAY_WRITE.

Using access &=3D ~read | asked and narrowing access &=3D basic | asked when
!(access & data) in the loop (whenever that clears a bit) handles both.

[ ... ]

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..8a8dff284670a 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1303,13 +1319,17 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, =
const struct path *path,
>  		posix_acls =3D get_inode_acl(d_inode(path->dentry), ACL_TYPE_ACCESS);
>  		/*
>  		 * An Authenticated Users ACE keeps the POSIX ACL from deciding,
> -		 * also for sessions that it does not match. For a strict
> +		 * also for sessions that it does not match. For a
>  		 * MAXIMUM_ALLOWED request, ACEs for the caller's groups or
>  		 * OWNER RIGHTS decide before the POSIX ACL, unless the DACL has
> -		 * an object deny ACE, which ksmbd does not parse.
> +		 * an object deny ACE, which ksmbd does not parse. If the request
> +		 * is not strict, they decide only when they grant a right and
> +		 * every right that the request names.
>  		 */
>  		if (!IS_ERR_OR_NULL(posix_acls) && !found && !others_ace &&
> -		    !au_ace && !(strict && maximal && grp_ace && !obj_deny)) {
> +		    !au_ace && !(maximal && grp_ace && !obj_deny &&
> +				 (strict ||
> +				  (grp_granted && !(requested & ~grp_granted))))) {
>  			unsigned int id =3D -1;
> =20
>  			pa_entry =3D posix_acls->a_entries;

[ ... ]

> @@ -1337,9 +1357,24 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, c=
onst struct path *path,
>  					 * here. The POSIX ACL entry does not
>  					 * grant an explicitly requested right
>  					 * that they deny first in DACL order.
> +					 * For a MAXIMUM_ALLOWED request that is
> +					 * not strict, it grants no right that
> +					 * they deny. Such a request also gets
> +					 * the owner's implied rights and,
> +					 * without an object deny ACE, what
> +					 * those ACEs grant.
>  					 */
> -					access_bits &=3D ~(grp_denied &
> -							 requested);
> +					if (open_max) {
> +						access_bits &=3D ~(denied |
> +								 grp_denied);
> +						if (!obj_deny)
> +							access_bits |=3D grp_granted;
> +						access_bits |=3D implied;
> +						granted =3D requested | access_bits;
> +					} else {
> +						access_bits &=3D ~(grp_denied &
> +								 requested);
> +					}
>  					posix_acl_release(posix_acls);
>  					goto check_access_bits;
>  				}

[Severity: High]
Can this POSIX ACL fallback grant rights that the stored Windows DACL
never allowed on a non-strict MAXIMUM_ALLOWED open?

When a DACL contains only an owner allow ACE and a group deny ACE (such
as denying FILE_READ_DATA for a Unix group), parse_dacl() ->
access_flags_to_mode() inverts the denied bits (mode =3D ~mode) and writes
a permissive POSIX ACL_GROUP entry (-wx, or r-x for DENY FILE_WRITE_DATA).

When a caller whose uid matches that gid opens the file with
FILE_MAXIMAL_ACCESS_LE, grp_granted is zero so this fallback runs and
copies the POSIX ACL rights into granted, allowing write access (or read
access and durable-handle takeover in smb2_handle_app_instance_id()).

Two other cases hit the same fallback: a client restricted by a group
allow ACE can escape it by adding an ungranted bit to DesiredAccess so
requested & ~grp_granted is non-zero, and a DACL with an unparsed object
deny ACE (obj_deny) still copies the POSIX ACL access_bits into granted.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222160137.540-=
1-fleyah33x@gmail.com?part=3D1
