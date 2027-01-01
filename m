Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798795136;
	b=sIcbrA02i5SsyN6HGExT1By41FW9+b1d4cBeiOICfeH7sLaTKspguJRtWzI+/QjymcIJ
	 UjI9QLhyL+q3k6lmpUe6tA6r9DIvJPWmA++NS44b8Cu9lCf74knZXuCvvF+Bx1wOOsGpR
	 qdjQKay/4l21xDyld5b1z3oTWeKZACTI1Mnzz7Vp7WJS5eeGDC41cbYU+6muoHmbbHyn4
	 f/iXCjVwpX5e6r8/eI4FqJ6nR+Mlk/R4ptSXsN8HakuK3uWBZl3EwnLC8y1Xg66S558SK
	 6tjL6AR+CbjlfTet1tMFTk9CVfmKMhJQCWnBfT5VAqEBdhW3kJh/uMAImPvP3nvET5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798795136;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5RDo4qABCCp17PPtrCxzn3O3nh1Dnb/ZE59bVorlM1M=;
	b=M5rRbAPe1N6R5agmjfl6z24XBTe9cZqYTKCVQjOa+K/R7LOoCC5Igo+ZJAbzJBv84X8u
	 XTWKzeL4D439VNb+ITb1EnrH0bDNRFxGdF9uROzhvR8c+Mm9FdKAG9ZhbMXscrjnbACdA
	 U2JSPFGDdaGljuW8XC/Y63hjoFnlCfFav/v9dsNQh0iL8YuC9GGCL6SzvZTV3OwV0yLQv
	 80SenMtUy9TpW0piIlj9B4Ci0nwS3knTfB6bMxgs6nay8NQd9UTiTkl3J9EiZ8MSbVQTP
	 ECsQnAz45khx5ZceVYyton39unCaD07++MYvmDhEfzLMEjhfrvwA394QiAMXGcU6CFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="AiQjYjf/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FB66606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 09:18:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AiQjYjf/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9356F1F000CA;
	Fri,  1 Jan 2027 09:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798795135;
	bh=5RDo4qABCCp17PPtrCxzn3O3nh1Dnb/ZE59bVorlM1M=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AiQjYjf/NJUyUj4g8yPXSE++ViCmNPX0GHTzLT3Ad8evKJHiXrA4wv456lUsNWDL8
	 pIxPD2NUYj0JboRtm+WVUV7Ay8WWvS6o+SVHv/NEq3Z7tDLQerU22XmjJzUXpJJ2OE
	 bbuPllv4L0L9lgPkZuqh+vU0ujHX0Xaif0G0KBOj/CFT0V031TdRTi4ruodttGoRP9
	 UzwFeecdnUicO8mozk0Ltgo2BS0YHwbDbePBK77OD7I6DtJKiYt+OTxGnxWkd+DBK6
	 09ZQpx+PSy1DyLdAegwWKBvClDfk5sis26AqGZ0CE2iI9AFgWyZxSvyQ30CSGenvAu
	 0wyK1ojFQ8sOA==
Message-ID: <sashiko-outbox-294618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] ksmbd: refuse encrypted messages that are not
 SMB2 requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "Taylor Phuong" <macncheesetay@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20270101085917.24795-3-macncheesetay@gmail.com>
References: <20270101085917.24795-3-macncheesetay@gmail.com>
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
Date: Fri, 01 Jan 2027 09:18:55 +0000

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
5-3-macncheesetay@gmail.com?part=3D1
