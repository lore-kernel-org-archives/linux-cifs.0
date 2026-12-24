Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798148926;
	b=4QdrbnbnWvktGP0Zy7JbpKe6NMW/20unYSRBoD6c393dZgjyxEEPDNPKVuX49zedJotb
	 LmyosMBLVqlWwJANRuNrGmiyeaY2j+hup9yjMpcl5mctwcs4yBasK/P0uKhnxsmMzXgpF
	 m9yXjLmA5o/b7/EpgAE1Tb5B0TDogDLfMCKBvuX9Ud5u+N+fGLUZZuaU/lVGTCNurzVDf
	 tQa9mN7LUu5z8Q+i67MmT6i9jvAStudEboXQ2QhZvRSZR988onrxb11/mkevqMXwZzQNF
	 H+yTkT9avHz1YnMlSyp7xSlIkz0GF8uSzmZB+SqY4XKQPtaQHbYbRBueqOW3hgFh7kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798148926;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Gum1gCRYZg6l2PrbjyZdkfG9U/5Tua+PU461PtD5Qo0=;
	b=SM6g7aDrzlr4qG4qtKBtBLqpWO++p37pgYeAQp7wyDDROlf+k9sYLdC534pRcu9mO07D
	 4LLIGBDinTIZ7EeFGRO7ZI90bo5d4RJNglflKb3bDJLulP9BWRpRPZCrxFZ1isb5fMISq
	 MVMPVsqZlg1yS7F1fOFuJh5joyO2KwpQSNd4AE8lb+Z4OcGeTSWHgSWQyyc5xRIdwKF7M
	 zivNxej/3hwpxKEjefgrBhX/+LtuaZiEGprQVKOGMsMr3ppU81sRvbATKpCMrLHOtI8QC
	 U9MPejwnRUNCFl03fmAwpV2u+wAxl9N7f06uDIlWdsYwi1nsoMqm3NpvqLkSbEnZI8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWifHXdY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F470606A326
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 21:48:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZWifHXdY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA3831F000DB;
	Thu, 24 Dec 2026 21:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798148925;
	bh=Gum1gCRYZg6l2PrbjyZdkfG9U/5Tua+PU461PtD5Qo0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZWifHXdYjrv2Cu1+Pap0WfqlO00hxI9DiGZUUYRlLHeZ2GSE/Kg7qTiVajGBM3vB2
	 LbJBTq7BiGwB0LAY+mUjIkkcR/EX0bh75UvD0qQvr34TanAbxv7QKRLwKDQsY1wspy
	 XEPwB/15fsX6lWmbCU4vAq6TpLzcxjp34A3SjnE79dFPotjUIv5oGhKekU0HXX3Nwr
	 JHzmGGL0C7/dXKYx2LfpSNV1R0aaXAgNgA4ovh+T85Xfy7zyZOONShs7axOT6D65uv
	 yQO2Vcv+/qsoOgW865ASX01qEC9TsGJC+Xsrq563V9jEAgiL17WaFp8mpcB+YYKJgc
	 YsTtRHQEwR31Q==
Message-ID: <sashiko-outbox-287704@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] smb: client: do not reuse another user's handle for a
 read-only open
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261224212340.66995-1-mike.michalo@gmail.com>
References: <20261224212340.66995-1-mike.michalo@gmail.com>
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
Date: Thu, 24 Dec 2026 21:48:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb: client: Fixes trailer cites wrong commit instead of
  40e75e42f49c
--

commit 1a01f12f873497ac67742ded96d371f441a38e6d
Author: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

> smb: client: do not reuse another user's handle for a read-only open
>
> cifs_open() first looks for an open handle of the inode that it can
> reuse. For a writable open it passes FIND_FSUID_ONLY, so that on a
> multiuser mount only a handle of the same user is taken. For a read-only
> open it does not, and any user's handle matches.
>
> On a multiuser mount the server checks access when a file is opened,
> with the credentials of the user who opens it. Reusing a handle skips
> that check. While one user has a file open, or its close is still
> deferred, another user can open it for reading and read it through the
> first user's handle, even if the server denies them access.
>
> Pass FIND_FSUID_ONLY for read-only opens too. __find_readable_file()
> ignores the flag on mounts that are not multiuser, so nothing changes
> there.
>
> Fixes: c3f207ab29f7 ("cifs: Deferred close for files")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

[Severity: Low]
Should the Fixes tag point to 40e75e42f49c ("smb: client: fix open handle
lookup in cifs_open()") instead of c3f207ab29f7 ("cifs: Deferred close for
files")?

Previously, cifs_open() called cifs_get_readable_path(), which searched
only the caller's per-user tcon->openFileList.  Replacing that with
__find_readable_file() without FIND_FSUID_ONLY dropped per-tcon scoping
and introduced the cross-user handle reuse.

With Cc: stable@vger.kernel.org present, citing the older commit also
directs backport automation to stable trees where __find_readable_file()
and FIND_FSUID_ONLY do not exist.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224212340.6699=
5-1-mike.michalo@gmail.com?part=3D1
