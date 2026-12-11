Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796991270;
	b=etyNCvR/AkC7zPdvij7n0BHNIbFSLKdO4VDlbCLVnIAWWpANBfA0C/APmIpZLZgNI2yN
	 DZmYmcSChGslTAOCKDyyJv2ES5g6a8QkmClAARPec4xG55YdpOaD5l12OzkPnFJYOjW3g
	 nTM2c6rkjYhGS++XEbCXZ3waD0QFto1McAu4I5IwKJ3APaCd0jk1FyfBohrYRVDyWTS0d
	 tkdtqK7NGQ1afU60uvf2chC6f0cuaYttTJnTlnRVhtnuKlBkJur/017Ou76/1HaNWGCVP
	 d4/+B0Puggb5kHtzjM/2vurJsPbsBC0RVoWpRBdMidK+nBxy8nsa/ecNiuyzD63j7pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796991270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V7pDXdn3m1BmZb+GYzbU4O5XFaZ79rzjJ/PBppgqo90=;
	b=12KOo3tfqK3cZ2MMnphVgNTIVLiUEFDYtCxIudi59nzZAnofOF+ELCqyxKd7VH1BdC/7
	 XGhuko3AKdfKx+Gffjt1TvkeHUcNw+sbTXByZnxFa9lIEoJBJk0mH8yPrCUk3DLx44y11
	 Tx5dj4ISgIqb+hrCrj+6XdaiS7nDPCBEMyk1TPHtp9cG7d8zuRojBiAZ2HlCtrFGxYUJE
	 Uus4K86Bb9mGgZHCS7dO68UaFKK1bk7VOUDGeFIvgxStPpVdkP0mX8su1/iS+4M3OpWzm
	 aPzGrqiWAKGuVIEHMQGOSj1wUZ1Y7fan/OxHgIDPL1MFtJlnwMVjv4Un19iRZGktdTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icQqPYNz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C707606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 12:14:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=icQqPYNz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 658B01F0092B;
	Fri, 11 Dec 2026 12:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796991270;
	bh=V7pDXdn3m1BmZb+GYzbU4O5XFaZ79rzjJ/PBppgqo90=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=icQqPYNzaSCKsWnu0HIhWKoVZxis1ua0U3fWPM7C/WWAXsde+ohsIslOrGuUcWYT+
	 NTD5x9P+gZokaF66lkkHD9rynh4y0XqWdskC+SSBEdW5Sj7lwQoIcZWJtLqMYcyiyA
	 E3w1Nrs9hmkvJTp2+0fG37ecyE5jsOPHSaKCsv4mJiO2tGvoocIzobwWElOPIsrKfz
	 2GiOIPNOZTUc7zh1GgOcflHAMfVtFr5XFW1RAjursdWgP5S013fZcSNpPtIAUFV4YC
	 EcGqnHg9ElDkQlfKHSnTa8hN+Rq9LuCY1MVa1h3mgm7Z1F/4ZBY4VfAeQXRUkHOOoO
	 m0jSHV7erqmrg==
Message-ID: <sashiko-outbox-263355@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6] ksmbd: build a response when the connection state
 stops a request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Claesson" <andreas@aclaesson.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211-ksmbd-conn-state-rsp-v6-1-1d233072e8d1@aclaesson.com>
References: <20261211-ksmbd-conn-state-rsp-v6-1-1d233072e8d1@aclaesson.com>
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
Date: Fri, 11 Dec 2026 12:14:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: ksmbd_conn_state_rsp() misses sign_required and
  mandatory encryption
--

commit 666dd50ebb57dd4c1dea0c1a8a89b319b44269f7
Author: Andreas Claesson <andreas@aclaesson.com>

ksmbd: build a response when the connection state stops a request

This commit replaces the SMB1 status write in check_conn_state() with
ksmbd_conn_state_rsp(), which validates and verifies signed or encrypted
requests, pins a STATUS_CONNECTION_DISCONNECTED response via
set_rsp_status(), and aborts further request processing.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index a376e2bed59b7..20339a28d58d3 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c

[ ... ]

> @@ -167,6 +160,108 @@ static int ksmbd_set_failed_rsp_credits(struct ksmb=
d_work *work)

[ ... ]

> +static void ksmbd_conn_state_rsp(struct ksmbd_work *work)
> +{

[ ... ]

> +	if (!verified && !work->next_smb2_rcv_hdr_off &&
> +	    (signed_req || work->encrypted || (sess && sess->sign)))
> +		work->send_no_response =3D 1;
> +	else
> +		conn->ops->set_rsp_status(work, STATUS_CONNECTION_DISCONNECTED);

[Severity: Medium]
Does checking only sess->sign miss SMB3 sessions where signing or global
encryption is required?

In ntlm_authenticate() and krb5_authenticate(), negotiating SMB3 encryption
sets sess->enc and clears sess->sign =3D false, preserving the signing
requirement in sess->sign_required.

On such a session, a single plaintext SMB2_ECHO carrying that SessionId
still attaches work->sess in smb2_check_user_session().  Because sess->sign
is false, this falls through and sends an unsigned plaintext
STATUS_CONNECTION_DISCONNECTED reply instead of suppressing the response.

Exposing and reusing smb2_sess_needs_protection() from
fs/smb/server/smb2pdu.c would cover sess->sign, sess->sign_required, and
KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-ksmbd-conn=
-state-rsp-v6-1-1d233072e8d1@aclaesson.com?part=3D1
