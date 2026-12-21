Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797860577;
	b=R3gx9fJSmaVGghFzLmMev/CB7ARaoD9ZayTX2sXIOQdeS9CtJZ8jFGOS2JqBorBvqwoN
	 jJdag4T/PFTPLuH05DfCCruh9sod0WDdo5sa5NSWLpN0XksrsK7WZvrndPqeuvtLmpfVX
	 JtgfTKr7VKLV6uPZwMiPvwEyRsT/57JQaL3tRZERbVJEGwNxncc8s7QotDCVK6ApSw8qN
	 ncVBEfijIdQYkoMF3iLpdPZ4JUXt/JaaPgEQTrZSgYRVrXbfzvqvPXuRJ4YXc9dir3zyB
	 TqzX0wKY/ZfLC4veMLVLZ0+PSBBF4Z/kCCb2F2vcenT3EPbN1QSjWPvSRImpd26JCQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797860577;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=U1KAr3cVPhnCE3pAFIUt6RmXglFHRRxUIpXbnYzXCwk=;
	b=U7o2YnTxER9Rn6H+2oVD1mNmevFKwpEAIduby3dvRGOa6hwhcxQu+6bf6aJfzMHZvfU6
	 cRQUTRLZ+ChB5h37hmU/h3Nji4VPRaWLHO+7scuKZjZ3TkNW6vbGEpaQvWtXkelLJkvNc
	 xx8DEe8JbDnusUwzqvCC9zEsc41QRZ/bNYinxEOIWiyu2Pjzgl9pQWqM9hlr5h0oFVzJR
	 yLlTh8Hrm2wT7OIOk/qVjgzDfdj0Gd9kcJ6Nks8H/ZfMlNYbIP+zIM4or3HRIkvTqZp6F
	 J3IDbrWSdSXh6wSp3PsLFGMsGBmOFr961Mt7W0SJWuHPakN5SJRK+ERLdLcXCfHbIkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFL4UJjb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1104E606A31A
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 13:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UFL4UJjb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E8871F000D9;
	Mon, 21 Dec 2026 13:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797860576;
	bh=U1KAr3cVPhnCE3pAFIUt6RmXglFHRRxUIpXbnYzXCwk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=UFL4UJjbcBTBXED0b97bsNhs3QAKjHCtrwdUv4EoMrfZc1m1k1b3Q2MjQFzbeejUv
	 DGI5uieAlDG8jT29Rb0TNB7eip0wQJ2d7fgtIml6xoiiJe1ZfIHPDFm3O6as+zExtQ
	 eUFJ6s+jmicp56Fzi4OhnVoacIeT+nb2XKOStGd9PvPvcyxcpFRxIX5kW1pu92hfmh
	 1XShfGIDAPOvRqMWFGtPIczr5+vJgeBzsBeSi7GnxhiT9mHuTn2ipOrpteVeqzP21S
	 PRMyXaMrSltuK7Ll1AZrxldQ8x6/GQxFxoJSuHH5XJDsdjGgia4/7YR5qzUDkxs/bO
	 QGi53c6VQOCMQ==
Message-ID: <sashiko-outbox-281731@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v8] ksmbd: build a response when the connection state
 stops a request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Claesson" <andreas@aclaesson.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221-ksmbd-conn-state-rsp-v8-1-a9e23753d541@aclaesson.com>
References: <20261221-ksmbd-conn-state-rsp-v8-1-a9e23753d541@aclaesson.com>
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
Date: Mon, 21 Dec 2026 13:42:56 +0000

> From: Andreas Claesson <andreas@aclaesson.com>
>=20
> __process_request() does not run a request when the connection is
> exiting or needs to reconnect. check_conn_state() then writes
> STATUS_CONNECTION_DISCONNECTED at the start of the response buffer,
> through a struct smb_hdr, which is the SMB1 header, and
> __process_request() returns SERVER_HANDLER_CONTINUE, so
> __handle_ksmbd_work() goes on to set the credits and to decide whether
> to sign the response.
>=20
> Since commit e2b76ab8b5c9 ("ksmbd: add support for read compound") a
> response is only sent if it is pinned with ksmbd_iov_pin_rsp(), and
> check_conn_state() does not pin one.
>=20
> For a single request nothing is sent. On a session that does not
> [ ... ]
> is_chained_smb2_message() into smb2_end_compound_rsp(), so that it can
> be used here before signing.
>=20
> Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
> Signed-off-by: Andreas Claesson <andreas@aclaesson.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-ksmbd-conn=
-state-rsp-v8-1-a9e23753d541@aclaesson.com?part=3D1
