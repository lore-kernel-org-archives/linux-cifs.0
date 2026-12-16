Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436976;
	b=Pdpcb3yN2YbESp2o26vsYKUD+n8MXuajCzVwA3dEVIbhu/mL37CZGuXoJTLyysw1Fv37
	 nxIO5f/9txPVlG4Ptpuv5+1ArfYeDCNdiy2/PqyI7lyQNXvc7yClDz6so5zUc8Cua2yB+
	 iHHhNYzJ83PM3sIH2D07uj4AhK/vWUo6atzPW7NNsI5Am4PXIiXrICYuN8n94Vnrjk2A8
	 sbbG4SgBW3Pi2iLXQosrC85y5YW2q69HhRwelWlpJjgrQAKMBPCSVO8/5QAEYy7sJE6kR
	 eReiR1AQCnJueWgliFo6F8SJl3mRivNwoAz5hRJIrsbQYoYbZQo8FZx5cC52eqqZHgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436976;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=41bulJYO5Oi81NURcNOySaZEaM02/t7uVV1186m3iCM=;
	b=Hcjb0PNApZQ6E/fsyf/FmChYUwNJVx4yqrPFeZidNZLWJev3HBcAGB16u5jAVdF+hcXc
	 yQhu/JOf5f6RE7mcp/WcEM+T1gFClB9iFyZ3Q6yqDhIqLF7fV3C+/Qk4naAg/qcwVKkIx
	 b5WexYRikpz1VQmEinBXVmQ3UfdeNAySF8Tl9H2G94rynVWTv/7sC5nn5NWTDVtTSM67j
	 NxNRtCt5/QzVv4+QeD516mo6a/M9woTQ7cjuW0wvCSI/C7zXH8elacFatnS7hq8BIjZu3
	 jJ1VxjQPHFR8Ps89kabRCeD3UBImycC9jOoZ/wSL+cDwGouHCZqT1OSgNKudm7dNo7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhFQauUD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D03C606A32E
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 16:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RhFQauUD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4531F1F01567;
	Wed, 16 Dec 2026 16:02:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436976;
	bh=41bulJYO5Oi81NURcNOySaZEaM02/t7uVV1186m3iCM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RhFQauUDS/v6FF/liQuRb8O78UK4FhXHA1w+3ySdXPBNKsu2u0Sni2kEVQeKbl9+E
	 L2LuBbbbfMJueEYt5XCYpJkBEkS+bFrks2kmIvIlhVZHweKjP25RDNpwZ/77gEEn6h
	 N9/+0vxCMFgaBhgQj6n/e8s5Y1JMAbCLPfp1llBSWjZBsRm44hepHdXFDhJsAG58fN
	 lD4+1VUSUK1+zcjO8yUj+Gu4hdlKW0Dr+xFPGvp7XIcS9py0degfxCLXD//IsL3U76
	 8svivkwnmIEqVNS6GP4v3Tek6v/aaE4J+Ag1DTbJy9DlsfuHAp4JPnhLF4cMNrU+Jy
	 BvYxmhyN+em7w==
Message-ID: <sashiko-outbox-273400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: don't start the server from an init work that a
 reset overtook
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261216155402.897340-1-sashal@kernel.org>
References: <20261216155402.897340-1-sashal@kernel.org>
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
Date: Wed, 16 Dec 2026 16:02:55 +0000

> If "hard" is written to /sys/class/ksmbd-control/kill_server just after
> ksmbd.mountd's startup request was accepted, the reset can run before
> the INIT control work that the request queued. The reset detaches the
> daemon and frees the netbios name, server string and work group, and
> the INIT work then starts the transports and sets the state to RUNNING
> anyway. /proc/fs/ksmbd/server shows "running" with all three strings
> "(null)", and the first NTLMSSP SESSION_SETUP from any client that
> reaches the port dereferences the NULL netbios name:
>=20
>   Oops: general protection fault, probably for non-canonical address 0xdf=
fffc0000000000: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   CPU: 2 UID: 0 PID: 50 Comm: kworker/2:1 Tainted: G           O        7=
.4.0-rc6 #1 PREEMPT(full)
>   Workqueue: ksmbd-io handle_ksmbd_work [ksmbd]
>   RIP: 0010:strlen+0x1c/0xb0
>   [...]
> [ ... ]
>=20
> Found while reading the code around a lockdep report from slockdep.
>=20
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216155402.8973=
40-1-sashal@kernel.org?part=3D1
