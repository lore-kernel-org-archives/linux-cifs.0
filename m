Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910080;
	b=3Tjiy5peOwbMPNH+gNXaX81YkjOSwsBYKwVPX56UgeKTXOo6cZqqUC6mEsgfYYUp7RmK
	 jt6e3hOPnvxsyHtuZ2U9ffT2XCgfg1IZQqQv51O4YVN6c9rAwo90xK96ZGBoG3JJYk4NC
	 JxMDnBFFP/6AVmEkyikukR0ldET4qtsM/Le4jM1dbA/xmMhj/30Dx96f7sW7q3uXvV67g
	 nxCbkTihE+taKkRZM4/6YcADTempjCCgW3JLb+8eQdKSqYSc6YT2WsnHEW3jeuDwHiCdL
	 qzLzMjfTebcY2IZIXO5vzCY7pCFSqWwuAwYB8LY3BQPU3Ozkez0ZWaq6jcGtCubLjjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910080;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JiqhsI+9drQC5sEwO2s502QqQ7ElA4tF1DfwZmpGHpM=;
	b=s5M/G82+4xp7haZTqrcMg0HGrQdxgUJnTrdb3qglOZkyW3y58/eO2F13O9GwkUB/3JKt
	 E3tpa9T920IHWBJ/8i/l5N7NPiDltBY8Y61IOn7zKfK3/DHn+9F9Lsh/RqqjRt90S23XS
	 75e8NEjgr2MfQZfkUy4kLX/OvR8MrtqCkPVIwLsShPB377oeeEsYKExdxcJs8GudJIL1U
	 J3aIagGTZXwytFqTT6J0x8YPrLF+GvC4Xn4JGTvPUWrXnzj/IsXN6CNRnHbNvwdTg6XdS
	 K7tYFFY5zIYQ2EFal4CsNYPcoXcSOyOZaFg/y7MSAB+pfvpW4smAvwwfyw5Lvys2tFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XktQBLZ2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CD2C606A336
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:28:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XktQBLZ2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3F3F1F000DA;
	Tue, 22 Dec 2026 03:27:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797910080;
	bh=JiqhsI+9drQC5sEwO2s502QqQ7ElA4tF1DfwZmpGHpM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XktQBLZ2XeM0cCseE3eVSMAlCJAEO4qCM2Spze1QvEBbEvxxM1eD6be513EqHk1Lw
	 ufxApkwn7l4T4JwF8XLfEhB9G1DSD/BgxZPjMHpiXASdcgS59wyfp8FIN4QDSmS1wT
	 pw/1sYekmb5nEmfwsaJfNMu7VShCGtiP8pSHJhD/WWTH9hAuTuYcfXzFcYX8uqSWT7
	 BxazdOOUuwQdLEHFssPviw+TkhRX5l9wWasbvq+3zkwARcRSOd8/RlRhNEB9AMDbEA
	 Lyv8bD92i9wsW74AKwQWT4zmbmf33aesdl/qCiK/HgN6+r/LpWN0j8shlTjWaPGZb3
	 ka7j2AAYu25pg==
Message-ID: <sashiko-outbox-283696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 1/1] ksmbd: strip NFS mode ACEs from non-POSIX SDs to
 block SUID injection
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hyeonwoo So" <sid753855@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222031507.514-2-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222031507.514-1-sid753855@gmail.com>
 <20261222031507.514-2-sid753855@gmail.com>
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
Date: Tue, 22 Dec 2026 03:27:59 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: parse_dacl() exits early on cf_posix_mode for
  non-POSIX opens
- [Medium] ksmbd: parse_dacl() fails to strip non-allow or 4+ subauth
  NFS mode ACEs
- [Medium] ksmbd: quadratic O(N^2) memmove() stripping NFS mode ACEs in
  parse_dacl()
--

commit 7f68ec365948ada953283bac91b70538390f67b4
Author: Hyeonwoo So <sid753855@gmail.com>

ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

This commit threads posix_ctxt from smb2_open() into parse_dacl() and
strips sid_unix_NFS_mode ACEs from non-POSIX security descriptors so they
are not applied to the inode or persisted in security.NTACL.

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 25a7e3c5e664e..a64771100f0dd 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c

[ ... ]

> @@ -431,10 +432,20 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  		if (ace->type =3D=3D ACCESS_ALLOWED &&
>  		    ace->sid->num_subauth =3D=3D 3 &&
>  		    !(compare_sids(ace->sid, &sid_unix_NFS_mode))) {

[Severity: Medium]
Can a non-POSIX client bypass this stripping by sending an
ACCESS_DENIED_ACE_TYPE or 4-subauthority sid_unix_NFS_mode ACE?

Because this check requires ACCESS_ALLOWED and num_subauth =3D=3D 3, other
ACE types (such as ACCESS_DENIED_ACE_TYPE, which cifs.ko modefromsid
emits on non-POSIX mounts) or SIDs with num_subauth >=3D 4 fall through and
stay in sd->aces[].

They are persisted into security.NTACL, where cifs.ko modefromsid in
fs/smb/client/cifsacl.c:parse_dacl() matches any ACE type with
num_subauth >=3D 3 and applies the mode bits from sub_auth[2].
smb_check_perm_dacl() also matches sid_unix_NFS_mode by prefix without
checking ace->type or num_subauth.

> -			fattr->cf_mode =3D
> -				le32_to_cpu(ace->sid->sub_auth[2]);
>  			fattr->cf_posix_mode =3D true;
> -			nfs_mode_found =3D true;
> +			if (posix_open) {
> +				fattr->cf_mode =3D
> +					le32_to_cpu(ace->sid->sub_auth[2]);
> +				nfs_mode_found =3D true;

[Severity: Medium]
Does setting fattr->cf_posix_mode unconditionally still cause parse_dacl()
to return early on non-POSIX creates?

After the ACE loop, parse_dacl() checks fattr->cf_posix_mode rather than
nfs_mode_found:

fs/smb/server/smbacl.c:parse_dacl() {
	...
	if (fattr->cf_posix_mode) {
		ret =3D 0;
		goto out;
	}
	...
}

On a non-POSIX create with an NFS mode ACE and Windows ACEs, parse_dacl()
still jumps to out and discards the Windows ACE-derived mode and POSIX
ACLs, leaving cf_acls and cf_dacls NULL.  set_info_sec() then strips
inherited POSIX ACLs via ksmbd_vfs_remove_acl_xattrs() without installing
replacements and applies the unmodified inode->i_mode.

Checking if (nfs_mode_found) after the loop would let non-POSIX creates
finish building cf_mode and the POSIX ACLs while keeping
fattr->cf_posix_mode set for the -EOPNOTSUPP check in set_info_sec().

> +			} else {
> +				memmove(&sd->aces[i], &sd->aces[i + 1],
> +					(sd->num_aces - i - 1) *
> +					sizeof(sd->aces[0]));
> +				sd->num_aces--;
> +				num_aces--;
> +				i--;
> +				continue;
> +			}

[Severity: Medium]
Can this in-loop memmove() turn DACL parsing into O(N^2) copying?

sd_parse_acl() accepts DACLs up to 65,535 bytes, which can hold over
2,300 28-byte NFS mode ACEs.  An authenticated non-POSIX client can send
such a DACL repeatedly via SMB2_SET_INFO before set_info_sec() rejects it
with -EOPNOTSUPP, causing over 100 MiB of memmove() traffic per 64 KiB
request.

Compacting kept entries with a separate write index and updating
sd->num_aces after the loop would keep this O(N).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222031507.514-=
1-sid753855@gmail.com?part=3D1
