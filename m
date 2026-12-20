Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797783390;
	b=sP/k99XwjcJjbP2J+xHxPDpCGPfF2XlOwP7b9mq5N8QWw9MWMpEnEuyIfG8UDYWmL4Yg
	 Hgp9IE8tmSAUfxGJ9+MbQ02i6hpl9ZWMI2c9uCvaYzu0pUdiIxSRVhYL+UnS71JsCj/N7
	 50frj/s+ELwbtDd71uqHM0b/uujca2Cxq+YkEQSMIguWjHtXp+zr6D/W7I78Kp9EBD6An
	 w30LpwFpQImePSTYDVer2wbZz8f8d0C990wrKmPuqP8L4t8tcNrmAqfbj2F0sLa2mlGvM
	 n+nT4FYrgxOgMf1zcsyaM25xVfrZtATe5FNEJs3Tt1MjqZOs1SHgL2ZzYwab+qwFunQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797783390;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5w4EPWW+4IcT00eYREmRy5q41+FzDhcJ7BBMnax4NDA=;
	b=Qhb9CweVXm1icj6Zq7qrnCYmgu1ZzdwW2WO9sormlvo524Oozu/O5TJVsHJh/+vwKGVE
	 /SoOiHDB6ARARQs3OmncWQ+m6KPu+l7tu6PkPeqXdWIUxHiX8jmSr+vaEIaCMfS6eyfGK
	 PblvlXmO1PIYP6UlKWr7O30zfCSabIO/loD6htBY0/td1ZsHLGXE70POV9Bn7ZrpsWPvi
	 GIoFodUy4PXWM8HSapY7efcjlfJVzqzkq+xIjk2KSAnN8TQ7FV8W9cAizlLI8yJRxfnbj
	 yx3Sk46X25P/uv0FIrUtYF6TtYLcdtc3q29Zo0Z8YZkFqMYfaEON8Z8Y3IkejQ632kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLqYB0ws;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62934606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 16:16:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BLqYB0ws
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E9E831F000D9;
	Sun, 20 Dec 2026 16:16:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797783390;
	bh=5w4EPWW+4IcT00eYREmRy5q41+FzDhcJ7BBMnax4NDA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BLqYB0wsQrxCr6cVo2qVvRRbD5ik8WlN1At3S+4wTsxYrs+xOz3z16+ZwdD8kZuE3
	 9+pyL0gYMvY5KWkdGcUDN6n6+7bn+wbTiVagroKucJyd+5G6vQAGel3AfxxJQBliCB
	 lXvB2PmeVzSiZ691oTnUjMZ2ZX9jQuqxPG3qbrjTIiLffAzBBwxVoCbUIYiT6qJLXq
	 PV/XEbPR87fmAF4jxUCjQ8ntsVsyAZYfNNtMShzMwr0WEOL2AKZ0YhF+SxTvAGZxoA
	 3/56iDw7y9+pzpOWlkSoKTjfu8ZbQ1myTCIy4p+BCk4XJl2wDRLa0brs8/fNyNcETU
	 KPkJDb7Y7EdXw==
Message-ID: <sashiko-outbox-280518@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/2] smb/client: fix tcon lifetime and speed up cached
 readdir
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261220160625.818529-1-chenxiaosong@chenxiaosong.com>
References: <20261220160625.818529-1-chenxiaosong@chenxiaosong.com>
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
Date: Sun, 20 Dec 2026 16:16:29 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220160625.8185=
29-1-chenxiaosong@chenxiaosong.com
