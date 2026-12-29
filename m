Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502581;
	b=B5Q/qooQTHBIiVF3cAaAmBnClYe0RdZowGiwirLcKYgswIlGvMad/2kqlzvOqHunAPyX
	 Hx2BCjftgfuonZ6/kIkKIXKCKWWTePjZCWTPALM/xU2HQDrLMgwgbf6yUrs4u4/xZ7v4Y
	 rYv1lCYYYBQEBE8SHUnY3+M93m/PQ2o2TktkKQv9jvEGsfs9Ih7apDbFhr+c0D2+B9iMv
	 nC28Bycki2iI73C+e2lCOBbUcsWZfmxu6gUcqvX/1kS5g2lS8I/BN7ORcSvVwn9lmvW6v
	 Ahkgl92dYzy8K4adQ4imMExGFgG51ga1/Sz03MiPZFZlt0WBTp4NHQRShJjUkDtg5BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502581;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=12Hg5R2PW7i9O6P9gfWfc5+21wFPg/qmAVJG4OM7L9A=;
	b=J4xXCg5/SAgXEKuyn6MA9GsT/88RBDoq7LzCiQBW6cte3IxEta04Jp5ggeJaatBI0+g+
	 FxENyOhW3hBhDIQznTjYoJTIYdwrFIuqOETJKqP2vpe9GnaUVj+1F4IvP/yIOoFIzT/wp
	 ztJS84KO4BfQrXq+sOrFthc0HE9bFJ6fzSmFulbY28TapLLhbbvEz9+qQ8WPutwXGpz9y
	 hx4KprEP+K9u6j4TJucYdsAB0mibk1esp0EHwwjpe3NxVHbMBCTgyNJq1cesRVzaEOkGo
	 nQe066PzV9Qk0Gxklt23hDeCkgzXlWOYUhnBtU6AkLkMlP2dnH1UkGSmdTRmkKgBYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b="Fgt/mk19";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C98Gf+1y;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 214C9606A330
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 214C9606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=Fgt/mk19;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=C98Gf+1y
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 7519B1D000FA
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 19:03:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 28 Dec 2026 19:03:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798502579; x=
	1798588979; bh=12Hg5R2PW7i9O6P9gfWfc5+21wFPg/qmAVJG4OM7L9A=; b=F
	gt/mk19oZDhaoQP+RdLQ9KKkEc7nbYtgDqUvmj1pvfDa6bdYoJDm3O0hx5HP7OBa
	GJd27+TipNpsOD8Nf3W8CjKCOE+cqOz2ZhtPwF7RUnEhI8jq4rQzhiXNPrl7Cawq
	GvgE0FGnGyGBXMm3knHTevDaLPoeywwVUjHeGJ3uHJvtfnW310xfZRQHrXY5W/Qr
	jdIm4ShXcQEh6shl4V1y2/dqm5h3KXjI38UdPkK/fInfkEcMUX/h1da7pDxYCEGw
	gO2nnZ/hU9zcOI7bAgtMYIVzlmNp2zQ5FzCco8OtCEvWockOMyg3+JLPgcIIGvZx
	dsHptGel5cqyq7nGriCBw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798502579; x=1798588979; bh=1
	2Hg5R2PW7i9O6P9gfWfc5+21wFPg/qmAVJG4OM7L9A=; b=C98Gf+1yk1b8R2Fys
	zDPW1vagW1T1Il34rnBSXiAptOiNqGgu6QQqBRjfAHgcrsFxNxl6zk2nhXw0wBuh
	Ts0gTyHn3UcghAlcacEGF/w+cblphU07rmz4qgdvSZqnqKVU8PVBgvEXg8WL48m4
	F9OXalAWrfQQZMy/l7a4EiKGqhRhF6oLNeUm6OeP/6vXdJMNGWeu9CdQ2+cE/O93
	uVbEfQ2JFNCJM1yAY0CnHF0ru2s5y+cDx1E/jav4LWXJiMDss6KJeOnoWjRNfvpB
	QoEsQ+CPZNs9fYg/AziKuaye3oqtwpUBuutKPNuNMUc03XEf1Pv1GgGl5hC8kJ0f
	O7rRQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798502579; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:VrACDyMpLaO5dfIAgwYk8Muk0Rh2jaedF9SX42xsFlOT2kg
	tEqylcnqpGnVPx58zgzKGgX/ZSzfD05B/eTbcqGEcJH2iswul1Fdjco+t79GV6AX
	s9R5lKZtIC4aFZNgkqFu1AMmH57ZCHz4ljaumUpUSHWTKH2tm9fCobdWsPQMLjlq
	tRpoSNrFQFDNKq61LqRvdJUUL1rQ95+HmHsz5xC8KejdtuaBWlF9sXuofiZ9ohUo
	J8VU1HdfymmLKnBLgSl+RaWVVJztAoRH+8uQtpgQRY5pQntXQoF9CytP7hWQLM5W
	1UCUq9tnLTZL3lAQc5Tl7bZm+Cr8DHsLLhdXGFg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:lN7jD+Nv3nMZ9g0APPZJVT9SaDBjfWd5NA0xMsf6jtw=:mWqABMP/HphmTA6vELkVMtsNpcUsxRK7k9LqZ0J7ftA=;
