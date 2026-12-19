Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643894;
	b=yQ9/iipYbjIb+iuFrPlC29QMBFbiy4SZ7Db0rcGhqXBmHYcchA7UCKubyCHkP5L5UR8m
	 uhMTx9fOd8TRbEDxMtpx55L+0g4XS29JHAv92WTAMGA2EgCxTML4G7PSC9+rIubPtQT3G
	 wAvKBaWhehmYoZRLbZWAFukD+KaHmxziP2jhoXMlmN2LMqxCfphZ+uM+K46O3LSebsQOn
	 49XeYNsz9L5LTvn4hH2qJUkHuaH5aPeKWZ1lAWl2olh+xnVnvz+Si61iQjQsKmMFkGlqx
	 nj/trRSbc8M+8bKTKJJyn/Sqaxaqnm7SEksUMrrQdPhweFQmqX50U8Z7o9+dlJS3d9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643894;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=mUKoSmHAHbvHnAiA31G4xT1LeTPHzf/DjdbuBy5e2ZI=;
	b=yJ9OlQz5mIjOTD45EVGjB9efUk6eE2MTLNDCvh35k4cLu9/u9MgONLytmrfqiWNZ1HhX
	 aEwLmMD5EJKtgT369dJODb0Hjd+r2dIgQCofe9AtPF1fY4j828rV/4n1hnjutFGUdvoML
	 5DVxtSLkcBsiZHFtFiZjsZt0yM7mI+IDthi6ABqKZmpmTEUYZvaZv0E+qKdVMPQrwMJB5
	 ygILN2LgiPSrvJ/amLm/xigguOcEckqZLDamvW6s8iWSEtw+Ha8kpJ+ybRswTA6pi0x68
	 97nP5HAz1dh650WwfAGLSd7aTlH6+7vFX+fQPAD4C5/svmnYY+93dMiN5oLLF8iecCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b="OZXRgZD/";
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE5BE606A32D;
	Sat, 19 Dec 2026 01:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE5BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=OZXRgZD/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=mUKoSmHAHbvHnAiA31G4xT1LeTPHzf/DjdbuBy5e2ZI=; b=OZXRgZD/gmpfctZXbIho+85oUH
	KE6P3unoOSJUXzs+nrSJEzhQVVVnZKBw9HqwQFmGtuSXVmQ+fLRh0n4zqr2ilXsSuQsOnpP5nmUSJ
	cjQN/rmarnfGR04jCp8+HasdrH0oVcycaP/rovy9lJX09cADRReCqL+0+bd9aAvE6/CHqE8lUd1tf
	6j7SEmw0stmnH37DZa9zZONrSvf74qPaK737Jac60jwlF7tNt/ezYiswITq8O5b1iVI1JEEzJW0p6
	hOJp/QdPgvSoNJ8IiFnlab5b6N6IOUWefikLe2q9jr0fImBmmm+kR8hb3r/kWdDBbeA1BQwsRAux5
	XrwUKGmw==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xejIH-00000000wtV-42yg;
	Fri, 18 Dec 2026 22:31:29 -0300
Message-ID: <40dc17620506b0b7e4493333859692e8@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Josef Bacik <josef@bacik.io>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, Alexander Mikhalitsyn <alex@amutable.com>,
 linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] smb: client: don't send the raw value of a kuid_t
In-Reply-To: <20261215-b4-smb-sid-ids-v1-1-e9abf0b19f3e@bacik.io>
References: <20261215-b4-smb-sid-ids-v1-1-e9abf0b19f3e@bacik.io>
Date: Fri, 18 Dec 2026 22:31:29 -0300
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

"Josef Bacik" <josef@bacik.io> writes:

> With idsfromsid, the client sends the fsuid and fsgid to the server as
> SIDs.  It uses the raw values of the kuid_t and kgid_t for that, which
> only happen to be the ids in the initial user namespace.
>
> Use from_kuid_munged() and from_kgid_munged() instead.  No functional
> change.
> ...

Applied.
