Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515040;
	b=BOB7yswiczUB1b3+ZxCWkkDoJ6lVrW0hL5fnb7u8nHrN2jNxQftFlczXxD4XuCPEV76t
	 v53rLjdvlnSkiKKQ6oug0SWmRjVf0RwTWf33Oe5jQPjmBIEZZawiX8LEN8AmGwWsYuxfj
	 +jokxECgs3SCEM81orHu5zuvRla/c6n36l5Z9p2K64qQpFYkJZTKWL6Qge+5aI34lpfgm
	 SzIKB4Wk1JRVXc47NG86aWGLwsxBkz+mYBrmFiQ2V4xNr6+f+/vFRe4L1yJ0twIwCEoih
	 s+Jsb0j3tEn1HkN8IZIhfCD4p9nvrgx34vFJtutVOfMqrPOnqJnN9NQpGjLUYcd4ESQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=oDIZo4+GGY4fmmb2JHr4IMvp7fZ1HCVOlpm22adcwYw=;
	b=SnJ9DtXg1XZU/524wrJEwb3L45YumsAQNeuilKT3TiG517PtClbMThNX4OkKYliPO0XM
	 pkCJb6yt1jFMYlZD3INt4qcnyUC9xG2hzRgEf/ey/6XPQQigmrpUrc2iqhaMSEPNHMR/P
	 Edb4b03Mkgu3WbHy28ikk2AMRksihW1olaBUktDlXlwI9sE6lw03tXkumnrT0wk3zGemA
	 JRDgXYV7YjyemrpjX7tArmVqFl1JGRk7F6xxjzcF/PmE0e/R3pBeolZ11XUs4NNSD/zDc
	 FokAalyJHB4rUzlU5yChgPdyzw+AgY5x62sQ0Wm3uV/o/cnnuvsRFxizZiSRO9LoYxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPmfts1d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 818EC606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 13:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPmfts1d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2B021F00936;
	Thu, 17 Dec 2026 13:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797515040;
	bh=oDIZo4+GGY4fmmb2JHr4IMvp7fZ1HCVOlpm22adcwYw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kPmfts1dP7LhQW7LR0qfzpHkOq6YW51YRerBHNKsXbBRJHZyD5g53CPok5Qfi3y/P
	 GRPX80ml3m+Y51XRpuYfORQBwaqOmgctcv/6T/qFINrTBJZGsI1NkySC9z3adUD0et
	 aOeXRAFX+RcsZ2K1yPHf1Bo9854SgHCWMxUtXghpLtmMB3qjPQ5Vx3QzHUcLlD+TDX
	 gL3ObnzkM+aCZGhUEQL6/dCBSq3ud33+PnmS4FwCi1FW8yqEMIR+xjBMYasEpYOUkr
	 2CyYLjH+MPVwfgfrHpKzIi8XS7rsHxuhWlbtD1O/22oWYF1ugs7xy8/AueWNK8+DoX
	 2jTzFCPxX2/1g==
Message-ID: <sashiko-outbox-275392@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] ksmbd: destroy the request workqueues after the
 transports are stopped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261217130357.2740874-1-sashal@kernel.org>
References: <20261217130357.2740874-1-sashal@kernel.org>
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
Date: Thu, 17 Dec 2026 13:43:59 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("ksmbd: drain the control work before tearing down th..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217130357.2740=
874-1-sashal@kernel.org
