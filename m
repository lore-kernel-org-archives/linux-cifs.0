Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796714531;
	b=DgGpNLAz1WUa7Bv912yS2Zojco8lfectGG0C9X8Ma9c5aTVBKOJVyC6rQWc1m2mVO5KV
	 bkwHFayF0Pkyry3VCCr69yJBcULEjnV0hydDX1Z5ihb6yN/ek/t3CYXTbziKbKxAtqcYN
	 t+tYk5Sh40zOcLw7WgYqMSIR9or+Xl+uttldcstKxsmL27TKyUDGIhFH9Myuas5fLo1Mi
	 SbH2xmxP1sEhjGnxc4zXO/mFJ8Ev+KaTRTsJS3sdDYO+qZ7xsXYkKH8IoZ9ElMgbNJkrG
	 1ydrEbVUibo6MML6F7nmgWRMpO0UmAhf4qXTiy1GAXjavhQAT5f2Gv6yHhPDqFbum5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796714531;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EE/HFRVdN+b3TpNJzJWoNDKXI/Br3o6iTH6DUjxpQIM=;
	b=ncm7wPYc9wrFEYyE0xVtlfhI1KueGPULIIryd21gen7NgVA8zsFzQaUCroiHU4mJYYCx
	 /RjV6gbvAwrnNrXOcLI0Sy4RX1EndJ/4L+Q0jwV2Gxwabo7BTdm9cDnLoOyTlE8NJkopW
	 rOzVosbiRhzs3zXFLPF6qUxStjJGW4n3WrAexTGp+6sh/EUIy2INuF/O4gPkxiodaCGeb
	 H2aqzZENdKuhqaQztzrUSeHhvebudL/icfEmhqolwUYlo/WNH/Zm8cSVSTxk1/xFsKcdo
	 E/vkSfjC7cJaQsvn4t1xkKvO7Wfzp/39Ms0O2klmQwN4MZceDvQtKwFDmIEbgvFQf/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnyXMGCZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 025F7606A31D
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 07:22:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nnyXMGCZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA19F1F00A15;
	Tue,  8 Dec 2026 07:22:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796714530;
	bh=EE/HFRVdN+b3TpNJzJWoNDKXI/Br3o6iTH6DUjxpQIM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nnyXMGCZDwFqm/GucmcxsdNjn70RtJEXytzvw+9a1C2IkaMTestWkYrcrZ9cZ+/FH
	 mFhdIUeYGurTvYfd9C1KVmD+Pe9jeEtWpARdbSiFsVce1McYAUs1k77wgcyPipU7du
	 9tSBO8EkPpWt7qXpe8vRMWvhYEoxzuGI6k6qURv10O4iyyuzjzEDGHWzkE7EPfQ11h
	 G3QuI+bYlAWcqMqVEGEN0XQ2Q+xw+ei+uVjJes8m0Jw2a66N0x151wwujlq5EgEk5S
	 fNrUmLKIFDA5+0lFm+Di/uzA3tx1AXu02gyOJalM1QACO6Ll7sQZJKzHzThHdP8eDC
	 oYxxWpQ63O3Yw==
Message-ID: <sashiko-outbox-255916@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 0/3] ksmbd: use smaller reply buffers for metadata
 operations
Reply-To: sashiko-reviews@lists.linux.dev
To: "Huiwen He" <huiwen.he@linux.dev>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261208070059.3814645-1-huiwen.he@linux.dev>
References: <20261208070059.3814645-1-huiwen.he@linux.dev>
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
Date: Tue, 08 Dec 2026 07:22:10 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208070059.3814=
645-1-huiwen.he@linux.dev
