Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613443;
	b=3zg3uSuWCvjtJselQPdT8sF8ko63E0WzJW2UglNVZ962kqGnJuGyRDDH5idROTJ4WssU
	 ivjA12jdMoFACh7oovodSgpFeBwCfZqTGM9usZObDQySb40wYbVSYuNR6fUibJBdmpZCY
	 MakqIfPWpGKcXhP3xVoEGi3zsQy/IPMffzCrLBp0Bxrsa7OZjJxQPH+g+Ip8i3eXe2YTW
	 Gx20tR7834crT/HM9W5aWT4+bDE8MEAu30VyiYVDoR26g1CuqVLPfekwkDxpGsgTv6Nd/
	 G4lxDqJ/PKVczu2E6KAismLkOte3s4+Efw3/HJS/213IFtIB41t5iYGLkl2KC4i0rYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613443;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DEnbhtIuccuJAzFx3nNIHoQlIuHNnmUhahG7/06JAfc=;
	b=r7ng3qrOQGqUMMI7qm6FHShrDbopcMv7vN6qRU1YvwqiwIiSOpooZv7r73lSboip1s4K
	 X5p7fDN9CWcCD1+/eeAQiIiTXjwh3AwiUN+fWNd75pYWxNL2B2KaWCW4f5AiGFrF0RJkz
	 +mAaZN8MsBiOPfof4UU2T1Em08Ic0r0wiRtk8Pf9rQsVwOZK4/cZ4XyWu+tx/Ea9bEj+J
	 CW2U3re+dLayp8pAf7F5Xrmivl/nPUDp3VxOyaJOM5+o1nv44vuw47o/9sedNgDoQjOYc
	 V13uqSaBZ1nVGSppDIw3kmUrbqz+OTxsF5NjxGjX/XnJM+9r+uZ2VcHbaz8I4a3UZMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFiv3mDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E02E7606A32F
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 17:04:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GFiv3mDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A951C1F000DB;
	Fri, 18 Dec 2026 17:04:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613442;
	bh=DEnbhtIuccuJAzFx3nNIHoQlIuHNnmUhahG7/06JAfc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GFiv3mDPaCN1zK6GtambwRrcWWC87fA3vRhTtWRX8Zzba86/dnx+ZH2MiR6aTBomF
	 +Oe3A2w6wm0Tu61MBEAGulXTEOTFSFIYu5T4V7UrIRGLaelTwxGiY7+KDah+IMfIpK
	 f9fQaPuYJTZEW76kBYSj90TBorrfRG1siKLsU8Oukgxz+TnVWNWQtJzTCJaeqZp0uo
	 Z2n/Lfk72tuXLNtMgwrmMA/pfpnIXagrrbvjm20Vqapp9WRfr1V+pdRa4MQ1tvGv3p
	 HdTyjvS6BtPOmSyV4qIOLGPMFPiz4PkA35AJ9aBR7hZsqFhEpVzNTTisWV2gpAscd6
	 uHZ9OzVV6i8GA==
Message-ID: <sashiko-outbox-278255@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] ksmbd: end connection and scavenger threads with
 module_put_and_kthread_exit()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218164724.3543767-1-sashal@kernel.org>
References: <20261218164724.3543767-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 17:04:02 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164724.3543=
767-1-sashal@kernel.org
