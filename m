Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797105756;
	b=wTbCzj+eMdNPDLy2beWsHuztdclOtRlK18u72q9x20g8zMTFyoxNDyXvChY6olOFU4K4
	 FPmHuRyZv0+ZXxh6aCs2p1R3KOPzsZVPT8pWY66/EZxzMy4wtvTxNMy95kK7QAD9K7CP2
	 CJgm6lp9B29UFZ0Ws1cJzs9/Eo8czJ11p2O67KQs2Fi+nFT1EdmZ70nY7bupgw5ypBeQi
	 ddfOtKCRQQ2xeRZz/LtlGe7CCNtK1wFG4ued1RUw6m4qwlKAruylziSYWiUehGuA5EpBD
	 kJkwgyEMqAOYNFBhUtg85YFCNV820t8dHGHDYrbVxIq3ufQw9QYssFF3MKTWQoF3+fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797105756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=CN1mljwBJ8hMGNBPdEKezqrPTRb7DD16Dqf+9JcEeOM=;
	b=lA8XLOFTM+e0ZKXB830f5YOpD49at4aS89nusTgQvB0fOhEx62ZNAiB+tuTBrMUODiCm
	 mhg0knnYetwGDz1laBFuNHhrbwCC95ls4JKzRBKuZ5Wws9GIZs7m4rhxk3AOJb6LPHI+r
	 /aLcvbpB+DL2cVhsRKH18tdmZT32IN/xHGD/fFRoPuhtITmjGSm0WJLf/kE3aWKTIlsLQ
	 WK7GJVVc+YcL7bsjw3vt6RSiaLbCTeRYGdQesvQkjTax49uns2ymDhg68N+87/IaywXTe
	 G01qJzczOK4OiYROcYZHajW8fhgFhUqvEa4OvVljPhtSCc7UmhhbQ2d4I9bsJ3KQJFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATSJdEnY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A336606A695;
	Sat, 12 Dec 2026 20:02:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATSJdEnY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 482841F00936;
	Sat, 12 Dec 2026 20:02:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797105756;
	bh=CN1mljwBJ8hMGNBPdEKezqrPTRb7DD16Dqf+9JcEeOM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ATSJdEnYhO3F+CxLnXF2xx7Je+/rPgcc3xw64NmAJFQR1eZPsXrSFDVRtD4xJk0UU
	 2Y0E95xTXqzgiVlE2FtC5eA1yutnDugzv2nIY945wrORC4UI7WnWO/96ti7PHJakwg
	 kfAWxC6ybHjOjZmmhupr0Clop3B0QHQfKJQ0mcs/Dap5MmH/sRuRys4/2K7QvPX8IE
	 EocYXnQhWlBzWLO/0SOEXofADzWQFhI4v/JP9m6ZCCTrNrfMiEuvLUsseybLA1oSnw
	 +mqpZGYdC3k3ByJs8imXL24RVtkwWX8OtVG4/xNu2IaCXQdprnbcxwgC5ljoFCTgNn
	 8IOBRUJN/xsaQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Mark Syms <mark.syms@citrix.com>,
	linux-cifs@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.com>,
	David Howells <dhowells@redhat.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Subject: Re: [PATCH v2 6.6.y] smb: client: don't truncate the file when punching a hole
Date: Sat, 12 Dec 2026 15:02:07 -0500
Message-ID: <2026-12-12-1-daily-reply-0023@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207092125.61137-1-mark.syms@citrix.com>
References: <20261204103838.830548-1-mark.syms@citrix.com> <20261207092125.61137-1-mark.syms@citrix.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Only 6.6.y needs this. The extension came with the 6.6.49 backport of
> commit 416871f4fb84 ("cifs: Fix FALLOC_FL_PUNCH_HOLE support"), which
> upstream builds on commit 966cc171c8be ("cifs: Share server EOF pos with
> netfslib").

Queued for 6.6, thanks.

-- 
Thanks,
Sasha
