Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408234;
	b=pnhy5lbnx3zOPZPWWISiZCYeOZh14ELRaKxzBFyygiu42IeBuJR1pUk54NzwhghnzA2Y
	 eIynAMr319gy3ZiUp4QHWN6lvY4rx5VEhDJOfFCLPI5eoh6DVjZ05WoAINYTmiuaYKPdM
	 hXioGQ81N1zuZX/s1Sw8IMGr9nsEtfOIJp5ut18qNfPgttLoRO1UK5o7YlDeiUagaGfAc
	 EZhG104jlyCdnaBMlaImgblT7r7YTW6exfkleI7ITRiLjmtUUl682MUpqPX4lPlBu/nlX
	 9/4sd1QDXCw6TI5E3HdomzH5ujf0ZJfkyDtYZOm0kZ+u2CWtfQAtI6zeZinPZ/DABsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408234;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=tbxps8md/7jQyQUQUfa2nwudLvO8WAurAW8l20gUv28=;
	b=eYjbEgdsmZOVKVeGPM3m7QHZocleBKJgd4vS56MiuTcUdAUD624jYnjRBfVW83thq67q
	 gbXYdSwRCIuggpUWT7H8dw6DFmMCEfGjiMQ14GFwYPeUvvbYdu9C/0hI0eC/Xw3aiyIT5
	 KU/6p8Y67K6/QZ8JfjhUfXZxcTsf6Qq7/Up0/2upMbQh1cY6KK1MtFQVMujcdjmEubaw+
	 iNdK55WmCMJOK5Ym0LoU/dYAEGEv5ofegsO3L14zfWUFh4EbGmiEmyjMSl5kX4s6SRDRs
	 xAk3d2qOmnc+qClF+p44GR8o9VWVr0eDSbYb58T9Ogwj4ybv1Uzqsx4Ru+MVn9T6SaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=WhvKRHBN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xK5R0YYo;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC4D606A31F
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 21:50:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC4D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=WhvKRHBN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xK5R0YYo
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 8590C1D000EE
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 16:50:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Sun, 27 Dec 2026 16:50:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798408232; x=
	1798494632; bh=tbxps8md/7jQyQUQUfa2nwudLvO8WAurAW8l20gUv28=; b=W
	hvKRHBNrt8lTg0xNA2gqChIWhAFSGcVTh1yQrPOxk+pnRHe9ks1MNEjVBGPK4hSV
	DBy3T7SM+S4j7aHwlsdrWFVSMeED9lyZoK7zJd/5YEr1xy2nF6MXOnA/qxTsGDL+
	5drB3q2zcnq2E73Y+JLNX2juBXZ155QhnebVragxwQ0RcuWXYVuaPWK1/ZvYJ7hR
	qnb9Lpukk5W/kb15SdC8V65U4Uit4LQoQfb3sqkKDLXcz6hB0j4iogxEA8deWa8c
	id0uIaU4mESTXuUG+a2aD6YAQb0xnv8A5nTQuUoCCLd5AIEUZ0Ed54Wuz3PHgcVP
	oym0zocgfUE4UWPCvMC2Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798408232; x=1798494632; bh=t
	bxps8md/7jQyQUQUfa2nwudLvO8WAurAW8l20gUv28=; b=xK5R0YYomMsh2oooh
	sbcwA+ch4kgmxw+vFdGVJQh2/vrpvrRcemA0jF6fOGK7BJM2nIkJrsZHmOU/2n8o
	yAJIRNEU2oRWndqnYt1fJ4GmOQXPa5wq5SZKPdiyssQUzZhfr3GnSU6qQmTaA2QX
	bcB6WyFaNaI9aN40M/qOLnVil9qeMMkSbU1Cc/1oK89XJNtIhji7YUUP+zUKivUv
	KfXJcBlHqsQYDRkeWo1iaPDwvmv4JPSR1ejoUH05vfHxUhiQaSDKlmSgPaqF8fZ9
	YwiWEDJV4ulIFygoh2srMdueKVYJbeqzrfqw5IjwNVVK+YvS6xZKB5KTe5pumQA4
	IqHyw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798408232; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Lvi6l1IzqxvukXTZdVajMSaSrBj4zk4W61ePPsAg5ivVz7D
	YZCt0BTBatLqDwByGmNLEQXtXiCfSxS39QfRnbkBUjIsls9h3Rw2Kt+RfMoRNovL
	YTLAH7cSxp3DPn7KWDejOxAczihHcyCfeyheTwQbHoO8kvJiXo46v+DEgZR4eWwZ
	SHZ+vjgRntOqrPd1rPMM91CJuxozp4Mh4cUgpr0zaiNiQUlzTzWDO0XF42XmchBT
	u4SizB1aQ7pH+pC7aqDHQmoQsMFkZh3D4xDkaYJjPKk7rL3Hkq7ndbTMkZhTGtNC
	BUYBPYjWpSpENYp5y170aZnru+p1RAdvqY2ErbQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:y2gfWStAz9nP/in11nIPtnY01RmV3N3LsAzLV3csF+I=:0bpk3DgjntRQ44TCLtxg9StUGMelRUoWfpAaXt0GcTU=;
