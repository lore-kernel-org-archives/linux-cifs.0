Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182119;
	b=AQM566+hNgAczsGcFYBvanzJnrJD+bdLK+2qNT+rFeeCUHTh1gcUNxWeQWzQMH6gF9kh
	 MhbE5zGpk/dG5/7GFO4pS/+ce2h7aEEen51jH+EzyuHyZM+Qdv4qKiCkcEg9wOfDjF0L5
	 7cKrSkmFh86CurfvQ3Bmue6Oe6cg4LqGcxjiAREcD9ddoF9YXbEJ5KJhl+nFSEt+Il7Ys
	 U3ptyP3ZoayWV9T45WK+TE0hnn2kTyKzGX0dzgEgaYqLQdU3+bjyXx745G1ueivMUIkaD
	 gQPdfbg5KFqldUHRo7FShwn5kA/NQQ8Ir/kCfUXIBED49P88OFWRTAbVEVFS/ha63Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182119;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=I8qDnbLjGTKr/+cpbTjig7YlEwL2fTq7eqhYroEBAHs=;
	b=BpaNjGwUs1uHzs1ucRFsyfkLpkyQGpzYDU7OEqlsMYIf/tQQyAxVJo+u88mSZWEkFskb
	 eZuOraKUzFdfw5AolAYRPbQ4srDCVel0JfRFd4/fXxwmS9XxFod6bFwR6vHyspVVP/XRa
	 sqIlL/H+4/mhhop7AxYOJX0gQuBxzUu4t7tSe4mhcMM7qjg1SlDK7O5WCwhR5hhTF4RAh
	 MkFq/X2yQyR9pb3xMyMh1FuSsZCYC/QrBsd70jBdM8+dT2Tuz5RwaHp8bI5IXO11VxNru
	 HVErBLbkphHEY8lulw8Zu1ss4n4AKt/56C4nCcnDaOwWapWyRnDbQql86q7ByJi/XPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=U98qc6e1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="Q8G/raUb";
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A4BE606A31A
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 03:28:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A4BE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=U98qc6e1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Q8G/raUb
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 29176EC362F
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 22:28:37 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Tue, 01 Dec 2026 22:28:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796182116; x=
	1796268516; bh=I8qDnbLjGTKr/+cpbTjig7YlEwL2fTq7eqhYroEBAHs=; b=U
	98qc6e1KEIwJby137oU8leQ+CAJg/Ra/N1SDt53uyTxTV0rTnl3KdOs/KePxix9J
	a/Q+kuXWHsHL6o2XkE4VNFzXObh1ut2ltnVcfiSAMapPgBbLn1/Zt+Ra60FuTkXR
	ehw+PYmTY3PcjP49VLk+lRIXyKi73GPZBxQbeDp2rgsjXjsQai/4r1U8/wmQCrOh
	v7D4iN+FK8RKUPxfkZSDCrxKdc2PKQ3Eoq8IbYDLsXxSjVrgfdTMES8wTHkqOu/B
	QxSfJmlEiwbs62Y9Vboe9/t39W1j5h/MhZ4XcIqsX+jTpoPSCQdBihvzVFOOs+QS
	bmuaTcKVGLvRvJ48E6M5g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796182116; x=1796268516; bh=I
	8qDnbLjGTKr/+cpbTjig7YlEwL2fTq7eqhYroEBAHs=; b=Q8G/raUb5Q+VOLwc1
	fmkB78NbzqDg6K9RlWMyTr7c3pfaG3PYwipHen0Pks4a17Jr9Fii3qT34jn0ZHxX
	mnnmFWBQhG4EZ9z6RtpcQwYzjtycNGFrJ5ik4hUjSXqjnDSbQoc3eay3luIrm2aW
	yD5wGKG6idRhLLcwEzfW2l6kiAkhXZwkA2hylw/l+yNF9JEmTsUFCYVgmHUfVCK7
	+RNKKCo7NUovv1aVvsxYgnZg4Q0tuXOg4Hhsca9AZFY21J4OD9D0VuUjXR8k+gQ/
	UIpiFvIy4UuWn5HDQOt+crB/TCQ1hHqLC58qz8Kvi1Wy/wO4kbwW/pgW/E3OUct4
	J8FCw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796182116; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:08HuI4AueDpn/u3/FD4Ba7y1L4vhSZEtwIpxJF2UcjPs9Ho
	GqbHrgqIVQSaDNny4SEKHRaTMOtOEGYTTvp9uFCXerVKHQeY73kt8BA6jHIYZhQp
	CLmzaxZndXVsFwmwzwpKqscfOHbA0t6nUlqjcl80DYypmK77BnXzWAFPhjaxpd8H
	PI6EZd5d5BlbFgpLUwm8v9JJm5E5UvGqZ9ws0XEyhF7MFS/lOxh8W4iW3306o0WP
	Lv4NWDXHAnQllIzhXC2a+G1QmWB0+pvug2+UFjW37SN6izxqcpNaEf3Iy0jU9+pb
	1j8p2XKPXXA3Ofi6PdtmZV8SPkmNYfnO4KmFE3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:g2+guJiDI9GDxahzkNmIroq6q8TtHqH1VA3vkQDG1Bw=:I8qDnbLjGTKr/+cpbTjig7YlEwL2fTq7eqhYroEBAHs=;
