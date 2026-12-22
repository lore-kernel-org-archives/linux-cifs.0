Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908991;
	b=nPr4wRofQjANArtxlwJPn2ccR1nUMPVEZLSYvT9ZzJzxJRBeUSrbx9YSCPhVKyB8wHES
	 5vGnN7qHjo6CATcB+L4iSy3NgG+2ZtI39vz0ugUAsN3SzJom8Ltumk7vv9LMlpqxmy5vT
	 UscO9eABdAxm4IQbpH3dte4X/JFg1X4uYcsDWvaU6oaDTlczotvGe5RpgRlRlnv2mzcm9
	 s8joK7SfsAEglXyJQ8VXV2nvZwvCIUijHAhVX44fiFOoA//BVMt2lmy270IDL++1IIa2W
	 3q8hzpu1OuQ2nff7FXUn9iQ+wEjLEEzeh8fntU94F8B95V/mYQ5RA70dimMZSzgvhZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908991;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=lEUiOtSlFdMEI8nrKeBKdHPrr527ZPkoe/AezoFILb0=;
	b=L7acmu83nSZwNl9OVr83nrAZjl1djg+4jcutaLHCkpSIughngERHoNofvEJNQ1NmcLDW
	 uRZHcQwzyrmhOzWh5A33dZTDhMaVuO0p6fYTPhD64/kJJ07zrOYcN3quYIncjQU7jmz2C
	 WTV2ynu2wjkuk0XDH4DGQY/myshKLvV79PY46OCMKrCrL4FhWPg8bY7WCLGT/1aUNAfy5
	 0ZI6rK7zbiVqthxHBU4qKM92O2yjYPB5oMfRI4iMWQPqcfA6f2C/twm5L94TQfksUCg2c
	 r4zApD5eHEX7yGsY61UD93uCBU/Wn/9iMmVpC6sKCsSSSl95D2BsY4Z1kMsaQ2Eb1lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwz5KQNC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 895E6606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:09:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bwz5KQNC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DBB81F000DD;
	Tue, 22 Dec 2026 03:09:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797908991;
	bh=lEUiOtSlFdMEI8nrKeBKdHPrr527ZPkoe/AezoFILb0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=bwz5KQNCAtfbY9w44yKEWBVlqbqrS572fxpR4MUzKtcp0ihr4uXh+7jLI6b2CZINM
	 2ids7NeIboKagfbWXvPcQYcsvErPEAb7YTXABIvP1EuMxF111Rz7cjxpcnajZJRIX2
	 V27IQntGdFoB/rxTbFzcUA7nXJiYRA7NJ+rOcqPX+Za4MJ9VbzwDcsrXieTw3dStAr
	 jxoSKYcVhaxOSXDbTUB2cc5Qd/5MidvNLjfkJL/JgmDLOhaHCt4Uvvsm5Q2FqHIfhU
	 NStwrW49BzutvDSnXVwu8sd0w3L+vHRXJ6Q+c8m2pQV5F9C0hsMxues/2xmVwMsA9y
	 XtuYIVysYaQMQ==
Message-ID: <sashiko-outbox-283673@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] ksmbd: remove lockless waitqueue_active() check
 after atomic_dec()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Yang Wang" <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <179790806011.1290947.7545973987673546199@otcaix.iscas.ac.cn>
References: <179782946959.3834726.17245384094853828538@otcaix.iscas.ac.cn>
 <179790806011.1290947.7545973987673546199@otcaix.iscas.ac.cn>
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
Date: Tue, 22 Dec 2026 03:09:50 +0000

> ksmbd_conn_try_dequeue_request() calls atomic_dec() followed by a
> lockless waitqueue_active() check without an intervening full memory
> barrier. On weakly ordered architectures, the waitqueue load can reorder
> before the decrement and cause missed wakeups.
>=20
> Remove the unordered early wake_up() check and invoke wake_up_all() from
> both exit paths in ksmbd_conn_try_dequeue_request(), so the waitqueue
> lock orders the decrement against waiters.
>=20
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on real hardware.
>=20
> Fixes: 43fb7bce8866 ("ksmbd: fix broken transfers when exceeding max simu=
ltaneous operations")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179790806011.129094=
7.7545973987673546199@otcaix.iscas.ac.cn?part=3D1
