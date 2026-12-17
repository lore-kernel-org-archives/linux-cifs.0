Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517315;
	b=urXrWIj6SMK3+W2J5EfUre8v06TBgHiCGPSWWEX5+QDE0I9nBfgOwT+DMYYx94xhS5EB
	 SFbNLWAHU9PDdpa/ohMl152qsMsvuIxbBZe22MjgouaEriOfAxmuYVX1T5txywqdpPo1b
	 Z9a2FDavUhXaJRuGphNCJGvgx/VrfiGoE6FeGroIsBaCU/XkSEl+NTV/b2GnjQxrvC7Vz
	 jGfnsrjSONyYj/WF1EfViazGk9svF38NO1uXVuusvmYONuuC4wdYmDD6fBV1WQ4goPdFT
	 Rk4qYvXQ+kF4QdIrNTUI59ibxqXjGSULqi6NReALyE/4KWKY/VdarmR0sSvKBTECApQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=42+FUUPe26e22y7gPzA+ieL5bZfdUK4F62czZmVqMBo=;
	b=gzveh0DWF1MDxLwUJAm3ifv37KlCLqKgKRHtnrJ2tkHY5VOreMh1ndHHVsWS7sFR2FxW
	 bbLiGiwyD7l9ykciL/vW4HDo729t7zL4RE9+pxQw/Z+A9d8sLAhebNskldTMl8nc4fK2C
	 lJacTgmugOmBriqPXv2RwGtGQep+LAH2vCkHBKdDQa5jSr1eo2xgf279LMiraX98zIQ6Q
	 WfCyB7biTzYHyXVGHdlfb/WZ/Ss5ohL/9wtSoa5lQkTFqQqRxmTAFi0vJQNg3eReFWdLW
	 37ljOb/sXYNjdQfrbdOdLvFWGd4wdmNkmoQFLrVGMuZXFTf8gnFERfVkqPi/eUm/wVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPCJoqmH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E435606A329
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 14:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPCJoqmH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 488EB1F01567;
	Thu, 17 Dec 2026 14:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517315;
	bh=42+FUUPe26e22y7gPzA+ieL5bZfdUK4F62czZmVqMBo=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SPCJoqmHDdZ5UxTIjwuv2utHcBs6dfACeCeblaNYEpPZz0NlJccaeZHVVwnyN1vCk
	 Byk3Y3eb5C7oEzKwCoCbWy1McQ6KBpkuRAmr7vMRpxuxEccoqFmQM1Pw5cjj0kN923
	 YhHnyzxT4Z54CGWd14rUrvICSFy2PGqMljYdS7tTpe9li94Y6L0+Upu6wduxCJU7fC
	 yAlgboD1u3LbMzhsc28CU2/hzMmdOh4ye4pDxW18DnrsbFNpI4psO6esIhQMkmzjs/
	 V0nmAup5wkkA/C6kniHcNVMBvPcwqBcxdxNxpVs+KJiIoFiIbRnwhhOyrBEf8izMkQ
	 3dmp0OCB/AYxw==
Message-ID: <sashiko-outbox-275479@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/3] ksmbd: use file credentials for writes and copy
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261217140223.337686-1-linkinjeon@kernel.org>
References: <20261217140223.337686-1-linkinjeon@kernel.org>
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
Date: Thu, 17 Dec 2026 14:21:54 +0000

Sashiko has finished reviewing this 3-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: use file credentials for writes and copy oper..."): 1
  potential issue (1 Medium)
- Patch 3 ("ksmbd: support SMB2 quotas through mountd"): 4 potential
  issues (3 Medium, 1 Low)

Detailed reviews have been sent as separate replies to patches 1 and 3.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217140223.3376=
86-1-linkinjeon@kernel.org
