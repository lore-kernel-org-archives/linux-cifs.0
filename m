Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396804;
	b=CKdFC69OrHnRAdl6Q+WH5njXeObvmGvO8cEDz9OIYeu4va//QdB+BrH35ay/jXxiZqEj
	 6yIy/pNffFyOKEVutvi7aHHXp108eZEWwUIHi5PYmeIWQS5epuAcUkBqZxq+TyK7VZVwH
	 lM2dRkW0vCeruYvdusx4SOmlJwTdHsAH+csfkqm0fc5ZnxABJdwktPqX2e82gyiZhtFLN
	 Xx0lovG93N5uQIKDXMJgJG5i0Vmr+JdF5qXmFLB528hb4i2eEEFBcgvzk+TiafjJWZrNc
	 1SVQj4Qktd0RFBYWs5QPWogEygRN5MUOAjoewr6FP5cI0xrEmdC6iNGhJaBNUeLoHwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396804;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jZreONOph7bOL29A+cRMTtnYuHgGPqYL3lbKy7a35IY=;
	b=h538TOwrvn9w7tw6ZQ2kx9W4C/wffbEUWhSbOxo4VkmoflsD8CUMLqq/so4otbWPthH7
	 C0diuibbyfwPWeCm+WFI5D8oNbAgvDJh5uO5xQ7Ua1TZwqsWEpxzsl3OGLDVlkmwKEhnd
	 +sLwCNykgpFxNHmxb+L1Cm+V1iwWM8N7JwbfFgJ9GAug4NvIjeIXibEqpkHgvBh1Kq+1H
	 BGRxb9fb5ODnNnOFn/UKUwumhIYC2gWMUTHeGBIe4f3LqldOwaO9330Z9NDWXnOnoL3eO
	 BaXaf2mqC7H/ovJqDl+AmUX7sufqA8DucxeZeigxlEVjWP88nwQuFk5njiRYbcX5Wrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkNza8h6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2F52606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:53:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dkNza8h6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66AEC1F00936;
	Wed, 16 Dec 2026 04:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797396803;
	bh=jZreONOph7bOL29A+cRMTtnYuHgGPqYL3lbKy7a35IY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=dkNza8h6wIf9YFU1NSbLx++i6DyAook0UwfF19dmEULsrk0uqCfkU5VO/xWOC+YDJ
	 BfkxaG/rlGC/EC3GgEchXoHqSYBw4usKl8CuRaPZNaJUS3d0NQvu6QAXnsEjwU8qwK
	 +EAwLx3gZOjgSt57l04PNwv9iKIvEOCRoTdY8bGjED9LVWk0oW677PmfZ6CPW45YUr
	 8Wo6ZfY46VxfpjXigpYpHr9p6VpS2J3JrGqet6hy+e5n+TDt8f5v2eGa/KHhtMZ504
	 6hIu54AhgpTbN71hZrPWfnx4ie0vkcxLfqO2+44sq2bVMVWoen/EVr0fI/diJ/+n7+
	 bBbdO6GvNuiTA==
Message-ID: <sashiko-outbox-272109@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH RESEND 16/29] ksmbd: validate EA lists before CREATE
 and SET_INFO
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chen.xiaosong@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216044021.Juni27TNYOKKY81avyVDQiyprL6udVceGE642svSEpU@z>
References: <cover.1797337087.git.tanze@kylinos.cn>
 <20261216044021.Juni27TNYOKKY81avyVDQiyprL6udVceGE642svSEpU@z>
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
Date: Wed, 16 Dec 2026 04:53:23 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: smb2_open() pre-validates EAs before checking O_CREAT
--

commit de6663122232978465c49e798b7c8b7272209adf
Author: Ze Tan <tanze@kylinos.cn>

ksmbd: validate EA lists before CREATE and SET_INFO

This commit adds a validation pass to smb2_set_ea() when path is NULL
and runs it before creating a file in smb2_open() or applying
multi-entry EA updates in smb2_set_info_file().

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index ea189f60bec48..8ba7359f06880 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -5500,6 +5505,17 @@ int smb2_open(struct ksmbd_work *work)
> =20
>  	/*create file if not present */
>  	if (!file_present) {
> +		bool namespaced =3D posix_ctxt &&
> +			conn->posix_ext_version >=3D SMB2_POSIX_VERSION_2;
> +
> +		if (ea_ctx) {
> +			rc =3D smb2_set_ea(work, smb2_context_data(ea_ctx),
> +					 le32_to_cpu(ea_ctx->DataLength),
> +					 NULL, false, namespaced);
> +			if (rc)
> +				goto err_out;
> +		}
> +
>  		rc =3D smb2_creat(work, &path, name, open_flags,
>  				posix_ctxt ? posix_mode : (umode_t)-1,
>  				req->CreateOptions & FILE_DIRECTORY_FILE_LE);

[Severity: Medium]
Should this pre-validation check (open_flags & O_CREAT) before calling
smb2_set_ea()?

For a non-creating disposition such as FILE_OPEN_LE on a missing file,
smb2_create_open_flags() clears O_CREAT.  Previously, smb2_creat()
immediately returned -EBADF, which smb2_open() mapped to
STATUS_OBJECT_NAME_NOT_FOUND without inspecting ea_ctx.

Running smb2_set_ea() first causes a malformed or prohibited EA list to
return an EA validation error instead of STATUS_OBJECT_NAME_NOT_FOUND,
and unnecessarily allocates and walks a valid EA list before failing in
smb2_creat().  Guarding this with (open_flags & O_CREAT) avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216044006.VPVQ=
LxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z?part=3D16
