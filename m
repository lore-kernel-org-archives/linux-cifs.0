Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796254280;
	b=G+dPPD7HwXqvWRqh4rrt6zR2/GyuwJ08ulXsuxSVG/8a8K3iWxRh3OS4pxppiNs2KKpN
	 PG3J+CDp22sC6ugwa+kjVIYN0JNvvYFKV4AS254g2rwhrDf3twnTb0bmzJKgmwaKdvEAx
	 hnhDJi9Iavn/mI3VBsiviqtLcRfgMgyBpobht+KupJ4Tpe6H1CwqSzrSJhJN9XOIHG/ym
	 LmsFxkrOzj560q1A3hyTIUxfb63hnrqu5isx3GcoxN5t6ssbVJ6MC6KZIbaEZVROR5Nfr
	 6Jn2WaBE2BQ5IF/KYNbnlWO2Sd6XZ6+eSd9fFwzBYrYBFgtsYiPk5roK4VP5yUbeReQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796254280;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=43AEp9G+KAs6bwMDlKS114X3BWfvWj3yV3UwP3IRAHU=;
	b=1ySBsjqPwlObDJmpYg6okHJJGjssYCSwJODo+JtIHuwI2mr9kGXIWgzYB7f3YMroh2Sf
	 TMAw+gc0QiNECPJJsPC4FtQVj9iaew2XyUYxHkADeuOp2YQjjjrgAUXhMesFma+1diheh
	 hHCE9jo2v/SutPkpbTKM3vIYrCCIhCGvl/EoGYsu3KEpb67fSFwnGvTOb4o3C3SVFMJcI
	 ZFCxlmR7Oz8r6vxeQKLr2g9Bzl0hTlImTIVwXqqNJaIkcLt4bA+6PThpMFDezvliqDN7z
	 6p2icosNidUloYZlyTqs9kMPsIvOC3BWBRbxkAW5KibiDuuCj64HS5B33ySbvsMP2Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=YpFMZECr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Qvk+TJag;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F4A606A322
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 23:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F4A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=YpFMZECr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=Qvk+TJag
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 79C821D00211
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 18:31:19 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 18:31:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796254278; x=
	1796340678; bh=43AEp9G+KAs6bwMDlKS114X3BWfvWj3yV3UwP3IRAHU=; b=Y
	pFMZECrFnjf8+mW7YjRylxCGu1TbzUtEvjXhTzHSTSRfo7pyiFyEh0UX0uIh2hAs
	Tt4dJ1xma1OZQJdse3hVY448RdaBK/SPyrJ1nN21xf3vZYFXzmC3yd6akinfELVG
	80DC3rEj/S0DZAMyDTZV9JHbUzCaGTdKb2WogBZz474V6kACwxxBuGzB6jitV5Hk
	LIQxXE780VVUscPS5vokbAU7fQngFWiWENKm7L3sYZ3hqgKzl7Jovy6DUrysKR4d
	z/AFoS/eUsVR1hpA70l7FFHpR2QXtGFhFIbnhO3NGfDMkfoPpPmbHJS/hgrqV9sJ
	eUfl8KsBAKS5zTItXoqrQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796254278; x=1796340678; bh=4
	3AEp9G+KAs6bwMDlKS114X3BWfvWj3yV3UwP3IRAHU=; b=Qvk+TJagm1hMJ3tvm
	ph32FjruRwppJd1psVbkSO7GVMHQMqx30PlgQ7E5XJIdGHOKtY5XKqQl4V7VfmG9
	/2MpKcae/KHABLTSchQyaxCncyemA3aXRSedju1rT8bEhZgN3TgWsSDVVp7VYLK7
	Z8Q9hsjFQl0CnZAdMsCexzkfl7g2Mqu29r9tiWWKiAj0Z15ox/p7aT+5H03VJxPF
	AtPRl2Lj38VbU8NkkWFv0F+vzUl9lchxAMRkKFdIcPy4bxoHv2CjKK7LVoYkU14+
	GDEe2SWRfd3QNlKH0Uvn5J+0/299Bs0y3DgPns8U3NXxrEBisgQGwQza94+b1IAh
	crdPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796254278; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:F11un1wJqXUHvC0pbMmWJEbcW3o9g45PYlBX//A7A8v0j+C
	DPDC74nArdV0kuhBB3/LFTFqj0Hzdv9lv+RZIOUZ7BlvHcnOW9n6jfn/umi/fnBB
	MWcdeMtH7bkpkCXksQQ8ohnE2IMKCzvTqTNNPpr0ZG+LiUbAU2jSAH2DGy7t/7Oe
	8WjUNZ2EbsjtjFm+I7lY1Zv6nzlGYG+ER5Z90sv1NEVBI8IOpov/NFfOicdX1z6X
	HRKO1AvOSL6ERUpPRp+jxVGPFXZFAjmdyU5FHhrtcF6t6WBi7d++sVTNnI6pAM5B
	Z2QN1n2p/ynUGBZAduxyQQTwWmpmN+Bf+reBQXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SBI78RcQ/ayCKHRX8ih8yzhNUd5yETHOYPjni2yUjYY=:43AEp9G+KAs6bwMDlKS114X3BWfvWj3yV3UwP3IRAHU=;
