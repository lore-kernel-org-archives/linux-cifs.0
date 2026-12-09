Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796807481;
	b=jUFaI+Yawv7Mzkgu61pnEQ4ok0XiCZoT1zIPrcVH97KeWSNuqTmZdvEtJp9liEI2kr5F
	 hBOMX6qo7LboE3kFQYnlfYvr8AdKxm1gDqFAdq8vsU+nN+VT5giuedS0TapTbrNJsR+qo
	 HCzBCqkTXfXZsf2OxprazwrVuy6wNGb/abuHbY6kAEVgNsCnYbCbl+3gdQcwlG4XLvg/O
	 2mn1fZ0wNwBm9xcqcfOmAvbnuV2UGmqSUbX33db3wpokhTXtqlFYcBaFAKp2gvmOrSUIN
	 UzEPgdwcZLDV5hPCELQiXd8E/3mKC0qAGI8BKyN6m3Bp3U4YJPbaH2xtRs2wEbKqZzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796807481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=gzCGazp5z/rYC6A2FOSCCinJC+2FpNQe2XoH7npb2Ew=;
	b=Cmq9Jg1IWkNqClGeFxuyLBr+s5Q56lCDiZb5HTIiwR09YJwrFdDKYFtZhM3xXCF85dJC
	 EE6pjTgTinJy3Gmn0W3i5U37vXTCdRk3mzq1vhHGRxa9bZscXyefLRvOBYiOr/3DwZCT9
	 1UPdY2kioBR6E7+wTSopCYCkcU6azh3GQ0iiHUyJeQzoZ8cB7KIc7mtCv6gz5MpTRywuL
	 /rEskV0qL3APjp39ieq7tk1xAPG29a6E4fPZ+OmKsa6dB+23V4DPyEKbSkGeXImf5k/a2
	 gmz1CR1Ewg+m2wWiRiYX8TztFS5oE/jiZ+lqJG5/SvAFTJz5cpKBZr0xK/sTz9sltZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmiTgs1M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DF3A606A33B
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 09:11:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LmiTgs1M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2881B1F00936;
	Wed,  9 Dec 2026 09:11:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796807481;
	bh=gzCGazp5z/rYC6A2FOSCCinJC+2FpNQe2XoH7npb2Ew=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LmiTgs1MefQq0IPb/cgbNg9JcEGSou09OXfBQcY8ZOIBOPdu6FmS2vwx/j3LoboyA
	 zDCLk3oBvg1SK4jpSmkd6BdVdPztqJ2IPzDIkaJqgxBjSzvAv/9MbjtCiGB/uhXomX
	 OVMct2WXP0lcgteup+AABsfLeG5UsHzYSL/hKNObwVfSkHHQ3zUcM7BkCwfB/kT9KX
	 LSoReeZq25Ga1vvPkN0WDtm+RrOPUX26cKuolJOAj5mB/2Autka8UBXUDLBuZ/PRX1
	 IYo9oJ91i6xLBKGQAbKhsg/qHKF1PuUV0EfFQ7Vwt4MPfPNAaQIBujNq7eF5nWKyub
	 lwM6kR8xypjHQ==
Message-ID: <sashiko-outbox-258354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/7] ksmbd: enforce mandatory signing and encryption
 on requests
Reply-To: sashiko-reviews@lists.linux.dev
To: "RootSys GmbH Research" <team@rootsys.at>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <cover.1796796235.git.research@rootsys.at>
References: <cover.1796796235.git.research@rootsys.at>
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
Date: Wed, 09 Dec 2026 09:11:20 +0000

Sashiko has finished reviewing this 7-patch series:

- Patches 6 and 7: no issues found.
- Patch 1 ("ksmbd: keep negotiated capabilities per connection"): 1
  potential issue (1 High)
- Patch 2 ("ksmbd: check the session state with acquire semantics"): 1
  potential issue (1 High)
- Patch 3 ("ksmbd: treat a request as encrypted only for the ses..."): 1
  potential issue (1 High)
- Patch 4 ("ksmbd: require signing on sessions that negotiated e..."): 3
  potential issues (2 High, 1 Medium)
- Patch 5 ("ksmbd: refuse a binding request without a SessionId"): 1
  potential issue (1 High)

Detailed reviews have been sent as separate replies to patches 1-5.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796796235.gi=
t.research@rootsys.at
