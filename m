Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502486;
	b=AmE3/v5xsxi1keBqo6ZF0Au5QgZSuq/bymyIPFcCOxJA1CuYD6+K5+7z1CBQMXSU0LUr
	 Ge0AImCRVzmT5JVa6yCJHbkQrS5if5GcZn/f10I/qjXGLVXxJg53RHwZ4LXeZ44UMAX5t
	 5xwsKpz5SxmgAp9et+rJkvRIec1f/zXQDAR3YCS24Me0hLMeJkmBsDnaNb4I0BYgihNE2
	 fxHulTSapoA6NFnFlmYeMaSC5Bom0fcSDlUA9KQBicRsIZKZnackMoh0q0T7hC7/kh6Cr
	 MJUIBAyaNlhlO6wZ++xooxFjtmuWqrQTkuWGJxvTTfDJNdcoydl/n++EqGdc8QjJPdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=E5oYk/zFZ+moDz/O0RebxHKA6GRL8ZprMnx4WVHJpNI=;
	b=Gp55FPqVBNnShlfYirSOLJ9GY+DcW8+yFkAVfSjlEwrEIuVGzJvxB2v3Z9xWIsBsu9SF
	 EDQ/jqccivQT6hmUNwK/gCGS5hHY0YQVr3jDkO0frWjEil7bZjKk0eTHLZqQ29inJd8S5
	 8cSGdyfS6mNfP6HmYuAISOTPz2y9IPlJ0F/ILFYraHQyrwC7n4k7Prt1BURT51RQGD3o5
	 fFLUlQk/jIK1oT0gpLICOxniJM2pNlwg4x7e/W+mN6HP2mXB3Sl3IHPGDqkWuZFKaGY7G
	 r4G9T6zmUHXsYIl26LXg5zrjEkM4nCf8pTPFz3BDjMlwLQ3jidEWKI5tDiOR7dTXw1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=DDWEdO9r;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eKyNAR2R;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA63606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA63606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=DDWEdO9r;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eKyNAR2R
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 3852C7A016E
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 19:01:25 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 28 Dec 2026 19:01:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798502484; x=
	1798588884; bh=E5oYk/zFZ+moDz/O0RebxHKA6GRL8ZprMnx4WVHJpNI=; b=D
	DWEdO9rSXGTmH6FMlNbskNmm5CE1TQEysGI91F5IDyyw4WMh8MKuu68OV6YQas6E
	mZhhsBjAvLKWAlPYMSPmE2/OJiLhvcQzb3jC+2tyyujI5uMKAlIQgdyJa1kl/UQj
	yy6Zq3urrrq5TuZ+fsOFLABXvq1xcSFQQ6x9tEhV3tqxcsE4Xq+ke/Fu/j+DnW7s
	mlOkiql72Ya3NACkTGu8HkPtE8fhRlzuEmOnH+ihs53J+kH2SZrHhasPxd2FLYS8
	01hxQkaPbV/ND5W72ZfJ7Qw+LYcQK8hXmJ9K9dKM81AqFET9f0gG5FT94nwGJnh6
	U1MLahEjzXtFJkgF5ibNw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798502484; x=1798588884; bh=E
	5oYk/zFZ+moDz/O0RebxHKA6GRL8ZprMnx4WVHJpNI=; b=eKyNAR2RM2tyx7NZx
	Dchf/6kHzDpVwf8oPJOwG5KMYsCS83FmzGXVN5Eprop0TEgh6qUzB9nw/iALqKdj
	mi988ZOw4/DnFvxhiBCeQPFiX803eUUmtQohqDp4heLShFFa7zvliBVjSGCE2I9o
	p5unqyfkgA62H1p8bbMWYoZvoayIrNWGtMr2aBdCUPkmLHn0HvSFaPhwSXUpzeQM
	ufvDZO66jY+L6+RVymApJ+KRT80x881x4qjoX0uVP1Mywdubn9PiWQLEP83YQABf
	D/L80MwlUEiVPV8wJKqz4byeVdYYVq6hoHpjADLwlUIXPFnf/UXvgRkPZJSSv9BH
	xTT7Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798502484; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:AwcM2S435jud70pLCr6VY/Zf/V4Kq+1CoK7qTFzgD35QdT0
	BHXT+Y1x91O0qEV1sjno/nH0OxHrRuh/eyBZU4RmWajlTpyEWg+xZWWH1V9zbljp
	Vwco63OPzdtoXqCKHyCn4RNeQTzj71LdDxYk1Yuqs1Jjb6OOaMvNfxADlt6RE5r1
	MJvROE+Rc4XbaGqJBtAXQ4YduN1Pqq+TeUNkeJetr0cBTVCBPbrQGEkSQfyajyiO
	KdGC5fWCOx43OdemBIbfytynuHtYCbR6ns7P196q+tWMIfafq40aTiCkHZTLI3LU
	Zj1B7+6uQ7ResTUGawCyisXuG4EnBcloG1IuNYQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:JDtI3Ylxn5jab2HKVq9yfvcawchOTUtMFlN3CAuyZ6A=:E5oYk/zFZ+moDz/O0RebxHKA6GRL8ZprMnx4WVHJpNI=;
