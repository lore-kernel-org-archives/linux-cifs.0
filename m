Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364289;
	b=j74dJ8SGkE2iWboY1Vq/9oAG8sfcOdCX3GdsxQ1DHu42y1mTxteTeBSM2MTYXOu60RUJ
	 rKIqMEYklDlR9BzKYsY54fafLINmNBuSi2RJjaHsVvG/QdEms8mn0yRqeDGSm5SAPcfXZ
	 /xFrHz01thjIphJJv16ldLvT5sOzmbTaPdw7bSQ46nog0mponhKCn/TFeN3Hu+uARy5tZ
	 RQlWjPORPidXTVmaA05aZDuSsOQWlJA2axXFB4OdEhVFO2jyVVpCViu3AFketbkPqoY1H
	 o3aG3WtIzMB+XDzPH5n+IyguMx+bmEE4+V8yKacTFOgcUMtWTMLnzPCbbrCum1klLVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364289;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D+Z7ev9+a7hc5gvMtb2blnwwoDpzguRJCZsViF5vagk=;
	b=ambAUQmFbbe04Rm6ZyXqlc6mukrjX+todNkkxvz8Uu1N7AAcK7FXPKavUQTZqztfMRhj
	 nt0uXL3KVFHlezYF6Q4vgWG8k4OYv7RUKueWz+iX0hBM1GkUrADph2E7AlpqUk73lZ7Zp
	 IhIaJEMdlERNLxWaQWD3iFMLPwNFv+e/H6ysMRFhxZCOjWk17e+iwcyQO8hSGoYec+an9
	 zsFFkGswSiJDX79ECTYC8iAjkuQmdfyQRVD3/byQ859RybxDTqvan4Iurz2km52xT5k8j
	 V2J9fgrzJW77Gpqh7kvaLpFLayfZ4pInJrQ5eEGCv2Kw+ueURU9o7+7zN5dXZME2KaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=bsrt4nQq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=mw4bd++e;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C9C606A322
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 06:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23C9C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=bsrt4nQq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=mw4bd++e
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 57263EC0323
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 01:04:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 01:04:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796364288; x=1796450688; bh=D+Z7ev9+a7hc5gvMtb2bl
	nwwoDpzguRJCZsViF5vagk=; b=bsrt4nQqkDPvyrujylNMGqir/51+b+4RGblBy
	LdV3Dp7AmvyNIjUNc+uDarAOGQx1wIoXsLDtm7m/rU+JuGvojwdG3CqnqzDcNOre
	+ClhfBITsUhiOtZbULAezwf2PnOrGJJdJeHBGHj5Mz3Ml5RbtXy+jV63dQfiqTXP
	4irFZZE3gqbngD6ZVK2/mjq31nTtUA/cAMT7iM+OT4JI3GbmQqxFKRAHSMMgUK0v
	g91DiMxnMJyAtGxC2jAD1KkI/lGnFNmjEp619s+5tdjkhDIIBdwomCcGFo9jqNRg
	tjfE3gRsqVj7HyU4ZaoGv6XEq1oKt2UpUULh9l+6CPH32gH/Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796364288; x=1796450688; bh=D+Z7ev9+a7hc5gvMtb2blnwwoDpzguRJCZs
	ViF5vagk=; b=mw4bd++enLaGS2cYhes53sEcLEqub9vmuuPFuNWThw+FIJ884eF
	A22dGo76I4jpnQ4AsnUU6CdEaJCQrtAsrneI7/hoM1e6Eh+RFZybBI567W47ZT/w
	hLiJV8VFcFBJSep/8rFs9zH8jCBHRx4++cRN8kvXRyBTpmauG0NbTRP7+DmoDaw6
	gp25OUcJXw/uj++mXShGc8mNbDW3+PcBQXHu00e58NHNCtUoM7najevB1YX1WRk9
	ghM42p6OD6gVsPGvukV66Tj2dCBUWS6ch376UQ619md2XpnzRybQlu6Rur5dp639
	pNV8VM5Ylc1kHluZ3uizoKMmMWEAYe9iafA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796364288; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:Rtk7VsiPONM9EFVqo8PArrTcG4AteVlovfdo0c50ROfvqrK
	dEKMxHZI5vjf81bSnYvrnZAO2eTVOh0JehYnM5X1o5dh3ZDUcW94elASS7dMDtcI
	ddcqf2vD/jJ09ZG2quCOHGdz6rT2dCaLLxKcSBTLkxrolfGAsTNJ7GO7lxjuERbM
	NEh60hzvBFz/nJrB3WgS1+hBb/NlW9iZs/kZVmHK9QITlBzp5My2rE1Q5uQbwpwb
	iY5OP4xbqCLUNXTOMr1saF5jfXATWP/Y/tEpz8bzsa8qOyIcY4VCA8PF9zhwRsV1
	wbDrRmI9oMhB786ak4elCF4bt/nWyCyh7cbUNVg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:e4tPfWtV2urM/qyEteTlrit9yNjLUlcoNoXvDOrGcJM=:KYTHJ6DxRsQKbHMToUSmLSXf9e7YuqhQ/A3Vo88Zlec=;
