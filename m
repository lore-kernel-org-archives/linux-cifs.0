Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099726;
	b=dHMl2brFPxuMDdKopxgK/y7Jb/Zf+3dgItnsAhwPr/P1WlF5lEGZZMocHahuXhMpyz1B
	 W8LrSO7ENCcVBXX0Xyr1/I1vvqBWkfKPGQQGswHU1QmV9EG4mDGZXL8Sib+VBhr/FkZ4N
	 XhlLa5NFRjMQgm01O/JAtyduRAwfk324LmofzW8BPLGuHrHBKAgEaofMskumG7lYKYzwr
	 ofXcO68VgbXvEHD8pURxcSPKjN7Sl/QWRY/+QFctdQOqb4B32Tkbdto02UAGaIZRvg5Db
	 coHgZS55V5G2P9PEnfnvWtFIkr+gFFaWKChuOZSyqmYTCT/oR2IrudfQ6lxMm20UvWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Oq41zst85HQYyNd2Swbgn9GcVe5FXA9XEcVjHgr+nKQ=;
	b=gG5bSy3o3be4UKCqf1pQKacf2BNGc0TPMgdeFWEZfV1rrTn1lwKfbeErX0ZFptg6T9+N
	 nUfpMYBvIXLYF5SojNPyfmsJwz8eHXFaPh38tKeNaVPvFvxTyISZTzlmUXyTYQzLUHc2d
	 a5A3QU95dslMf2tWC+NNJTQ96GLCg8qZ+C6T/CZO3jYYfDd3E2IvR0UYfxEnnaqKOw11G
	 YGNTiXfmlUFgj/YeHpD04xeSySM0hLI//YBkIDpg/O4WXbLCm9t2rwJ+9VldgfFz41Hag
	 SCl8syBN7jefxnwRviqDRUABbvukY0isRCRR+P54mFx3dJXZgy6+tBZQA4pIyOnA2vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8qst4GT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BBE3606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:22:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8qst4GT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF0811F00936;
	Sat, 12 Dec 2026 18:22:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099726;
	bh=Oq41zst85HQYyNd2Swbgn9GcVe5FXA9XEcVjHgr+nKQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=f8qst4GTUz8kUsbgWmy7sYq8A5Kda2FXEtDja8jIi0JnocP/epb35XYA+D5vg/8Sd
	 X6mIwCnVq4r7/0RgB7HL2HqlwxXRdUgs7tpG9Nny5GmokaUeCeELzrE982HUypTCTP
	 Yb4Yl0xY8jtv+7Jnpkz+9jryFIcGjWuh5xBgBNyCo2/xamJDf8K1ERvpsV/Gdkf+HO
	 P126DlPF6BVEJM0PbXMrcDqmwwa9Tkl4TV0H6UoVD9szSPHNSgm5rpcj4Sg1pTGNUw
	 iXf94vgAEtpzOmAQ0iLq6H7s9qdQ+zdqsMeouns5/Q2WytnHo+mnsGilnDrxWHSQoK
	 SrCXf1MFXcT1g==
Message-ID: <sashiko-outbox-265866@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] ksmbd: fix share_conf UAF in tree_conn
 disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212181202.47467-1-ihopenre@gmail.com>
References: <20261212181202.47467-1-ihopenre@gmail.com>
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
Date: Sat, 12 Dec 2026 18:22:05 +0000

> From: Nicholas Carlini <nicholas@carlini.com>
>=20
> commit 5258572aa5fd5a7ed01b123b28241e0281b6fb9b upstream.
>=20
> __ksmbd_tree_conn_disconnect() drops the share_conf reference before
> checking tree_conn->refcount. When someone uses SMB3 multichannel and
> binds two connections to one session, a SESSION_LOGOFF on connection A
> calls ksmbd_conn_wait_idle(conn) which only drains connection A's
> request counter, not connection B's. This means there's a race condition:
> requests already dispatched on connection B hold tree_conn references via
> work->tcon. The disconnect path frees share_conf while those requests
> are still walking work->tcon->share_conf, causing a use-after-free.
>=20
> This fix combines the share_conf put with the tree_conn free so it
> only happens when the last reference is dropped.
>=20
> Fixes: b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put=
 under concurrency")
> Signed-off-by: Nicholas Carlini <nicholas@carlini.com>
> Acked-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Steve French <stfrench@microsoft.com>
> [ Backport: drop the ksmbd_counter_dec() context that does not exist in 6=
.18.y. ]
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212181202.4746=
7-1-ihopenre@gmail.com?part=3D1
