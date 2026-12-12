Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099836;
	b=GdfZFLef59kEv1/OODwDR2VpDEaL7ZfMtVAEH3lkxJ4gMddiME54ibXFiv55dkZdEnWT
	 r6ap2kQKWhmxq6z7kmoTXZjDsT6vJMgt8Nb89SWJ/eoyxQI0+MUY+BrYi6Hb1/kea1FR1
	 H3hKDpb1vY75+ii1oSC7bH7Sj9v/Y25E5zpREF/h+LbvZJ8kyJ6+ORXbd9Xh0Ob6GrSlf
	 WwIubjnZXtZU7BQrJThlE5EL5mglFMhiR0N2BC7gi2DtmL9Hb/budoh3qtb/6akZrysuS
	 h0zWaQjDVaLdCvgGdvBbqJ/Gz4tGGgdcUcrvrz/jMBMknM2ZfdOs9YrfsxTNWEFwNKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099836;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aLi7MyVwfxk33G99ZtO+qmdwowvppRlkBZFS5SS4Jd0=;
	b=LgeWCgZqV7vEl2eM6/vAinYHcNRD9W4REIJ/5R+LJOeieu1BhDB1CBQpdxZj/YHYgevM
	 TRQZWWz8WETM9iU9+2IQBjla8scKofXQk5zQgDAaxW8bYVPBwW3Vsr/0kFE9972ovP3m/
	 KzCqCbWjqzJ57kAaZjqVpjNbMgfCrdxcwPZ+kZuOx+VMr3Qir199jnsyx7FgoCnoptAQu
	 v7SmEds4yMWAYRBLhqS0WcsnZLou8ZpBGo18tkHQcuWeZW349g4XpgImXnZjUerpMmNFf
	 SXjH/NUf2ipw4/ID2KcjKr+jTC0EIR+04KrD51DnmYA3OZ7OVqX2vEOKrgvo/se+T5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egqGPQgp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB11606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:23:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=egqGPQgp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E92871F01562;
	Sat, 12 Dec 2026 18:23:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099836;
	bh=aLi7MyVwfxk33G99ZtO+qmdwowvppRlkBZFS5SS4Jd0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=egqGPQgpXcTFcl0ectZok+acbapGyyyVL0Ys45xZ8XTHBqc1F/CDnKNM3W7b3Eck+
	 Uf5IUrkTqKFZ6nkFkg0KtgiT6knHZdSpayn38y/YXih/oHPAu6KPG+Ags6at8zWp9D
	 U2ZuoW4MWkanR/1m/8gnDX8TIVF3moUYGR0OJwX1KXqcYO6yA3oz3b2jkrUYwfc3ak
	 O7oiWhR54bO9FZdAtuFX9a5Evx55j1eo0DfA47uDWsldsKlbpimx/ThSa5vjSpr9Y5
	 u1eATUiIw8OeMWUrrT5v9Idhz6IaTK39pIESP2Vkx1iWyXr07V/SI+P+M9MnR3MPEg
	 xH9zAjOmUa83w==
Message-ID: <sashiko-outbox-265872@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] smb: client: fix UAF and buffer leak in
 cifs_check_trans2() for malformed secondary T2
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212181723.59132-1-ihopenre@gmail.com>
References: <20261212181723.59132-1-ihopenre@gmail.com>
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
Date: Sat, 12 Dec 2026 18:23:55 +0000

> From: Frank Sorenson <sorenson@redhat.com>
>=20
> commit 730d0bb19507b9e19c2fe5343109ac618e2fbce5 upstream.
>=20
> When a valid primary TRANSACT2 response has been received (mid->resp_buf
> set, mid->multiRsp true) and a subsequent secondary response causes
> cifs_check_trans2() to return false -- either because the SMB header is
> invalid (malformed !=3D 0) or because check2ndT2() rejects the PDU --
> handle_mid() overwrites mid->resp_buf with the new buffer (leaking the
> primary buffer) and, because mid->multiRsp is set, skips the
> server->smallbuf/bigbuf NULL-out.  When the user thread frees
> mid->resp_buf, server->smallbuf or server->bigbuf is left dangling; the
> demux thread reuses it for the next packet, resulting in a use-after-free.
>=20
> Combine both early-exit conditions and, when mid->multiRsp is already
> set, abort the pending transaction inline: set multiEnd, call
> dequeue_mid() with malformed=3Dtrue, and return true so handle_mid() exits
> without touching mid->resp_buf or the server buffer pointers.
>=20
> Fixes: 316cf94a910f ("CIFS: Move trans2 processing to ops struct")
> Cc: stable@vger.kernel.org # cifs_check_trans2() is in smb1ops.c on kerne=
ls < 7.0
> Signed-off-by: Frank Sorenson <sorenson@redhat.com>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> Signed-off-by: Paulo Alcantara <pc@manguebit.org>
> [ Backport: cifs_check_trans2() lives in smb1ops.c before the SMB1 split,=
 and dequeue_mid() takes (mid, malformed). ]
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212181723.5913=
2-1-ihopenre@gmail.com?part=3D1
