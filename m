Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798076163;
	b=LYI5yl80OdIEJqAqTgrcMxAeDqkJVoQxQgSdPgntzrlIPxYBj8O7xDxu+Ta1HCJno6Od
	 O8xxjmOAyAqEWfUmeQCkqNAXl1L3Ph4W5UADQ0W//PNzTBcMNoH6mNe5ccEvqBOyIwLeH
	 CJUeS0UJVELIS3oCcDo45xnYR+T46/1PzmadpEyVe9+pXOHXI0oZXinlCr62Xyjj8S2Ay
	 HvYpyj14D5La7sFnuaJNukPQR5Sw+yZSOGEaiY3dCuGxU1eGeDQKS9KkvEl31RHX0eUWu
	 GXZ0tMWtuVuNwvgq+FKbl40APKCKCA5CfHMKDVo+jhla96lP9+3m/fVLw9ZpIJ/d1dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798076163;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6CvCV6qqzGL9HNJLeCon//Z2hza0ibSUo3hWUoT/ZbI=;
	b=dW6EBDbEtqmmfD7DnxnqNaosEFBVlzCujdRSH8CU6z7tYfIOsmwET2KxasRm7A/gp1JH
	 DTrZPFwIjs46b9txDjuWK1dS5VfFnf8TA5NiIlHDistBDMtYq6SxeaIbw+J0/NuHqVQQC
	 o7F4WoWjJa8T0UoMqRWT26YdttFNCroib466xyZyQSpI3gn6oTM+fHJo9WoRGLc6qdlsS
	 dPjoNxP95yfsUFcH413gZGxVFuH2xB2FOA0WfAfvNWfUUY0KaIosyg6EAL8Rue8dVrMXI
	 DNpKwVhpEuk6MoiPQpF9gxHSMs8Fqc/xlgo+56Tg0GMTfDXqCOd0XIcL8QK1P94x3Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQaKApDS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1232606A6A1
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hQaKApDS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C751F000DA;
	Thu, 24 Dec 2026 01:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798076162;
	bh=6CvCV6qqzGL9HNJLeCon//Z2hza0ibSUo3hWUoT/ZbI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hQaKApDSfc4iOBl70j/kI8Y6zx3LdEJsqS0t+aecdgGJelbNnOhrRavhl/uI+Qa08
	 85lVwqYpBUNnQh4SM3CC0MgX7dV/2noupUyCmCDeNECRoJNACBqKne+Wuas6/QGfMM
	 faAS8H09FuLDDD8Bs2ZUsDjVVObQ1JlYN+Kx6yliydvjBF9Bb2Jgr3rPaD/PznGB7k
	 aGLsldnTJAsS4jFmCsNbl8v2XDFZpRUWaDcoCz1eFVRwtVudKcWuUcp5zUPqOReNuL
	 sOAaudsDma0O/OkvgEg0uufS7HpB4jmkU8HJVbLcdwrl12FRW1jOsWCtiXuV6G+c+v
	 x2EFIu20PDD9A==
Message-ID: <sashiko-outbox-286719@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/2] ksmbd: require FILE_WRITE_DATA to fill holes
 when clearing sparse
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yonghun Shin" <choam2426@78researchlab.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224012020.792-1-choam2426@78researchlab.com>
References: <20261224012020.792-1-choam2426@78researchlab.com>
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
Date: Thu, 24 Dec 2026 01:36:02 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: do not move the file position when clearing s..."): 5
  potential issues (1 High, 4 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224012020.792-=
1-choam2426@78researchlab.com
