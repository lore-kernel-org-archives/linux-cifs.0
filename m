Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844301;
	b=ve1TqE1Kl0wBpYE/duZA9GxuIpovoeANG0MOd5whDycguef2QN+AM3GRO+gmMJZR/LKn
	 S1BMWyME9NE4VKsYuGS/xMkOjQZzjSQuwuVrad1liKOQdIKPqbywrAXD1L34vz0ATCnk0
	 3n8Tpz7IDX9Sd0Zm6E27wOSYVbpjarlr9Y0aSltOPFhDGjQpNoAsXN2s/WcBPsSlj/c/7
	 +HxSyNuMxPTHn2bzf+J5NDKyahQD4izgYZc6kexRlK5eMQ59WFCvmOi4cb224xyHr7+uF
	 Iiv9kgHwnOYENXkOe+Tez3ai4S1N4z4HKbJqDLPl27C3pFV3JMZpjvpA1sRdDcF1FPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844301;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=7N3TYQ7XQs9un97rUmkStJ6mbyGcxVNCWK/x9HOeqdo=;
	b=IqI16BLf2NLiIJnza+OlElfXUfHqjuZlg2a5hgfwq3YoVXB5WD2Ga/j5RQ0+Sw2uKQRs
	 4iLHByIfW6Vff5y+PH1g3eOBmPC3Rp71MAZcFyt4mhIMAcQOC0pOLTerTCl+bzbYrwbBc
	 Uk/maaOZmmOlLstAb3ZW5dQ0xBDtLUQb7SYdxxXBGUChLJ7fucCXfuSndKZjucWYCEJU8
	 w+Wglltlc3zzSiTUSgwQpZ5uPXu/dyYRgEDij81hTutBZLMcnH6NUjwgNjQAftvDlnJfh
	 d/OYMWwAmo8M0214/kAj2T274rByiuaMTd28je4t2sC7U1vJRVbVGBGXDLFi4KG4APg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YehvM5QJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9702606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 22:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YehvM5QJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 734C11F000C4;
	Fri,  1 Jan 2027 22:58:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798844301;
	bh=7N3TYQ7XQs9un97rUmkStJ6mbyGcxVNCWK/x9HOeqdo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YehvM5QJKKSCr1biKkhRpYErJcrhocarxMq+dQt2lW6GQB8g01IBGnEFPnXLoE5bi
	 UOACC2CzkwNezvh7Y7ENIZNsqFucW2D522wW4VBVTnum0Roh7wGeF6QQ/pf16ixH6v
	 1swHIQ2goqp8k4ptu563zMCEXv08UHWRG1bJjq3lix233G5xZq55r46iL71uSFt0FJ
	 +44E7mFFyQUkvSp/Mcs/N5z+9S33PYAxro4I7azHcCaCQzV5YfQfchNg9ruPlcYOsL
	 9pdl/baz41UmAupZ+pn1Ce15jmAW/pkZtDP14yTYT1QKR8LkDZUVdJxhNqGOegkOfK
	 Qy1OAwCSF9mtA==
Message-ID: <sashiko-outbox-295076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y v2] ksmbd: handle encrypted compressed requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101224627.352445-2-macncheesetay@gmail.com>
References: <20270101224627.352445-2-macncheesetay@gmail.com>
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
Date: Fri, 01 Jan 2027 22:58:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] ksmbd: backport omits OriginalMessageSize trim in
  smb3_decrypt_req()
--

commit 9b58d273d24442588ee0b853b1108938cec565b3
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: handle encrypted compressed requests

This 6.12.y backport of commit 6639b6928ba2 ("ksmbd: handle encrypted
compressed requests") adds a post-decryption check in
__handle_ksmbd_work() to verify that the decrypted payload has an SMB2
header and is at least sizeof(struct smb2_pdu) bytes long.

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 11d5c331f0f87..25a2f3b0db890 100644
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
Does dropping the smb3_decrypt_req() trimming from commit 6639b6928ba2
("ksmbd: handle encrypted compressed requests") leave this length check
validating unauthenticated trailing bytes?

Contrary to the backport note, smb3_decrypt_req() only checks
buf_data_size against sizeof(struct smb2_hdr) and OriginalMessageSize;
it places no lower bound on tr_hdr->OriginalMessageSize and writes
buf_data_size into the inner RFC1002 length header.

In ksmbd_crypt_message(), iov[1] maps buf_data_size bytes ahead of the
signature buffer with crypt_len set to OriginalMessageSize + 16.  When
buf_data_size >=3D OriginalMessageSize + 16, decryption checks the tag
inside iov[1] and leaves trailing bytes unauthenticated.

An authenticated client can therefore bypass this length check using a
short encrypted payload followed by unauthenticated bytes.

An unauthenticated on-path attacker can also inflate the outer RFC1002
length on an encrypted compound request and append tr_hdr->Signature;
earlier commands still execute via next_cmd while the final command
fails ksmbd_smb2_check_message() with STATUS_INVALID_PARAMETER.

Backporting the original_msg_size lower-bound check and trimming the
memmove() and inner RFC1002 length to original_msg_size in
smb3_decrypt_req() would address both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101224627.3524=
45-2-macncheesetay@gmail.com?part=3D1
