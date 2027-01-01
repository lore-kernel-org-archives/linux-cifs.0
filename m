Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795125;
	b=Wc4vHmzgudAqAWDKJc15hlCUZT+sw4rXfEZ/G6m1dh1IaayI17Uewv2Z9x2yNv5E4I2M
	 u2U+FxXvs4DKqPEioIAN59VqtM+Xvx+ZhSGEYO7Kar4yRZVW2N0Swn4qCNnB2RKRQHd2U
	 GWAMZK9+P1EsoL2wJpXhiDfauPaXwJHwUgo3EHN6Z2sUoLrXKjaL7gpH4m4J/VB5C4wbC
	 TV1jvrD37mH4ZgCHZmKcfRB2XzWqO4DVED8pgLvKoTNN7KrvMXUwh5sf5x3PyiZygTZf+
	 W+wWkMsUUFYtp9ZQFeM5ebw5HT8UEa7lY+RChSxlXRVBLQlO93mXuj0FbDnA/U13WsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795125;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=8zMPTfVguMaZ6ispDx4tG5zfmif1zTehZM1w0uDxXF8=;
	b=utY+5YvVw98hYHRI6Y0xc25sQEUFF3BER58G+HA4/SK6Fyt86uXzpmFzRbFe7dLWd3oX
	 rh3d7jAHLz6gQa5XpZLuocDe3tmP8tDSKFDMvMxEqwmhghcRNGCUwTSl/fUDhvpuq6xOD
	 RTs4jf7HKzYQv9Pfx+cvovznFCouNWbvhwUvVQA65poUlqeJsO+DC+QbQgnFi1+SScpmn
	 mbRrK5jNWV3xO1rFf1KJS7GpM9laTWH/MqSrvLu3usKrrZV/oREAlRkelsOqjrB5Ft4T6
	 FJcwQ2YDbQ0vO8e727QSm0bg+8s+aVhFzjka8eMLJqlLUUgOCeccBOZ5XXRx8Ge1aGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RywqzwEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 932C7606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 09:18:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RywqzwEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 107711F000C4;
	Fri,  1 Jan 2027 09:18:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795125;
	bh=8zMPTfVguMaZ6ispDx4tG5zfmif1zTehZM1w0uDxXF8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RywqzwEmUiU4/Af6sC2Tz3eT2JV7Wv3SN/KGr5PtxmaqLbeYEkHPid1TrfCdR97iH
	 MU7GaiTKVQsXvbBvRuD6Tq8mF9XFjO0XpgbZMyT7qQvKXQAZsaUJpBb6y9frpkRt7r
	 8uVmsLXHFCOnQN4/IVPzQ3SOIfpieG8a+vC9AHU0V1YKBSuuSZ7P256gYD9bi65wSo
	 oPBkS5YWgr3qeJlqtxml5bFCPWyOraImmYqmYooWJxv4F/EZdcWZmc0f4GVe77gGn/
	 wsRoiYZ6Dg1f28NVEbAxTqOssPD573QbAGtK94hs1qIfNcpVFRHxRAK2y3y2OyXx3L
	 Uvfr5E/AD4y4g==
Message-ID: <sashiko-outbox-294617@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] ksmbd: refuse encrypted messages that are not
 SMB2 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101085917.24795-1-macncheesetay@gmail.com>
References: <20270101085917.24795-1-macncheesetay@gmail.com>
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
Date: Fri, 01 Jan 2027 09:18:44 +0000

> [ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]
>=20
> ksmbd_verify_smb_message() accepts a message that starts with an SMB1
> NEGOTIATE header without calling ksmbd_smb2_check_message(). On a
> connection that is already negotiated, ksmbd_init_smb_server() refuses
> such a message, but it only sees the outer header. If the SMB1 header is
> inside an encrypted message, nothing refuses it after decryption. The
> request is then dispatched as an SMB2 request, although its offsets and
> lengths were never checked against the size of the message. The command
> handlers rely on that check and read past the request buffer.
>=20
> Close the connection unless the decrypted payload is a complete SMB2
> request.
>=20
> This is a partial backport. Upstream got the check in
> commit 6639b6928ba2 ("ksmbd: handle encrypted compressed requests"),
> whose changelog does not mention this problem. The rest of that commit
> extends SMB2 compression, which this tree does not support.
>=20
> The follow-up commit d00f935ad0f1 ("ksmbd: fix smb2_cancel()
> use-after-free during request decompression") is not needed for this
> backport. It fixes the part that replaces the request buffer, which is not
> taken here.
>=20
> An AI tool was used to help test and make this patch.
>=20
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101085917.2479=
5-1-macncheesetay@gmail.com?part=3D1
