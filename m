Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650520;
	b=0qL1vBQnirSTkGDry6SeacPtW2zQayJIjp0QEcmySEnjTTOrX3EZTo8WtDKUmKwEgWNL
	 AfVWrvQ9W/QuaKQuDyo2o9BFGAdln3uvyxehfycSxxEbSxTKiMPxQ33uqQ8E8FlE3c40G
	 oFy6AHNBxfxOWSj52h2aMe4kysAbLwNTCfHDGF8JSm4aE3G3iNWPs3BrPk0ld0HJUmlql
	 k2IF1VpnL2XhSSbyjiR2oK+PW4t90M864d7jkweiXHC15JnMnV0Gee0PnZoyT+DcmyVo8
	 6812JxUsI0pialUvytC4nB3dNEKmRZsE66IVH+EGIr5Bh0U/eOwtTlNIJwdWt9JbY2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650520;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=drih9czg3QSij+tNYyQMIDw1EkooVxrIE1lRx9+zA20=;
	b=POj+mLC7fpS1mKlcD1AueoKDAzFIHVtnZlHO65xuwFVz2JXj9UwOT7y6Px0G2KOM1+H2
	 qAonbRDC0CHWlDNj1jsVcuxxahLfEnvUZDM7+1/WVH0yduNfkIqqNWZM6sqNJF5fEFr6M
	 4qEyNkfvbPDBJdo0d/LBGSnZDDOzaRZyTEPRgUilvRBcoOGCSpyjSpyWNsaz8pbaZ+UvP
	 /BA7VwLcSk9mKpzaV+HYljd5mZk426FhAbqVEI/QFrgTwsLSxgpJaeG/5z0dhfGI/3jm5
	 Ae44rcJPzKvVI1N3vScRCeklUmQRr+NvGynES066Nc4Sk6GSxPS4d9PZcilHaKhaA+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjT2CieC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76908606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 17:08:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjT2CieC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F37D91F000C2;
	Wed, 30 Dec 2026 17:08:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798650520;
	bh=drih9czg3QSij+tNYyQMIDw1EkooVxrIE1lRx9+zA20=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DjT2CieCFQhf4E/niZ3tWcf6j0FteINuqySPshrmoMqCuf4pUZ1O9HlWwS2wTLM7l
	 BAi0XvT+fAzVwH5cZcqX7ykC4y9BX92fqFNJjrb0+fUmwHDN/403xgv/aPL5YSNuNu
	 tkDKQhUQGlnnSPwEaYcl9CBGN8zmXJ4tN7hFSzwar1m85crqqQ9DJfipkP9wSfaAQU
	 GR6Grug/0JctCskuS2EYSHmrdxEa8lgeT9I4qvyNE4F3mny/VnH4xt70JQna31E6Eo
	 Ut4VsodiWfCE357SetbU02ku2QcSnEk6TNnP2OnnrkDcj72axy0exq568ZzqxPJgc/
	 x3mC8GZ0LFhrg==
Message-ID: <sashiko-outbox-293129@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: fix the position after a read of a named stream
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230170317.787647-1-icb@fastmail.org>
References: <20261230170317.787647-1-icb@fastmail.org>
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
Date: Wed, 30 Dec 2026 17:08:39 +0000

> ksmbd keeps the current position of a handle to a named stream in
> fp->stream.pos. A client can query it as CurrentByteOffset, with
> FilePositionInformation or FileAllInformation.
>=20
> ksmbd_vfs_stream_read() sets the position to the size of the stream,
> whatever part of it was read. After a read of the first 4 bytes of a stre=
am
> of 10 bytes, the client gets 10 as the position instead of 4.
>=20
> The position has to be the offset after the last byte that was read
> (MS-FSA 2.1.5.3). Set it to that, as ksmbd_vfs_read() already does for the
> data of the file.
>=20
> Fixes: 4ea0bb8aaedf ("ksmbd: handle set/get info file for streamed file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230170317.7876=
47-1-icb@fastmail.org?part=3D1