X-ME-Sender: <xms:RaoQa9REE4y86PQ5VyzR2eiCyqw4G2kuVZurss7iy2txOOTjgl5TbA>
    <xme:RaoQa7t7B03EGjDxDiivK_9QgWc6y607mpq58CR-LUUondfshFEaWi9iRmoRneStB
    2aueASmlROBL4t7TTyEOcoGYQz-5J-_8fB0UiretrXpfuP5vx54Twx7>
X-ME-Received: <xmr:RaoQa3HgPUHdsQlTBOoW6M9jIh3_xJ_VUBVNUqiHFWE3febbymOCzLABaRU0Z_X3>
X-ME-Proxy-Cause: dmFkZTF/VJo43jVhFqLsWPUzL/y/xEw/VHi20Y+X5AfzplYq1OOQ6dJnayIpKcdC3gqWxI
    SQ30J73bbEqXpu9qgj1SJITCjJ3ee22Pb6UoaPpunY/S0IJhQoJiovEPfvPIhKTooZYhAi
    18pHnL626JnTE8PZsqILTJ66Pco+X8UelW4HCOC/nYKrzopPyDSTk/lmNcC61Vy/U3id3h
    oxyPrlI9qHydqavKLoBwFkokn1G43Yp1gFOzXJ4px3tsbD7s1HCXXuu399Mm23hYH1SvJF
    G50e8p+1oodbvYvxEg02pDOq7cw6shu7HMolgqC/8m8NggVDAI8FX2onxzel9VU6V+oQEv
    WmLLe2S/yPokPhdjgBv/2Ycy/9S57MRp1PHz+qxNUAsnvvzXbO0lUsAIcXs75UxEyHgNQx
    4lun5Mko/RqIuTroYwNTIoeol9DboLv09nF6Yu36pNuupO1VnQvmhb4uj1vOOSMT0k19D0
    iQ4UT7w1frf1z0d7qcs7y9KVE4N5qgN7KrDRt///D+3k8ZVZtvaLalGhWUHXl/RDa5cilr
    4EtZ2p7kQTMfeuDjukHW3o7Wd+DXGktfkcx8e4ofUo3cjrWoCuq8XRFZ5CCsVCUnGDI2v0
    eCb5bsRgumVkaKdc7xuqo2rnuWofe/oMVVfMRzBnj8eNEPzs90yd3qQQu11g
X-ME-Proxy: <xmx:RaoQa0zMy1aiFYXCtexJcgx4gScJCt6ook0rHzNIRJsbOTvDCEgGyQ>
    <xmx:RaoQa51AaRXCzy3320KmlsnAVEzDo4TPnVHPLxYDjG7N68wKVMt-7g>
    <xmx:RaoQa8p3ZdwcBK8ZlqtarYViT7BmL_2sDlycnqr8WgTron6pWXOTJQ>
    <xmx:RaoQa-W1sQ7bJzsW6DD2IWr8FxRugDSlT4_QIsed3tEquU32C3o5Lw>
    <xmx:RqoQa5Wlgm_8TUiu0OYdp82fcWnEq75wEbU3IG0ihBlKVbTo2rGMU70t>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 18:31:16 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: bobmcd@tuta.io
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	andreas@aclaesson.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: bound the FileId reads of an unvalidated compound request
Date: Wed,  2 Dec 2026 17:31:12 -0600
Message-ID: <20261202233112.2584223-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-fix-k2-ksmbd-get-file-ids-bound-v1-1-b8290edd7bcc@tuta.io>
References: <20261203-fix-k2-ksmbd-get-file-ids-bound-v1-1-b8290edd7bcc@tuta.io>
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

Andreas Claesson posted a fix for the same check_conn_state() path:

https://lore.kernel.org/linux-cifs/20261202-ksmbd-conn-state-rsp-v2-1-055ed29234dd@aclaesson.com/

With it, __process_request() returns SERVER_HANDLER_ABORT when
check_conn_state() stops a command. The stopped command then never
reaches init_chained_smb2_rsp(), so that patch closes this read too.
The two patches apply together on ksmbd-for-next 030c481c019b.

I think this patch should go in as well. smb2_get_file_ids() reads
fixed offsets and trusts its callers to have checked the size of the
command. With the other patch that still holds only because every early
exit in __handle_ksmbd_work() and __process_request() stops a command
before it is chained. This patch makes the read safe on its own, so a
later change to those paths cannot bring the bug back.

A command with a FileId only gets past smb2_check_user_session() while
the connection is still good. So the state has to change between that
check and check_conn_state() in the same worker. I could not hit that
window in about 15000 tries with KASAN, on the base or with either
patch.

I tested this on ksmbd-for-next 030c481c019b on x86_64 with KASAN.
smbtorture gives the same results as on the base, and KASAN reported
nothing.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
