Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427325;
	b=shucUqUatywVnGoSPLVFhiDrEV5gd7Bv9Nvsu06wwjNNtu9e+c5F2iscC+hkdhCtcq9a
	 IdmJ90+5IONnCNuOax3lVnP4mQ/xyiNHNT2XPdVuNrjhqfAG7rjKIrbqyGin471Pjo6e6
	 9RtewUZR3W1c5BsPQEiDOBsvsPiRzSg7XZo6vht9/pHeEz5v7ihlKrFJ6QmEXp8zMfebA
	 L7qYBRA+xuuWt8h0ffF8UA5aGyrFwF/Dtotr1Zwq3VEwWyVOGSoD4l5tvXr7N+G8lwOVk
	 PRXodXLBQFnKuvEMXfnu3N9aZyaP4KjlTaZ+XBJWklszdtCirrV6ZcfkJlIzvVGncYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427325;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GER3jxkguHAwXstJbI7z/yLF1GxfUQFPXDd17CbtkG0=;
	b=j1tZMEsfVcSDDSa4qnXF/xrIY9VdytEoT8kj0EtyvGSZOR3IJDHhGasmpXD/m3fa/OKR
	 SQAXmEcgkcZViSXYmlVkUZt7zH1Aq/A/uAamNTCofwwxV92e5w+Yk4F+aX1862CXpR1v0
	 UuBzPBnGV9zcEgKEhXciJNj62W6NYHu4D3YYPZRhiXTf7c8JFlwda+99vOTG2dom4HZpn
	 uwrJmnUSsOejyKF9SRvycAoSw7CBT+YUT3GqO5IFS7P3Lg1C4ht8Z890jhHJhCgeqc4wq
	 IPxMn0OaWHY1R6kUAiy3yffHuyItPmKYBD3rckrAY32xyy7LdaXqik6KKzr/cmxp32A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqNmyFku;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB6B2606A322
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 13:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cqNmyFku
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 656CA1F00936;
	Wed, 16 Dec 2026 13:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797427325;
	bh=GER3jxkguHAwXstJbI7z/yLF1GxfUQFPXDd17CbtkG0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cqNmyFkuKVLUUV2jAEUN/T2yNYVHrYv9dxVLF1TQ768vUFm6t9oNz/wXu8vqRj92d
	 /HesluSMLV3iVI1si2TI4fUwvpcRKa/DFyKnbxHobErdstwb1nq8HHKCUIRfW+XaCO
	 0ZaD1xqV1hipGABeGwl5Fv19WUwO5wJtswx3X9Bp2RExnkHcaMGvJWdznYk+oElw2L
	 V8feKx0vuuu8H+NXgx6aLnZnSg3a9IPEX8smhaC8HUkHkEsV2EYI1IVFjtudbgVBZD
	 dKSAOyk6atRxnZ34LtQv6S5OPwqEqeDeNm8qS53V/iWX5Z462ebdB3RIT5e7dvpDP2
	 XWctn58WpA1ZA==
Message-ID: <sashiko-outbox-273064@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: statically initialize ipc_timer_work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261216131126.53330-1-linkinjeon@kernel.org>
References: <20261216131126.53330-1-linkinjeon@kernel.org>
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
Date: Wed, 16 Dec 2026 13:22:04 +0000

> ksmbd_server_init() registers the ksmbd-control class before calling
> ksmbd_ipc_init(). Write of "hard" to the kill_server attribute can
> therefore reach ksmbd_ipc_soft_reset() before ipc_timer_work has been
> initialized. Calling cancel_delayed_work_sync() on it then triggers
> a warning in __flush_work() because the work function is NULL.
>=20
> Use DECLARE_DELAYED_WORK() to initialize ipc_timer_work before the
> kill_server attribute becomes visible.
>=20
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216131126.5333=
0-1-linkinjeon@kernel.org?part=3D1
