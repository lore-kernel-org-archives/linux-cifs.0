Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798692837;
	b=sbloTYDuZ7kOLRQvLqeyYIuG1U7mylm1cSdImGMtoIqQb6gfGwJ2e9SeAZt4XkzoqaVc
	 F64hvtJaWzZrdSB2RNMt64w1Zk8zhTiS+iypVUDK3VlLRwyTmoWQsSGMW+s/JydeU+kN3
	 k45J/Zj0sTlUSlALx++C0dN/DN/quHIP97Jg9KmvQ+943Pat5gnU81J26VzMqmIkyV36L
	 o6kLgWk+IaKcmP5wzikjeeKGGdfpqC1ljP6+Z6Omtlg0Klk4bfrn3lrCT49fpF5v73Ng0
	 socGPqjvsng0S3bMPoVCmOInDz4hULXzdjpjyIPyrQLgTD/yMCruOGJzA4HMuh9P97g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798692837;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=aRA/h/hWdAYw7czM3RCiPtVMarEasWDRwnM8loM/Hq4=;
	b=EqD046x+o5gsS90VMcUQBv9TYSvSvt2tJH2SAd9acixUypOFKHYbbI1sQsdc5ksVLu1B
	 Obtu15WjA8A2s1pelo696RHpQtECu3GVr708lqEqfw9Gi6LRZDxc+FT81Od0zZSZhpHuq
	 Q4X4BJ13i1eELXcoB8xVGCQvdSxpd0kU06LrnkCOLdfpHe8NdGdP3loK3OSvxFk1wGwCr
	 MFlBoLA/EOsl/rC3D2du0IGJQgDtOtHf81HSnZUetaPPw+38ubjEggmNQIi1X7RKkevKU
	 YQViZQ1mJ7HY7JS3Jq2Ry8gWWZ1wobTpL2ieJLtOvxbET3H1dxu+y5Qd9jpmnCdWMgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RI1bdF++;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB617606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 04:53:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RI1bdF++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7FDE11F000DA;
	Thu, 31 Dec 2026 04:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798692836;
	bh=aRA/h/hWdAYw7czM3RCiPtVMarEasWDRwnM8loM/Hq4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RI1bdF++pxsqf9HtcR9ClQAWkOA6oYP7BbFMmAAXUWnMTZsu/ljE9tItE1XAGI24/
	 WnO1nh4xurJOS6PN5ct/H1HykLwQMMsHiM0yrs7i5t79xL6g2sMq32GM09UvgCJIyX
	 AAW88liraok9yrUBg4Ok6OLTVN7ZUwT7nJwbiGFHwh8jATU+Uqu+G9zTAeMdLhgEFO
	 TJ0c8DWGQGHVSKbmpFqiJqz6UUb3HDcBTcw0KS00Qmndsb0VKC0FyvuQRoTxEL5ard
	 XjXRJH99FWbBEGKerTJNK3nP1ysHHd1mqR+9rCgQ/HJdNVvny2kIgvFZS80+pmk8pb
	 ani4vETH8jYFA==
Message-ID: <sashiko-outbox-293591@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: pass the client address to userspace again
Reply-To: sashiko-reviews@lists.linux.dev
To: "Rosen Penev" <rosenp@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261231044723.429369-1-rosenp@gmail.com>
References: <20261231044723.429369-1-rosenp@gmail.com>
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
Date: Thu, 31 Dec 2026 04:53:56 +0000

> ksmbd passes the address of the client to ksmbd.mountd in the tree connect
> request, so that it can check "hosts allow" and "hosts deny" of the share.
>=20
> Commit 5da92a251e41 ("ksmbd: make ksmbd thread names distinct by client
> IP") removed the kernel_getpeername() call which stored that address in
> conn->peer_addr, but ksmbd_tree_conn_connect() still uses it. It is now a=
ll
> zeroes, so userspace gets "(einval)" from "%pIS" instead of an address, a=
nd
> KSMBD_TREE_CONN_FLAG_REQUEST_IPV6 is never set.
>=20
> Released versions of ksmbd-tools ignore both parameters. With support for
> them added, access to every share using either one is denied, as the clie=
nt
> can't be identified.
>=20
> Set peer_addr along with the other copies of the address when the
> transport is allocated. Unlike kernel_getpeername(), this can't fail.
>=20
> Tested with User-Mode Linux, by mounting shares over loopback from
> different IPv4 and IPv6 source addresses, with ksmbd-tools patched to
> support the parameters. Without this change, no client can access a share
> with either parameter. With it, only the intended clients can.
>=20
> Fixes: 5da92a251e41 ("ksmbd: make ksmbd thread names distinct by client I=
P")
> Cc: stable@vger.kernel.org
> Signed-off-by: Rosen Penev <rosenp@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261231044723.4293=
69-1-rosenp@gmail.com?part=3D1
