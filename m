Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798610314;
	b=FBPjE5uZpbhn5HQDUfZKmwDInGsFu1HLHnJuUI1UA9AS/0wSZAVH6EHZv43aDBPC29IY
	 6xlSnFct2I8UYFk36Q/UGxhHZtviEfahfr8MpK1UDWQYnXCL+gebK3Retn2aJ8WytVF0H
	 yrDsQn5LfNfYcU4A+ox21xEEhg8bcaI27tAFViJN5f9SqtmDWmCGWdvx3SG6aXiZCNeOk
	 CmzTMIXI+EgTadctcST5LTZucrAaRJe5MDUx/fuMb2k1stWC7YRBJXLrf+HrD/3xgU2se
	 2jGotJ0bo/KjzMSxIQPKfH2qfiQTnnI84S8hBMMpttSf9yjAJII8nWWMjJ8Qu1VCfZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798610314;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PN0e28YeCbvhWJLvgq2sm1WCZmCeIUdAvzRnGuyAXk4=;
	b=g9qbt4n32SRUFZ6+eqGe12SHOUMVY058sQrwjgAZ7zbPAdySGT9S8d7Eiq2csdVUggCq
	 OA1XDf6GR/d6OMxwyUiSIwVHaZF7gVekwLFEBUk27ny3WZHR7ML2nw87IJukWakU8c1CQ
	 msrnNzd8eLzxd9+KlTYbLYYfTcyxiuILP0iyQuUgu/dHT7LB+VZbP3BUl9Qu4Eiy2NmLA
	 y4e9qxVXPRLRQTP65cDviw1uLEzO74g0ESCOPtCxaBtA4U0kRowuTxP5pgaGrUgEWqCdh
	 MFtC5TNBgvhVv2h3PH522r+Bq6uM7iVGVAhNTh8BepXtdHdLDdPZlV5pGOE4wDo5ZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSOU9ggE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17FCF606A31F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 05:58:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RSOU9ggE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7BB21F000D9;
	Wed, 30 Dec 2026 05:58:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798610314;
	bh=PN0e28YeCbvhWJLvgq2sm1WCZmCeIUdAvzRnGuyAXk4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RSOU9ggE90olpxZ1Ldf0tYC/QjIq7HY1/pvglvpW1WWV25h4ikyn6iGVpks+/3qlH
	 jqf3aXwBg77mdcYpFIKfGCTDEh1IkfhdYtEPnb1WhYGXkPpm8VRVnFFL+dNxZoJhdU
	 EQvVAN3iA9741Glw6Z1V7TaWDdtwcEmubRrG2Nd9BCnvDycQY0m43u2wEUWGJCGcAA
	 wDYHIVECh14Y+gPvr71Wu8BPncWFdD2Nxf60vkIY+/ruE51ljTOuZjjJpuPv/9gIoY
	 3NQDDjlkwQtkDIHOjYehIKdjo6aGGMcSvAYq5Vdo+xj8uvIpw0noTS6Df3ngE6zI/y
	 wfV1X5zH/zU8g==
Message-ID: <sashiko-outbox-292331@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/4] ksmbd: enforce SMB3 session protection policy
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hang Nan" <nanx95726@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230054300.204891-1-nanx95726@gmail.com>
References: <20261230054300.204891-1-nanx95726@gmail.com>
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
Date: Wed, 30 Dec 2026 05:58:33 +0000

Sashiko has finished reviewing this 4-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: enforce mandatory encryption and keep require..."): 4
  potential issues (1 High, 2 Medium, 1 Low)
- Patch 3 ("ksmbd: do not derive encryption keys for guest sessions"): 5
  potential issues (1 High, 3 Medium, 1 Low)
- Patch 4 ("ksmbd: use the full session key for AES-256 encrypti..."): 3
  potential issues (2 High, 1 Low)

Detailed reviews have been sent as separate replies to patches 1, 3, and
4.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230054300.2048=
91-1-nanx95726@gmail.com
