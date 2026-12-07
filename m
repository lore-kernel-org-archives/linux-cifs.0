Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796609699;
	b=p8zKBISZxcMFPfp0+f6Tg72GCt3oIEBaZ8Af06Fa8Nmb5zZgoIVM7vSDZr83jEU8d8y+
	 7/mXFrl4GodRndK6LXKVVFBrlTMtPaNl23EnUdmPBUMtUmHtN7hssg+JxvqCWWRbz/u1W
	 1VWybG44fgTsw/SjOUYyuveIsoW9n2B29K2iVNapTw+6sijjaVhfcb52iwbAaCKK8HP0P
	 j8OPXltTz397FKifcedps/9l/YZmUr0oJmkKPL2IbwdiW1GkbvotbG/In1GZD3M0luovV
	 +uT4NiOUEhyZdWaDtFycd1R3q9h8U1F7kbYXSE6F8y98DGkX1r4i2EiaPAe2DjSliaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796609699;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=nI7+7dzLVksJZnTmKNo7eOaW+4VsqX/lg8lYLc16VpE=;
	b=nMyud7ejwjdIBv1pnkQrpz5FZCNZWFdR+yk//dPg45zY3AqacGmkQhEXrgpijA9l1T71
	 mDjHKOhR9sYge0o79twx0JscZdWs2pAjPVfOl429k3kGGZ2VGgkkUqU/QMM+zrm7pyan5
	 TS7yTEBuwKSNoI7LSGfN+JWwtX0Lv8iddZhgZn3pgUCMLKxebr9Scnx8Nh0DOitcRHw9A
	 6vv0H9pb2A4zKwHSzwMsqrCbJviYlL9CKXRxZ5z0/r2jU6ZSb9Dc783E6uD9SIoASb89Q
	 CdNHyEIHiPJWoVq0i3FWVo+OWIruX/kJHfdolMzPG1aA/YoGYpHLgo/I39256WLUAFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=TcXtdKCD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="e3h8u/ND";
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92477606A31F
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 02:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92477606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=TcXtdKCD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=e3h8u/ND
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 841C71400171
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 21:14:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 21:14:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796609697; x=
	1796696097; bh=nI7+7dzLVksJZnTmKNo7eOaW+4VsqX/lg8lYLc16VpE=; b=T
	cXtdKCD9IQJN8swmQ+DlXZRbVXs/Htn6bH4NOOZ+6nlFAGWb72yogcAwXcAqJ21u
	5kZOli3kdchjJWR2jOLgVBMGBkRZilwPK4LNT6pXIs5+yaxlkycfbSyffaSEYjk/
	RjEg8oAF43ZhK8wRa1AsBBSl9gIG/VMDFNxvNCVhRjUNf10T3RVG1sBSR6sumVte
	O6uTfKG18venp6LBem8fli5pDpmimdBjFjoW0TF+8h+Iq+VdMBhmwPebt/5b3DCR
	meK8ZpbNwNVoMny/mcvMWJw9U4A1v5/dQavRgaw68/KYsDdSQAfgWrk1VtByKO7v
	z6Od+55sie60zn5OOvuFA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796609697; x=1796696097; bh=n
	I7+7dzLVksJZnTmKNo7eOaW+4VsqX/lg8lYLc16VpE=; b=e3h8u/ND8RVwBv9Un
	t6XoJJKCCW6wdO3vEMf3tCC6QJsjS3Rbr+PYtZ3OuqG799xsK946xUeKjpDhdpxh
	zMNXGR1g2+A3Y7pSpytiOwtVHHJpkWFyaKxlpn5H3QEFPmZDXBFMnyH2yWcOC3nC
	HAcyqhnC/bLyahj6M5dUjXD+yyw87BfpmvSuGN447HRs7OowRbMRWOuPa6FAsS7e
	izh0/Y2z9woERlTzKPA2xgKXWlUHoHAifI4NbJk11oVY6sKesk9PJxemsflizAyJ
	nqD/Ew0bBApGRVgKs2DpKvdWrRDxb6eKP97iU9LH44Kk+MgTi5/TOW/7Ciu5Jbxe
	S7wLA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796609697; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:th5ldh4WvKCa4nKLhikCZh/NAWz7ZgKjnlCKMjXb3QWLaxh
	+U5ekrydVTj2g59OrjQzUgzZHDlsHahVUOKuJgq5uITDCw7Cc/uaFK3biAcdefYj
	VTzEq2popznxA9x4qwg83ON4sh8RBqbb2yIzz9GZY+NBqgD3IIVDoYRmlzSXPCej
	+OTQZDsV36kA0XSMxlLlunS7/DHPHJbTaIlFDdwf/dRRPefOa59vMqCmdz5uVOVE
	kQuzgngjbl8J7+tDHEXHhytzyMNqctkHua+I52Tj3rfgvdZ17wYnVgl2Z1psd7wk
	D9L/9Id9TP9je2R/FVreov76sreK64lfMxRftfQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:duerdLpnOatUmZayjRk0m3/3trzd9OqvACoehejZjRE=:nI7+7dzLVksJZnTmKNo7eOaW+4VsqX/lg8lYLc16VpE=;