X-ME-Sender: <xms:AFgSa_v67e7S3lQdthgVxHgjLbNgWUzbOJC6yL68LazKtPcnYLefXw>
    <xme:AFgSa465-NzXhSx34ePa-dQZWjiAhbAFD1n2USAL4kBt6RFCQQhpnlIJ0UnnjM2Hb
    E1WVHop3KAl3AHmMt1uG6FZrXcT0FlrN6dSz-KyJBXPNZmWeXmCxu4>
X-ME-Received: <xmr:AFgSazMFcqMPY385VgNQy8T7_e4nrAUxoytF0zefSCdK9L9SKRf2WAssB72QIpo_>
X-ME-Proxy-Cause: dmFkZTEfJJoGftBaAbWxYxrlff/6P6EndpspQPXHZsEBx7eLuMsI+6QmxdbRHYKM+PV1p3
    jrxEih6nyD4dp+I62bFTMJ1sc+9W0cKuSP0GVdmGW2AueNAUX8SSc5xEPIHCrWeWo5K6BS
    YwKYAZSgpecY9cBIpujn4n/K8gnXGNhfJ2yfsuqpl15fld27ciD4tM7cOv2xp995G7FP0i
    jmYVNd2EwhBgaRmyngwsXoeBq3E575gKB3sUm4c9IahIwOd3XjuSJ7hm0RQ0eeiv66Sdi7
    w+ZyZ53IqEMXXp6fRQISY4ZtYOVYyAhIQeS9/5vk77Htxp2l/DlzAuf+SoClxAKFstHcJf
    tfoOmHrZ6QKmgFVxN0fH2ah27TM417dpCEXdeYA6/ZJFnYUhDxNtTVOH2xjGRbCCAvFDx7
    ySDGT5V2CPRpm3juHkjOVidLFFlgOTK7F3PexW2RDJohxScqTq/N6jbOwc3yL+q/40av5b
    003MJfH7EoG0A6qzgqVPfN+j0dfs0HIyKyLwSHGd6xNZq2AD/DiYdFljfU0HQdDQjago4k
    qHGt4SMEhp4ijSzCmg5Xc4LFz5BbShBYMjqoGKLPMs6WePljYqG8Aj8pA26N0YzB+ZI7Mf
    rKLCk9Gqfcqjtmelcz2Fa6YGL4+wd7OlRNRdjvJ/xZt4oSqPxpqLOyOGBb5Q
X-ME-Proxy: <xmx:AFgSa-vXsXOiPTVfuRJdKphmDgPC4RK6to4AgC5PPl6aERf-BM-mKw>
    <xmx:AFgSa-YvinAkA1lMQGOZa7rUcoethun39IBiW60ZOToqa21vupX3pg>
    <xmx:AFgSa4x_77tBJ0Bk629KkxQbHRka1ibjTi3JKCFLtiRJBeKfgmmw3g>
    <xmx:AFgSa-gaby30vYpt3pUG2Baf23k0PB3kq1ey1qoGPGn5BuHnCRSrOA>
    <xmx:AFgSa8wv-f2CNWlWhUholBmukDyvH4iooaiKMLBU6faP6EMV6z6lLNtB>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:04:47 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH v3 0/2] ksmbd: fix the durable handle deadline and scavenger
Date: Fri,  4 Dec 2026 00:04:40 -0600
Message-ID: <20261204060442.30849-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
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

Patch 1 makes the durable handle deadline wrap-safe. With a 32-bit
millisecond deadline, a timeout that crossed the counter wrap looked
expired at once, which happens five minutes after boot.

Patch 2 fixes three ways the durable handle scavenger can leave an
expired handle in the file table, where it keeps its share access,
locks and lease.

Changes in v3
- The deadline is a 64-bit jiffies value, so it does not wrap on 32-bit
  systems either [1].
- Patch 2 is new. Namjae's question showed that the scavenger can stop
  while a skipped handle still waits [1].

Tested on ksmbd-for-next 43dc36660aff with KASAN. The durable handle
tests that fail on the base within five minutes of boot succeed with
the series. Test delays held a reconnect and the stopping scavenger.
On the base the expired handles stayed in the file table, and with the
series they were removed. The durable handle, replay and session
smbtorture tests otherwise give the same results as on the base, and
KASAN reported nothing. Both patches build for i386 without warnings.

This series was developed with LLM assistance.

v1: https://lore.kernel.org/linux-cifs/20261203061636.3016138-1-icb@fastmail.org/
v2: https://lore.kernel.org/linux-cifs/20261203141229.3570996-1-icb@fastmail.org/

[1] https://lore.kernel.org/linux-cifs/CAKYAXd8EE=yR8y9pLYjDfLNXUgrkj2FNvU-qFNt+rNu59TORjw@mail.gmail.com/

Ian Bridges (2):
  ksmbd: use wrap-safe durable handle deadlines
  ksmbd: keep the durable scavenger until disconnected handles are removed

 fs/smb/server/vfs_cache.c | 103 ++++++++++++++++++++++++++++++--------
 fs/smb/server/vfs_cache.h |   2 +-
 2 files changed, 84 insertions(+), 21 deletions(-)


base-commit: 43dc36660aff09d415b2949d3498c94763798b21
-- 
2.47.3

