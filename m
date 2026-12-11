Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009154;
	b=Q4Q605DANjzEV72dPWRmhavnqn86jutH2uUtdpvyyOf/Pby+13m22S6PEbDaVOnS4vgm
	 geCvWmyW+iQgQRGJQMgxecmYqgiNDVqBgn7cDhQFxshYp5yoAe+M56A4N1iIBIWF1czbI
	 idM5RGdnrJ1h0g8SRVs4NrO/jQuccU1MhrZGXqlvLPSt3VNBB4GaEnz902VZyOctsBPvd
	 diUP94fDQyI0pA2rRAEpokADtT4AfBEbXhjbklon0ePFz3MvHhBdtaaVss+4b3tQEqAlm
	 Q+kNloG5NU0y666dvem/C9JFyXcV3sSuwMhRcxKulPqpNQrfBNvIezb5uIpj0n10wtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009154;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CDRbo9bPOvjAi55RbHLoUaiodfn/wIRqsE3NuQoyRus=;
	b=f5NOIFndP2gtKbaI429WyiGo04VicoLTv1pbk4v99NLzhqFoLwG6fe/3JuPI+FEF3TW0
	 kzT2BGzG6d33gHcRHloqikixe9Ndr2j4KNQsr9MujwINKsE3JOB2bvTvKmr7Gm4NSwtFI
	 j3Cb67P1GyKt+UkBCYL8ruclKRJ3Mfwxe0c1mVsF0iA8EKvO8d3jLMT+cFKlx9G92+tBY
	 pY427xDA4wH+8XJCkx09pTIScMhHBwOV+YQ3XkXpsF0V3Scr3yEB4Uz2YWMTHnEfFRn7w
	 dKie8vpbBnF+pKppd/nQ/94KDkFEQ8ZITI9+VtCmyNp0p3V/ZdCzfgNObJ0UTiLF3jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCZ7c7d3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C770C606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 17:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MCZ7c7d3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2791F01562;
	Fri, 11 Dec 2026 17:12:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797009154;
	bh=CDRbo9bPOvjAi55RbHLoUaiodfn/wIRqsE3NuQoyRus=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=MCZ7c7d3O2laxRD7UIjSqT08fV48ky/ukqT4rQKn6RAajyvbaMz0STvjdgJKwsdtj
	 0Y8DSHrvANfequDYAG42ZBTavbSJ7U901rfr1RrVHwcxvEA0ARVJvkvujhegjwJ0Hk
	 eQOqYtvQSlbT3+wkInuz1Ncjw8IkFtZWEUPEHcbnKPRaOweaI5Z9Y5XvxCre3YAjBD
	 am+MTrSVfdccJRVZFPFnO0WkJw1J77XtFHS9cdkblQ1xJ6QYK8WQ1UHC6gA7Fdj9H7
	 695NfQRebdw36qUR2j8+9oE1OXT2xkoY5EzLFXb3duq57a3r9xeNStYGt0KqRiT0tr
	 b8FcBF9cPkS/A==
Message-ID: <sashiko-outbox-264081@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: honor DACL denials on explicit opens
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211164658.1822843-1-shawnq1@163.com>
References: <20261210052926.439685-1-shawnq1@163.com>
 <20261210222405.2970385-1-icb@fastmail.org>
 <20261211164658.1822843-1-shawnq1@163.com>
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
Date: Fri, 11 Dec 2026 17:12:32 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ksmbd: smb_check_perm_dacl() POSIX ACL fallback bypasses DACL
  denials
- [Medium] ksmbd: smb_check_perm_dacl() promotes FILE_EXECUTE too early
- [Medium] ksmbd: missing POSIX ACL guards in smbacl KUnit test breaks
  build and test
- [Medium] ksmbd: double byte-swap of FILE_MAXIMAL_ACCESS_LE in smbacl
  KUnit tests
- [Medium] ksmbd: extra parent NTACL lookup per open in
  smb_check_perm_dacl()
- [Low] ksmbd: commit message omits non-strict and owner grant changes
- [Low] ksmbd: leaked struct file on KUNIT_ASSERT failures in smbacl
  KUnit tests
--

commit 9863b5fe1b51fcb3a8ccbca62e94632054824592
Author: Shawn Shao <shawnq1@163.com>

> ksmbd: honor DACL denials on explicit opens
>
> An owner MAXIMUM_ALLOWED open can be evaluated through a POSIX ACL group
> entry whose gid matches the owner's uid. That fallback replaces access_bi=
ts
> after the granted mask is built, so the final check can reject rights that
> the fallback permits.
>
> Match OWNER RIGHTS SIDs exactly so a longer SID with the same prefix does
> not suppress the owner's implicit READ_CONTROL and WRITE_DAC rights. Igno=
re
> inherit-only OWNER RIGHTS ACEs for the current object. Recompute the gran=
ted
> mask after the POSIX ACL fallback and non-strict parent-derived rights are
> applied.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Fixes: 5d47ebb2795d ("ksmbd: honor owner rights ACEs in maximal access")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

