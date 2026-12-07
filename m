Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796670187;
	b=q83CojXUFFuka9O/wkSfI878+GbG4qF1OX8SDZubAl97dWiE/F0evv8vmcemO04SJtlI
	 ehgDx+HYF2ULFRwuBiKL+cO09O7zD1Htb7BgR3feR4SRRFMHFBw06ReKKj483d51yLUgg
	 6iYqLwjcSk0ycUUoDH5X7B0dD1WE39G61Wl3vkB5HROvyuHL4uYh7LKr+DhxsczxM6GHi
	 jLFVJbGbxVMq8kL34bbrmZ151dua+8MO9jXNw+I8XGyqdT6Yj+Jz6niOitfrf2GDHwDmg
	 iQ/gpWzGkq5TNftIW9xd7OYktxiT86npVHoK7OesKXWlO2BtoZLYn0GF77SfvR8qzYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670187;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=cBceKTZszbqjBWDf5E8KJBMibOWaQ6uRyQc2L87l+Aw=;
	b=4wXdIUwAtrs0QBjGC3dLkA3IuHGgWLGaeYFQ24oLQnM4RjglWTYtT3mFvaJD0NvuRYii
	 lkbMRcB1mJtdasS/7NTDiZWraclL2My+laYvW1+I2UehuomdMHxJqspBBRbuAOszGR1ci
	 CtVZxUbvn/KgYr5H8XXIBKJtxlgnUKx6j30xnjZaxZVPjTC5ZvzTgsI9vEitYV5uuBwA+
	 BvCJ5iOhDf5C8eIU2h3DHJ97ezeiP1T5y20QwHucuhHmWRWmrETVk7YcmDfqXrYLqQ+oG
	 9Zzpa8bzseU5/2yXHPKu7FTy5g1TDqOyk7BKn2PJZoI6427HUxE4S7JWO+LzzwjWQEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=WbNjrgZi;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LDF62Ktu;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F840606A31D
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 19:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F840606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=WbNjrgZi;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=LDF62Ktu
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id CB8FB1D002AF
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 14:03:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 14:03:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796670184; x=
	1796756584; bh=cBceKTZszbqjBWDf5E8KJBMibOWaQ6uRyQc2L87l+Aw=; b=W
	bNjrgZiObAoI+C2dz19B7wAlM8RMHAWkvdhqaouY+5S8JuC/wb50DO3Y+J0YhBpg
	hOq5W2y5sPUxKOuljlkqJZTtY2P9ADZ6zdvjSHqZK+upXWwQcGaNuS23yn3woZWi
	nW+nua3V/UanGzCJHzt4Cf30421w98Q1WDgm7mBBaz7aKvUI6y0TYHZT0qNv0jl1
	MevdwW6WSaAP2ubNMr++6Vawwj82no3AU8g7ghaTsPnCSX3l72IoyuLF3S0oAiNL
	rcS9CKs2Te6eOfpPmKN9dC9NsE7JZZetdMpvK2rIGq3+B04wozmfDZmgatXdb4lu
	50z64JvbGDbA+a6+NGGsw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796670184; x=1796756584; bh=c
	BceKTZszbqjBWDf5E8KJBMibOWaQ6uRyQc2L87l+Aw=; b=LDF62Ktu2AU4kFxwB
	9AcbujNjjUQyW58jUyrYbgQrZm5p1VvlBIevHF666qpMctxwkKrgZ+wsZRDMBvvn
	3qG6F2bbs2x2snM/xsiWYo1yAjZF/mY4voSjOH4iU9BBQy8siMdrjmlgWpfIKnAs
	3gJp0hc130k5pGVhQcz5y0h8CxYME8OEWClLGlaIzzoCuKp+xh8Stiq5QUiNj40U
	gIrHoMlH80+2jIZBkO53qEYF3ChaM9iwsLJtkATTFWpbA3oEeXmMnIl9rBk0nA3f
	tQeH/WA3Hcn7uyPJKPnB2NFkYRaZCTt5MwwtkOvHwwgT9UaQh3JOohwSyYma8m8e
	THc/Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796670184; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:hjvK3oW/slnakuugv1NdrD/2TvRc/N4MOd7U/UGwutMxw/Q
	QDL9q+iwNSSHlQz0VhICVMw5JQHsSICVDnyISU+Dlgr1uM6LcYr3c+wouIHI+4/q
	zLVPbzCgQQV4frFg+3kTDTlHWBkMdMnGsSJR9ScifE5w7thfdEGOT8xjdvr2YoSU
	Grb7cOeS/7ZZm7gIcalFrBBm/e2/XltbY6RlKuzQlbW5bhgX8n//a+jU7snNcggV
	xyd2G7mqHyVfxvIXTiHs0hUyxwFm4XE1w700SQCEpD9rrpGlDHBv0L3jQZ1gPpDm
	w7XQYGOQgNyz1dVe6O9KXAPjW3MRqmJdZ5dCuvg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gmKpLspTpgn0meS7xOIGKPLb8yfHNHVQUJ2wsuUziIc=:aOCWU3qHyhthBHPqhIbE1tIKncFyzlpWhYUZ9MzrC4M=;