X-ME-Sender: <xms:ZJAPa59GVxtR-0tsM27__c6rkHvrvnenKq9-CL5goJd9i_5vJrvmxA>
    <xme:ZJAPa__v_QhXIdlcpdnkSuVwur9CYpazYrWrfZXRXVGqhrwOOGbn2aNXtPxMPKX2e
    DJptjKSfpA3phnMC_n2Xai9EKuIXEn8XQWjPOPSZHPnW6os5ePOu7s>
X-ME-Received: <xmr:ZJAPa5QlFkZUixeXEgckkesv6QADHUV_8zVsUGn6WWUfROWQgVH5_PObGDk2Iw-K>
X-ME-Proxy-Cause: dmFkZTEF+zIaUpMYiXVktQVa/0GqYUxBCkgTBCIMj7L2YUA4DvIcCNFnrAtti9m66nqL1f
    nhvkXV85o3DaGbJaCk8SFKkhwHei59Pt5R2V0q0e0UlvV0FZD3+Kor4KOcXuDc8X2jfW0J
    /Mrdt9hkxxofT/Be1JzWm4O6oYRH8SWUoy1Xju93fVOocu1qsmSq+JU1sSNDR+lPdMgUhK
    nSCHViTu/gB0Qt3wQlp6KC1IIpDW3zmmHwP3Vgmd5SkMtgZWrdSkIoFw2u8svhl83bKmIu
    YkOjkrhTSlYOLEQPa4WM4ORhWpAazyQ0URgx/k1zk9HwxXg28Yg9SFvVmfxwVZpZIR2zM9
    PVZjEK1uvUAfgBQodxT9EZOkUL/qNl8DAts5ErNlWSw2V4ziZRRTOcCs+A1zz/3dllF8SE
    S0Pd4rPs9L7q3FIp1cIETxMDcAC6YGN1EfuZ87xoFsDGaaqBoWHD3TG2Qh3PO4weYIBEpd
    eqLOAMAnMXzJhft9tJq+ItRQWnwnB6xhkPE0E3yicQdnFBL/1YQVhKPJsNBeCy0M4zCJY/
    M2R5ks2aB/nn1PZK0SOWsPHxxzFi4Y7WRfonjxk/NVHOCXpH89fZplelbnEvfusukUcFVh
    Nto1TAsf6lFtTqUi9YbYg90m6hC0sMx+O7EyxJ56HspgLS7SMmg4YOxyFyXA
X-ME-Proxy: <xmx:ZJAPazdmUEgEbmAnwlhJn2SaZ1yhmMWKrX42teRh8Ji_625K_wYRwA>
    <xmx:ZJAPa9DDeTr1sDnKk7vMLCj5M8u7ap3jEg6faVvQXvzAHqc6Xd1p0w>
    <xmx:ZJAPa1mf0oHbD5eM6GbZT5pgM7FjRHLK01GlW3Esr-0MYy8LrVaL9A>
    <xmx:ZJAPa4cqvgkJHk20GjY_DJpWSy6iiDzMhoQ_Vxa9qv0iikx8XUYDtA>
    <xmx:ZJAPa1qB9tgkwrI6Xu_LInhaNMB82RuXRk5k0qxMkBinahm2GGXKNUP4>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 22:28:35 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: chenxiaosong@chenxiaosong.com
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	gael.blivet@gmail.com,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2 0/2] ksmbd: fix delete-on-close of named streams
Date: Tue,  1 Dec 2026 21:28:27 -0600
Message-ID: <20261202032827.2359479-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <a883d6b8-3d79-467b-a2cf-f6f9784274f1@chenxiaosong.com>
References: <20261202012941.2332340-1-icb@fastmail.org> <ec46c9db-2ef3-4fa2-9738-e9cf8611bd61@chenxiaosong.com> <a883d6b8-3d79-467b-a2cf-f6f9784274f1@chenxiaosong.com>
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

The test code is not in a state that can be shared yet. It is a heavily
customized VM with a suite of generated KUnit tests and a collection of
one-off SMB client scripts. All of it grew piecemeal, mostly as a result
of reviews from Namjae and Sashiko.

I will try to package the KUnit tests and the SMB client scripts into a
usable state and publish them on GitHub. I will post the link in this
thread when the repository is up.

Regarding the patch itself, Sashiko reported four problems in patch 2 of
this series, and I believe all four are valid. Most of them are older
than the series. An open can race with the close of the last
delete-on-close handle of a stream in the base as well, and there the
close removes the stream under the new handle. A CREATE with
delete-on-close that fails deletes the stream in the base too. The base
also lowers NumberOfLinks on a handle that marked its stream, although
deleting a stream removes no link. The series lets that count disagree
with DeletePending. The one problem the series adds is that a refused
open can keep the stream alive for a moment after its last handle
closed. I will try to send a v3 that fixes all four.