[Severity: Low]
Should the commit message describe the changes to non-strict and owner
implicit grants?

In smb_check_perm_dacl(), the diff removes the unconditional grant of
FILE_READ_ATTRIBUTES, READ_CONTROL, WRITE_DAC, and DELETE for non-strict
opens, and drops FILE_READ_ATTRIBUTES and DELETE from the owner's implicit
maximal rights established in 5d47ebb2795d ("ksmbd: honor owner rights ACEs
in maximal access").  Those behavioral changes are not mentioned outside the
changelog below the "---" separator.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 6b5f22d6280c1..5fc559ad1196c 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -1681,8 +1682,7 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, co=
nst struct path *path,
>  	grp_granted &=3D GENERIC_ALL_FLAGS & ~grp_denied;
>  	if (maximal) {
>  		if (is_owner && !owner_rights)
> -			access_bits |=3D READ_CONTROL | WRITE_DAC |
> -				FILE_READ_ATTRIBUTES | DELETE;
> +			access_bits |=3D READ_CONTROL | WRITE_DAC;
>  		access_bits &=3D ~denied;
>  		/* An object deny ACE could deny the parent's rights */
>  		if (!open_max && obj_deny)

[Severity: Medium]
Can removing FILE_READ_ATTRIBUTES here break FILE_GENERIC_EXECUTE_LE
promotion for regular files?

Right below this hunk, smb_check_perm_dacl() promotes FILE_EXECUTE when
GENERIC_READ_FLAGS (which includes FILE_READ_ATTRIBUTES) is already set in
access_bits:

fs/smb/server/smbacl.c:smb_check_perm_dacl() {
	...
		if ((raw_daccess & FILE_GENERIC_EXECUTE_LE) &&
		    S_ISREG(d_inode(path->dentry)->i_mode) &&
		    (access_bits & GENERIC_READ_FLAGS) =3D=3D GENERIC_READ_FLAGS)
			access_bits |=3D FILE_EXECUTE;
	...
}

Because parent-derived FILE_READ_ATTRIBUTES and the POSIX ACL fallback are
now applied later before granted is recomputed at check_access_bits, an open
combining MAXIMUM_ALLOWED and FILE_GENERIC_EXECUTE_LE on a regular file can
miss the FILE_EXECUTE promotion and fail with -EACCES.

[ ... ]

> @@ -1842,9 +1849,24 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, c=
onst struct path *path,
>  	if (strict) {
>  		access_bits &=3D granted;
>  	} else {
> -		access_bits |=3D FILE_READ_ATTRIBUTES | READ_CONTROL |
> -			WRITE_DAC | DELETE;
> +		unsigned int parent_want;
> +
> +		if (is_owner && !owner_rights)
> +			access_bits |=3D READ_CONTROL | WRITE_DAC;
> +
> +		parent_want =3D maximal ?
> +			(DELETE | FILE_READ_ATTRIBUTES) & ~access_bits :
> +			granted & ~access_bits;
> +
> +		if (parent_want &&
> +		    (parent_want & (DELETE | FILE_READ_ATTRIBUTES)) =3D=3D parent_want)
> +			access_bits |=3D smb_parent_derived_rights(conn, path, uid,
> +								 authenticated,
> +								 parent_want);
>  	}

[Severity: Medium]
Does querying smb_parent_derived_rights() here add an uncached parent NTACL
lookup to routine maximal-access opens?

Windows and macOS clients routinely attach a maximal-access create context
to smb2_open(), and standard Windows Read or Write DACLs do not grant
DELETE.  Previously, check_access_bits never consulted the parent, and
4ab80fd4d1f1 ("ksmbd: let the parent's DACL grant DELETE and
FILE_READ_ATTRIBUTES") only checked the parent for explicitly requested
rights.

Setting parent_want to (DELETE | FILE_READ_ATTRIBUTES) & ~access_bits now
runs a recursive smb_check_perm_dacl() -> ksmbd_vfs_get_sd_xattr() on the
parent directory for every such open, performing xattr reads, NDR
encode/decode, POSIX ACL fetches, and SHA-256 verification on the shared
parent inode.  When both the desired-access check and maximal-access context
check in smb2_open() miss DELETE or FILE_READ_ATTRIBUTES, the same parent
directory is evaluated twice in a single open.

> +	/* A POSIX ACL fallback may replace the mask built above. */
> +	if (maximal)
> +		granted =3D requested | access_bits;

[Severity: High]
Can recomputing granted here let a MAXIMUM_ALLOWED open bypass explicit
DACL denials via the POSIX ACL fallback?

For a non-strict MAXIMUM_ALLOWED open (requested =3D=3D 0) when no ACE matc=
hes
the user SID, Everyone, or Authenticated Users, smb_check_perm_dacl() still
enters the POSIX ACL fallback even if Unix group or OWNER RIGHTS deny ACEs
were seen:

fs/smb/server/smbacl.c:smb_check_perm_dacl() {
	...
		if (!IS_ERR_OR_NULL(posix_acls) && !found && !others_ace &&
		    !au_ace && !(strict && maximal && grp_ace && !obj_deny)) {
	...
					access_bits &=3D ~(grp_denied &
							 requested);
					posix_acl_release(posix_acls);
					goto check_access_bits;
	...
}

Because requested is 0, grp_denied & requested is 0, so
mode_to_access_flags() overwrites access_bits without masking out grp_denied
(or honoring restrictive OWNER RIGHTS allow ACEs).  Recomputing granted from
access_bits then returns those explicitly denied rights, such as
FILE_READ_DATA or WRITE_DAC, to a remote SMB client.

> diff --git a/fs/smb/server/tests/smbacl_kunit.c b/fs/smb/server/tests/smb=
acl_kunit.c
> index bf28439a76967..9be9fb1cde6b2 100644
> --- a/fs/smb/server/tests/smbacl_kunit.c
> +++ b/fs/smb/server/tests/smbacl_kunit.c

[ ... ]

> +static void ksmbd_smb_check_perm_dacl_posix_acl_maximal_test(struct kuni=
t *test)
> +{
> +	struct posix_acl *acl;
> +	struct smb_ntsd *pntsd;
> +	struct smb_acl *pdacl;
> +	struct smb_ace *ace;
> +	struct file *file;
> +	__le32 daccess =3D cpu_to_le32(FILE_MAXIMAL_ACCESS_LE);

[Severity: Medium]
Does cpu_to_le32(FILE_MAXIMAL_ACCESS_LE) double-swap an already __le32
constant?

FILE_MAXIMAL_ACCESS_LE is already defined as cpu_to_le32(0x02000000), so
this triggers sparse endianness warnings and turns the request into an
explicit FILE_WRITE_DATA open on big-endian hosts, failing the test with
-EACCES.  ksmbd_smb_check_perm_dacl_owner_maximal_test() has the same
double conversion.

[ ... ]

> +	file =3D shmem_file_setup("ksmbd-kunit-posix-acl-maximal", 0,
> +				mk_vma_flags(VMA_NORESERVE_BIT));
> +	KUNIT_ASSERT_NOT_ERR_OR_NULL(test, file);
> +	i_uid_write(file_inode(file), owner_uid);
> +
> +	acl =3D posix_acl_alloc(5, GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, acl);
> +	acl->a_entries[0].e_tag =3D ACL_USER_OBJ;
> +	acl->a_entries[0].e_perm =3D ACL_READ | ACL_WRITE | ACL_EXECUTE;
> +	acl->a_entries[1].e_tag =3D ACL_GROUP_OBJ;
> +	acl->a_entries[1].e_perm =3D 0;
> +	acl->a_entries[2].e_tag =3D ACL_GROUP;
> +	acl->a_entries[2].e_perm =3D ACL_READ;
> +	acl->a_entries[2].e_gid =3D make_kgid(&init_user_ns, owner_uid);
> +	acl->a_entries[3].e_tag =3D ACL_MASK;
> +	acl->a_entries[3].e_perm =3D ACL_READ;
> +	acl->a_entries[4].e_tag =3D ACL_OTHER;
> +	acl->a_entries[4].e_perm =3D 0;
> +	rc =3D set_posix_acl(mnt_idmap(file->f_path.mnt), file->f_path.dentry,
> +			   ACL_TYPE_ACCESS, acl);
> +	posix_acl_release(acl);

[Severity: Medium]
Will calling posix_acl_alloc() and set_posix_acl() unconditionally break
builds when CONFIG_FS_POSIX_ACL is disabled?

CONFIG_SMB_SERVER_KUNIT_TESTS only depends on SMB_SERVER, SMB_KUNIT_TESTS,
and TMPFS_XATTR, and neither posix_acl_alloc() nor set_posix_acl() has a
stub when CONFIG_FS_POSIX_ACL=3Dn, causing undefined-symbol link failures.
Even with CONFIG_FS_POSIX_ACL=3Dy, set_posix_acl() returns -EOPNOTSUPP on
tmpfs when CONFIG_TMPFS_POSIX_ACL=3Dn, failing the test instead of skipping
with kunit_skip().

> +	KUNIT_ASSERT_EQ(test, 0, rc);
> +
> +	rc =3D ksmbd_vfs_set_sd_xattr(NULL, mnt_idmap(file->f_path.mnt),
> +				    &file->f_path, pntsd, ntsd_size, false);
> +	KUNIT_ASSERT_EQ(test, 0, rc);

[Severity: Low]
Do the KUNIT_ASSERT_* calls after shmem_file_setup() leak file on failure?

A failed KUNIT_ASSERT_* aborts the test immediately without reaching
fput(file), unlike the sibling tests that use KUNIT_EXPECT_EQ() with a
goto out cleanup path.  ksmbd_smb_check_perm_dacl_owner_maximal_test() has
the same leak if ksmbd_vfs_set_sd_xattr() fails.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211164658.1822=
843-1-shawnq1@163.com?part=3D1
