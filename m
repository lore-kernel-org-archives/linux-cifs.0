Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798243811;
	b=nAevB5LakrMl6fuHRaMh4a6vA/m6guXRSFmYFmKWammSvXFJnbutLIn7L4o4TSr7MhpM
	 r1sFCxlf2z+eBJq2bizb7NdgEXaiVYtZahkAiq76rFqIKVMbbfEe6wqeDiCK8o05GMA+f
	 q81MUolF2w9ULGCYJK8Zj3InhhjMN2eEdsQ/3LxekVcoZDri3PK6cK5ddAlyVUIVOrxos
	 sduviVQKQ6DjZOXBtA6FndJuX2VGFLFJk7ZWtzsvd8Ai7rWJxvd6ez4g8IQ89dbG+PT/D
	 kvtF/qKDNYdXQ66q+iDbeIhMkeFPmzmZlB1/WPY/V0zqeBn/YXG4jfmJE359F7qIAUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798243811;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=bsncDW9X4drJ+HJzkfavXnwpLZSw2Wo4wDWOM4+oOQM=;
	b=f36ehcge9DWwmuZLAzgYcJnWxI4856cfe5LjOr1c4NBjmdK26JI0HgmXefsbCqlIJzZF
	 uYNFPfkt16zR4rAmINdozPLu7ElZ/XvkXh7JrwmF8jgTcXFPTjDOcp3yCn1BMdM1L8G5v
	 Q021W44G4DfEY790bFU/cHMCsKdamkuOcW72+mj5WwXD46RMVEvIF4woOqdP/EYTS/yWC
	 rzIvd6oYccG47LDJbukfTBAZ18yzbMvFcPNvl8p9S7qIItFWXEDWkUQ0v0hR4lknFW+um
	 uXLLWQL9omYEpV/iFVqAohtGVyOlPlmnAAZtAWVypN2vlj/J2Z1SGl1gwxUzFhV/9uA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=khSA0O0s;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qvZgxvN3;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DDE2606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 00:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DDE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=khSA0O0s;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qvZgxvN3
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id AD03DEC04FB
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 19:10:09 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Fri, 25 Dec 2026 19:10:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798243809; x=
	1798330209; bh=bsncDW9X4drJ+HJzkfavXnwpLZSw2Wo4wDWOM4+oOQM=; b=k
	hSA0O0sWXWo3n6bhcpHhj83mhi+djVnwPhCBvhD+jnQHxzmWso0NOqq13ip7VpOv
	2W2E0RhrHrn3EIsKkamBKVHamKaTbo+Iua6JVl114MeLF27bGc1EWS6kLKN/SbuS
	e0yIqSlAAIedgw6W0UB8IgnnQzI7m58omTdLhsPbqPLdEbZzQ9apJ5Tx7sz7ztjO
	oQb1tnSyfsiADENBso7i5NV2sd9dywPw2d9PPX/qkxJzIVx2TBhWEdMZT8sUf49L
	xuuriq7BBKoEXLh81bwvFC1NyROs5nlVSD/+3FltuJDaBQdjzCGR/eJOihI/u4JR
	oOGv5eL6Lmb4RJ5k2DJnQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798243809; x=1798330209; bh=b
	sncDW9X4drJ+HJzkfavXnwpLZSw2Wo4wDWOM4+oOQM=; b=qvZgxvN3yqYKFlCH4
	BttOCfnsq2VsfXoXaj2doSGH43MWzFqrjBY0vHT2gVP8KZWoOcEgvVgRZx1Qp7FM
	PDWO0aL0KEk6SSgwLWLjPfWjR4CEv5fL6VnKgFdy6GgC1JHDszC2o7MDavkxqzQa
	lwOEtUqdXpMaX33pRwYyCRnIh6ei8jkN+DgRbsiSNAOko1F9vs/Ik/mgoPU7shSc
	/ALpKLJXiEe0JO5bpKR8R1Jz1XVS+gq9uaL25BsY3KGAmm2A3do4bdMbHgroMTHh
	YzdWxsFQJZbpfn3M5h99BDgtgjVpzVL48+mKvK1J2sg4OHFbeMujeJWISh6xetSZ
	4cfUw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798243809; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:pIRgruaCsj1+EumiKYFUP+9GXF/vNIgAoSSRuBRXFvBtkgi
	+xwwDVjeH4qn5UNI+3p2UDjhUp9nnleckucEd39EJWdkQo4Z6fYVs3FiNFVr2QvM
	uFe/XRTzFKHsHi6BsQhmKOLBB/KAtNB82LntlPmtvRVGx8s84MjDeZ/ADzCWMOYV
	flr2DWxXVlnJJ9obRDElI45N37eiSqNC/SmZPBIu545imGfxmqXTcZCxAQqeez21
	5z2/9G+AX/MeNKlvBncHWXmgbdCSQlqozXRapz9X1W3CFH71Fckut3OAS53jzqfC
	6dV49gHkgwNjydwLve+VVIpbTO4e3Ny5GHZZbQA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:/yMl6XsrCW2/LDMNqKo+/dX2JBDL276aAuwERpivjMs=:N5i/SB6B/iRklvQcl6MO00fqc0ITQaxOGIoS+C5yryA=;
