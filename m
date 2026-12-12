Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797087633;
	b=TsttxuYnsBd8E4PyjV+gBYNFG0Xti8R+O4XcQSAWef9ZyPxSbCK+38WVg0KerRD2gLlB
	 7MVgUTYt/nzZrRPQEzx2mXSe4d/oYga6gV4bDs/elkCNuJAcVlND81+MJLkb2OYg75AIs
	 LnZk3U5GrUSzS1NZbG8af2fXCJIiWqbtC8dxJrN2peZC/90n+JfOeGyqB+giCJCLQ14Nf
	 dkEBN08pHVJ9zr+X5TgrLFrqxPwtEWk5iDlzhJpwlkgaOZzW3Sr1bRkTZtut8LJdw91ck
	 5kRR2fj39SZci0NEsA1BWltydT+i2SjWYA1r/KGWZnYsY+tWAKkQ4JWq4Keqxlgs/3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797087633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=BbA7JOFtyvcmFUnVu7xq4XobrntUXZq6tbyVbYBL+t8=;
	b=RYJ3fwvn7Y2Owiumt1MmxgERgiEmxKN0sHrELFLvths8FnegtDDJ1xPRKuy5UjBsFEcE
	 dz6Rs/rC5E/MKer2Gg2bEm3ggf0k8cZe6H8aiW/KRZwHI19a/JbWEBAHJxSJUl0Ad+fca
	 hLD1BEvDr4UFIiLD87YPyzOH7TdoaveLF4TV5xertkJds1P9adyc7RRM32dRXVARgO7U7
	 SW14gy0OefSbyEgV1TDlQNBVw0RIuL5m/2TWTj7HFAj0UfIt8DvvdL2l6XRsNvHMRgImW
	 V4ugYJPGRvxBTxhlEInoScRvQdxTHQc4p0OV2rjom+ITbMi0AGzG6V3CGxNVOCqbY2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJfusvg0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EF0606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 15:00:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FJfusvg0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EAD651F00936;
	Sat, 12 Dec 2026 15:00:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797087633;
	bh=BbA7JOFtyvcmFUnVu7xq4XobrntUXZq6tbyVbYBL+t8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FJfusvg0acxM9P5dWx6KHYxbYd9mmhMXH3Fg0KAQ7guG9YTJPEbY+N4oSWoUKrsWV
	 YTQiulyNLdJ29RZ+8KuzPZ7AqRC7cu8h/wBcVzfeexI2feBUEKhLuSNrjMr/NkzLnW
	 LpX8V2vrTzwbGtIlHwXKytuAMnwToEk5I5h/DqJrXu64/VfcRIJ7fGbSopjhZuDWvV
	 rtLIz1vYYH999QI9M/M6Vf89m7hirWsBsPuYyVKTTmD5lbxCu/Gwf3fIfPogrG3bNP
	 AjcQsWljSLlIXA843I9aQaT9IRtg9wF5mAY4zr+PWzZ5ez2VwyR59PhlUGLY2PacdG
	 SaxhmGn2ni2/A==
Message-ID: <sashiko-outbox-265690@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 2/4] ksmbd: deny sessions without negotiated
 encryption when mandatory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212144119.40247-3-nanx95726@gmail.com>
References: <20261212144119.40247-1-nanx95726@gmail.com>
 <20261212144119.40247-3-nanx95726@gmail.com>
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
Date: Sat, 12 Dec 2026 15:00:32 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ksmbd: SMB 3.0/3.0.2 clients without encryption bypass
  smb2_sess_setup() check
- [Low] ksmbd: commit message falsely claims check replaces a dialect
  test
- [Low] ksmbd: bug-fix commit omits Fixes trailer
- [Low] ksmbd: missing Fixes trailer on mandatory encryption bug-fix
  commit
--

commit 24d1b8b7749100da9078db6d19f3bcdd809cd322
Author: Hang Nan <nanx95726@gmail.com>

> ksmbd: deny sessions without negotiated encryption when mandatory
>
> "smb3 encryption =3D mandatory" promises that clients which cannot
> encrypt are denied access.  SMB2.0/2.1 have no transform header, and an
> SMB 3.1.1 client can omit SMB2_ENCRYPTION_CAPABILITIES, leaving
> conn->cipher_type zero.  In both cases smb3_encryption_negotiated() is
> false and the session setup path let the client authenticate and use
> non-encrypted shares in cleartext.
>
> Reject such sessions at setup when the global encryption requirement is
> set.  The check replaces the dialect test and also covers SMB 3.1.1
> clients that did not negotiate a cipher instead of relying on the
> per-request enc_required check, which is only armed when a cipher was
> negotiated.

[Severity: Low]
Does this commit actually replace a dialect test?  The diff only adds
the check in smb2_sess_setup() and does not remove any existing dialect
test.

> Signed-off-by: Hang Nan <nanx95726@gmail.com>

[Severity: Low]
This fixes a mandatory-encryption bypass present since smb2_sess_setup()
and KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION were introduced.  Should it carry:

  Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")

[Severity: Low]
Because commit 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA
when enforcing data encryption for this share") made
KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION the mandatory encryption flag without
rejecting sessions that lack negotiated encryption, should this also
carry:

  Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enfo=
rcing data encryption for this share")

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index cebec41fc4a08..6920ac106f5a9 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -2813,6 +2813,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  	rsp->SecurityBufferLength =3D 0;
> =20
>  	ksmbd_conn_lock(conn);
> +	/*
> +	 * A client that did not negotiate a usable cipher cannot satisfy
> +	 * mandatory encryption.  This covers SMB2.0/2.1 (no transform
> +	 * header) and SMB 3.1.1 clients that omitted the encryption
> +	 * capabilities context, leaving cipher_type zero.
> +	 */
> +	if ((server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) &&
> +	    !smb3_encryption_negotiated(conn)) {
> +		rc =3D -EKEYREJECTED;
> +		goto out_err;
> +	}

[Severity: Medium]
Does this check reject SMB 3.0 and SMB 3.0.2 clients that omit
SMB2_GLOBAL_CAP_ENCRYPTION during negotiation?

smb3_encryption_negotiated() tests conn->vals->req_capabilities against
SMB2_GLOBAL_CAP_ENCRYPTION without checking conn->cli_cap.  When
KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION is set, init_smb3_0_server() and
init_smb3_02_server() set that bit unconditionally:

fs/smb/server/smb2ops.c:init_smb3_0_server() {
    ...
	if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION ||
	    (!(server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION_OFF) &&
	     conn->cli_cap & SMB2_GLOBAL_CAP_ENCRYPTION))
		conn->vals->req_capabilities |=3D SMB2_GLOBAL_CAP_ENCRYPTION;
    ...
}

As a result, smb3_encryption_negotiated() always returns true for SMB
3.0 and 3.0.2 when mandatory encryption is enabled.  A client without
encryption support bypasses this gate, completes authentication, and
establishes an SMB2_SESSION_VALID session instead of being denied here.

Later plaintext share requests are still blocked by sess->enc_required,
but session-setup enforcement is bypassed.  Checking conn->cli_cap &
SMB2_GLOBAL_CAP_ENCRYPTION in smb3_encryption_negotiated() would cover
SMB 3.0 and 3.0.2 as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212144119.4024=
7-1-nanx95726@gmail.com?part=3D2