X-ME-Sender: <xms:6AIXa3vBd-U4-bXfXdKA1OK5IztJ7lyLOtn4RERFfI0yOuM2W9IPhw>
    <xme:6AIXaycBH8hELK-keCjzrz0SpvkHdMfv35wjpYFzcdDkUkn0_qx88mVd0u1kKCTPr
    6x1ogkJW35iHK82ooW6xSgbepRkhmPM4pqZeRvs4a0OHqNmDvPAnhZJ>
X-ME-Received: <xmr:6AIXaxYWbxp2gMuQ7RIlh47uLSs5xv689ZajrGeY9Shiy4q8KxpLeAyl6cqO0XsH>
X-ME-Proxy-Cause: dmFkZTE23Banb6MpRnJDdyHQv4eV4IhVvQ+1Q9P+LMOvZKfxSyR9Bly7RRGmqCNTgPnUt2
    gGr94cEbcX/il+Yex7MCERtUUBsmAD6tohmu4paCXwaRjyKELjLU9iF5GJx2kQyM8n95ri
    2JRrMDx2sKeJNkKqhSB2jCASUTdowNuAfssQRGIT7LPXtRMEfxTxUehnD2X4ar9H/eySEv
    Yzj+YpFgkyU5xQx818k6M5KUDRk8PpLZJ1j2PQmR+BFgfZxuhYEHAEqhkKr/rrwgIyQQo5
    t+Qbo8HBio3U8N/4SAHTxQMXU1VqwqoSZO6BmR9TwFSJ7CJET4X8hTrcRD5XKiPrEVfrbg
    R9tGoGahdfM6LnYtmpdDEoCuftGyHTqQO0soyUFxig1KVpbV34QYQxG9yX+GoKdoQ1z3mC
    t5JBR1Y3U+O7M1Y9jfuUPj4g4aUmDGzR+y/bd5dNHOghmHhSltBZp6vg/ZfW9gRs0mGgYL
    eX+mDXpYTdmClYjxUhdqqiq87WbKN8OCDSNrPWZD0+Q9+/71s5tn1AVBbd5SZVFu8W2upz
    FdExKTpaYnY7s15y1zOOXbscM9vYocKK2gtUvbbA+gbqOvm2DA5DALFPRwFSvcyuPKPGP9
    hjXQVHv3VrqallzO/Klq6ucfjvIUU1Nn+YlkNQsegqJ7mRCyH5PAgQdnbxeA
X-ME-Proxy: <xmx:6AIXa0YpJGCaESU3VXpRVs1EaknoX88pUrrpo2YVNrWJF0ZoSBMgmA>
    <xmx:6AIXa2LHxa-cynRajWPRekK6TUTVMpyzqwVhcdHTGlyuXP76j35MpQ>
    <xmx:6AIXawvRY4WO2a9x7O7__o7qXqYJDvRnBuBbWdTatKe--kCcqHFYow>
    <xmx:6AIXa6W4kUD44DhiNaHVBi-i9t7MCiK3FFXiRARzrQAH1KVZZ8dRsQ>
    <xmx:6AIXa8gZ2uxKvVwtU63QxE77ZAG8b026HsnARdczf-V3gtTCNtT7TJW6>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 14:03:02 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Andreas Claesson <andreas@aclaesson.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v4] ksmbd: build a response when the connection state stops a request
Date: Mon,  7 Dec 2026 13:02:57 -0600
Message-ID: <20261207190257.3215720-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261207-ksmbd-conn-state-rsp-v4-1-fc78223c05a6@aclaesson.com>
References: <20261207-ksmbd-conn-state-rsp-v4-1-fc78223c05a6@aclaesson.com>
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

On Mon, Dec 07, 2026 at 08:02:26AM +0000, Andreas Claesson wrote:
> +	if (work->sess && !work->encrypted && conn->ops->is_sign_req) {

work->sess is NULL for a single SESSION_SETUP, so this block does not
handle it. A signed single SESSION_SETUP gets an unsigned response, and
an encrypted single SESSION_SETUP is answered without encryption. Is
that intended?

> granted. A single request that is signed, or whose session requires
> signing, gets no response. A later command of a compound is still

> answered: the previous response already points to it. An encrypted
> request is answered encrypted, as before.

I ask because these two statements in the commit message seem to say
otherwise.

The two problems from my reply to v1 appear to be resolved in v4. I did
not look into the findings from Sashiko's review of v4.

Thanks,
Ian
