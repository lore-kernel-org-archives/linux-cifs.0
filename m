Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075683;
	b=je1BVBOkYOssvQS//l1xwbxN6/C3v0LDhRGkHLhV6SAx3rNu2aRk5bsSiA8z67QGGagv
	 jQWQpyET0Ik48FQvy7xEeKHWtTA4eDe4reLPiV01xLIyBLleTi7ffd2/y2j7MOc+v8WYC
	 p7D9YJDxeOEExepTA50r4uX3mp/Q9KpSttsbouEuxotf2FRcA6xoeXzpR/PKg+5FPFPkw
	 HEtXk8SfArF1njoh0+6LVmU2a7Qr1hTs/YXPgt1ZVnhee1GXnIavNGqPs1kOflD9vIpjM
	 4By8kAQGUM5NvqFdcotS04nAFMNbHYDZzM+dNBR3veWtk/ImSmYvLvgZ8U+XeCY641A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075683;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OU2Qg50qtCrsN45d/cOx+5gfzUkGNXZFBXPFv9rnhZU=;
	b=IVyhp6nUvd0IjV3ogVSX769wEZTM71AtbGjB4TYOaYOGgVylnUiqcy2tMMRIrDzCyU0/
	 kL0FnbM7YdYkX8mh7SxlyM3Eah2ZpkodXcXwfRdjXK7aWMbBM6khnjcpCcsA5I/9hiGPG
	 0aIkyRgbNO15nWd44A+4FNGy/9/9DCNXeVjP2AUrAadLZ7G7ztReHCBtzz1IoKcoX7EZR
	 95ppJWLATaz+zglcRMU8TyViflFF8NfDJiYtZVSRauW17YKf3bG2XOq7hKaFF8p1t1ENX
	 39AfXqsv1wUZBU6jKOyASXZ5xLhe0YKqEQ3uRCtLqg3JMUCDQymTAcyHyF3oilXkBTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="OETh/+a4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF23C606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:28:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OETh/+a4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 985411F000D9;
	Thu, 24 Dec 2026 01:28:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075683;
	bh=OU2Qg50qtCrsN45d/cOx+5gfzUkGNXZFBXPFv9rnhZU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OETh/+a4JAwk59loXZ0C6qX0Ol7Zfro29I/WjoxD6Zh8GBansa14f+KALMjkflF06
	 xr0lpE9luHsEXuLe+KQWeYya1qS2Op6E5p7E1qk80rsuq1XguyLMCeqfnJzmbglHNM
	 KaPsl/Wh6GH/zovyp+ws3jn87NtP3aB7OeuFRnUjMBKMVERPo20edXE92/HLE+kHri
	 DPg9YIFMVYUl02gBKHTbiNMknbTF+r4qEQACaLoF0XuZ/D3zJdvHFoMJJ+3NqYT21v
	 3IOQeoKsBHeZVBRT1M1LrItEprAI9Oy8q+drc2aEmLDfx4dv7xkByQ9p0U3nzaSO2t
	 DOTtA3OvZ5tOA==
Message-ID: <sashiko-outbox-286708@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 0/2] ksmbd: match SIDs exactly in the DACL access
 check
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224011948.750-1-choam2426@78researchlab.com>
References: <20261224011948.750-1-choam2426@78researchlab.com>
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
Date: Thu, 24 Dec 2026 01:28:03 +0000

Sashiko has reviewed this 2-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224011948.750-=
1-choam2426@78researchlab.com
