Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783127;
	b=p0mlL1qrS8bp++fntp5cMdcnsbnm1PxYUhYa20uQoRY+zQreNaOkRqp6MsKxetwAewLu
	 Wbz0qkk7fdhvNOg69rwsIw3XzfPns3XQ6kdTdUZOFIje4LqxHxAHxwGL43F/32pz1/eEQ
	 xCXWPwc/CYNO75agMkGRtO+htBZfD/XdyFzvF3XLdoD/Ris0T1GesVSwcwQLDJdTT5CmC
	 NsJOnpxGgc20uajldlMNd4wagiOdbCgwOhVE5PhZ73glcaTFaUE1N7PgQzDBXc18oxRg6
	 TK6c89fbPNnNEAx24XPy7aY/6TMDArj1bz2/FotU/h2IQlFPQSdAkbAPVAYBmMrbCkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783127;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=ZzeCydZTEDNrL/XvcdD5xqJFbMEe5iEJahgeeAvjsZE=;
	b=odClVjvrIxHW3ns8CT3O+Fmg9lDJm0KkB6WX7QgMeJLO/WZUU5Y19nRdh6B4kLxg+dnf
	 WvE9Ko4tuXdVCPz0OjbyK0nWJXiH8hTwC4ZDujB2F6Jj37/i/ay4loboE38OcDKESHuTN
	 tF90thfRISfHtpDWT+5yT7Rf4rsJ1vLiQkw/HTzMEB0Ddo8kyvouxHUJBvVRpgQpea8fb
	 q976Py2oePGDzGTiJ5fEHWXRzqUMKCoO07LN9CeKRQg2881r0BwHgm0seYdBhHmYGueGx
	 uZfnVkofl3OnPkbFEA7zznGmJFRx3Ss3DcjTUeWOJukM6XsWsu3ADwGXvtkTu6UVeLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+i6hF+j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FA8E606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 02:25:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q+i6hF+j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD621F0092B;
	Wed,  9 Dec 2026 02:25:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796783127;
	bh=ZzeCydZTEDNrL/XvcdD5xqJFbMEe5iEJahgeeAvjsZE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q+i6hF+jlNEYW/4JS0MQoBMn6HlUutZWhDrzhjnXTNocaiEcl5lRECQJGjlMK0vOW
	 34QAzUMagq7uVfYuy4zI9RkL6YiIfa876PhaS0RDRT9iGjxivKG5E7eI/t0O8aUZbj
	 1AN31yQKJhRfiEq5ZqEurRr9mT/JuoiFh8kMh1qCP2NIIsjnsN5fyoF0xK7qrp57cc
	 ioKGy/NSRyE72nJqWkkmO3TIdo29XGb0QHiSMwbhGSW0FKvPooLxgQGT0EOZmwqB5y
	 sGPKiLlbh7gpOiJeujL+jrb1vDBoYg4WGpQ8hk46x6TZIZnjzXNWOlQW6F3doR0ST5
	 HzBa6eXR64ykw==
Message-ID: <sashiko-outbox-257849@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 2/4] ksmbd: deny SMB2.0/2.1 sessions when encryption is
 mandatory
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261209021232.197402-3-nanx95726@gmail.com>
References: <20261209021232.197402-1-nanx95726@gmail.com>
 <20261209021232.197402-3-nanx95726@gmail.com>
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
Date: Wed, 09 Dec 2026 02:25:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: smb2_sess_setup() fails to reject cipherless SMB 3.1.1
  sessions
--

commit 179668611f4eff6c92a48bb128fd2b8c1c5c0f98
Author: Hang Nan <nanx95726@gmail.com>

ksmbd: deny SMB2.0/2.1 sessions when encryption is mandatory

This commit rejects SMB 2.0 and 2.1 session setup requests in
smb2_sess_setup() when global mandatory encryption is enabled.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index f9c242caf8647..6a2bd76b62b00 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -2691,6 +2691,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
>  	rsp->SecurityBufferLength =3D 0;
> =20
>  	ksmbd_conn_lock(conn);
> +	/*
> +	 * SMB2.0/2.1 has no transform header, so a session over it can
> +	 * never satisfy mandatory encryption.  Deny it instead of letting
> +	 * it run in cleartext (ksmbd.conf: "clients that do not support
> +	 * encryption will be denied access").
> +	 */
> +	if ((server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) &&
> +	    conn->dialect < SMB30_PROT_ID) {
> +		rc =3D -EKEYREJECTED;
> +		goto out_err;
> +	}

[Severity: High]
Does this still allow SMB 3.1.1 clients that did not negotiate an encryption
cipher to authenticate and access shares in cleartext?

An SMB 3.1.1 client that omits SMB2_ENCRYPTION_CAPABILITIES during negotiate
leaves conn->cipher_type at 0, so smb3_encryption_negotiated(conn) returns
false.

In both ntlm_authenticate() and krb5_authenticate(), sess->enc_required is
only set when smb3_encryption_negotiated(conn) is true.  Because it stays
false, __process_request() never blocks subsequent plaintext requests on th=
at
session.

Checking !smb3_encryption_negotiated(conn) here instead of
conn->dialect < SMB30_PROT_ID would cover both SMB 2.0/2.1 and cipherless
SMB 3.1.1 connections.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209021232.1974=
02-1-nanx95726@gmail.com?part=3D2