X-ME-Sender: <xms:s_gya7c2onPzyWyNbiP-uI12qqJIJ1W7sDPzXUygYPzKtTr996kYaQ>
    <xme:s_gyaze6uxr2e9eMJXMz9RGm-mg4tHK5YCsA2jymVCp3QbAc8w-ZY5Kyhn6GSqGAo
    3Cvb1DEtCKJsEGXP997Pqv3zwIj_0ob2EP2HwVHEBNDf9ttdalOvZk>
X-ME-Received: <xmr:s_gya2yPM1O6aihK9d_yqsSQuJDkxOb1XXto7UQGdOFV9sS3v8sCw6aM4XmMnhOh>
X-ME-Proxy-Cause: dmFkZTGgq4fc/Bz4ps1C1pKJ3i0eDIZ5JE4U528rjlkyb+msHhiiCPpRihANDj9ormi4o0
    Gr21K1NEe/E26Nz04CoW0Oi8o6XyOgi6TFNY/0ogABLOlhHUkglPLE+pw8/mzjZu2UOsTZ
    gcmIpTuQANARRmzJnp2dGYt9gJEHl7L8GawEDkvfl2iNcQchYk+chdfwPbZbo7Ei8gYb/u
    Qrk8LhVZ9ETADkz8BF7saVWdMAoksra90yjTRni+wIJ5oD92y7x65a1OLShxtWe1HWEHLX
    R+HO+E3+GooA7lO/dwjSiGe0Epx7zzQDssLS6Z6Z0YIL9d7fxf7BJBjxcfwTb/9oi8n/YC
    jP0BFXY6NvPZw/ZmKY2oQT6V8g80l9750dZYh88ikOmYml3n+tlb418m3SwVyJccJKqNdM
    boja9AgvConCJp6Exsl9pA9aUNJ/RrUoq9O3/oYH+zXfC3yyCHMbl2SJAX/4Sz1rsgMz/H
    rJYAl2DbUOlyrLbr/DD/uidXo+ZESJtzP2c99Hg7LG/fnMTGs5eI/dgojcA+EOy7gSnyBC
    bURxqQtNZ7euCqkcWlgz2xQEq64HPJjXHpglCnj24TM4Y4q8ji3MihtcSx/ivJ3yDjrDWO
    ygfpcw3DqgCZPSsPJuPCA3xFHfU199JsYheEUDk41Vk647JviHx64HYvvEFw
X-ME-Proxy: <xmx:s_gyay-HDi65x82fYyZciBO1wwKhBsWVnTHb-MLrvHw4xVNtmjQCRg>
    <xmx:s_gya2idrFIpYadADhDHGmTz0kOiKHMlLrvtrluLkoWMOiD6xk-0xg>
    <xmx:s_gyaxHVF-cqZQKIvI-cfgkazjZtk1rGb1e622Y9A2tBzz1O5WzCLg>
    <xmx:s_gya99ZGWwW_hhuXdehapaI0stV7BbCJ6wVrkUn82kkTj6LHOx3iA>
    <xmx:s_gya_zfhUGSdaieOrEJAYUg8DNMGmDMXO0-H2BnX9QLjS0Fo16R1EyH>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:02:58 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [RFC PATCH v2 13/17] smb/server: bound compound replies for security queries
Date: Mon, 28 Dec 2026 18:02:56 -0600
Message-ID: <20261229000256.132428-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219063408.660226-14-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com> <20261219063408.660226-14-chenxiaosong@chenxiaosong.com>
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

> +		size_t sd_len = sizeof(struct smb_ntsd) + 2 * sizeof(struct smb_sid);

This repeats what build_sec_desc() puts into a descriptor. If that changes
and this does not, the next command of a compound may no longer fit. Is
there a way to keep the two in step?

Thanks,
Ian
