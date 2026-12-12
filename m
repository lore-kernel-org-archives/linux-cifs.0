Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099786;
	b=AiueBGgYkzhqcJ1BlMvxVUuvQJ2LJrbHhQL2NfCm5KEB9KELwCqeygAsO+kb95OgsalW
	 6Ry52FrEPyOoQDzv7Z7/nJPiIbL7NGghz0Q+RFMk7txyoeeGEQGCIAb5+jEVRnrMEqixf
	 uS6vaqRIEFQ779T51lVc/FMMjDeIvKAawtY/U7gdF1uI1eq6HxykIHQGe0FG12RVt99Mr
	 b12gsxvOegUGhUx0f4PxQNO9qUdgzYVtVLdBsZ9KmgPh9q+Jf8HdjQqBPOO4+aOQtCGXs
	 CYAOi4XINbqRQsl/eqEMbzxZHyDnnVlCer3C76yz9ML9XAhX/qzVKqrNSD0UpIFO/gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099786;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TPvMnwBhQywcGTZ/IbbH5S4YIf3I2Rmy5q/hr4frAgA=;
	b=X+rt66tU/Lz2+jfdtMW2ACrIhPNazXpxR8DIeqy0DfEeySrNTPDevzV62T8AOYyFXism
	 JLJzdARISBbR6HYqPt9rk5b6I6bz2Jo7Mh7NcE8wJeKQ8iXYupSkT0awvez7NGamWAnBP
	 d+XiGDunPo3rxuFi82diS/W713bBcxfr3FqQtio8xWm1jij49pr6eoS2Q0FGZF71cNUCy
	 3UFJgLSnYRdu9u1iPzKteuyFMIw/kGKrkdMIHLd4uakHrqdEwlIY3RT5xJwzK7yPOaw8s
	 eZy94Pq4skfVMzuLcHRcxDBld3yF9P+zk5649YYwHkci6hDNyqbhyxy+iMnk0u9Asmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itWbVFVr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12967606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:23:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=itWbVFVr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95E921F00936;
	Sat, 12 Dec 2026 18:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099785;
	bh=TPvMnwBhQywcGTZ/IbbH5S4YIf3I2Rmy5q/hr4frAgA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=itWbVFVrJAo7cAQmHI+LAgrzJvVAO72cXhX7uUW83+md48Y73gCZyDuP1IrtxwdZm
	 qgaja94GfOHzYKJwR329v++7qR6yVviBM/SYYwmEltFMVhplXwaN6+B9HJ/yK7Bhif
	 +qYWsc6hsQKWRUCm6nC7q5wWexr96fVOL4uTEliMD6BMuT7p5S9bq/sv0ZEk5geCVH
	 88LkPSaw04S6sXfmYg5kLbsVskpSPq1pC31ZlSDoTfUtWjctpIRFmI3xJamRdU60pt
	 Abhw74qKKtQn+dhx4ogoYPOFF/x5cZcmTh0xuI/WNqCkVX84ZZdXQbQrGqrQlg3Sut
	 TVRBWJtStHB7g==
Message-ID: <sashiko-outbox-265869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] ksmbd: fix share_conf UAF in tree_conn
 disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212181809.59240-1-ihopenre@gmail.com>
References: <20261212181809.59240-1-ihopenre@gmail.com>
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
Date: Sat, 12 Dec 2026 18:23:05 +0000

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
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212181809.5924=
0-1-ihopenre@gmail.com?part=3D1
