Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596460;
	b=ZQcbdPcmTghz83sVdcDKNiP95z0RjO9JfuY+v34ph6W6eDjm1NhK7J3Ot6/T55ecvVII
	 6dt5JN0DzhK6ijH8slfbhIq3Lcj10Mny9oGO1i+cP65kUye/cuksl3SXDssZTq6zXpIE7
	 kODPJJxYz4IsKsR9MraT5tFSLwypMSVvDIVX2yg0dc+4A1rSxRHTedJE5u5qTduM3QCNi
	 IKQ/m8Iw5mH7/r+c/4SJJofaQbu2f7zm2Md+l6OaXBAb8zLtgabWL6nrl612AW1BJZrJl
	 qb1fCFQEz3dc1IsDCP+1SsNhzdmfFvDhZNyRZsrgrFIXaSrfHBL+RpH9ZDk4T0Bzr2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596460;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eXoQDyCe/0ZeoP3dOZVTEdWTyG3iiLQ/jM0gU+8L9Eo=;
	b=dDG5s6+2TGfF1Ka0zndVIGMQrgrpKfF0m0btgD2t/MMMbCO//EVCva4BJwksH7Yqqfsi
	 U6BgXnKqezqcaNOmy3rVmmDCT3R6BtKxbc0dyJModrgSzHj3T3EPkrg4ddp5YIAGND2Bz
	 u2vLW9/96GvjYcC3U5j+P1PCqR+JH6dSS+Bi9nU3na29VemKWvJmWSYzTTnN0wCCYk5ZU
	 A2pSBn1pGwetyAm27bKJjo25EUUmQ0M6tl+iHeDwFF1+TeIJdzGmNu9ZtYhXGj8jkrlww
	 lxV+fxFcy7EoCcopUDqMO+fW5+TfH4AeIjcUBVLbZy0ZuIFnG7IurY2vJNMxGgaFjTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEnK307v;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E95BB606A32D
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 12:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TEnK307v
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E2291F000D9;
	Fri, 18 Dec 2026 12:20:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797596459;
	bh=eXoQDyCe/0ZeoP3dOZVTEdWTyG3iiLQ/jM0gU+8L9Eo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TEnK307vtzUQwbJRdPWg3azos5M3rEXSAiYGI6hGHwfLZNfna20CHDQiV1+099Toh
	 OCw1poQ8jiLD5gdpmkT34/RWTHLizs0pNecaCOX71W9mUhRKAGNRBrJjULkSwoHiO5
	 QkYS1/su+qfozjmuyHqAtm3QAVddtU/jRYWrTyif+Hfpo1UfKTE/rO9nwX3OAz7rld
	 gDjqE8C5Nl/Dt8DLq5/F/we0iqT94ZgCMjhv7Ee19U6oGxYVmsfdPqq/xvhh22smFt
	 4t416QQIjy4Og7XBcnAaElRTYcgwz+sCXKQNIhFMdT/gsPfrGUITrO8QbxwT30V9sC
	 Ii+wtJynEVYLQ==
Message-ID: <sashiko-outbox-277585@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.12.y] smb: smbdirect: use separate cqes for MR
 registration and invalidation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218121017.2684311-1-sashal@kernel.org>
References: <2026121647-very-overlaid-1217@gregkh>
 <20261218121017.2684311-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 12:20:59 +0000

> From: Stefan Metzmacher <metze@samba.org>
>=20
> [ Upstream commit 108fabae9ab2430f29bc0510b158c92506f6331f ]
>=20
> smbdirect_connection_register_mr_io() posts a signaled IB_WR_REG_MR
> with mr->cqe.done =3D smbdirect_connection_mr_io_register_done, and
> smbdirect_connection_deregister_mr_io() reused the same mr->cqe for
> IB_WR_LOCAL_INV, overwriting cqe.done with
> smbdirect_connection_mr_io_local_inv_done.
>=20
> If the deregistration happens before the REG_MR completion was
> polled, that completion already ran local_inv_done(): it set the mr
> to SMBDIRECT_MR_INVALIDATED and completed invalidate_done too early,
> so the mr went back to SMBDIRECT_MR_READY (and ready.count++) while
> the LOCAL_INV was still outstanding. Its real completion later set the
> [ ... ]
> Reviewed-by: Paulo Alcantara <pc@manguebit.org>
> Signed-off-by: Stefan Metzmacher <metze@samba.org>
> Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
> [ sashal: Adapted the patch from the shared SMB Direct implementation to =
the CIFS client's memory registration code. ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218121017.2684=
311-1-sashal@kernel.org?part=3D1
