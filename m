Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452738;
	b=gpa68DCX1aVgfIqKWH45B254e8dWOCmAJLmrLnv+fDThL8p6QhSayxse7WIDoK2I9Tvb
	 2mbK9iymMGxYhHBHuGOkg6iuM2l0uBnbXYBiluRhrCG6D8Gtwl3ZVgzxzg7KH7GtrM9no
	 qclM541vT2hVpVjw/zNFZPxSqUDjILP1IUZcqSuauudnBKp0m+I4IhaHuWRTrFVTyvrst
	 Z5EBPwER1u+MxgTa4Z481mazb3xZNzNDi04jCdraKPfptSC/UMRJ7mjEBpVOtattULP/8
	 vxJJ7+Pke8OdZcvvLs5TyvmAjziGDvZxz3GEI5LzjY+lSd9ds7W1jc5213F5nDbJB3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452738;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Bk/kzHaEtjmaQ0vz2mXaEYGmep89907oVOYg6OkqtEg=;
	b=xCRUn4JH8Xx/1zLaKEDGl4ljHgVkBWTcXHvHKtHtEM/bZd2IZKWhTug0DxL/poY1Z5cA
	 3kLm/teXIcjUTxt8Vq/imk6U6jhFqUBpbdCEaGUr0Tm/x9gMNdTZXAx/TvphP4YgfTwPV
	 nTjJpuP0wNWQ8igpQNxXJROCpe7hWphLg5Z+GLTf6ohy/ChOmC+ef9whhB1kAGClNeC7K
	 URM58B+AAmLdNEGc+n2d6nenMYrBg1at+kldckA1X73X1zt1Dwaqxsq1hqodki0ozb+MN
	 crTQmW9D0A3m+ZWVn7wfjySM39ZKgd+5IEZdwvp8Yc1u3vj44SHGIB2xJ8t1P6yMKAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKTs7FI4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0107606A680
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 20:25:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SKTs7FI4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1681F01566;
	Wed, 16 Dec 2026 20:25:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452738;
	bh=Bk/kzHaEtjmaQ0vz2mXaEYGmep89907oVOYg6OkqtEg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SKTs7FI4YDFm5PVTqzyNuNilcJJrxR9q9stdLet9gFmZ994PMjwzk02LR7yWjEBDR
	 wvBN2zOZPXisrwlxEIRgiYHH6zYEGpPGfEaWKtifc5EXFRYIJBTOxA1f2iK7joG3k7
	 WNr1snb2HucSFfBofakAOxNf6GjPhwsVRjnwPOC2P/Ytc+8M8kZqQZ20H03yuXmZs5
	 rC75LY/SVB4X0s0vfYi3us2iDYzlmgww1VlO4HZOjNs0dD5s+nPszbkbUI/fGwSF1K
	 J8W1Sq47FT7dekmYkz5F0C4py0qxMNYdbr0fS1/FF8D3/vNKb1mSGH4J9w7STTzPVX
	 Gm/l7FFLicGIA==
Message-ID: <sashiko-outbox-273820@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: don't send the raw value of a kuid_t
Reply-To: sashiko-reviews@lists.linux.dev
To: "Josef Bacik" <josef@bacik.io>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261215-b4-smb-sid-ids-v1-1-e9abf0b19f3e@bacik.io>
References: <20261215-b4-smb-sid-ids-v1-1-e9abf0b19f3e@bacik.io>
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
Date: Wed, 16 Dec 2026 20:25:37 +0000

> With idsfromsid, the client sends the fsuid and fsgid to the server as
> SIDs.  It uses the raw values of the kuid_t and kgid_t for that, which
> only happen to be the ids in the initial user namespace.
>=20
> Use from_kuid_munged() and from_kgid_munged() instead.  No functional
> change.
>=20
> Signed-off-by: Josef Bacik <josef@bacik.io>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-smb-sid=
-ids-v1-1-e9abf0b19f3e@bacik.io?part=3D1
