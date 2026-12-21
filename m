Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876850;
	b=BGAenCkkK8TzkTDjvV/dlc+hQUi8J2qnwJNWoFcPd/skhEvoQaakJtH3buP9sOuBUkEn
	 YNMwyTLITmKghfsNyiAOYPbE7vEoxB2X69Y1+TSTWmVy2Z/dzqcWQYOqN1KIKcGh5brM2
	 acmrNFzfjI8D6WiBYx2hcf9xFMnVEADKiRrs6NSA+klrn4FJxBj6hpBTFrQZo0TETixZm
	 AXYPEGLthg4plPL+5DGBFCCqo+A+Mt2ilvQSPSa5bD77Yt5BGIhFZ4wxHhYYsygoBoGk7
	 /PiqmnAtlZOAZJbm/0wPIqlu8kZcIt2qlpI9YNVaWSTsMY0oPUFpyTrXIQt6yUgLVRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876850;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xfavAIgGcNekV/5G1+4m9XUunbk7SDQGJQ2gf1cr18A=;
	b=L9nJCnv6BgXevFR4J6TxWqmIlk9QZB7CAQkEpbljo8oLJfzuKTCQRzcaPbhysa2bynpb
	 7uhhLg/jOS/cdj7YTj/q0tTB9gxWApqS7IXNU9VXmzrw3nKQTvD5uQ8+6nuCQx84s0w+t
	 H5qk6mtYOdMETCK81m3Q+i3cmAoOr5D1lpzONdagC2Ld+Is2+3VgBjL6vySO/ErBTYTUQ
	 p/90EIPkNUWNEueTSXqDPVl6weR2qT/nNa2EgRTg2tFjVyd3b/oIbEfG46+GTPK62vy7z
	 XPS6P58hgcTheb+PocRpT/oq6X/RmB2lF0OGj0ExWU0Qvt0IaSb0frC22sQ83NlIZag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4K4YA6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70F6E606A68F
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 18:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E4K4YA6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CBD11F000D9;
	Mon, 21 Dec 2026 18:14:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876850;
	bh=xfavAIgGcNekV/5G1+4m9XUunbk7SDQGJQ2gf1cr18A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E4K4YA6rQMjW5Yb6hRk4CF6+iKtspFYWZGFcOLcNo3jJl1pBDi03UfU6zyh+NIWwr
	 vtc1xFdgkDW8SfZ82lIEAzNS/Sf7fJVQgZCiU6TCInc0iEuADmifvw0HIIkTVpyTho
	 p0Ys3QuDiVd8SeKmmRe43wPqR/xg+zjYIQmTOyk/kfX0eaFdyEZAWwUv6Y9Iojqdzh
	 tHh8u7UKYLOh3a0uLemJtvacBoYleaisKE8qp0sXVHQUodKNf4iWrn0Et667cMPKC7
	 MOangRA7O5VzwkRPHGqDpkKCMkJgwwYiHHyBRZOL2RdAK9zHl/hz/UzMjMbY2K6XU+
	 6TN8/HeKLKrIA==
Message-ID: <sashiko-outbox-282337@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] ksmbd: serialize oplock break ACK state
 updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221171316.1184659-317-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-317-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 18:14:09 +0000

> From: Namjae Jeon <linkinjeon@kernel.org>
>=20
> [ Upstream commit 6c483449b84990cb06f5071cf2067f794e558187 ]
>=20
> ACK handling updates lease or oplock levels and wakes break waiters.
> Without state_lock across validation and publication, timeout or break
> completion can observe a partially updated state.
>=20
> Serialize ACK validation and state changes under state_lock. Publish NONE
> after lease levels are updated, then wake waiters after unlocking.
>=20
> Reported-by: Pan Guihua <pan.guihua@datatom.com>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-317-sashal@kernel.org?part=3D1
