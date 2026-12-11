Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796992101;
	b=bbzdpoHmnlboiU9XFH9rBeqhiPUjQbPfLdyT4ylJFOChfZ4yvI1lIp4fR+WnA7GJ+33M
	 Xghdft1lVcrvb5ur9vQ0+z1NtCM1ziJrP3xJOl2iY/2HDwuboHRHOLRyJ9+z26XEPMYhN
	 l8+XVOgXjFO8F75y457OrEzVTw0/uHiykn3OGlP40tEIRouF7snmToMl7JI5lIC/a/G3I
	 T6H3uQ3MALwR5Cp9RUslvq0MOyS1K1jAS3eHDYngZml8vIRQHkX8UPBPM2J3h2VR2XmJ3
	 DFjtIHZ0+svfJkAi+m4RRo3zs4dKaNxmJqko8QVxT6W1IEmYlUWmy2gYqoF8Akep6uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796992101;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Vi2cwMe+LnWSXIBf8sJ34iM1HGolzeJBvErYLEz9Dtk=;
	b=ZMepd5DtStp3vtlRuNVw5kP9j8Wbi4yXWIVwjIdUyVI8o0sKKndk4/1QMhL8c876wAUD
	 WHs/6pUgnj4bNZ4XIoMMy31Qygl+QnqdTDjcWJF/6nZBcbZ5QYfmsjjzo4kT0ZM1HpnB7
	 s54KvvanbrgJuQFjcx+urn5xkSEGs29MM0MTdDZrrX2VN0UXodGGPKFrB8sDUZuU4BVIn
	 6dCoWmICYfu1LBV+2JN6B2879dxUv1mor23MMP/WgUYfhagcdyioaH8g1shImfvEa123K
	 Kfr9zYoVAZhKasLVfyQpIPLI5yWew9gaPcIQD2LtbfH8tggzpq78ZZaZF9tlVS30DLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxrMPbpZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3BE9606A338
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 12:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxrMPbpZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50BE61F0093B;
	Fri, 11 Dec 2026 12:28:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796992101;
	bh=Vi2cwMe+LnWSXIBf8sJ34iM1HGolzeJBvErYLEz9Dtk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gxrMPbpZNbd4mb+gUrrLN57grtCpfHFFWs96Q3fHuytCffgyWsP6Nk9sxRWn+2zvf
	 OJU6lamDtVMe0TrirIr3NzTDUT3/LqhfxNaxlaZLoTFKl7TLvT//QW/ny0e/daSiK/
	 0X3950ThmyaXbwl7+dV4Ri1jUN0E5HpgU+3Z9wR0PK3yDlRm8sPuVM/Zooidg00uTo
	 qlOGmmSlstJraHKKvpTIkajT2YYma8Tyf0w5sl//bNwiwXT5absNP7ma8P3EUkboTD
	 h1i/Q1NaT7hnuA+W7OjqMzQfufOIBPZSv2pe2ExsYytyLOjk56z2r62ikEp2eO+KqU
	 3HarZ4Ybzc4dA==
Message-ID: <sashiko-outbox-263386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] ksmbd: count group ACEs in DACL order for
 MAXIMUM_ALLOWED
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hasan Flayyih Abdullah" <fleyah33x@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261211120745.1171-1-fleyah33x@gmail.com>
References: <20261211120745.1171-1-fleyah33x@gmail.com>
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
Date: Fri, 11 Dec 2026 12:28:20 +0000

Sashiko has finished reviewing this 2-patch series:

- Patch 2: no issues found.
- Patch 1 ("ksmbd: count group ACEs in DACL order for MAXIMUM_AL..."): 6
  potential issues (4 Medium, 2 Low)

A detailed review has been sent as a separate reply to patch 1.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211120745.1171=
-1-fleyah33x@gmail.com
