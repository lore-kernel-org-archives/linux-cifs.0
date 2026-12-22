Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946407;
	b=yCwYALohPUE/wqsR1nuKi4i1kRf/YxGx5k3RdypX2BFTxZX1IvkF18FqqC+eXfVl47NG
	 P1MPe6fqR/s2lUxWpzb2fI0QIgfOcVdYWr92a+hiGgbaCHigEoJUlMc66XqvESOEWK3ko
	 Ozkd8nhb36p/KZBE/z/LrLGUy8TiGPZECg9b0vUGXU9R3ulzAOc+0ImtPU+5cupONbDzf
	 kw7Y5Utg3/VNX5xnKsuiVU/FQgg0bXBH2W9PCAWqeM9WgLcQxkdGZB3XDX5oY+Plbz4r9
	 UVosRbtMcHGmvsjI7k3JtJtAdS6QscnyhEK0Oj9EzVKd0zGT/ERvFpWDstcuhb+Bbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946407;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=adA1KBGr5HwzkMG3IgOcCnryi9yygFweWtvbBegtCBE=;
	b=nsEc+DSo56cran6w8gGLcy1taHDo+3x5Fm6/PULU4rRwFvuqPBFhlGcERupJycjvsN83
	 Y/DRTytqcDH1qK/cZFYZrz6Ojay5ejivk3AdnfJDGIlWCYn9PQQ+/bnK92UDxszRvsdZX
	 LQP6ok4j8FMQTnZjGMAy2cGpdHIAjHeT8zk9BfjeYGmjEBJIa+vAdc8o2WFrVEGtKGhKq
	 jLrE7OKArIfK/e8si/9XsCd/fc363jgxIuM3rUN2zs3E35Yi14XzTThun9itbZ/z8JebA
	 hAXZ3zCsDuC+q+tAXtgIEWnxEurkiExOwGQOh7Uwoe70B8s4wV2O09QfkgJeh+0fN9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFZXtvpk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 840D0606A334
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 13:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fFZXtvpk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C9A71F000DE;
	Tue, 22 Dec 2026 13:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797946407;
	bh=adA1KBGr5HwzkMG3IgOcCnryi9yygFweWtvbBegtCBE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fFZXtvpkC0UxUZ3Ud4h7IeZc3it8TLvCI+8Nl7k2Lth5LT5KmRP3klkralrHaOMQ6
	 ZMkp1R+gYv8uSWyz4Md+B8YlADwdQixNnyhVpJNRDC3gx7/r6X0L2MeupUuLMGDyHJ
	 7rbwFrrK46s1SpUrkKo4W3xUC2jyk/frtWejtFR0gHPQVD00KEFNcUB+XxlD8mPXcR
	 o4rmUJTa+3jU2sEUoe0SL9FJ1TEAuY/Wp/w036LQ1Wo2Cmno19Awy/jepRx/TG20Ku
	 xbYk+eSr9Y+bCfR+goCR5cjWUtuLAOBLEfuysf1fKHBtM2TavrV4cFra/PM7WUGE47
	 5TkrquHypWKeQ==
Message-ID: <sashiko-outbox-284398@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261222131647.1441-1-fleyah33x@gmail.com>
References: <20261222131647.1441-1-fleyah33x@gmail.com>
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
Date: Tue, 22 Dec 2026 13:33:26 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: count group ACEs in DACL order for MAXIMUM_AL..."): 3
  potential issues (1 High, 2 Medium)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222131647.1441=
-1-fleyah33x@gmail.com
