Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844328;
	b=AgqVtWzjuGDd/wXyE1xX76oAIwZI7zLhA2cmbojW/8dUFNFswMat+a0Bkt8/UsR5+MMH
	 c9cJ7vouLVPh+9KyviJ8tgSmV3NDX52tiFODEBvKEy+bT1hirVOVPKcE7kF/fMscl2S6t
	 MfwI2EfRuSQfCV3ZTmWrFv/AcFovHsE/ABYa0bVxz4SaG+9txPXvcvja31oafpqWZrG63
	 PvaHm6N7O37OAHQKu9/7X1gx9ujgXw8Ju0zsQN/GB8bryFJJ9lfdRnxohrGYoNDm00BFt
	 4uj92ylsym0XeqIoPf3+pk6dzyPTzkU9hGhG1npWBW79TuOWuPJjY4MRU8TOYYpC0WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844328;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z8dhVgc1ACbkuYtrLD2IZCS0nSlOkTWiTVr5x2JBg8c=;
	b=WoEoW2gEW9f2t3xbndE70XawZSeObCORnlVkK2QXMD+IkSY+1z8g63WnG7E26/+JhT5Z
	 oSiM/yWF1lNs2mOCrlOB/tlhrQolxSIOfgCrMv49b0OQ1f11nq/yyF7WYSF6Y/7WbI5ot
	 9W7qsVJF/7PXmDI7uSHdkHTjnJj5mQ6K7k5xlC6jlp4X/dL7toiOZIGx9DlKNVs9ZLuFT
	 jI7BYi9vgDPq7AipBp+pOO1/lYCs50NAYSDe6cth5kjd2X5ctN28VrWqIPnYMGiarLL+e
	 CBD7yIzm7PNnynTLqn8Q4f4Pc7rXBZroZJc+N5bvmWSD5pY5BvivS1N422SEymB71Ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpXjux2x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36604606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 22:58:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mpXjux2x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10701F000C4;
	Fri,  1 Jan 2027 22:58:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798844327;
	bh=Z8dhVgc1ACbkuYtrLD2IZCS0nSlOkTWiTVr5x2JBg8c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mpXjux2xMurGNnTtCFEBN7Dw+Ll5xYSE3gq15i6QqpvTDrZZC8BEnXv4TE8A20KDx
	 Hz56MIAQrzbSqJHN7cFJ1XEyHhI/q8FbJXB2Fheoyaj9RuB+rzRgTeZJxgUfFSuzl8
	 KAhonklgd3U2K88mar5Sx7P9ryW3g0XlMUOnpH6EgxeUZZVUH0v3ufbV2eP3MOPpLH
	 j/WdiTOVaUOOJ3ZuMK4ztetVduBYXH9X7cvt/rGC8TYRYXh/Bepy8qIJ5wZsSW2QSW
	 mtTWJUaGpuSPvxDdsF10GmP6VK8gWMqn2QdFQArTeANLGwZkL3yVM4oHcTpUyB3WYr
	 WND0t8AnzUbPw==
Message-ID: <sashiko-outbox-295078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.1.y v2] ksmbd: handle encrypted compressed requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101224627.352445-4-macncheesetay@gmail.com>
References: <20270101224627.352445-4-macncheesetay@gmail.com>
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
Date: Fri, 01 Jan 2027 22:58:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: backport omits OriginalMessageSize check/trim in
  smb3_decrypt_req()
--

commit bcd7fddb39c4160d26776052201d34b9dbe50b15
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: handle encrypted compressed requests

This 6.1.y backport adds a check in __handle_ksmbd_work() to drop
decrypted requests that do not start with SMB2_PROTO_NUMBER or are
shorter than sizeof(struct smb2_pdu).

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 3ca7fa8f6096b..02c8ae934d698 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -184,6 +184,12 @@ static void __handle_ksmbd_work(struct ksmbd_work *w=
ork,
>  			return;
>  		work->encrypted =3D true;
> =20
> +		/* The decrypted payload must now be a complete SMB2 request. */
> +		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
=3D
> +			SMB2_PROTO_NUMBER ||
> +		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu))
> +			return;

[Severity: Medium]
Can this length check be bypassed because the backport dropped the
OriginalMessageSize validation and trimming in smb3_decrypt_req()?

Contrary to the backport note, smb3_decrypt_req() in 6.1.y only checks
buf_data_size against sizeof(struct smb2_hdr) and OriginalMessageSize,
and then frames work->request_buf using buf_data_size:

fs/smb/server/smb2pdu.c:smb3_decrypt_req() {
	...
	if (pdu_length < sizeof(struct smb2_transform_hdr) ||
	    buf_data_size < sizeof(struct smb2_hdr)) {
		...
		return -ECONNABORTED;
	}
	...
	if (buf_data_size < le32_to_cpu(tr_hdr->OriginalMessageSize)) {
		...
		return -ECONNABORTED;
	}
	...
	memmove(buf + 4, iov[1].iov_base, buf_data_size);
	*(__be32 *)buf =3D cpu_to_be32(buf_data_size);
}

ksmbd_crypt_message() only decrypts and authenticates OriginalMessageSize
bytes plus the following 16-byte AEAD tag, leaving trailing bytes in
iov[1] unauthenticated.  A client can use a short OriginalMessageSize and
pad buf_data_size with the tag and unauthenticated SMB2 bytes.

Because get_rfc1002_len(work->request_buf) still reports buf_data_size,
this check passes and ksmbd dispatches those unauthenticated bytes with
work->encrypted set.

Validating OriginalMessageSize and trimming the decrypted payload to
original_msg_size in smb3_decrypt_req(), as in upstream commit
6639b6928ba2 ("ksmbd: handle encrypted compressed requests"), would
preserve the AEAD framing invariant without needing compression support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101224627.3524=
45-4-macncheesetay@gmail.com?part=3D1