X-ME-Sender: <xms:4AUva9k88CgohS8mGvxshWAQ0faJSByZ0ZSLZLmrs_4GDjMEjhbpIg>
    <xme:4AUva7Hizol_hOof56FV1Ed8o7so6cEdJ7SeXRG76IlioIGG8xx1NfWRDl0Q-AKWd
    QDxeZ9adG6wl7zFymiiv57Deo0xhLpTebierUAzMwDZ4dYxOuDBPh5s>
X-ME-Received: <xmr:4AUva15nMfGGB6IN6G6R6IE-DxSpe5Q-Tf2p9WiSh2dNYE7RJUOvPFHEn63clez2>
X-ME-Proxy-Cause: dmFkZTELkP6GbWLwwMzwjJKKxmdcIzp7eLfXi3m69tx88c4oBwpYOSpG8TRx3hTL0HwSo0
    8oiALfeZQff+s3txrZM0rnS3LEIg46FxvlbM/X6dMQG1wmvf/QzyxzehQHqXLQ5I+YIDKN
    Hclo9qwAa9GLiKi04LfNcEyt/G6+faGsjhSlIzKAC2tqCoFWlni5gNr/f5tKT7+D1pz4jW
    Z6X09rw8HXX33dqwbn6HuSvTHLAj+x3R4ARDe5z3F0W33wGbPwSi4wVgp1KKr/xcI7zhLe
    6CJiaNVVXDZpaWyvRtrPOrL1jyZjavSC2ChRil2Eciaqnw4z0oSOc1+w3W69wqcX4NqiZ/
    UtKXAOrsAZH9GsJIuTIJ8JXdf4VGGPtXT02PDsIin9e/BHh5DWekRqilb3INXv9hmdszTg
    GUm4g3LoibDaobpsfHdMsl1MnREfYDFgxJtig9h4pyoYsaBm+wl5ZhmPArLN1HX8Uilpwh
    aGVHb/PkhEIMcIunGT4xiclo/zSSj9ft1CV3Twgw65/63bBByPoreyTfnMuwbfRG/9FQoR
    Fu278450gvTfEdA04/sUY/5MQ72pXQnWONq/3tbPDeMmh51Lf//rj8o/EhD0ynAsaz42gc
    afw9bw2sziyMJpV687/aYoimh4mfUjshM3XUwJS4pegDXZCotRsEjOEuYqAQ
X-ME-Proxy: <xmx:4AUvaznlPnI61PGaiZo-YQ-7xzXyxZCZzSFDE7W8gua1pCZC5tbfpA>
    <xmx:4AUva6qj-SwV-j_d6UuWzF01zfpxprIE3bVODPCUtdnCXbQw8q1gbw>
    <xmx:4AUvayvLWg4NdBY6imQ7Pxpj1YUdtjGECODgG9KR-WEZPNIGMJBRqw>
    <xmx:4AUva_F-r7joDZcCSYI6ApK5ld3G22b2Dh33mQ9y6pt9nOhOzuWcrA>
    <xmx:4QUvaw2iGVVZepJUpcDBwWwtssgzz6McsNwbF69sP0gsO0SRj2LqPKQD>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 19:10:08 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Inanna Malick <inanna@recursion.wtf>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: drop inherited tcon on compound SESSION_SETUP switch
Date: Fri, 25 Dec 2026 18:10:03 -0600
Message-ID: <20261226001003.2304005-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <60bca7de-af32-441e-bb35-4618e650b888@slotpi10m24>
References: <60bca7de-af32-441e-bb35-4618e650b888@slotpi10m24>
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

On Thu, Dec 24, 2026 at 08:51:15AM -0800, Inanna Malick wrote:

The results below are from ksmbd-for-next at d22e11cbcd39, with and
without this patch, using SMB 2.1 and no signing. Sessions A and B are
on the same connection, and each has its own tree connection. Both are
set up before each compound is sent.

>  		if (!work->tcon) {
>  			pr_err("The first operation in the compound does not have tcon\n");

This message is now also logged when the first command did have a tree
connection. One example is a CREATE on session A, a SESSION_SETUP that
starts a reauthentication of session B, a related CREATE and a related
CLOSE. The second CREATE is refused and logs the message. Without the
patch it is only logged when work->tcon was never set in the compound.

Could the text also cover a tree connection that was dropped by a
session switch?

> +	if (prev_sess && (installed || !work->sess)) {
> +		if (work->tcon && work->sess != prev_sess) {
> +			ksmbd_tree_connect_put(work->tcon);
> +			work->tcon = NULL;
> +		}

smb2_get_ksmbd_tcon() looks up the TreeId of the header only for the
first command of a compound. Once work->tcon is cleared here, every
later command that needs a tree connection is refused. This includes an
unrelated command with a valid SessionId and TreeId of session B.

I reproduced this behavior with a CREATE on session A, a SESSION_SETUP
that completes a reauthentication of session B, and an unrelated CLOSE
of a handle opened by session B. With the patch the CLOSE gets
STATUS_INVALID_PARAMETER. Without the patch it succeeds, but only when
both tree connections have the same TreeId.

Is it intended that a request with its own valid TreeId fails after the
switch?

Thanks,
Ian
