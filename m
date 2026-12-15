Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367697;
	b=UYxfar3+bbenRSU5zbatGWq7/4M9Owp0eUdXXDTNmXWgKtbZDq4OwNMGSnZ0LmQ2kiqH
	 gjiGdiwFquckSNSFllPfnh4pztSVce3y3keaiCtnz4u0pJ1ltpdx06Yk12lj8zE57A7J9
	 Zg152+E2xJ2JaeXONvLxAP1jaW79U4w+P5KiuXwiFvPqcYzKZXRBiOUXvggQQGG39CAiP
	 oJfngSRQxNgX51DtWVFcUoZCfvTPMHtELyvZv8kWHr28q5nRRudNYtvunlMoPVyJCcoZm
	 HGxq+kD+R1ciagW456O1MfA9xlcDv0pGKbYnkBE6wVcsSm5Tb6ZWcKu2Ot1LQze3a2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367697;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mKjevdbF/59pO3TJXdpeNCA23FIS6lrkxTWEGaMZN4A=;
	b=z8w4ieTW9ykYK+9A6T9/rivtscuR6aXeNz5PlKCjjOP8RHPKSvSim1J0pQOx0n8iaDL+
	 3ZiVjEz4PIavz+ppvMyEquyzqRVlW/m5eqFSPr5c2ULNOSX3lkqZbxjtqLAmboTtDsHyD
	 DZkhj5Qmp69rwjY58FbDl8S6EzAV8fglvXtaavecXWllC26k/GuS9Wt5OqiY1cUHJNDeC
	 xh/N/6pmdCIIrhnJB1ErJ6b+RnA1Fz9touy30odfd4jqv54GRK1u6CdSYLHZxhXX+/6Nd
	 pd++wpyEs69JFYYwOu2mSYX/FNyakGCKcyfdC4m29i3hZgz+i3YjTzSUS+60pr2YWKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fp6QnLGk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B61606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 20:48:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fp6QnLGk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4EB1F00936;
	Tue, 15 Dec 2026 20:48:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367696;
	bh=mKjevdbF/59pO3TJXdpeNCA23FIS6lrkxTWEGaMZN4A=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fp6QnLGkoZAZyjdf6LjZawuKgyMflPMjVNQ/yv8tTpeuxJVaiOTO4oEX/37JP48sJ
	 9XYYKl5m1bGVuIyPHltcrQizFFFSbCpgaLTZp2qAotdFiaPQXg/zj4IwUftUyNjXvN
	 QP08v+qcm9PuPzWys/WDMC389o0LMy31BWXKutCUbi1c9ZVusO89q8TeNZi6gUzq5Z
	 SnTkHkS6KgMu4x/wbx/5FbEt+47DzlbSPGYqUOEb4vhLfssDDQPtNYPb+fNhI9GVa6
	 j7u5G8f3TNAE7n+dN0em2GgRthqg6JtjIb0J9S4yXkFLQMp4BhYSk02zDneSQGs5rn
	 uYa48b69mQzfA==
Message-ID: <sashiko-outbox-271446@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: fix use-after-free when reading
 /proc/fs/ksmbd/server
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261215203850.2196053-1-sashal@kernel.org>
References: <20261215203850.2196053-1-sashal@kernel.org>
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
Date: Tue, 15 Dec 2026 20:48:16 +0000

> Reading /proc/fs/ksmbd/server while ksmbd is reset or configured can
> print freed memory. proc_show_ksmbd_stats() prints the server string,
> netbios name and work group from server_conf.conf[] without a lock,
> while two paths free them. A reset frees all three: a write of "hard"
> to /sys/class/ksmbd-control/kill_server, a reset after the daemon stops
> answering heartbeats, or one after the transports fail to start. A
> startup request from the daemon frees the old string before it stores
> the new one, which matters when an earlier startup request failed after
> the strings were set. A reader that loaded a pointer just before the
> kfree() then reads freed memory in seq_printf().
>=20
> Reading the file needs root, the kill_server file is root only, and the
> startup request needs CAP_NET_ADMIN with the default
> CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN, so this is hit by a monitoring
> tool that reads the file while ksmbd is restarted or reset. With KASAN:
> [ ... ]
>=20
> Found while reading the code around a lockdep report from slockdep.
>=20
> Fixes: b38f99c1217a ("ksmbd: add procfs interface for runtime monitoring =
and statistics")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215203850.2196=
053-1-sashal@kernel.org?part=3D1