X-ME-Sender: <xms:oBYWa11Jq2eOUjJeOk18kcM66lP9YB4EoZ8bIhuWvR5uHKhf6e1Dyw>
    <xme:oBYWa-XOYU6O0eyxgyIdHiIaA2qWHMpniB3zM-SvDbXen0NjLt4R6YjHhjMauTWDm
    _P6sQuIJkqdDyyHObpWGyVJhH2TLPeUMJGdVFLpfiC7k29aVNPPKxLH>
X-ME-Received: <xmr:oBYWa4Kx5ntNsxe6vBQ9FcnDPzV6OJY1PRoXHw188VS5hoadCm820G6QM3fbDp7Q>
X-ME-Proxy-Cause: dmFkZTGP5pxnqC6eZz+DdDKtyJ8q4t/5ze20QTEmWRr5Hr5MY/Pvpz+c93OhDhJdcIz5JF
    mL9rS1CgEDs0CdjyONqf7GV0LXM3A2OtNm3aLynztN4gSNTfuDwPjUtWP3Kqp6NBhJBgyW
    bht+YAKQGtD/fc7YScnx0dCA4k3HhMj3yfLM/5vtUKGNl58FvE3E7RrtY/4YetImTPE+Ed
    wqxbUuYZW1yudIfwMvXly7Xxy6ftnVLmF2U0vD8Nf3V+9NZIyoMuFC2xeG63H3PQrEsK5U
    ZgqSXHixdUJvvnrZY1hylKGGXwi7EsPRmCuNOKJ1M1lAbvrO1B7DKCHezVkcseN6a96Hd7
    xko21VkjibJUk9VC8rz9CK9qtdzCXQ1hh1pSrpz5kAkTLxxcHGtc0jJPYArn04mkYceN7W
    1dSflHiXqwcP6D9457cKBgTnwZ+YO1750AdqTj70QhK59fA6qtDZeEoWA5B3O+9AsjsYGx
    cQKgA7FbSoJj888ZKhHXyAQULUNPJOG90mFGg+hPD3qhF8hPl7YTN9x3x/v+5hZAM3LGgO
    KBu+TmHPkKDTxToT0Qk3vONxkIMj6PnNv+GuEomq1oRS09ejOqu7efgblwGn6TWpwJttwG
    JUZ07a4mzpKZztsMjh/zRFsFMNwILGJLuyybigP7AIAy7/LAWSofE+5Tn4FQ
X-ME-Proxy: <xmx:oBYWa43OO_NWJpJyEbqFmCVXLy7aXqni195U7SGYxL0n7lggi9zvzA>
    <xmx:oBYWa250ukNfcyfy0wv5Isn_YLDSwWcJcWbZIMfjgHUCknoeIQvUww>
    <xmx:oBYWa5_Gs2YaV2HPvB-1_gaO1Oc-egAAdiZso2u13sTxRrmsXmA5Ew>
    <xmx:oBYWa1XHbK-JblgEQpVsa_CjSPMVtg_0JD7-vHnncrQPvyd7wtS4Kg>
    <xmx:oRYWa8C8D9LuiiDCOcZXT195vzFFrlWRORGnSqPnt96h-Sp90r5KMT1Z>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 21:14:56 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Zong Cao <zong.carry@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: do not grant FILE_SHARE_DELETE in smb2_set_info_sec()
Date: Sun,  6 Dec 2026 20:14:51 -0600
Message-ID: <20261207021451.2494284-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206205605.1574119-1-zong.carry@gmail.com>
References: <20261206205605.1574119-1-zong.carry@gmail.com>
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

I tested this on ksmbd-for-next with KASAN. Without the patch, a
SET_INFO for the security descriptor adds delete sharing to the handle,
also when the request is refused. A second session can then open the
file for DELETE. With the patch, the share mode of the handle stays as
it was opened, and the second open fails with a sharing violation.
smbtorture gives the same results with and without the patch.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
