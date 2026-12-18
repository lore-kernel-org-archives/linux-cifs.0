Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595967;
	b=BAoGQPOR4P30jtrJopV1zjogGb7tNfAUpg23+DMmcyVQmEIffhFdDHXExyKElS0nBYMg
	 4Xh2QiM8s+bK+F2r5xndFTWx4J5sjirLSkJ2rN/tRJl/kH093tclN2MxjjauAq6gLxIdy
	 0Vev9OeL3Unye7H7TPF9hqkZICWUCytrdXc4Retw3L3pxxncmwe2u5zboPXdFIZax1eoO
	 1F9PBE+Uxk+WI2pfiP7F1HWHulb8KnjOJe5EBqrpJzrHO9brl0Ai9T6geIGhfIUAPWzSp
	 Ygsl0p1KxNazvGPosRTCHV0U2yCLrDjCTcx6s/nbnaSrlacJBl+nruxBXg2YubC8ekw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595967;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4OKBaeJ/JVeSyHCWinEu55y3D0bt3uJJ7tqq563GoN8=;
	b=ewwC3GgRtHSDaX4ma0RZi74lvwZM1BXkmiAhHBTy9buLubGUKKCAGi2282uWXOu0nU6T
	 BLiDLvSyecCUgUTIcy3EjJOUs1TR/gOPr8/KXmanQ8I+oJH0P/UizvaB/iuaS/mTZB9o9
	 eRORX8WfGfgCVFuQuqXvIICfYc4XcuLxY3o48DoB04SBHCchuBFnJNpL+4XxDYeovhiSB
	 jvMZT471PhuiDcFvEWo1qfAJrg/jNrFYsGS1C5J8EWKkq4JbMKm+DzN5vu4p0WSZQWPU0
	 fryIz7dExqjxkslc/ap7yfg+sGKemm0hDrzvqBLJktiOf5Q/wxHxGl0dLLI4vUYBYaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSUzq4YS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB617606A32F
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 12:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cSUzq4YS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D4A21F000DA;
	Fri, 18 Dec 2026 12:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797595966;
	bh=4OKBaeJ/JVeSyHCWinEu55y3D0bt3uJJ7tqq563GoN8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cSUzq4YSNOj6YFQadIkbsgNiCr9783EXN44xovtFE0Ot3uPLjV+EwdWzgifD8QoPA
	 D2wzgWdjNsCwXg053oSB7a6Nzxuf1LJQViRRtVIEIkOqnr++pk5hnrr4yKY2NfZqeP
	 gVgvEL6YOVEoCnMINWXFFVeg79KXuihzxKdS1oCG6QP3dxxaT3gb26YpMdOwdtcFod
	 i38WJyJbTh6Qy+sOSfTeBD9T9mI6iAhayWwhfF6kPikDQe7PIkLAgJ01cnhHA8X9WR
	 c5di4Mi/dZHy8cCrSrfDY15kI3sfEeKoKh53UtVnu15aykmKuntNW0aZeALCCRWot6
	 AfghJcNOqz/pw==
Message-ID: <sashiko-outbox-277556@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 6.18.y] smb: smbdirect: use separate cqes for MR
 registration and invalidation
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218120252.2646281-1-sashal@kernel.org>
References: <2026121647-darwinism-cavalier-8b80@gregkh>
 <20261218120252.2646281-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 12:12:46 +0000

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
> [ sashal: adapted the patch to the pre-refactor SMB Direct code layout ]
> Signed-off-by: Sasha Levin <sashal@kernel.org>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218120252.2646=
281-1-sashal@kernel.org?part=3D1
