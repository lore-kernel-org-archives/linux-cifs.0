Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099613;
	b=OvIUsSbHugYambcjfLSYBQiEKx1IYigMKhDIDVZJYmqO5UAOqAh9gBfEpsFjOEBUC1xG
	 AVkgdgU6Gx5WP2YcLsnLEPkAHS16P7viZZuiRUDv4D25arm9J6hKFJADP+D2CbV84Cn+r
	 ToOFrV4wkU+Co3rcPi3xvTQRK1cHDRm9g41h18uyfls3yj8cMOm0/WokTr49daTXOVvWX
	 pFJKcQB983SGG2a2cL1Q6jAId6Dch1X7gJtqhTtlZyq5f8zBYXhazQJm8puut/GQwm94B
	 YfHxLWWk6Qweuti/rF1lvdhaTnBgdUbjYyHztWR7+JbKPT7zsL+ZRTKgCJBX2nG6VEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099613;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=twue5jQG/xFt4AvwKo7ToJ2M4uqlZwsKGxHvTp04ZHk=;
	b=iAWqpQp8xmSZqp69qYTDVv32NA/Ke1jH1WHgCTxzoq4L9mOSbNnf6eYiXVm+a2WKzSUM
	 2/nLd7/v1ykDGl8zmrPcRwigUcdfy2hwbrOJ0ldWgakgQ1zjOpyVjlJyYdofcMIobARHL
	 u/zSJjp93kpPyE6PPrnfvHfH7laXA1jo5cHJwcm5TejZmnlRF/IDX7wF7fZhNU8dpE4Xx
	 wHWkCzsWtNG/yd5KLwhwwP0cFzW0lY5ForodYaEiJHH7Xtx7ip6fT2unG46XCsQvLFbHe
	 VjsMTaGxh3mYV5ZJFrNFOkP2AGk4Pdfx1HcHzIuXh6IQPJEMzkVZE43RQapbKCJ244g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7eQ6cIt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0E7C606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:20:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q7eQ6cIt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38B0C1F00936;
	Sat, 12 Dec 2026 18:20:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797099613;
	bh=twue5jQG/xFt4AvwKo7ToJ2M4uqlZwsKGxHvTp04ZHk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Q7eQ6cItTBsDC1usJB/mXf0jTCCiBR5Y8OD/nLonlaBvtRPW1BBEszca6LNckUR8x
	 F7UwSLLRECZpf0PrHRM/VTI+3MHgPeeOfG4zRjWJH6TSTFfcckrApD5u9CgTF98U58
	 BJiwihUswdrVaIB9cbhnndZPvk1mXW97xsLcJTaU4kYitTfcIh1P+uOE4eimd40ufQ
	 2amt/Ndg9pZA1rITUca4irA96hbK5+H/Zy76bDpxBqqcVCpmaSFjYtsXi7TgUJptH2
	 8AMh4LX2FXJMEl/ZsqwzWYtRPqDSx9pd8Jsj/xBIHyeYGaVr+0o0iFZjXfu02sKtp2
	 mqtjhz313bDuA==
Message-ID: <sashiko-outbox-265865@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.6.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Seong Hyeon" <ihopenre@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261212180747.46456-1-ihopenre@gmail.com>
References: <20261212180747.46456-1-ihopenre@gmail.com>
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
Date: Sat, 12 Dec 2026 18:20:12 +0000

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
.6.y. In 6.6 the disconnect body is open-coded in ksmbd_tree_conn_disconnec=
t(). ]
> Assisted-by: Claude:claude-opus-5-5
> Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212180747.4645=
6-1-ihopenre@gmail.com?part=3D1
