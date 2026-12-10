Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796881826;
	b=zMJWaWu45CMKxSmHa2WU2xHNo9v3gBO+/JSKNM5CdCsGrM08c4T6hNTRegVXXS3ByxBO
	 H9Kjmz5uuftIzWj+vvsp/d2UOBUB5VArvaaVkLnhyx/iFbeT7bYbPQ5tS5HNhw1901Y6q
	 3DbUWtydzKeYS6ACS0slGnJUlh41cGVoPa0hCYwb/d+W7HwVzK1K69bDc+B3TIRzPqQhG
	 rSP9GAZ7ZohUSkVDivDVk0fFAUAX/ck67/ueymQ8hl1yqadB3aavSmnfd4I+Sp7dimD+C
	 +OwhDjBBwqZ1VGTk8D8HKQYB+l3J+LQjct8cKTmIkAEVgt9VWjcm2dxu/p2hIbNMcXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796881826;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5j/EuIIIzFVHuwFD1ugwFloVMwTD9NqVZJ48jxVbyBM=;
	b=sA/hei/GjHfJ8VR2m6bNaIFxvuuY5pn7OUFtNXPnEVt6J2g7y95FIYlwSUI+85zFdPlk
	 SvHfA6kamuli49DfzrcoKf+weoeelOa0VjCUn2k4H54fGp3T1OdjYuyt0Ab8m1Lladivb
	 hTFZgk0ygZsSjX6ebHAh4t9NLkKL+aAjF6MFwPb6TLrb1WRUcGx6yIJO37b33k4uE9/uI
	 A36lZAGJlSX0oY9THD4Grx3/OFveE/TaT6xadUbHoqNJ1RniERlIwhfxZ8WODIw/sZSaJ
	 I14dt/rp6yStyC8gTlct1whHw//e3R2h9hn22jL1EeXDakxBAtism5DL7iVLpk10B/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIk21NJG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8761A606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 05:50:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NIk21NJG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1ABE81F00936;
	Thu, 10 Dec 2026 05:50:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796881826;
	bh=5j/EuIIIzFVHuwFD1ugwFloVMwTD9NqVZJ48jxVbyBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NIk21NJG3YLEYDvo6OypqDMSQSl5uu7x4FKfWBu0puG8rvZvjJvF87ZEHHSL/V66w
	 DEo1SDeF6sxB2w+2A5qQYqWa7ncw5PfhxigA8R2vk918POUhLkJg4CQTnkcneVA+Ye
	 1PxPpJ/KDFV88B4MVh0alq86wqgXjaCMcNf1HN1FjhZknIENK9scsFdi60ZmaOpA4a
	 e43vMAA/GjCSBrmJOkbrTkp6ZI96FgLbMn18ew1Cftmk6revJ1ItM2+RF98fmcA193
	 7s/4nBIs+RiEZDZL4dmed5eC5eQdKnv6j75Eho9XPRWk0Hht6P95gFQK/zne3nrEvf
	 BsomtAa2jKPoA==
Message-ID: <sashiko-outbox-260280@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: honor DACL denials on explicit opens
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261210052926.439685-1-shawnq1@163.com>
References: <20261210052926.439685-1-shawnq1@163.com>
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
Date: Thu, 10 Dec 2026 05:50:25 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] ksmbd: smb_check_perm_dacl() maximal owner rights cause POSIX
  fallback -EACCES
- [Medium] ksmbd: smb_check_perm_dacl() uses prefix compare_sids() for
  owner_rights
- [Medium] ksmbd: wasted parent DACL lookup on guaranteed-denied opens
  in smb_check_perm_dacl()
- [Medium] ksmbd: smb_check_perm_dacl() leaves stale granted bits on
  POSIX ACL fallback
- [Low] ksmbd: Fixes trailers cite refactoring commits instead of
  introducing commits
--

commit 0857a1697d007395f91dc748b1e12181944dbe77
Author: Shawn Shao <shawnq1@163.com>

> ksmbd: honor DACL denials on explicit opens
>
> smb_check_perm_dacl() adds READ_CONTROL, WRITE_DAC, DELETE and
> FILE_READ_ATTRIBUTES after evaluating the DACL for a non-strict access ch=
eck.
> An explicit SMB2 CREATE can therefore receive one of these rights even wh=
en
> its DACL denies it. smb2_open() stores the returned mask in fp->daccess, =
so an
> authenticated client on a writable ACL_XATTR share can use the unintended
> WRITE_DAC right to replace a file's DACL when the share's filesystem iden=
tity
> can update its ACL xattr.
>
> Derive DELETE and FILE_READ_ATTRIBUTES from the parent DACL. Grant the
> implicit READ_CONTROL and WRITE_DAC rights only to the owner when no appl=
icable
> OWNER RIGHTS ACE replaces them. An inherit-only OWNER RIGHTS ACE does not
> apply to the current object.
>
> Fixes: e5f42cb75772 ("ksmbd: support access-based directory enumeration")
> Fixes: 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER RIG=
HTS ACEs allow")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Both Fixes tags point to commits that only refactored or re-indented the
affected code rather than introducing the bugs, which can cause stable
backports to miss older affected kernels.

