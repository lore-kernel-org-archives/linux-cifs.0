Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797113606;
	b=bjD3xg9VXdpHYdCmMjNBXV1TbgqW88eXB//p3BFgcFYY6MRhcglndA+70l3dp9KbXkRu
	 lK2gmh/vC5hY/e3MGg64vcT1BjXfnz04OdGJ22lPF3My2dKjXJ/l7G6+fqsk45c2OHfWH
	 iNdsIv8RyjFsI6xCKwZnMDHW5VecFLxfx4Qiv75weRfTdASRYtoDXU0Kbo+daZX3rzKCD
	 KWXTi2WH9gLqmCglOh6ylrk/N5WLLFhFGPxSk5SYTleAPB8Gt33q0OjKkBSPer7rVxHA9
	 Hl/13/LkfFMsSsr3gmAfiFs1dcT7/cdHxMUKWlyYSKOhUsxkKXpaFUyzN+zLvOWqg/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797113606;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=OO3gS0YuoL9PbLFx6HcSBXTx3aVkn95r9sGqU75M2E4=;
	b=xHhN7uWs6lVbcYYa4zZ2ofh4+7waREjlXDyuObm/HTRgNw9TwebJzGNJ4SAJSHJyCNyW
	 tooWOKeinOB3HiyKoTbPzgihL5eR3zmPLKYBwNoDzhgA0fiCIoEW3MB4GWm8L7IYrTkzG
	 Ft7RFCQegE8E/MVp90wSsjyT2lrXx9D8rDFER4NW4Fz9PjZy2FOMKvtvAv7+c6acS+5e+
	 ZH50OpXzG3WRD6YVx2U1T6XokQ15H6EpHk5CRSdtBfaUiAuKENhSv4zGG0Top1jpx7rVr
	 uAgo4gDdmNFoJ/48v5Xkh2IcQlJeqCBpg20Rs8PG5FKGXoKdDWzMr/e8EKRak6vgUyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b="CG/XisgP";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WtmUJfwJ;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07F47606A32C
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 22:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07F47606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=CG/XisgP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WtmUJfwJ
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 36F8A7A00DE
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 17:13:25 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Sat, 12 Dec 2026 17:13:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797113603; x=
	1797200003; bh=OO3gS0YuoL9PbLFx6HcSBXTx3aVkn95r9sGqU75M2E4=; b=C
	G/XisgPB+4YsBam0jDnD05G1quIehVgwRMWJ+qg24+Ca4TGRB9lVHixd27yY1TTK
	Qitu/DGW/MAJyKH+ikqTDA6rcrcuy5W7oq+e97ZuGPIRrWZBPhSSb+Gj6mpe+EZn
	ZNU18DmeenaO95VkVnB8LTIS37ZtHLMEK4029iND1su2XqzQp1ce4dtNEXdupTqr
	+L0sXkR6coh0+udDO0FF3cFCTlHJ44idpj3Zm7fE/Vi8UGpCy7YakQKNlLoFO427
	3FjOV7vDuQzgQI1rODmqeCE0jWN0EZkFNIgbECBm4RjNuNKHmPX+qOhChBCH0T/a
	ZHRCHI1jSz0qAB6Ru2UBg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797113603; x=1797200003; bh=O
	O3gS0YuoL9PbLFx6HcSBXTx3aVkn95r9sGqU75M2E4=; b=WtmUJfwJezulJhscT
	377dGZj/IKHgtKieokIRAuKCb38IYJE/Nr5zlDa7nXJOghAh1vdel0HYZs8GeUrn
	6Mu0mlRXhtAizpI+YIYi+PP+j31LLebA6++GbDyoZ6nozMMusl+4XI6PyoRPHYiO
	YjX03tHs9byHc9tNIb8ykLDJ3ZGhSNjDsnmUnpDcFokdR5wj0orSYpgkD5CXY2Hk
	dkXGRVWZQyjNH/1N64Es6eYLMH3WQAzlFYQad/uayqirD/2Wm4z8Ya2iS03fSYOO
	T4DniwT39BWlo9/dI/NG+xCXf+gk9vNEz2PFA1idRQRKvt83FHnu2kRXKccFtrSj
	PJjsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797113603; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:X2svPEHLPVNu8EcXmP/mqXV6OQIw9JYSjzyIgCWPp3N3GYt
	znGQMA/rS62vmt0EqMFk3Co3PgnapJLgEAlmN27ObRq/03grS0uPGXbCzzPY68nX
	cIAZso0/g4LWJqZo8tMMJ0k03vZ3lbaYmraU4KxpdlAcnjhoXiU6pRd3WXczigpJ
	VBuv7opoqEi7gK1m0ubqny54elvvV2bGB91JEU2df9HbhUkIOmT58EsLp4/Fe/so
	YgplNiIoUnI5N5bw64NN4yoljS4YZ2GWzEri8gIq+y7y8vughRaVsV9GcXSiec2B
	eCirKQbdzVSmvqm5HOkCHIYCXaspLgy5V5VLpVw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:8VvtOLi3VwKUkzg1Ek1VH4VtoK1yP48X4rWoRT4m/eE=:CPDBU1EQDnu9wyB5UQkI2jZKFMy1CVlz1y09P9fL440=;
