Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844312;
	b=zekaSiyIurTtMrfcDxuM8niyGt+8DwhNec+yqYqGz8nlnLA4/g8QIrY8/BGmqFCRjlLp
	 u1Lh3zQIcMegC4nnS4Bk3HMUCMKLMj3wclrIrZO4KhOcVFoMYz7A3xMKqK1ry+ZvFSiI5
	 PKKJc5ElG66jqFRxO/XcEIrcZKhtvWpfvhk7ImMT+mNw6AKTmzDB2PC1kheblDP9w4gyY
	 BySw83wP07ZgHVZYTNrkn/6PiJAXA4WYdIbEuUBdiyfJfab8OiSnb9qWc07eUaW83LVNS
	 T1Lgy4fHRP4FFkvdmU9SxGTjWoccoq3pbHt9h4iHxrEPyD7feWAVU7lhZRWLZoA75qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844312;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=71wI+RIOBE8qJkro8FTy9WuMHyiwTd5t6I32TM+EC5o=;
	b=GD+TyCOvPSOgQreEBUt7JHI4ktvWTudS5Y5vH/lDeWyTclqnIdvu+gCSbOLPAfBFDhNi
	 Nq9EAzl6HqKCXWKHbJOaf95LK74Nxc9uvTZ4N4zwYnumW/y3M50ceHWsHHMqI0p2/K3fk
	 4TVdzg8VTPkGIXwt/DDhY6pKwRw0arMFPM4xGO8JdOvCwWJNvtMQEQUO2TaNNzspdQ9KK
	 I+KLAhxskjJhH5pSCDSoQJHYJb8XvEdk4TVXvR7mR7wKt4PWSD3LqsX+j19J5O69qUYEA
	 kas2u8GKCutpLWVcCsIt4cJ9vF2MI758rcFClmWAm4arfqLYhfuxuhntQ/zL2fgfzRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf8S5fu8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6252F606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 22:58:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Bf8S5fu8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8D21F000C4;
	Fri,  1 Jan 2027 22:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798844312;
	bh=71wI+RIOBE8qJkro8FTy9WuMHyiwTd5t6I32TM+EC5o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Bf8S5fu8S/8kY5wyvMtwpBA90qumTX5xRFD0qL5KAGVSkDhoz+GTZm/o6yT9AGxRZ
	 w4GjDkSuzbJjrfMnHOYKy7bgrWLAIlnNjvwtBc93kkgfCc4wuqet+5DuHU9shVckna
	 CksByfph0pwrl4otQ9j22/iNT5LdKZuQ0kYv1sjDa2GQWxSi4O/wUT0h23lkU90THg
	 lVzYtErL6lM5wvyNLuOBGNsTw9fu4uLoLa5D3qIzibMOqT51P+ypu+OaQcETkBD38z
	 yt1n+AOAgwb2Mptx7qYKxCuTPhmXJbTj5KFV+256cUNJ6AdmPX6Yz6c4nExGWxBeqI
	 BFMoNdlDlizng==
Message-ID: <sashiko-outbox-295077@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y v2] ksmbd: handle encrypted compressed requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101224627.352445-1-macncheesetay@gmail.com>
References: <20270101224627.352445-1-macncheesetay@gmail.com>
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
Date: Fri, 01 Jan 2027 22:58:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: 6.18.y backport drops OriginalMessageSize validation and
  trimming
--

commit 1a62ded669ee1465377abfe9b9ddfa2dfb20c60d
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: handle encrypted compressed requests

This 6.18.y backport adds a post-decryption check in __handle_ksmbd_work()
to abort the connection if the decrypted payload does not start with
SMB2_PROTO_NUMBER or is shorter than struct smb2_pdu.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index ba625b52c6375..6a6665437ac8c 100644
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

[Severity: High]
Does dropping the smb3_decrypt_req() length changes from upstream commit
6639b6928ba2 ("ksmbd: handle encrypted compressed requests") leave this
get_rfc1002_len() check validating the outer unauthenticated length
instead of tr_hdr->OriginalMessageSize?

In 6.18.y, smb3_decrypt_req() checks buf_data_size (from the outer RFC1002
length) against sizeof(struct smb2_hdr) and OriginalMessageSize, then sets
the inner RFC1002 length to buf_data_size.  ksmbd_crypt_message() only
decrypts and authenticates OriginalMessageSize bytes.

A remote SMB3 client can send OriginalMessageSize smaller than
sizeof(struct smb2_pdu) (for example, 48 bytes) with a larger
buf_data_size, so the SMB2 command body beyond OriginalMessageSize is
processed unencrypted and unauthenticated.

For the same reason, the backport note is inaccurate when it says
smb3_decrypt_req() already refuses payloads smaller than an SMB2 header.

Retaining the OriginalMessageSize lower-bound check and trimming memmove()
and the inner RFC1002 length to original_msg_size in smb3_decrypt_req(),
and updating the backport note, would preserve upstream behavior without
needing compression support.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101224627.3524=
45-1-macncheesetay@gmail.com?part=3D1
