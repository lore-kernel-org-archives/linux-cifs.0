Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797881218;
	b=gYfzrpRVonMMOOx8/wY4y89CkChVIJAchxapFiz+N/SY6bwFQ3RKwRZkGpODfwEb3Gcb
	 Tl3cAyVYlTpVw5P9ORxdUri7AVJAjuA93eP4v9vgX+ecwZl359cskYnuZ0m1/rCkGm6tw
	 92NKvPi1r+vQGkqnR+aGcTUGklaaZahjehE1zIiag1QomYhiztYHpjJpAc/7/ONKEUFWD
	 2mlgy5eH38XcIX9w62jpaFU148Iz6H85ymze12xb80basUQu0I808F1FTJItGhOLumnsq
	 QaLRgw5ZXKKk8Hj+gDQaGDuQiR4S/7qUf5JMQeozplsFaGKKxWoiJmffAaIqAsJHSSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797881218;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B+OtklThgYKs9PMQDFUOFhQPZAMk4/tvbzF316NFMHE=;
	b=k7X2jzQ3d6l6loZNLX8qLwcbLIakImh47xDQ9BzY9WECu16HOWCYjZVNwXR2oY3ftR0a
	 c2d0WoWp+C7Bjphfgc0iy68PDR265R/gHUAo16hGrvHpnkJFzWiLE6p+LMGp14OFBcjZq
	 5toRKvdKKCJ1atUOc3TqvWZAYerwSJzYSjdd2RlPs2YLDcKRWdArTCzbgEAo/k6Qie0Ih
	 BAFSiW371RX+kJ1skICR6eSKuPRpShgzUVs8RrdjxQrGtTqmSh2PvjEjsgNlbQGl5VheF
	 0T3b9fDwA306bpuPD8soD1hH3wGKo4KsoA7ymLTa9NM1R1O9EoodOWs9jnqaUIq0LAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mo+UbQVD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D5EA606A31A
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 19:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mo+UbQVD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE8631F000D9;
	Mon, 21 Dec 2026 19:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797881217;
	bh=B+OtklThgYKs9PMQDFUOFhQPZAMk4/tvbzF316NFMHE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mo+UbQVDFXFH+Sz3LQBgl2TmkWEs81EORiN5GcIfopuRua8gFFJqd0LBDigLMITp9
	 Vsi/kRpxar0JqsFDlgkJbehZbEr2I0MLxGJa8ByTAfYdo723mf7oequSjhFAljrz/t
	 obbAMiJkZWk9BmGnSTT7BEmsrVH7eqZkjTzIPFZiUXD9TyS7Zk0JDPMvkVcyKkfImE
	 vYtX/FngtZyjmi1hKbnCgVHdqInmpGD2XQXvz4QbHDcsnXMQcwTW9OBmAE3dbtEElY
	 ZPJMxz87zToRSWL8cfb/7P/NZolS10MsJ1CV1u96gyYkJcDOWF3dqLvQDdv2nISdPP
	 Sb7+h/aqkKpBA==
Message-ID: <sashiko-outbox-282858@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH AUTOSEL 7.3] smb: prevent TIF_NOTIFY_SIGNAL from
 interrupting
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261221171316.1184659-898-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
 <20261221171316.1184659-898-sashal@kernel.org>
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
Date: Mon, 21 Dec 2026 19:26:57 +0000

> From: Christian Brauner <brauner@kernel.org>
>=20
> [ Upstream commit d0ae35565f5d588b5912e0a5355ada4ca72d2c02 ]
>=20
> smb blocks every signal during some sends:
>=20
> 	sigfillset(&mask);
> 	sigprocmask(SIG_BLOCK, &mask, &oldmask);
>=20
> An incomplete or partial send would cause the connection to become out
> of sync. That in turn would cause the session to be torn down and
> reconnected.
>=20
> In commit 00be6f26a2a7 ("smb: client: transport: avoid reconnects
> triggered by pending task work") smb hand-rolled its own solution. Have
> it use the new no_notify_signal_save() critical section instead.
>=20
> This stops io_uring from cancelling a send in flight but that's just
> like it is today and it is bounded by sk_sndtimeo at around 15s.
>=20
> Link: https://patch.msgid.link/20260824-work-tif_notify_signal-v2-4-6609e=
42b3157@kernel.org
> Acked-by: Paulo Alcantara <pc@manguebit.org>
> Reviewed-by: Oleg Nesterov <oleg@redhat.com>
> Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221171316.1184=
659-898-sashal@kernel.org?part=3D1
