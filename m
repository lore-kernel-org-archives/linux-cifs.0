Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978925;
	b=mq6ZRkV2Et5zzKspKlmyd5LtmUZiyRvKYfuY5Beer8iD50SXLE72hZHRWSXxKa7+Qm3g
	 tb7DkdYIAitm5o0FUburKPM56gwKEYsK84E1VKCy/tOAFnQvqR15QTu81lAffuyXc+5jR
	 fbHbHNZE+y+fHl6nYzPbGHn43KW4M49pQqYCDuocJCfWYOgok45F757J2QDJgNcxCnHba
	 z8G7kk/16rbsvOcN5RbGeK0kAL2aFK2e1JJh5DarBapcR3aFmVjXugTn2eAJ/twpcDVU9
	 Mfea9/c3nELONQvegh0+LbMOas6yJGMNZyiMBtDchrNxSTNg2WdhPK/s3yULQAvbx0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978925;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/9F2xO0hVZb2O88h668aMaasBHTYn6RDo4JQc40+4KE=;
	b=o71gFvgqpLHwEWPUevo2L1Wb1+UqeY4DVtVS9nge+MKL1LDl+r/amwUSsNomKcaciUPK
	 yAPDOcC6s2SHg6Z1VOFS29PhOnlPUyZ9CoJuFryEMvLA1rCNlUTOm6Rgo9iym4FJgfN2B
	 cWaKjw1MqFY6Hun8uf8cQTnavuQoA+0FWvZ49/84KvC1v1dDQouKPl0XVZbVKctLUso4s
	 pG+PqAYtAz6hlfqOUpBKMH+dc7fqryDAgRiu3w+Q54bydzYQQKXRNzsa8poC3UjCYykXQ
	 fq4/Kpy4zcDzySlSyDxF0RFZVl4tWo3dQR9L7k9ukR0Ek/cmmx73p8fEd30U07b3zUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5TWXaE6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80660606A32F
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:48:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G5TWXaE6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D6921F0093B;
	Fri, 11 Dec 2026 08:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978925;
	bh=/9F2xO0hVZb2O88h668aMaasBHTYn6RDo4JQc40+4KE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G5TWXaE6fqilVxCnl7SkGSmzdkW+WAGeaheY0kUvVF64P7hm019j+OIYIc5UiIbUe
	 s1znGnsU4hOXYlhuQRTij/LyhfujUstVitGfJ/QSDmgrgioSYj25B4XSCFHU+AF57R
	 W/nGS9kX5UusaeDMXtH6oZeVkNTBGVvrSeBCr7c4L6EO/1mfnghGg+MNOqy9UKfJpL
	 YkwOonxRx4jByhko9VhXwfxmIl/KaGNNo09dRpuuDqWKkXBgl38oYrHrkG36kLuyg+
	 StODivhJ2SpM1kJSB1vcb3nrxkdvC2LlLLnkxSLBxe489XFYw2bTDA7JXypwOk6rkK
	 grHyDRVkxto2g==
Message-ID: <sashiko-outbox-262909@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8 3/7] ksmbd: treat a request as encrypted only for the
 session that encrypted it
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <272125caa30a17a4e28bc9802bb33d377fdda908.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
 <272125caa30a17a4e28bc9802bb33d377fdda908.1796976892.git.research@rootsys.at>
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
Date: Fri, 11 Dec 2026 08:48:44 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ksmbd: fill_transform_hdr() copies SessionId from response
  header, not tr_sess
- [Medium] ksmbd: smb2_send_interim_resp() gates signing on
  work->encrypted
--

commit bae68427cc16af73233ae9247d5c6b4553f03da7
Author: RootSys GmbH Research <research@rootsys.at>

ksmbd: treat a request as encrypted only for the session that encrypted it

This commit keeps a reference to the session that decrypted a transform
request in work->tr_sess, checks work->tr_sess =3D=3D work->sess before
treating a request as encrypted for signing or share encryption
enforcement, and encrypts responses and interim responses with
work->tr_sess.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 38ef980fcfe8e..151b3832e9a4c 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -1289,11 +1289,10 @@ static int smb2_send_interim_work(struct ksmbd_wo=
rk *in_work,
>  	int err =3D 0;
> =20
>  	in_work->encrypted =3D work->encrypted;
> -	if (work->encrypted && work->sess && work->sess->enc &&
> -	    work->conn->ops->encrypt_resp) {
> -		in_work->sess =3D work->sess;
> +	if (work->encrypted && work->tr_sess && work->conn->ops->encrypt_resp) {
> +		in_work->tr_sess =3D work->tr_sess;
>  		err =3D work->conn->ops->encrypt_resp(in_work);
> -		in_work->sess =3D NULL;
> +		in_work->tr_sess =3D NULL;
>  	}
>  	if (err)
>  		return err;

[Severity: Medium]
Should smb2_send_interim_resp() also check !smb2_sess_encrypted_req(work,
work->sess) instead of !work->encrypted when deciding whether to sign a
final async response?

fs/smb/server/smb2pdu.c:smb2_send_interim_resp() {
	...
	if (status !=3D STATUS_PENDING && !work->encrypted && work->sess &&
	    work->conn->ops->set_sign_rsp &&
	    (work->sess->sign ||
	     (work->conn->ops->is_sign_req &&
	      work->conn->ops->is_sign_req(work, command)))) {
	...
}

When a related SESSION_SETUP in an encrypted compound switches work->sess
away from work->tr_sess, a later signed blocking LOCK or CHANGE_NOTIFY
completing with STATUS_CANCELLED skips set_sign_rsp().  The final response
is then encrypted only under work->tr_sess and left unsigned for work->sess.

[ ... ]

> @@ -13534,7 +13533,7 @@ static int fill_transform_hdr(struct ksmbd_work *=
work, void *tr_buf)
>  	inc_rfc1001_len(tr_buf, orig_len);
> =20
>  	/* the same session as in ksmbd_get_encryption_key() */
> -	return ksmbd_new_enc_nonce(work->sess, work->conn->cipher_type,
> +	return ksmbd_new_enc_nonce(work->tr_sess, work->conn->cipher_type,
>  				   tr_hdr->Nonce);
>  }

[Severity: Medium]
Should fill_transform_hdr() also set tr_hdr->SessionId from
work->tr_sess->id instead of copying hdr->SessionId?

smb2_send_interim_resp() copies the chained command's header from
ksmbd_resp_buf_next(work), whose SessionId can be the wildcard
0xffffffffffffffff (or another session's ID after a related SESSION_SETUP)
rather than work->tr_sess->id.

On a trailing chained READ or WRITE, fill_transform_hdr() then encrypts
with work->tr_sess while writing the wrong tr_hdr->SessionId.  Since
tr_hdr->SessionId selects the decryption key and is AEAD associated data,
the client fails decryption and drops the connection.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796976892.gi=
t.research@rootsys.at?part=3D3