Commit e5f42cb75772 ("ksmbd: support access-based directory enumeration")
only moved the existing unconditional allowance into the else branch, and
commit 42ac1f1917ae ("ksmbd: grant a caller what its groups and OWNER RIGHTS
ACEs allow") only un-indented the owner_rights assignment.  Should these be:

  Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
  Fixes: 5d47ebb2795d ("ksmbd: honor owner rights ACEs in maximal access")

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 6b5f22d6280c1..f1ae23558be7d 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c
> @@ -1624,7 +1624,8 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, co=
nst struct path *path,
>  			obj_deny =3D true;
> =20
>  		if (!compare_sids(&sid_owner_rights, &ace->sid)) {
> -			owner_rights =3D true;
> +			if (!(ace->flags & INHERIT_ONLY_ACE))
> +				owner_rights =3D true;
>  			if (!is_owner)
>  				goto next_ace;
>  		}

[Severity: Medium]
Can a non-inherit-only ACE with a SID sharing the S-1-3-4 prefix (such as
S-1-3-4-777 or S-1-3) falsely set owner_rights here and strip the owner's
implicit READ_CONTROL and WRITE_DAC rights on explicit opens?

compare_sids() only compares min(num_sat, num_saw) sub-authorities, while
explicit opens later in this loop require an exact match via
smb_sid_is_owner_rights(&ace->sid).  Because check_access_bits now gates
READ_CONTROL | WRITE_DAC on !owner_rights, such an ACE grants nothing yet
causes explicit opens by the owner to fail with -EACCES.

Using smb_sid_is_owner_rights(&ace->sid) here avoids the prefix match.

> @@ -1842,8 +1843,11 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, c=
onst struct path *path,
>  	if (strict) {
>  		access_bits &=3D granted;
>  	} else {
> -		access_bits |=3D FILE_READ_ATTRIBUTES | READ_CONTROL |
> -			WRITE_DAC | DELETE;
> +		access_bits |=3D smb_parent_derived_rights(conn, path, uid,
> +							 authenticated,
> +							 granted & ~access_bits);
> +		if (is_owner && !owner_rights)
> +			access_bits |=3D READ_CONTROL | WRITE_DAC;
>  	}
> =20
>  	if (granted & ~access_bits) {

[Severity: Medium]
Does leaving FILE_READ_ATTRIBUTES | DELETE in the maximal-access owner
block earlier in smb_check_perm_dacl() now cause a regression on the POSIX
ACL fallback?

fs/smb/server/smbacl.c:smb_check_perm_dacl() {
    ...
	if (maximal) {
		if (is_owner && !owner_rights)
			access_bits |=3D READ_CONTROL | WRITE_DAC |
				FILE_READ_ATTRIBUTES | DELETE;
    ...
		granted =3D requested | access_bits;

When the POSIX ACL fallback matches a write-only or zero-permission entry,
mode_to_access_flags() overwrites access_bits without DELETE (and without
FILE_READ_ATTRIBUTES for mode 02) and jumps to check_access_bits.

Because check_access_bits no longer unconditionally restores those bits,
smb_check_perm_dacl() returns -EACCES when the parent lacks
FILE_DELETE_CHILD or FILE_LIST_DIRECTORY.  In smb2_open(), that fails the
entire open when SMB2_CREATE_QUERY_MAXIMAL_ACCESS_REQUEST is present.

On non-POSIX paths, that block also still grants owners
FILE_READ_ATTRIBUTES and DELETE even when neither the file nor parent DACL
allows them.

[Severity: Medium]
Can the POSIX ACL fallback leave stale bits in granted when it overwrites
access_bits before jumping to check_access_bits?

When a maximal-access check (for example via maximal_access_ctxt in
smb2_open() or smb2_handle_app_instance_id()) sees an applicable OWNER
RIGHTS ACE granting READ_CONTROL, WRITE_DAC, DELETE, or
FILE_READ_ATTRIBUTES, those bits are copied into granted.

If the POSIX ACL fallback then runs and mode_to_access_flags() resets
access_bits for a mode 02 or 00 entry without updating granted,
check_access_bits no longer restores those bits when owner_rights is true.

That causes granted & ~access_bits to trigger an unnecessary parent xattr
lookup in smb_parent_derived_rights() and return -EACCES, rejecting valid
opens.  Recomputing granted for maximal requests before jumping to
check_access_bits would keep them in sync.

[Severity: Medium]
Does calling smb_parent_derived_rights() unconditionally here do a full
parent DACL lookup on opens that are already guaranteed to fail with
-EACCES?

smb_parent_derived_rights() can only return a subset of DELETE |
FILE_READ_ATTRIBUTES, and it only returns early when want lacks both bits.
On any denied open that also lacks another right (such as GENERIC_READ or
GENERIC_ALL), check_access_bits will still fail regardless of the parent.

Even so, smb_parent_derived_rights() runs dget_parent(), a recursive
smb_check_perm_dacl(), and ksmbd_vfs_get_sd_xattr() (xattr reads, POSIX
ACL fetches, NDR handling, and SHA-256) on the parent before discarding
the result.

Applying the is_owner && !owner_rights grant first and calling
smb_parent_derived_rights() only when the remaining missing bits are
non-zero and contained in DELETE | FILE_READ_ATTRIBUTES avoids this
overhead.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210052926.4396=
85-1-shawnq1@163.com?part=3D1
