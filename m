Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797153375;
	b=RKQHHUzpjeuYT4F9zBrDZgYpQbAW//uD2hW8uyjPJlsc1tiByRBztJh+UYdr08EWJKMc
	 3UV3jEut/ldb/FQ4pqnQPswyq6kMkE/1z/CRU/dTJX28M7iAFMbZyLW/+/nQGPhSA7sl5
	 8kf/Kleu92LDxQCuTPOP2uzOP0FjszukUK0U31teDWBL+ZasWnCZnUUDOFQ6B/K1e7M99
	 lNNdrVKby1/Gc/FXLvzLO9muYV6i6ncX+GweIFqV14jSkqSua3WBrdVHwYX5X/BglRt48
	 LWeocheyEbOJr0fPpETnv97CVRdAKAuhuyU5m0l5gbjSqtGJv7+G3OMNsJ2NRDX4kVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797153375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Ix1/oEBnCp46vMTN7aTqCpjDVAOH7UkZ3b8kHKTMCrI=;
	b=ZcEKm8Ak3pN1RQUoaOcyGvoldbxnBzRu55AzMZHvPifsGnykkA4PFTw9GSKmIONpP8w0
	 ft+bRTJ+8qlczv/0w8D3VxQi5b3FkxNsPR3s/+2XEm/SSq161ZOHXnARtGzG4or83Df9W
	 5iPGkvTSdoQfzz7eNQOAAk8Ysb2XBUgx9cPOI400tGy+l2Apvn+2HF36toJx5mMXuMeUc
	 8Sfoal/l829Q8MFoXT34YGmvcW0a2G6js4uqsDuOddsng+nw/XshEPmo9DM67JEBEbINp
	 Y0lsxMdW00CxGH68oHk/TP+KleHUJsd0fF1M30SGu8zc6Z26qvMRvqYjpzoxfqdH2/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE3qgMJo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C77DF606A329
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 09:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QE3qgMJo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F6ED1F01562;
	Sun, 13 Dec 2026 09:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797153375;
	bh=Ix1/oEBnCp46vMTN7aTqCpjDVAOH7UkZ3b8kHKTMCrI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=QE3qgMJo8ukPPXy/TFaxQD3xpkpt+A6NlvkKQELfDzw2a6+PRl4Bg7tHgD6O/iar2
	 3BIW2Ofy8LBSQuQRuwZHKATBkN4exb8egiA9NlACT7ufjr4MGervZ6xPckzaD1r5z2
	 Q8gKRpTTKfxGsEzgzpAqQNEdKPj5IamY6VRTPKP3txyu22EMvMWjLMT6dXmzNTtjzs
	 apFCvVjWwh0TE9cksdzJHPSAQ4ydyeJK6US6ekdQzDAFshRnbtfISDj2al+Az42SYH
	 COM0UuqZ1n3nvkfkhvloqWsTGBEKbLKsXuyf8lV1jFfx321DVVHRiMA5p/Hw8bmKON
	 OyyxAeTuo31Lw==
Message-ID: <sashiko-outbox-266525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 0/5] smb/server: avoid oversized SMB2 reply buffers
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
References: <20261213083424.422715-1-chenxiaosong@chenxiaosong.com>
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
Date: Sun, 13 Dec 2026 09:16:15 +0000

Sashiko has reviewed this 5-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213083424.4227=
15-1-chenxiaosong@chenxiaosong.com
