Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502592;
	b=5McGBNHDzFf7ndnuM40cdmaMgFYv64IWzS1CdQJZmLbvAZsjDmAedAmqkhgDfSgflzt3
	 9HiCv+g5yuh826To8gC4uNdiNd3Mo4AuneYlOGUKOBEZxu1PWKA6myJd+kqwTOEJkIJK5
	 bmhRcwE7AWYq1dzDUUF4d8BUM+kpzqOcIWjy3hNPqHzrgjLg0fpbG5FGRlQY8zGfKelk3
	 A+CHWe9pfQKi36NdT+mv1A2moEOO1U++1vGFse0hbEZsP1SwJxBI95qTT00JaMWSctbNJ
	 xQwpFYPPAEIaBcsHiXUBbZl8nQzAc2Iqg+yNtUBholnlqTal96EbS4K+OsMK+tYL+ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502592;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=5/UanAp56LRrXjKdEe2H0HXxgzzDhMSmHbP6ja3xiDc=;
	b=Wkup4yGtbfcGWArXSZhA5gae4Ec9YLmK8dNge5iDY1+0e047VAGh2ngLIz2JQ384lVq0
	 pbC5pGAspTMlZ6EeXysQBCaOdC/K037Pwpc5WMYFbO9dEJFuUqCzeBwwq4bUddZnGdOQO
	 aTHlDLNrCLGlt87VtG6mEM9dgSZ4e3YNUyE39Bz6RpJUo6md0pK3CYmqMW8C6CcAXvslc
	 3kheGbWBxlRgVjU41w9ilmfLtmMS3LVJnxsgoINEXY5toggwlHoYXZr8KSCqf/jZEI6+h
	 oJ5P09Xfm2UpuTZ6Noqnv3GM7du6MV2cP55besXxnPvgJDMnAUJ9AP3tSNImZTaqrIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=lleCgKDS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O84R+PS5;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B660606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:03:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B660606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=lleCgKDS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=O84R+PS5
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 9E81D1D000F1
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 19:03:11 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 28 Dec 2026 19:03:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798502590; x=
	1798588990; bh=5/UanAp56LRrXjKdEe2H0HXxgzzDhMSmHbP6ja3xiDc=; b=l
	leCgKDSXUCRV+NP/FUgrmpPG3SB7ivRIB0tCL/PTJRzg7OBe2OgXP5XzmOFHkx7h
	m3JbSaPeAhDBzDkMEtmeTeDag0zX8j/vcT55LYfhV0xzlveLAxWCqrcpLhg4PGYi
	aLhs0BtZhMqEqlvoAxv4HJPWcHQ7U2uNymCXcZV0T6SS8Qo5+j2x4exucwf1JBcC
	gI87ZUWtdJhgFRlave75wDTaDZBRyLjzSqdKhsK8ZYGdSIcNcldcB8UTNprC0m9A
	3+Gn5Rpkpo8yyEOkdqWHgUcA3QTgEV7Is+bWmJeA7QH/voo+BmG4ipSybc+RVUhy
	Iwv4LFCKyz0qIueyVUUPA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798502590; x=1798588990; bh=5
	/UanAp56LRrXjKdEe2H0HXxgzzDhMSmHbP6ja3xiDc=; b=O84R+PS5sbzJn5ZkU
	0qOoVLwQUmL2n65BvA5FdbJD91LPDEZbqNMqSLTAhIZphze6LXeH34XJ77DfPTtb
	4GqsL+I1GEaiurHBUbKwnD3iY6/7fkHO9zmmO5cL0noyVt/tMUQUXIk1n+FENlh8
	lD2xa/YDFEoFclKceTgWaP6rGQkVnuedZK9ztTq7gu/JDcgNyZx1p2FZBWJ3esdk
	whCC9xrBq3lc3pHvr2wxjvJMGqoWtsP6BsAw02wUPN53Bi7QirMCZkJ0HHvCeHQQ
	rQnQdRyyvq8zEDtZaLHyEFXrYwfH5RCMbkFUnpMJNt90aP0JkuhAuYcRt9e1A0w2
	gPNDw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798502590; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:i+IiMDnb8Rtzmjm/I26o9tCArHMiKu0iMmKilbeZbrI0JSn
	MMT5R29JEXn76cjxoHCTZ0F3w5qCnQCXC3lqAPHZwIyAZI85zpdlgJoN/WzGEZuT
	Mppz7vpOUCZTXcUTdPdBAFYkz1J4rmglUa8sdpWphwwteXPPXpHBdv3FQgG0vh/2
	JD9iKafNS8uElrws19IiB7RCahXszGTtiNDuPuQmrMHMDzbI4neMGQ7qvp+z2t6W
	e9qatufAdmEVOZ+w9ZBX2jCvD8oCwaTysqGD2ZckRhX9N9NiUbjcFYiK43wkbvIX
	tCRPuPlYHiNr7C9ZWpb9it4sQP38PQDxfAi0I7A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hvbcDKCpyR+cgx0T2N7MLYq3+On6kJ94kyMuuDS5bEc=:HpvtJVd4r6KYlwM0SthuPS3kfGgLW44jZcFeDV1PDBg=;
