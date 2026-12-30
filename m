Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647895;
	b=wY5Um6Mm2kX2Ri/SRT/AYkrbrRXwQPlmf7X3JZqExSKLNNbDtYx5l8z6WuIrKpW6C86h
	 I7Wfnf6yZ2RjdYPvMxeIR37TRlzHglhqcSuBbGI9DA7PLiK0sM2AkGtbWdO9sPNggyaLh
	 uYeX0pmiLRwqT2PySY3T0afRV+LvyRt19PH+P056gUlSyf3pgP+q3edes449+E7ZroqAV
	 b3/CkQSOLZ3lCwgtr2cowHOUXqL9B7IAczjGvYdZUUsODBYtZmUyR5OnPpI6J2FOHUDcs
	 ka1b9OAz/zVm9uVcS1GQPs981IHYv1mHTe7QkXyU/attUROdO/3E1VaovpknP7E8F8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647895;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AYP79mH5+DLNIlMkyjk9zpZqzAiI5unsrWzueHpscww=;
	b=JC5aldfgQV1QO91QN2ahkYDTum3zSsgXJaOkqiktXCtQzEZflkdh64wjCE5+BJJpH6a0
	 LzU2x5xpGtrddC8V3cmuSBq8ydkB2+Hy6yh7qxpLM9QGET//VTwVlo9dirgzkSNMdUmIv
	 NLB9Nee50zccAHaW2lHYm6BbFdk/8Cw1oORcL8z83D+vqS8PbpaNN/fxbQ7CiUPHIikwQ
	 1fmZbBED2CcOvhgL9WKQCM+blmJI6jBjtZk0ARhstUUNDV1/AkRnn69FZ/LDcMvveVlri
	 npN5UWqoiWcojpRsamh5ETdZn+XHM7V8wkkGADJ3CRjEVY0mExAdnaBaugrOhwaYsYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeJxMpw7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78233606A683
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 16:24:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeJxMpw7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 058EA1F000D9;
	Wed, 30 Dec 2026 16:24:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647895;
	bh=AYP79mH5+DLNIlMkyjk9zpZqzAiI5unsrWzueHpscww=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UeJxMpw7MA3cou8iegGJH48hlR+3O1yBhrjp8aR3aA4gfpV3TXGx58wUT7cAEqIpF
	 3uU03gO8/g0q9X2xcWrKe0UW/Nok344X4jjLc78GbAibiOQRpzYY89gdLpdpGIPpFa
	 dtfF7CRCpsFoCPnBVOMxcF597jV1awyxXwBvkZRL7cC8/q0f8KCLJSZQnXqZ/WlcJ8
	 AoTAWRLUfDxbh8sQ0WXOZ4KWOEyAAUnNEGG6pwyBpL1A6zpXIb0/WuEtuAHGJxmh+h
	 Rqu/c5AcXzx4YfN3nKVQHZIZhTN91PEIW3XQgfN9hUTsyeuCgvOKpEMzq2X/mVaIE8
	 xN1Nc+mxE2udA==
Message-ID: <sashiko-outbox-293062@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: honour write-through for a named stream
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261230161508.774554-1-icb@fastmail.org>
References: <20261230161508.774554-1-icb@fastmail.org>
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
Date: Wed, 30 Dec 2026 16:24:54 +0000

> A write to a named stream ignores SMB2_WRITEFLAG_WRITE_THROUGH. The data
> can be lost in a crash after the client was told that it is on the disk.
>=20
> A stream is stored in an xattr, so its data is part of the metadata of the
> file. Sync that, but not the data of the file itself, which the client did
> not write. If the sync fails, so does the write. Directories of file
> systems that have no fsync for them are not synced.
>=20
> Fixes: f44158485826 ("cifsd: add file operations")
> Cc: stable@vger.kernel.org
> Signed-off-by: Ian Bridges <icb@fastmail.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230161508.7745=
54-1-icb@fastmail.org?part=3D1