X-ME-Sender: <xms:U_gya0vp3_igtjCRY9f1Q2V2exIWBh7K1J1rUwKyyL3m5vkVh0P9bA>
    <xme:U_gyazu74TwRfVfSjTpQrQHfd_AzjeqhcSvsCyy0PPwX8QT93W7hxcDsgrQxcEdKA
    fZbDW9QgelSb6fe78z4q1Ge9ZId2wqV6HksLAy1Xv1qNco5M4kCXdo>
X-ME-Received: <xmr:U_gyayCW-2l91wjMAuwtS_8fRKTMYWUm2_1zvNY7nH-hgzPzwo9K9q_oqZOopHQ6>
X-ME-Proxy-Cause: dmFkZTEPFrirEn0MNYZ3nWrpHM4gAgTiuiQW5yNf/djPSpfUGdks29LfOGl4eb2NTei4xl
    b0D8qOVoSPawOOLxcFH7m5d5Jwq+F2nS9mP/S1Ddf2LSfOAHl3yQcowVqPY5AqCzTF4fh1
    c7iLJgrizUBWJZGcP3ySp2XpIbFEZt33fjmWk9COMHUZtUlJxYEmSvWGdxCCnWPKJCUECh
    H1GQmOSOUe66fbDiCFVIxhQ4PxS08doma5DQkp6A6jAn/sldcfCgERtkhMV9W/fWnL1aj8
    xCg7MA4DkaPWBOU5uRpAqqDPJQCG9VdkQDmkNKbiwd0fCdam0TdOKD+xA+HtsbvsQqaEC9
    oqZkwQRkqSZQwn0YUqDXjNdB1VVIbaEZJwHMwL0gO/L9mVxM77hcHUP+cwHv0nIZg/xJSO
    dsAKe7S1/H7H4QqV8pYNTAZdDeOcZkHGZKTctzpIIe7lgsnY0RXvokkUlMo8lWtgXhYjKw
    vtF9ImVgStiWqmbtcrIRwSXshnhfi754bm7xPV5ELCCdNifnCRoEAjx8LH/17RdCTgY+bB
    SlJDrY9Aj8e6Xir85oh0UMillOoOw3mU3cCVJJbUn1ab/SsbAhWCbjXDF2a4dbJ/A+fGLR
    jo01ki+wRFxyGHncHEQ0xv9nu6NNN9IFJk3JutvTP3r+DCj2E+jhDT9K1vAA
X-ME-Proxy: <xmx:U_gya9MZL90vwOHhe-rDPemB0pDzEIsp_nw4wpDTYwoGIjnPD7hyNg>
    <xmx:U_gyazxleo58aQaE7DSeux_EcwQgQP8h-Oal_tFgzU_aG3pFZU74uw>
    <xmx:U_gya1Virk6-4cwlxokQM-PuE_hBLvfpUNtqQTzctgsEh03teGXWRA>
    <xmx:U_gya9OXzvz1ARC99OLgco-vGFpj0ifL4WgbOBkQQKC_EZVtcgCWow>
    <xmx:VPgya-CASfIYFYNNNQ-56GcNnRVBdNjBMzh7VT-iSN1ghmzmC1SaFXyc>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:01:22 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [RFC PATCH v2 00/17] smb/server: optimize SMB2 reply buffer sizing
Date: Mon, 28 Dec 2026 18:01:18 -0600
Message-ID: <20261229000118.112920-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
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

Hi ChenXiaoSong,

I tested ksmbd with and without the series. I have replied to 2/17, 6/17,
12/17, 13/17, 15/17, 16/17 and 17/17 with my points on each patch.

I can also reproduce the points that Sashiko raised on 12/17 and 15/17.
They are covered in my replies to those patches.

One point is about several patches, mainly 1/17, 4/17, 8/17 and 10/17.

The sizing helpers repeat some rules. Four cases of smb2_rsp_bound() have
the same length check and the same max() with min_payload.
smb2_query_info_rsp_bound() computes min_payload again, although its only
caller applies it. The header plus the smaller of the requested and the
allowed length is written out in three functions.

smb2_allocate_rsp_buf() also has its own list of commands to size, and
both callers turn a bound of 0 into the largest buffer. Could
smb2_rsp_bound() check the length and apply min_payload once for all
commands, and return min_payload for a standalone command that it does not
know? The list and the special case for 0 in smb2_allocate_rsp_buf() can
then go. Truncated IOCTL and QUERY_DIRECTORY requests also get the small
buffer this way.

Thanks,
Ian
