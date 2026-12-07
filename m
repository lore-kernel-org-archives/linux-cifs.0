Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796614105;
	b=4HuTrUUioCwL7E0zKZk3Are2RGIMm9rwBLM0JdY9nhUtzmSnG7StUfcNpFyDbenuohvB
	 Ls24pHbn9/otVuUoYRtn+bVlU3ytQFetUQqQJlhqYy6sijvJVhsJFnWOECf/3Qb06hg/F
	 YkwoOY0vlL/gQDiChxgWdukh0Yo5c+9ZMSMkJ59e4B06u9NlTvJiHs0CjWOnsEBcD4HX8
	 XQjWk1FVfglepGGGB+jpIGB/xZIV+eghftPaMFa7XqtccNYb6Ob7GfxLo+Jwnu7ezAmjB
	 qMKcrVHET37F9eogbAhlEKUYdWJKmt9L/rn+9g/OtogslqirEubFRTR0b80FtWzkKiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796614105;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=n85Cm1M1JdHrVRt18SwpO15pbG3XV8ZdyIeqoTtYwU4=;
	b=J52aOR3hiCajE2Rj1WFpifbfZ+Yjh8sQuu01xzKdtBFaGfSTcAu3nGFEakl0a+6BHhzC
	 R1qEXyWIBS5umcdjYJuLsiD5MrOLxGDkbylQiavP+xei1Jq7CS1vWCLjCXfjTsoRZDZj3
	 9U0MLtHOrD68eyujXYW1rI05V+vhs/80eYzuikQ3FX7bqq79Iegc9oN/1Hi7wRl1Fm6hv
	 r7Q66HAe8lOTuMmOHfeB+2+3xV6agaUQuiXQGAD4iuYHbHMDvqUAp8on9aeK6jWipyl0+
	 EpCa91ly2wFU/rk+10hnGxevRgBVGEIReBA7hrp3z45tCsYfpgZuim2b/Gkalznv0Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=fs477auR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xOUxNdi4;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A589606A31F
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 03:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A589606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=fs477auR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xOUxNdi4
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id AEC14EC0366
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 22:28:23 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 22:28:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796614103; x=
	1796700503; bh=n85Cm1M1JdHrVRt18SwpO15pbG3XV8ZdyIeqoTtYwU4=; b=f
	s477auRR4iPavNC0LRS/degmia+48J0NbzVL7dXDiO7w9Sx63zuHjlAE2RIrLcPK
	3kTfykm62U2fQmJDDcm1awQ6cRGGtVKZpyD2peKQ1Q+r8dZd4EaAHiO2JxQabTrb
	BN8huX8vyLUfT1bscPhiCZWq15mbx54K2+zL2pkft1IRR+icQC43Qr1YI2lDcVg7
	YSTQtlrbSURvkgtC6RnLTkgXMjI4sklyYywfp5LedfX55i8uDwQHFpWL6yKJfNXz
	wm1DeQvnUIAoz0tZ5923BXRqqSCSZbBK5UlbWyaQGgwdlo6UPE1SvQAxHtmdXe4h
	sdu6OLv1JAxh6iXw2EPxg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796614103; x=1796700503; bh=n
	85Cm1M1JdHrVRt18SwpO15pbG3XV8ZdyIeqoTtYwU4=; b=xOUxNdi4nIctuZcNU
	XRAiuftrsUxEj/vjD0wUaZoeeB/z/VjNP1/sk5RjqGyygByp6FtxDq93GsLd+R6+
	jngZ0069hQEOfc6FxQLzOeMVOMaLw3jxWQpoetC90e1oWYQ++3EgUMeh0kaBjmJf
	Xk0XVK2DnTEuWsPYrRKltAMDF9jgBtXfk3op+6FRkfDyoqTKd4x/siSK9keLJnrF
	m4UuZNniDdGmUdxvcXwL7dG+U2V6hwPQolV74P6FdV4dsW3SzlpJK93da62eXTGt
	yxFGaa0ZiqAzhc8xjJf8V03seQxtzVwv++7xtCUm5SJPgSApV/iM62LDuBeodqCF
	KpK7w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796614103; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:BAx3bEt1xy1lByrYcucsWSBnm9A1JrxNBrUgfqQe6t8sowF
	5bvl9D0rcy3JrqhOOZzC6qCJDpdrFt6EW2NTYoDutk+3IZsGLj/SqJgGCUd4kAYL
	8ifyMtmkPPKEYFY5HG+gD/E/AYqqMUx1DtoJsRZk2zkN3KeQn/SMrcisl/3zSf1O
	Mj+/ib+DkL6hxdCqqY3fd6hHC1OUn4KT1cwL/S7UJIeKcUwAQ9FmnAuYT177p3d3
	W5JwSclKWwOz/lLcYf6veqSKbFycTmIiaNYKQDXgyoOnp+uePPkMHhvcPXN/58XC
	luOi2hgI/u1g4anmQuw/kQ42SES2z+zJbvjvpzw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PR9uCGblCL6qcRIYPdKFmym8CD4YW0x2EZqvow4RMTM=:n85Cm1M1JdHrVRt18SwpO15pbG3XV8ZdyIeqoTtYwU4=;
