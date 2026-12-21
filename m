Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797880531;
	b=Mv6yryBl/vGa+wZh+HTmbaRRRfbICsMelntjhO7xer3BZsGKRj+mH6tIystoizNL25dk
	 fqeaT2ZtGeA6M9aMLztq4j6jI29/oV01wBVbhzPi/0/fGtvaOvBorwFiOlwsv+7jKxRdi
	 hj2n1BGeEmJP+J+AWHdPd/lSvEcWxz6fW6LOOIWvDWnB6hJm0YtG/EnlJso+8Gr3pDGgU
	 1WmccaN22cnIB1ToOUT5CJEy3KysyiMXLseXI/LLD6pxDMbaVDfSnuh997r5YTvQZhNvZ
	 bF06Z+YLF9uL/JTsTn6SGr9g0He/oejAYtCioxsCTpWHkq4SX5kbLL01aSZbZxnfu8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797880531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=jYzZc/2ZajedT7AhP06KWdIHYWrnsAj90dOTYqkkjIM=;
	b=ErVYZ+suEU2E1gSk+6ih6CdJtSZL5QMHAeHU5DpaFflpqyWVbdeKZu9UBgI6nGn8VSuC
	 NEYtB/zpkQPBP8NDKwZyDqHKmCIbyL+dsDlSslkAIfR+6WQmN5WWcotyUIakJy+ZBxwNu
	 0Rkyav5i4Ccjb6xxJpXI9vdfb9lcW5oUpQzEyGmpmxOlA6ZX9HwU6T7HXeDUFT9pznf3t
	 vZFBhpk/7+u4kNbB+uOjBD8yp60JGbG4byxeC4KZGqviFhadyMpBknqdlI3n8S/uFuNPi
	 8uwRve9nlxl/hAzxjHiK+x6vTQ6pwSXQtc2mFt8gU9en5joaNjIli8VmTKbxDDiuBjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdZh4IZ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24157606A628
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 19:15:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gdZh4IZ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC4B81F000DB;
	Mon, 21 Dec 2026 19:15:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797880530;
	bh=jYzZc/2ZajedT7AhP06KWdIHYWrnsAj90dOTYqkkjIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gdZh4IZ+Pj4yRYWCb9njkL3GHtmsaO6b1U2yQ1LclaRIpKMQB+QFhQjop79+23FkY
	 Htwcc8SX9YmfTOTF+8YdClbmZf77ejPlqnHOUEhK9+jgtwGpF+e0GINjhlPwKOZR+h
	 JYFmYvKfnS4Pg4d1CqOfz0XzKvQ5tJNJixEWTMiWYa6ykTxaEjUZpsfPZsZV1U1d5y
	 iuxYpIunxCZOsKmDPk0RIH4RlpBQfYefBJUVLSJyPJ+aKIPkkVB+VFjaK3PBi7QjmF
	 h4XRaqtlhEcCuhsSf+vlEEksEv+K2IrFZImA69+8DuqP4Wx2f5Tn+R+nS8C3nyk+uB
	 Cqjg7rjusiw8Q==
Message-ID: <sashiko-outbox-282773@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] smb/server: align partial normalized name
 responses to UTF-16
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221171316.1184659-800-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-800-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:15:29 +0000

> From: ChenXiaoSong <chenxiaosong@kylinos.cn>
>=20
> [ Upstream commit dc0d85aa54175421581d5120c295aff1c92f6743 ]
>=20
> See MS-FSA 2.1.5.12.30.
>=20
> Set AvailableNameLength to
> BlockAlignTruncate((OutputBufferSize -
>                     FieldOffset(FILE_NAME_INFORMATION.FileName)), 2).
>=20
> Link: https://lore.kernel.org/linux-cifs/ebb45fdd-76f0-4d92-9899-13ecdaea=
555c@chenxiaosong.com/
> Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-800-sashal@kernel.org?part=3D1
