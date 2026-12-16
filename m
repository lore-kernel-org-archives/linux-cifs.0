Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397153;
	b=iMy6htj3uzfPvXtCMeyFvtBQnsIAD3k4hRa+lTVSytRYp2GzHXoE6/TaHGG7Rf6xa5yz
	 U85+5JC0EcWrfW4RIRP8HOc6RLzzMVF7SMDm7MAhuKkqQwUQi6rKahy8S/jMTcGrVxKLc
	 vh5w0SKkNVrvMfr1o7EQhOWuL6g+wX/Y7rsyICrXTOjFcdwYqv4hf9RXH66NX3j7uQ28H
	 FzYmX0rIgKFAiXk6vm2Dcyn0LdgZabAK66E8/pPhNcFdniG0AWF8LQ5JYNrFmySXyL3i1
	 6L4QgFuomfkImpXEFYwtv3b1FT3Rvk9QSW7+2iK/UoDsrSBzmwAjs2qMC420Nwv4LFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397153;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=RczSDqs/1tUJ0/az6Udx0NIRG0FeUf2VfGuOdEkZ1c4=;
	b=TlzuM3JENy6f58BXA2RKrHvebccnPGKq82QkBfzbOTm20AFJ/JB5Axwd3CF4FfB+7BhN
	 sRAuyJMx1mCj7jwHtUUmkk7NSvf8YSeilJF4sTOg76CCa60yvabPwGjeyAklr/BnFICK+
	 Gm1dqFE/7lvd2qRO1APlsGkk7ifTgopGKMikcjy6lV1ceQbDnjfYy6LDlf/cD+Dzz6QKJ
	 avGriEVALduohimVk5FOiHEV+ej1yFbgXyNd2DdcK2kmy+FR9OBCE11iKy7L3Ay6ZisBX
	 MSyESfGAExNCuKKIhdF7epWkeqUTd3WYbWdW23e4U+jIirT4snf00INmW42sY55nRWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgww8hdT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C333606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mgww8hdT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E84491F00936;
	Wed, 16 Dec 2026 04:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397153;
	bh=RczSDqs/1tUJ0/az6Udx0NIRG0FeUf2VfGuOdEkZ1c4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mgww8hdT0dWLXZsbBOAAQEyBOnSEFqqpLICNdDvqFaiRM/AZYQkNdWrIa2oSBlgYC
	 28U2WR/8EfoBWhVIHsU48dpt1BrOmvdjYXaPT0Xm/CLZoBngYwffvIpUoHBmPxd/if
	 +FrcJkt2uPH1SeCGs07yQM7NzQ5bB/Ohc1+j1RvlaZ/ocz9BXdBjcBQCMhfGm2cthk
	 RRmayoOe8O4d9pcA9/xUIpRQnS8/kc7Y3JX0fsRWOsTn3O/aDd1QS6o3zcqSSUmGS6
	 3yInWfugAiz4ENFJX0lxsjEaznZqCxFecy5RfnHzvettsIg4Sp12NA2nsiRDWZ2Gxn
	 /fwTIaO08s4Ig==
Message-ID: <sashiko-outbox-272120@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 20/29] ksmbd: skip zero-mask deny ACEs for
 the NFS mode SID
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044025.qlwpY1464A8flS7VqPYsuLkHYKVm2rice9xDerpPf7Q@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044025.qlwpY1464A8flS7VqPYsuLkHYKVm2rice9xDerpPf7Q@z>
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
Date: Wed, 16 Dec 2026 04:59:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] ksmbd: missing Fixes trailer for commit cb19d0ef4513 in
  parse_dacl()
- [Low] ksmbd: parse_dacl() duplicates sid_has_prefix() for NFS mode SID
  check
--

commit 55f7c10fdc4b83d72500cea7c1acda5246030b61
Author: Ze Tan <tanze@kylinos.cn>

> ksmbd: skip zero-mask deny ACEs for the NFS mode SID
>
> With idsfromsid, the CIFS client can include a zero-mask deny ACE
> for S-1-5-88-3-4095 in a CREATE security descriptor. The mode value
> comes from ACL_NO_MODE masked with 07777. Trying to map this SID to
> a uid logs a spurious -EINVAL for each new file.
>
> Skip the marker during POSIX ACL conversion and continue processing
> the remaining ACEs. Only an allow ACE can supply the POSIX mode.
>
> On a POSIX mount with idsfromsid and without modefromsid, run
>
>   $ (umask 022 && touch ea-test)
>   $ stat -c '%a' ea-test
>   $ chmod 600 ea-test
>   $ stat -c '%a' ea-test
>
> On a share with no inherited ACL or forced mode, expect 644 then
> 600. Check the new ksmbd log entries for the absence of the
> "Error -22 mapping Owner SID to uid" message on CREATE.
>
> Signed-off-by: Ze Tan <tanze@kylinos.cn>

[Severity: Low]
This fixes a regression introduced when commit cb19d0ef4513 ("ksmbd: apply
POSIX mode ACEs in security updates") restricted the sid_unix_NFS_mode
check in parse_dacl() to ACCESS_ALLOWED ACEs.  Should this include:

  Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")

> diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
> index 2d06cafbc878b..d677f9bd65e8e 100644
> --- a/fs/smb/server/smbacl.c
> +++ b/fs/smb/server/smbacl.c
> @@ -439,6 +439,12 @@ static int parse_dacl(const struct mnt_idmap *idmap,
>  		if (nfs_mode_found)
>  			continue;
> =20
> +		/* CIFS can send a zero-mask deny ACE as an NFS mode marker. */
> +		if (ace->type =3D=3D ACCESS_DENIED && !ace->mask &&
> +		    ace->sid->num_subauth =3D=3D 3 &&
> +		    !compare_sids(ace->sid, &sid_unix_NFS_mode))
> +			continue;

[Severity: Low]
Could this reuse sid_has_prefix(ace->sid, &sid_unix_NFS_mode) instead of
open-coding the num_subauth =3D=3D 3 and compare_sids() check?  Since
sid_unix_NFS_mode has num_subauth =3D=3D 2, sid_has_prefix() performs the s=
ame
check without hardcoding the subauthority count.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D20
