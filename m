Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940744;
	b=hJEWn2MnA9FNJ269Mwz6mUFGssBKA25O+FjmeOXtLwm6Q0h1cutAqhj4CjQOXAEwol0K
	 yIAYLpsgMCLHQIhBuq7g84kquor8id668cKuTtIsQ/Q6qCPdGjyM2q2fA+yAyzleEl4o/
	 qYrvW/6lmUJt5vmJiVoxwg1XvBDP/968IXiCiB6+BSJmbxlwrQVm+bDvVvb2MscULUCXu
	 BJ0/N4L9d1XGz6X8i9sSyK9R9Gp2kug3NRL7O8/dDr4pQZfwgmFCDoUreX2f+Zedop4N/
	 pjiZ84mZMCrQ09hcxx8c15tkVn/aHQCnMt7YIBIkPVjWRsleNSvFWUZylzNpBv1a0KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940744;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cyqFolZT982rXko8/F/7EroGXnatDnCetXwK2ebriW8=;
	b=BTxkqzSSNQaO/PW7RASB/kujvcbIXIwCJBsW4OFKCOBN/MLwstx+99ACL0XnWUrE8QQV
	 GfgrftGp5ye5ZjDiaRWYDIi7lcwy3JcySIPPyfLYb2Zv5qIzXDXNagOFQGhbFV7Q9msMv
	 SFjrP/3ZGkfOrq90joEzHKFNfxMTQ8BF9/buPckEseYkWmXuk5PFxx8rOc5rOTUt8dzs8
	 rYoTlAeK0HKVcvGdmOslE6eh5/kgJLzYRnZNDgPx5yLD1dQMRIqkMJX78MOrFj5e4tFFT
	 05yYHL9vkgEkjckZeY/pTzUGfbbDHyO77dd9t7Y5nkuaeXS/xQrRdEDnn0mABaJdg+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQtk9o04;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F39606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 11:59:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WQtk9o04
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35D3F1F000D9;
	Tue, 22 Dec 2026 11:59:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797940744;
	bh=cyqFolZT982rXko8/F/7EroGXnatDnCetXwK2ebriW8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WQtk9o04gT5t37G59akPzvl0g4I163Ra65/HP33qTZvADOE4u5I6nVGx7L988nCoo
	 foaJfaVEdSZ7iJpblHeGmjhTKm4JEEB3ExmEO5quNeg1aYXecQ6Nnd6aspwtc160Dm
	 Y6vAXQDkCTQWvaytvziyLCtlgp2e8RsgMAGLRgB63QcQnAcBY/uZlaQ0cJ7p85qaJM
	 ijtpx72oC+lRq9r3F02CHKWOGah99foXXY6iextuKwtt4uyHfaTLNNZ66/SK2yQlo9
	 0+6PoiEQkk4mMuuuwUo9sK1n7Vrgn/cv7ydVzOxn2ud1opmZFjV7liHihtscJfCdxU
	 nSoYh6etZtB1w==
Message-ID: <sashiko-outbox-284235@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: avoid 32-bit overflow in
 smb3_receive_transform()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jingyi Sun" <1045704958@qq.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <tencent_D8E9BD7BB3AE4345B35010BC38DA510BEA06@qq.com>
References: <tencent_D8E9BD7BB3AE4345B35010BC38DA510BEA06@qq.com>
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
Date: Tue, 22 Dec 2026 11:59:03 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] smb: client: smb3_receive_transform() check is dead and leaves
  wrap crash
--

commit 841eed32e0c89c4979e39782b19f52faece4f54b
Author: Jingyi Sun <1045704958@qq.com>

smb: client: avoid 32-bit overflow in smb3_receive_transform()

This commit rewrites the length validation in smb3_receive_transform() to
subtract sizeof(struct smb2_transform_hdr) from pdu_length instead of
adding it to orig_len, aiming to avoid a 32-bit unsigned overflow on
OriginalMessageSize.

> diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
> index b0c8dc1f2e454..26208e59a6d47 100644
> --- a/fs/smb/client/smb2ops.c
> +++ b/fs/smb/client/smb2ops.c
> @@ -5660,7 +5660,7 @@ smb3_receive_transform(struct TCP_Server_Info *serv=
er,
>  		return -ECONNABORTED;
>  	}
> =20
> -	if (pdu_length < orig_len + sizeof(struct smb2_transform_hdr)) {
> +	if (pdu_length - sizeof(struct smb2_transform_hdr) < orig_len) {
>  		cifs_server_dbg(VFS, "Transform message is broken\n");
>  		cifs_reconnect(server, true);
>  		return -ECONNABORTED;

[Severity: High]
Does this check actually prevent the wrap in receive_encrypted_read()?

Before cifs_demultiplex_thread() calls smb3_receive_transform(), it calls
smb2_next_header(), which already rejects OriginalMessageSize >=3D 0xffffff=
cc
via check_add_overflow().  For any smaller value, cifs_demultiplex_thread()
overwrites server->pdu_size without checking next_offset <=3D pdu_length:

fs/smb/client/connect.c:cifs_demultiplex_thread() {
    ...
		if (server->ops->next_header) {
			if (server->ops->next_header(server, buf, &next_offset)) {
				...
				continue;
			}
			if (next_offset)
				server->pdu_size =3D next_offset;
		}
    ...
}

Because smb3_receive_transform() reads pdu_length =3D server->pdu_size, the
patched check reduces to orig_len < orig_len and is always false.

As a result, a malicious server can send OriginalMessageSize in
[0xfffff051, 0xffffffcb] (for 4 KiB pages) so receive_encrypted_read()
wraps round_up(dw->len, PAGE_SIZE) to 0 in unsigned int len on both 32-bit
and 64-bit kernels.

netfs_alloc_folioq_buffer() then returns 0 with dw->buffer left NULL, and
crypt_message() passes a ~4 GiB crypt_len over a 128-byte scatterlist,
causing a NULL pointer dereference in scatterwalk_skip().

Checking next_offset <=3D pdu_length before updating server->pdu_size in
cifs_demultiplex_thread(), along with preventing the 32-bit wrap in
receive_encrypted_read(), would fix both the check and the crash.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/tencent_D8E9BD7BB3A=
E4345B35010BC38DA510BEA06@qq.com?part=3D1