X-ME-Sender: <xms:J4gxa0YuYj9q50CHrj-r5JeKCFYOM6UbkTu4dVud3VIzW6c2Cc2ngw>
    <xme:J4gxa3hp57mAlpRX-kY3t368Dr_r13fmigEHhNudoiFRx5vqD-b3PGlrZyGsb6vco
    qdMiwsgMV0AjPQciLp_QSzGbRejO_TmK_fY8-Z2UkWK9gN31mPo6iv9>
X-ME-Received: <xmr:J4gxa-fFgiRhNSp_IxsQ4SWxwTg7Yymy9R1abB_wX-d0pmBCTM3T8zh8LFGhAvXE>
X-ME-Proxy-Cause: dmFkZTGcTFkhQWatGTUqdZ5TLpWWqNrPu8tW9hsfrTwQfLlj2LwxW147e41shaiXX37hwS
    kH1BjI90O2pt1O0vMvj58VoGEr/f0AF3Hecse/i/vQU+QgLAmO1MODVZuh+m3ATSOFfomV
    uL1l+HK2bG88h3fZWIVLH+Ri0eLzOYbTX1bULJ/+2sNKw9QTL8CfE6YWDhZxsF8uRXJ2p3
    SJV9H9MC+eDjSTTNrbCwfhu+XSQibF1IlReFyMvXEWk0WEkNxa554NsgX1UibLES2FRKm5
    BqhRxxgL8wmr4mLcd1B6fR01tDNuPpLbcXKyX4q4Nu9vIZetbWlrNVgl722gBWdT0aPuEr
    drltQovORbtAmM5xlg6rRaujx69zV/sWCdqtiRX8YQWFlyg1l43gxqxlpk4gTbnkQxkZnT
    ZDhPu+GzlWeI1BFR6IBsMMSKZ38zff1oopU2bFFOviXX9uAdheU+Y+xwLDqTpjfgj/JmkI
    vkqZzikEPvfWBlP4DF4M3Z4bhOVqa26VM5Swy2PJJPQAjXxfA+tkpJYhqgu6UQp53QoNTs
    KQJ0iH2oLg9HiyHja70q9XG4AVtGyF5FUDhRv0QpYi3inRs8Bama2fzVrB6ued+V8MZ6SS
    lUuFY0JqpBl4RH8CXmx3S5EefPBpfziTYVk9YbTXiTTo8cPiuH7s3jcCsUeg