X-ME-Sender: <xms:1icWayb9xyKlafXpv2qkrVrnhPmy-6QxyJVm1BKgYkhvHKh-O6ro1g>
    <xme:1icWa4fuEwAFyDR-7tMxdN_nwwLGN6XY6f-1S4KC9CQ1bVStVz-1YIGHh9iRUt0UW
    qi1e9HjU-w5kG6pUwgMQVurmHr1ADAgJhnCR4sLsUcT-8wawc6Qhzjt>
X-ME-Received: <xmr:1icWa3mxW0MNVGXl2JMze2fOaw4Afy_KzPwtCMRnqC70EVrbFjASPGlIWu5O7GWS>
X-ME-Proxy-Cause: dmFkZTFpEF26vwuU6Pw/7giKMXWJp7emfgG+A9chr6AqXpCKMM9ZBh0Jpn7U94ts0RqWn6
    zRx5m04zK5cs6u/nd7Hs0rjhtPoQ+0Mmos0h9qivU90zI/xe2n7fhUX5OyWZYELbPb9fCB
    h3r+f0ds6oiYpcrTjbe9kYECBAk95BafTCinidqIEtvYc9ieORhX33XfQtnAtxW7bxuGFG
    tBNIu1dg8OGwzrGd9FTuFfhwAoPxRVuXt2GWdmJ94PdxsY4ZdtAYmghrgTVp+2TzugFSVY
    jVMBuHVxF2FOIa8eHXf3hURmgN6uLek9jKm4wId9JfboxHZWuWvf2XaEZTFAMi84Ffjdgu
    woTymkjZu4FKvzJAJm9bA0DOcNmyIKQtWRsfucOr+bh7zLLRbgvfx5VKKhPkMIxjdG1vcf
    zqc9qnp2sM/FpML5IKBqJgGmHqH6FjpUm7E8YjUT14MGAgHWql1RC6dcyseMT7oRDrwmR0
    jOckY2X8YqXjpA1DNFhWTSPVSOZTfEXXSgTWMVviLqGw5dnuxoBB0e2roeqS8LzP0Ch9jO
    oNAu8KmhyRZY61Zoh/vky2L/NclQ48KhJcBLs8gXdb1gCmqdzk4Z0cgRVTaMIQLtdv69oU
    g6Cn38N6BWkpZMBOKvQnvveoa9cgzh6owErxx2dpj3OuNh/LQ/bXMpGMghCw
X-ME-Proxy: <xmx:1icWaw2-C3I_dEgwLBQAyxucOIkaV_xTTgVevPqxy72CiFAYzcw-FQ>
    <xmx:1icWa4cCfCnMuRAt5UQ1ISqaJ8X2UU6IQ6XE8fc-lVbwysk5F_zF9w>
    <xmx:1icWayZu-DwLJ8K7IyJjw2gvTdVLCo3mhZzF5BQgDsLTdVw2xPqi9g>
    <xmx:1icWa1HMPzFBJvfav1PIG3xVYz1XhbTVI6-pLIdosqkbd4qZgPGHMg>
    <xmx:1ycWa0T16Ohe89t_wOiqP75jofy2LpEdSrsOPHI9wyQo_Q4VDdo0fBtE>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 22:28:21 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v4 1/2] ksmbd: require read permission for FILE_EXECUTE in maximal access
Date: Sun,  6 Dec 2026 21:28:18 -0600
Message-ID: <20261207032818.2517696-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206155254.47001-2-dennylin0707@gmail.com>
References: <20261206155254.47001-1-dennylin0707@gmail.com> <20261206155254.47001-2-dennylin0707@gmail.com>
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

I tested this on ksmbd-for-next 26855f3110fe with KASAN, in x86_64 KVM
guests with an ext4 share. Without the patch, a user who may execute a
file but not read it can open it with MAXIMUM_ALLOWED and read its
contents through READ and through FSCTL_SRV_COPYCHUNK. With the patch,
both are refused for the other, owner, and group classes. Directories
and readable files get the same access as before. smbtorture gives the
same results with and without the patch.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