X-ME-Sender: <xms:Ascda5-0GA5qfQiwfd-scazE8ZZUeVUD0d2DVmlBSKUxfiV9kpNpOg>
    <xme:AscdawSiE8r-ZyzFqMEiMbhgCEcVyt4YDbNHFNNRx2IGiJFFLz3j7TDLAIA9fOn--
    opRLpXp6vvNXDpYClY6LO_XJjiB3NEOPqMHCIs3jaZTrG6i88h53BD7>
X-ME-Received: <xmr:Ascda6pouQjf9FKfNRZRWWD4j-dI8IEl7BG9Wr5pHzpFZSwbXhtXM6-n6s7b2NdM>
X-ME-Proxy-Cause: dmFkZTEGx9GWGvP7vixeqz/xI0f3ZiTF6JK35BLkpoMR//XbMJ6Na/D2gCZm8rrRgwXFyH
    iC6GzNunFcXVxF6CsTeF1d2gUDNqlnY1BeL+bXpX3ORZu6h2SHQvBggVKST6ZUB+C0cDRR
    khBoTDlmDmMG6iV6OtaktUzYLnqBVJ2CzcxI4aFJf6vx6KIqUVB2jcJ+kFDAvUCWGYx/B3
    5fIH1mezeATbIasLi+Y+BISP+HP5SbyDvfdVtQY3B9XXPZuxn+Sy5RRBnNXV8CxO3jPaeD
    7JL/wMphsVwtT0kfM6oZcj8T2LlrTJDi3fZeyKDvCym2GKtlL1sW4v1lnbQLaIDdKgisIq
    EysSNfhL7kJ8U1d7EfUOgChwP3wsmyI4WdPXIlDmARThjkSFBpwsTUJI12H5NEIA5kTXXg
    JGaYxpwRN/1Xy8bXF/5rPPi0kwe5BKvKep8k8Vg8N9wu298ys5iKpV/0TaL7vQr6t+JApn
    cAIxFV2vdIRuQTR7ARwJbPXkpOoK8NpRWvk5QaX9+3NPsAMDXIhqPVn4AhRFRg4rizRFUX
    gHJghXP66DKzsd4Yzm6M/xf9NX1B1HZzylcs3os5nFE2S0nM1n1nhHAxMAjYbHmIaYaGf0
    zXtxnUaQx8TzDC5IvhzxPYAZsZ/DXhgNB6m3dxgK/cabcceEp014x5jSJMLw
X-ME-Proxy: <xmx:Ascda9kBP0GNqyVl7xMLLsF6DLWO9nfx3TZlAESZe8mTvm-_rJusXA>
    <xmx:AscdazfvCMdWrv1khOwLeS5HAaFRw_9KqpJ1DwdSzOyTDFZ9CmjuTQ>
    <xmx:Ascda5r6DhD1LHDpJofZ4jAFBwb0zMCTrHfuYukBeBVr2KFFSBkE8g>
    <xmx:Ascda9MLhqbhnCR14xEMMTTrBR4bCpVotBqk0Uptc_sqVtFgKxcq4g>
    <xmx:A8cdaxYWY1hQCc2iQ-jv1zD6Pnvc_Hcpkbi4mb5oj88WzEsNhhp1IeLG>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 12 Dec 2026 17:13:22 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Hang Nan <nanx95726@gmail.com>
Cc: linkinjeon@kernel.org,
	pc@manguebit.org,
	metze@samba.org,
	chenxiaosong@kylinos.cn,
	senozhatsky@chromium.org,
	tom@talpey.com,
	linux-cifs@vger.kernel.org,
	icb@fastmail.org
Subject: Re: [PATCH v3 3/4] ksmbd: do not derive encryption keys for guest sessions
Date: Sat, 12 Dec 2026 16:13:15 -0600
Message-ID: <20261212221315.4084109-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261212162039.61961-4-nanx95726@gmail.com>
References: <20261212162039.61961-1-nanx95726@gmail.com> <20261212162039.61961-4-nanx95726@gmail.com>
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

On Sun, Dec 13, 2026 at 12:20:38AM +0800, Hang Nan wrote:
> +	guest = (rsp->SessionFlags == SMB2_SESSION_FLAG_IS_GUEST_LE) ||
> +		ksmbd_anonymous_user(sess->user);
> +	if (guest && (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)) {
> +		rc = -EKEYREJECTED;
> +		goto out;
> +	}

Could you run the smbtorture tests smb2.session.anon-encryption1 and
smb2.session.anon-encryption3 with "smb3 encryption = mandatory" in
ksmbd.conf? I'm seeing both fail. The anonymous session setup now gets
STATUS_ACCESS_DENIED where the tests expect success.

MS-SMB2 3.3.5.5 fails a session setup under mandatory encryption only
for a dialect older than 3.0 or a client without
SMB2_GLOBAL_CAP_ENCRYPTION. The same check is in krb5_authenticate().

> -	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
> -	     (conn->sign || server_conf.enforced_signing)) ||
> -	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
> +	if (!guest &&
> +	    (conn->sign || server_conf.enforced_signing ||
> +	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
>  		sess->sign = true;
>  		sess->sign_required = true;
>  	}

The old condition set signing for a guest session when the client set
SMB2_NEGOTIATE_SIGNING_REQUIRED in the SESSION_SETUP request. MS-SMB2
3.3.5.5.3 sets Session.SigningRequired in that case for every session,
guest included. With !guest around the whole condition, a guest
session whose client requires signing, on a connection that did not
negotiate encryption, no longer has its unsigned requests rejected, as
3.3.5.2.4 asks. Should the SecurityMode check stay outside the guest
test, as before? The same change is in krb5_authenticate().
