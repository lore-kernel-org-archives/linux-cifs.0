Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797397541;
	b=3gx4kbQXt5yKARldR5i6PBrMP0EyWncPUbAre1HSsPGPrgJPwgbNkLWCza0JaIfy+ojq
	 xRE2KMf4JKS+7kxsefBiyRZjmPZQBYo/IexO9U29qcafPkjpxpTR7kHlCoYvY3ZeKlHEm
	 uzeVnjeZbLIpItSdL/FXyRf5ljceYtc65E1K5O+ZaY2URGZGYcp/SPDdqPu+lTZPr89mK
	 e6k1/KkEWKigcOxAoJU7TIWzfDzDssflQSA7ryEO41EI9JwrQk/MsIzQts2mI84+kliIW
	 qZPzjc+p08woTXheG0cg75UueKNy/zf4jbdYraEZ3SDbShuwW3N1FSHMmnQG0lSP0IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797397541;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=btT4P6AgH2M/RT/7l3ObzWhJxdXg1HKrN5v8P/B0YOU=;
	b=Ty0arj5x0kqnR+m4rbXk22IrVv+1RAeg1XpKtm614Ui64HHcBBCOfHYXpLQmWs2E6OQB
	 dmevuxYdsqx73mKEsT/n73qeBN00Auo4g980BtbIwQaciBTZzGhqHPy2OqIFmWcuTyNPz
	 pFNe6R3s1cWzorMv5Z9m0wFrhyrB7wN1H8wso6F4OZXI7FWbcMVcIuD3cPEVA+c6qH61w
	 TLXddLm/odtcOnv7waNlk8EB/nfWA4yj2AEx2TSlysCPhKy3++2PWMEaSMsQacv547HVe
	 swmJ0JV9JNy9rT+te2mKD93NcG2AwRYohJ+N2FOD+qHMzjMysPGhKklAH8/Ielz5tfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGcwz+vo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7310606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 05:05:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bGcwz+vo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6AEF71F00936;
	Wed, 16 Dec 2026 05:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797397540;
	bh=btT4P6AgH2M/RT/7l3ObzWhJxdXg1HKrN5v8P/B0YOU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bGcwz+vokTKtuoYj1ItzyodSEcWwoYd0jlHFnh6PkoUK0asNnmJbxVaTZDZCxEyze
	 YSDHzMMbrV+wyIBKaSJ41T+l2cNl83dQSmik07/vwDYKyVMSyrq49iGHh2pR/1e0ZN
	 SIrRcSu2fCT0ZeIRx7242T8IpbgJq0qFFyQ14PVCEos8ojpCIzlZ3qzBTnqz+RACaN
	 gGm4c+q/nT1SMh0Z8zA01jeLOAYIhnHasyxedIsc7UuJeQ6Kin2LDPYvvXyGfNE3ee
	 PRKgs9BH4iunF3XqfPFLDoJF2guwmCCkTn9o0ngWFhAVsvPulDJVClS+JaWMLRjatD
	 EbNaHA5KRa79A==
Message-ID: <sashiko-outbox-272131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 28/29] smb: client: query named POSIX v2 EAs
 directly
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044033.5FbjS3pFl7IaZf6NgX-SUmOO5DsoQRMSmeJOhxtKS5k@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044033.5FbjS3pFl7IaZf6NgX-SUmOO5DsoQRMSmeJOhxtKS5k@z>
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
Date: Wed, 16 Dec 2026 05:05:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] smb: client: cifs_posix_xattr_handler bypasses DAC and
  capability checks for system xattrs
--

commit f95b516deb42b7a88b735213a7e01ae32c446cde
Author: Ze Tan <tanze@kylinos.cn>

smb: client: query named POSIX v2 EAs directly

This commit supplies a FILE_GET_EA_INFORMATION input buffer in
smb2_query_eas() for named POSIX v2 EA queries instead of enumerating all
EAs and matching on the client.

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index 3a4bb971c9fa9..942664a6bc29e 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c
> @@ -1205,6 +1205,26 @@ smb2_query_eas(const unsigned int xid, struct cifs=
_tcon *tcon,
>  	int buftype =3D CIFS_NO_BUFFER;
>  	struct smb2_query_info_rsp *rsp;
>  	struct smb2_file_full_ea_info *info =3D NULL;
> +	struct smb2_file_get_ea_info *get_ea =3D NULL;
> +	size_t input_len =3D 0;
> +	bool namespaced =3D tcon->posix_extensions &&
> +		tcon->ses->server->posix_ext_version >=3D SMB2_POSIX_VERSION_2;
> +
> +	/* Older servers may return only the first prefix match. */
> +	if (ea_name && namespaced) {
> +		size_t name_len =3D strlen(ea_name);
> +
> +		if (name_len > U8_MAX)
> +			return -EINVAL;
> +
> +		input_len =3D sizeof(*get_ea) + name_len + 1;
> +		get_ea =3D kzalloc(input_len, GFP_KERNEL);
> +		if (!get_ea)
> +			return -ENOMEM;
> +
> +		get_ea->ea_name_length =3D name_len;
> +		memcpy(get_ea->ea_name, ea_name, name_len);
> +	}

[Severity: High]
Can this forward unchecked system.* xattr names from unprivileged local
users directly to the server?

In fs/xattr.c:xattr_permission(), the VFS returns 0 for system.* without
calling inode_permission() or checking CAP_SYS_ADMIN, leaving access
control to the filesystem handler.

Commit "smb: client: send namespace-qualified EAs" added the catch-all
cifs_posix_xattr_handler (.prefix =3D "") in fs/smb/client/xattr.c, and
neither cifs_xattr_get() nor cifs_xattr_set() rejects system.* or checks
permissions before calling smb2_query_eas() or smb2_set_ea().

On a shared-credential POSIX v2 mount, an unprivileged user without file
permissions can read, set, or remove backing-filesystem system.* xattrs on
arbitrary files.  Packing ea_name into FILE_GET_EA_INFORMATION here routes
those reads straight to ksmbd_vfs_getxattr() without listxattr filtering.

Should XATTR_POSIX reject unhandled system.* names in
cifs_xattr_wire_name(), or enforce inode_permission() and CAP_SYS_ADMIN
checks before forwarding them?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D28