X-ME-Sender: <xms:vvgya8nMsShek9H7lo5odgpNx1h9694pCpYB_KFPlq1dSMcoEwy8dA>
    <xme:vvgya67CZbc8xRHKa_skZecw4ipjL7yEPIITJkEnHD5pccA0-MCyVlJPA4hEUgwhP
    h61rSwmyT87sVLBNZei75CD3QQbtNhrvuJPZP-eSzCGJ8YOhWt90PE_>
X-ME-Received: <xmr:vvgyaw32MHOwXIu27AW7EEaXvF-TYDK9ln5YA2Oc8ay1ZNFPe9DqdTTF92agMKjF>
X-ME-Proxy-Cause: dmFkZTF4Jpvs8fJ2vJNTmslj8yHrB7eRb0BUsm5eUSaS0DssdA4+jdgAG2PNqWhDS+B5zf
    fIdnUSy3oi2mpG4jMz/bqcGHumDN1B1Mb2oLudBkSA52ep8+E7GvhTEt1Z8lPf2CIrJTwU
    baqbOJYdIti7UgWmZ49yzrMnEXtK104SUgns9+zOiRXBx7exJbsVoOToeOIRenI2Borg9B
    f3HnAqRSZzYNGvowrE2VIhmhiC9wuxaZkLrY8HA44wjPyillIeuO9Mw7ORA+laj/txko3i
    SSgka4FojTnTIj/ehVjZzKiY+12OBYJ0iaRKyJJkNlmL3zc3ZUMKHQ3t1C/O+Z8dIhW7AO
    zVpmegfM+usmIKvsagYhN6vZNGRjJ7JGFWoTwlpwP9TofsghER1ZPdUQfXNYI2Yc+rQ3Mv
    yzJVfBDQFlLRzkvORIaFv+ewnRmH8QH7DX7dcEIKt9nqOuvF89QGxaKOKp86uJzTMCRIt4
    ZGFZIZOvR1n9L4oiv2AJRFUYbuZ8oApTznPiHv8rx4Os3UFvoc2QuZL/P6FmzJsO3K6mjH
    mM0jwag2pRA41nOJE8sM0BDP89Jft0DjFsbMJYJ6EnPRzSseVIEORRxiHRJXW4D/RoA0Vo
    uA3/V8kXx+nkv3skkD0QJXl/AsXmPWyQTzINTxztw5siq5Cqi4UukX3NZdIw
X-ME-Proxy: <xmx:vvgya1GPzZezd96sFeiyyGae0EzIThpSVIqTVWYPdKOdlakfTO9LWQ>
    <xmx:vvgya_hZM9aNl_pl8uEcUQTAURqenxs_T0DprFPP6lAhupNkInhoGQ>
    <xmx:vvgya4AcCjiOlPdMOLzmDOH4nB3MWw1bQip9NTOZ9tL3n21ZhoZiUw>
    <xmx:vvgyaxRzrLpKa08QWcW5W7iGCFIhveSouPd2srNtWD6HTLZUfoubNg>
    <xmx:vvgya7hUpnv1vttSYgAZP2-UpaE8gwvsZo_uK_V6QsOxSFdXOyOT1d53>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:03:09 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	ZhangGuoDong <zhangguodong@kylinos.cn>
Cc: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [RFC PATCH v2 16/17] smb/server: size five-command compounds for reparse point queries
Date: Mon, 28 Dec 2026 18:03:08 -0600
Message-ID: <20261229000308.134134-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219063408.660226-17-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com> <20261219063408.660226-17-chenxiaosong@chenxiaosong.com>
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

> +#define KSMBD_COMPOUND_SCAN_LIMIT	5

Five FILE_BASIC_INFORMATION queries in a compound now allocate 2244 bytes,
but six allocate 4194756 and use 676 of them. Is the limit still needed?
Each command adds at least a small reply, so the check against large_sz
already ends the loop. Without the limit the six queries take 2692 bytes.

Thanks,
Ian
