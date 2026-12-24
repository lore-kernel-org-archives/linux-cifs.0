Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798116894;
	b=FUXnLY04jBn/LPGCoiQsiBz54/FTh/0NWXlQfBP8tFNSSqtNU3foWn8K+kq+h030mqha
	 zmjYM1ndIq4frgKhm6No7ZYtZlfNeyvOTmn4DfZe4kz/67ZUAeQ91m4gzGgwNUI+RRB4d
	 KMIc0wuwsxXGGBKuuvKlfWXeN7DQYxwP0c5NACe6gEoqBZ3eI3j5TKIbqBO2VJSL2Fzs5
	 ntnA063oof0RtK6Oc+x+59lL0qtohFtKmD09WNDYra7RUhNHAt44RZkbVrXfN+j+7oJDx
	 WZjMvfUdR8WUEml+Ambbgd7cRK/K7WEtRiKWK9HuN4K+LMlhaoIo11RFxCgY6Xx6kEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798116894;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cf7AYKMRrtpVczOOLOhSsOcgnd+LvlCWpNXdb5ZtWqw=;
	b=kn2rOC+xFv+a6FHdFWp80xIXzeW+cwC1IQN1Il7+/ZVmw+a+72EDCfPRTvPXWccuKPUc
	 DvYbXPZKVRFaeWU7Tz9zBKzqDFELg4mPBgwUOIP6n2ZSefsretL5nrQhlBjGqY/pIHj2m
	 AG8KHDILnqgI6ZBKiyykfiBp8ly6LcnWfY5P67csbP93fhNoPGOeGoKt/dT1KbpJnovNR
	 3oM6FQjEjfg9S4oGwyVfWXWNzynSm4OKYAsDm/k9R1d/HZXYIcEXW6DXaIyiI/Pebbm7/
	 D1e0fZeQTl/XvXTeKPmB65MZ9ibdUV+im0glfRDhqx49mgh4jsWex9vanL82Oc3aHqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOLApbfn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77344606A33B
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 12:54:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GOLApbfn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1087B1F000D9;
	Thu, 24 Dec 2026 12:54:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798116894;
	bh=cf7AYKMRrtpVczOOLOhSsOcgnd+LvlCWpNXdb5ZtWqw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GOLApbfnyrMSS78d/uZNE7OWpA+zfosdveyfRP99uLTXCthI6FKgcGUYCGwuPDt+p
	 NB5O/N2w68BX4kVApF5GfFIno6V5YE8F25pfdpg9qp9s7qKhDt5/rngoiQ9oAULGzF
	 20OTjDT5YHRE2ZBsuU/Pi/W4JZeWp0d94Tj6xe2Xdw9FCqvFSlvBwnJ6y/flU/zqFe
	 jLFgQBwDjFrg3EloGeP1VybgdXOgCJteaQYLN+PXH2lt7EQzC+p2eMDxKyPdlyD3Lw
	 /wyxMCGzxKVqBnDkl4Lr9PKER7GPqERQeZ3nOK/mPv2F7P1JCHGQaCPdpRF0DSBOoZ
	 mb4ZsvR2pRp9w==
Message-ID: <sashiko-outbox-287330@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: do not pass uninitialized value to
 free_rsp_buf()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dmitry Antipov" <dmantipov@yandex.ru>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224124435.422021-1-dmantipov@yandex.ru>
References: <20261224124435.422021-1-dmantipov@yandex.ru>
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
Date: Thu, 24 Dec 2026 12:54:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] smb: client: SMB2_negotiate() leaks response buffer on SMB2
  error responses
--

commit 1d4ba3e6e38e73f3e344312ad05b69f1ac54e13f
Author: Dmitry Antipov <dmantipov@yandex.ru>

smb: client: do not pass uninitialized value to free_rsp_buf()

This commit initializes rsp to NULL in SMB2_negotiate(), defers assigning
rsp from rsp_iov.iov_base until after checking cifs_send_recv() for
errors, and guards free_rsp_buf() with a NULL check on rsp.

> diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
> index 4870b88150201..a31ab0a20f5f7 100644
> --- a/fs/smb/client/smb2pdu.c
> +++ b/fs/smb/client/smb2pdu.c
> @@ -1149,7 +1149,7 @@ SMB2_negotiate(const unsigned int xid,
>  {
>  	struct smb_rqst rqst;
>  	struct smb2_negotiate_req *req;
> -	struct smb2_negotiate_rsp *rsp;
> +	struct smb2_negotiate_rsp *rsp =3D NULL;
>  	struct kvec iov[1];
>  	struct kvec rsp_iov;
>  	int rc;
> @@ -1232,7 +1232,6 @@ SMB2_negotiate(const unsigned int xid,
>  	rc =3D cifs_send_recv(xid, ses, server,
>  			    &rqst, &resp_buftype, flags, &rsp_iov);
>  	cifs_small_buf_release(req);
> -	rsp =3D (struct smb2_negotiate_rsp *)rsp_iov.iov_base;
>  	/*
>  	 * No tcon so can't do
>  	 * cifs_stats_inc(&tcon->stats.smb2_stats.smb2_com_fail[SMB2...]);
> @@ -1243,6 +1242,7 @@ SMB2_negotiate(const unsigned int xid,
>  	} else if (rc !=3D 0)
>  		goto neg_exit;
> =20
> +	rsp =3D (struct smb2_negotiate_rsp *)rsp_iov.iov_base;
>  	u16 dialect =3D le16_to_cpu(rsp->DialectRevision);
>  	if (strcmp(server->vals->version_string,
>  		   SMB3ANY_VERSION_STRING) =3D=3D 0) {
> @@ -1391,7 +1391,8 @@ SMB2_negotiate(const unsigned int xid,
>  	if (server->cipher_type && !rc)
>  		rc =3D smb3_crypto_aead_allocate(server);
>  neg_exit:
> -	free_rsp_buf(resp_buftype, rsp);
> +	if (rsp)
> +		free_rsp_buf(resp_buftype, rsp);
>  	return rc;
>  }

[Severity: High]
Can this leak the SMB response buffer in rsp_iov.iov_base when the server
replies with an SMB2 error?

When cifs_send_recv() receives an SMB2 error PDU (such as -EOPNOTSUPP),
smb2_check_receive() returns a negative errno while leaving mid_state at
MID_RESPONSE_READY.  compound_send_recv() still moves mid[0]->resp_buf to
rsp_iov.iov_base and clears mid[0]->resp_buf so delete_mid() won't free it.

Jumping to neg_exit with rsp still NULL skips free_rsp_buf() and leaks
the buffer.  During reconnects, smb2_reconnect() retries
cifs_negotiate_protocol() in a loop, turning this into a repeated leak.

Zero-initializing rsp_iov (as SMB2_tcon() and SMB2_open() do) and passing
rsp_iov.iov_base to free_rsp_buf() unconditionally at neg_exit avoids both
the uninitialized read and the leak.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224124435.4220=
21-1-dmantipov@yandex.ru?part=3D1