X-ME-Proxy: <xmx:J4gxa-lL2h5zAooo5M9iUmztg_6-gytTvGkNjlBrcc6x1czNVbv-Dw>
    <xmx:J4gxa7zJ4cgLl8d_PMm_Z6SaW8MneBzb7G4P62U59yOtXm-GpMg1OA>
    <xmx:J4gxa5xsH8rCVOIUru_6sRINJqYHmHrbr-CKcyazcIIliHh24ylpLw>
    <xmx:J4gxazVxr0uNBj9jgYjurI7-y9tTqMJhXmugsNVh1gkBofwV4v8qDg>
    <xmx:KIgxa5xASbW7ydJwt52IitMtwtdGrK1L6JyVYDs-y2pFjRD-2IXvUmLp>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 27 Dec 2026 16:50:30 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Stefan Metzmacher <metze@samba.org>
Cc: OpenSec Intelligence <security@opensec.in>,
	Namjae Jeon <linkinjeon@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] smb: smbdirect: size send queues for RDMA I/O without MRs
Date: Sun, 27 Dec 2026 15:50:21 -0600
Message-ID: <20261227215021.265381-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261227145653.4382-1-linkinjeon@kernel.org>
References: <20261227145653.4382-1-linkinjeon@kernel.org>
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

On Sun, 27 Dec 2026 23:56:53 +0900, Namjae Jeon wrote:
> credit can cover more pages than fit in one WR. If ib_post_send() fails
> after posting some WRs, the error path can free buffers still in use.

This error path is still there with the patch.
smbdirect_connection_rdma_xmit() passes NULL for bad_send_wr. On any
error it unmaps and frees all contexts of the chain and returns the
credits, and ksmbd then frees the data buffer. When ib_post_send() fails
on a later WR, the device can still use that memory for the WRs it has
already accepted. A full send queue was one way to get there, and any
other error in the middle of a chain still leads there.

smbdirect_connection_send_batch_flush() has the same problem. It frees
all messages of the batch when only a later WR of the chain failed.

> +static u32 smbdirect_rdma_rw_map_wrs(struct smbdirect_socket *sc,
> +				     const struct ib_qp_cap *cap)

This function repeats rules of the RDMA core. The SGE limits are those
that ib_create_qp_kernel() sets in max_write_sge and max_read_sge, and
the division is the one in rdma_rw_init_map_wrs(). The result is large
enough today. If the core changes, the send queue can become too small
again and nothing here points to that code.

> +	/* rdma_rw_init_qp() adds core_send_wr during QP creation. */
> +	qp_attr.cap.max_send_wr = max_send_wr - core_send_wr;

This also relies on the core adding exactly core_send_wr again. If it
ever adds less, the QP is created with too few WRs and without an error.

Should the function get a comment that names the core code it has to
match, and should qp_attr.cap.max_send_wr be checked against max_send_wr
after rdma_create_qp()?

>  	qp_attr.cap = qp_cap;
> +	/* rdma_rw_init_qp() adds core_send_wr during QP creation. */
> +	qp_attr.cap.max_send_wr = max_send_wr - core_send_wr;

qp_attr is now filled only once, so qp_cap is a second copy of
qp_attr.cap. The two can have different values in max_send_wr, and the
local max_send_wr is a third one.

Could qp_attr.cap be filled directly at the top and qp_cap be dropped?
Then this place only has to add what the core does not reserve.

>  	if (qp_cap.max_rdma_ctxs &&
> -	    (max_send_wr >= sc->ib.dev->attrs.max_cqe ||
> -	     max_send_wr >= sc->ib.dev->attrs.max_qp_wr)) {
> +	    (max_send_wr > sc->ib.dev->attrs.max_cqe ||
> +	     max_send_wr > sc->ib.dev->attrs.max_qp_wr)) {

With this change the check of qp_cap.max_send_wr right above is
redundant. max_send_wr is never smaller than qp_cap.max_send_wr, and
without RDMA contexts the two are equal. The test of max_rdma_ctxs is
not needed any more for the same reason.

Could the first check and the max_rdma_ctxs test be dropped?

> +	if (!cap->max_rdma_ctxs)
> +		return 0;

Is this return needed? When max_rdma_ctxs is 0, the multiplication at
the end of the function already gives 0. The division before it is safe
too, because max_sge is never 0.

Ian
