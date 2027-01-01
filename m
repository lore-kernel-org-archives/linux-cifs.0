Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844276;
	b=IkO7/ZQ1onOjQ+o58HvGQyJXOjAIf/aJnIQZZ0EfylUzFYWiO8sxLMNHxtE9NqYcDh95
	 8pcafmddYP4stHfvPboyYRWRrbCxVMdHP9MBWpDhhp5w7suep7FOAkRWRy8+lKIg7DHQV
	 mGWlnefgOL/DAZTi/o4j30KzmODXZLdMT760DYa3G+VvkstcSA5F5B09wMyzqpx+6LiiE
	 +HTejgmSf7lUh9exRhF0ynXRl+wKXmDiKPErZbA3vXPiBuKR/VPv+2/Ft6NcSFdUQB+3a
	 36GXJbPdRZKBf2cFE1BUOjDd0Ml9we85x0vrp328KfNvkK0C5Z4WaOWriL+5nAL+Hpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844276;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=LPqmL08KeDTodTVcdAWgk53mQPtQ6UwtRU9CL2D/62k=;
	b=VZYwfrJn2ay8p+Q0qPWzWqBGAD+FG1pSeu4frqr0jPcDWJ3Gt4u30EXBcZ/L7m/tO9XZ
	 pYjzBnlDcCtZVuu7AY+3xy2AsWC7YXPyW/xyU24HmK+zZpAe3dLYF/Xf2FNKSJR5ouuZW
	 +N0zI+NVaucFoCl9Qr2wPqWW9L1fDS8h6nJcaL2i205ytcpK8NFhept9umq3WqnkgWJZB
	 Fu50yTsbE19d0pDME13z1PpSzbyxL4BxeN6tCddxgVDqqFTq7p0ToWbwkYxNAeE3nlcLQ
	 5LOK5HcsHrdRZ+CLVcahUYzcfkoYMKNFN/sLIesDEr16H0NIkfCK0xdDOQT0ef5OC+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuSnb7qK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 775C4606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 22:57:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XuSnb7qK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFFA31F000C4;
	Fri,  1 Jan 2027 22:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798844276;
	bh=LPqmL08KeDTodTVcdAWgk53mQPtQ6UwtRU9CL2D/62k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XuSnb7qKLsh7bjPEkAtUVd4ddvMVBscMrfuFxD0b8evTPqSFfKyMLyLcINlqzmbOm
	 7eI8rgvNtYDBEgOvUychWEcYQZYNa5uGK5r04W8I7DIVD2/IHYnZadSzThptPE8Nc/
	 XfrGB2VtXYakzWK49nlvD6cCCxYMSEf76q6J5+vrdBooqgErOBmFjAVKpLoDee1vsy
	 Uk7pilV41ae1hJeWAWJnUsbBPMwIKqlbEUslJnsezzaNvDt9ZxuG85kO6mMzwUkVIU
	 6MsX4AxRSG/lCr01ZfbsYTe1nDfAGxfsFPTbj1FQeuEGgo9hjZwAz6CNle9XFHYLRo
	 T73jlM9d9aLeA==
Message-ID: <sashiko-outbox-295075@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y v2] ksmbd: handle encrypted compressed requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101224627.352445-3-macncheesetay@gmail.com>
References: <20270101224627.352445-3-macncheesetay@gmail.com>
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
Date: Fri, 01 Jan 2027 22:57:55 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: backport omits OriginalMessageSize check and trim in
  smb3_decrypt_req()
--

commit 6bdc95603ac5be3019652e4db6c170015cf283a5
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: handle encrypted compressed requests

This 6.6.y backport adds a check in __handle_ksmbd_work() to abort the
connection if a decrypted transform payload does not start with
SMB2_PROTO_NUMBER or is shorter than struct smb2_pdu.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 2f5c0e44b1c3a..c361373eb72c4 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c
> @@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *w=
ork,
>  		}
>  		work->encrypted =3D true;
> =20
> +		/* The decrypted payload must now be a complete SMB2 request. */
> +		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
=3D
> +			SMB2_PROTO_NUMBER ||
> +		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
> +			ksmbd_conn_abort(conn);
> +			return;
> +		}
> +
>  		rc =3D ksmbd_check_transform_session(work, tr_sess_id);
>  		if (rc < 0) {
>  			ksmbd_conn_abort(conn);

[Severity: High]
Can dropping the smb3_decrypt_req() length check and trim from
6639b6928ba2 ("ksmbd: handle encrypted compressed requests") let a client
bypass this size check and leave unauthenticated bytes in
work->request_buf?

Contrary to the backport note, smb3_decrypt_req() in 6.6.y only checks
buf_data_size (from the unauthenticated outer RFC1002 length) against
sizeof(struct smb2_hdr), not tr_hdr->OriginalMessageSize, and then writes
buf_data_size back as the inner RFC1002 length:

fs/smb/server/smb2pdu.c:smb3_decrypt_req() {
    ...
	if (pdu_length < sizeof(struct smb2_transform_hdr) ||
	    buf_data_size < sizeof(struct smb2_hdr)) {
    ...
	if (buf_data_size < le32_to_cpu(tr_hdr->OriginalMessageSize)) {
    ...
	memmove(buf + 4, iov[1].iov_base, buf_data_size);
	*(__be32 *)buf =3D cpu_to_be32(buf_data_size);
}

ksmbd_crypt_message() only decrypts OriginalMessageSize bytes and reads
the 16-byte AEAD tag right after them.  A remote client can send a frame
with OriginalMessageSize =3D 4 (covering only SMB2_PROTO_NUMBER) and
buf_data_size >=3D sizeof(struct smb2_pdu).

That passes both smb3_decrypt_req() and the new get_rfc1002_len() check
while leaving unencrypted, unauthenticated trailing bytes in
work->request_buf with work->encrypted set to true.

Adapting the smb3_decrypt_req() hunk from 6639b6928ba2 ("ksmbd: handle
encrypted compressed requests") to validate OriginalMessageSize and trim
work->request_buf (and iov[1].iov_len) to OriginalMessageSize would close
this gap.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101224627.3524=
45-3-macncheesetay@gmail.com?part=3D1
