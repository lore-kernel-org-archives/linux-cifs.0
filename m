Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502491;
	b=cmCk7l/b5YZqwq9Gds6oTu09IC4JtzdCnN7S8uVoly5FLlkdWb8Io3L5Jl6udLIuyyA+
	 JK59v0Hi7D6MGQ8hfS1MfmnOFyvOh2+yCUrzLHMLGDwvjzb5+LneVOUEIAxg/57Fw3j82
	 Iadna4M2sIQgIz4wSUNAc6CochqPomoXiGmMqBzfSGy6yqm9foMyVe1oxVJ5yuYHZgb02
	 d+w6Dnx3YeC27qDpQb7t/oZT9pOE8unh6LqRPEZ3Tf4851eCHd8rU/QbCNrHqMLlRyAUt
	 GRr/gMIYBKeMQsoPoZDv4kEIX3idHizx8UoX6dD/FLjhUz2WHAwQE3anHps7x2ZhV2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502491;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=DWMglIC07XeYckKrEBLzHPgnWuou/aSN92FvIupOOpM=;
	b=jeiV4umn+SdN0JQtBu5fDNTdu0p8OmmLihKbY1Z0OZ4MLX+Ddy8UwjHU2Sp2KSGCsK6f
	 LfXCAaZ8IA25pRfKEm3HtWU183sNkZiRtPTH1LzB57icMmU+W9CrDfEBWX3Dof7WJvF8H
	 FWCUtKp+PvofLijkSTmCpSw8akQAw7G4YH//tKSKjSROq42FknA0fONIK6uTDczFDGN63
	 l+Fst44lWAIlEvnw4Z9p4VvqBv4KAYDwctLJ7erAMUvcRUIPpvARAdz40Ib+nNx1SlUWC
	 jsFnUO+FlGxuhrZuUSo3e4Wdne6tH2vwbCBgZ137aqg7Q5QPEbDMX/U50UB+woF+K1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=JKm+L1MG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jJvW50in;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7585606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7585606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=JKm+L1MG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=jJvW50in
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 1B8E71D0005A
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 19:01:30 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Mon, 28 Dec 2026 19:01:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798502489; x=
	1798588889; bh=DWMglIC07XeYckKrEBLzHPgnWuou/aSN92FvIupOOpM=; b=J
	Km+L1MGZAet0KSs5chlWssZZ5DhE74ghfawgtHRageewwYpQ4JrQYjnraBtFHH5t
	aQTcz+cIqrK7uAt872W+nilho1fAZy81Xg69kVolDfN1fqSJ1frb5JTqCXNwAZOU
	oW6TYI7UVCt8lD3Xs7HLd3SZGPiBcSBPNgxS4ETaV7cc7645a1ucAJnKlNqPaokx
	EsYFVwBO+VOcO9GQZLIK1/Jxlsjo/OMJeeIu01SJDNshUGJvgUTRgw9HbH3zEXzg
	MKN+JwUhPIypyHTQdixxtmvB9fUaUGHgJRmhauXHu5APBKMJ1MJ7X4HcImtSO5ll
	dws/0DM7mifJ84DlHiJjg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798502489; x=1798588889; bh=D
	WMglIC07XeYckKrEBLzHPgnWuou/aSN92FvIupOOpM=; b=jJvW50inuDB/skx4E
	gYXoVInHWaeTwDS9AdMtARH9PVjdXNCmxyCOn8PeV9fzTJlB5qAYuMhGn4peGvQg
	ELdY8HfsJCFAHMyTSP2FbuSdMPuKddth5rtW7J+XyxfOcL/Jcdjv0HVYHTvnIUtn
	th329mD0MU+bA49jLzGsz67qUPDhd364a5igkIXxhBm2eI8LwG/66/2LTVm27aZs
	aK8sHL+UbwAhcm8COFXrRTGiyXVoeqN7d0kp1EHrlrGLdEZL+6sN/f9JZC6AxDex
	gpS2oqtbP0bV+i6voj5XB65Be+c9YRcbm+Z13IN200p/ZABXGEibkGbVo4DRuDpj
	kMigA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798502489; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:YgEMd069YG0hZKa6FSmc1kTz85TQrvNYen9uUXsDE1GBAdt
	Uh5xDwHaubYCrbkYcNmkd/NHxrJlcNB7Vr8RAAA6JR1Ayzm+kB63PIAdTDZ8pPl/
	Gegu0399/XX9bHDrUxrKFWp8wRcWR3nEwBssijUlkDioSeTudkNcrvFF3wqcIRm5
	IMAj6AbmIkrWaEuuD9Wz5U+ARs7hcSywFXU/LaO89mIn486sQg6tT50YTW03/6Cq
	T9zEqhoPkkP9A85/H31WK6AgRFpFV7Bnuv0njn6TxSFExYBnRSbFFb/fKiSDvD2E
	oR/sO5yeiOeVmF1hFrBZNT4rWZUgodUsOXBwgsw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2kYb4SGWuB8RstxjN/BWAQZ/7UPkHyfCKfoBH1El5Ls=:Y946FJRf3leyu+CpGvEM8jfegKcLtXAKYoMcGPNHsDA=;
X-ME-Sender: <xms:Wfgya80Y9hQkBrkmG6fho3B7BA6qakLwp5Sf6YlQ0mSSbW_NCxPjfw>
    <xme:Wfgya5XB2qhPrDLg9gxgJVpjrBcXvZVPuTxq1gM2etku-akq-PxFihjPww4Y6uuW_
    ON1zNKJEvA-P2wxkS-cuHNqWQgn7f6obxD6h5SFWLIFoLskRISMSA>
X-ME-Received: <xmr:Wfgya3ImsAWWjqzKULmBKVBKDHnxuZQir7mGBwfOVOLkMhKuaoNgcrnJdO-tvqnb>
X-ME-Proxy-Cause: dmFkZTEPFrirEn0MNYZ3nWrpHM4gAgTiuiQW5yNf/djPSpfUGdks29LfOGl4eb2NTei4xl
    b0D8qOVoSPawOOLxcFH7m5d5Jwq+F2nS9mP/S1Ddf2LSfOAHl3yQcowVqPY5AqCzTF4fh1
    c7iLJgrizUBWJZGcP3ySp2XpIbFEZt33fjmWk9COMHUZtUlJxYEmSvWGdxCCnWPKJCUECh
    H1GQmOSOUe66fbDiCFVIxhQ4PxS08doma5DQkp6A6jAn/sldcfCgERtkhMV9W/fWnL1aj8
    xCg7MA4DkaPWBOU5uRpAqqDPJQCG9VdkQDmkNKbiwd0fCdam0TdOKD+xA+HtsbvsQqaEd2
    n2ZTvxwy+8ODFHbEybufpa73Cu5VUJBTdqIDIOgYSqeSzdZEu5VWsWAH2aD29jfQxFyyFL
    ZcBKge9ZrXVvlk2teKFFT819p6HZs9IHtBGkOaokBu1MujstwLV4HHbjPTj5r2MVCLWeFB
    ZkzLubYGu6IhwVk1er5kZ4Z3y3tSAt/GT6WKb+KdB3Rta1zrw/YPyQFVZTN+5xWopEK0SU
    MNVEaFi7jc93xVUYpKEt8BswSySTNNIgziUVaPOrDnjuX9ST+oINRFXrk0mviMZEKX3JCl
    chZTFqjQ6MUpAx99YablToddBaviJODR6+00SKK+XatV0jLvPL8l6dVfCOBg
X-ME-Proxy: <xmx:Wfgya704Uoo__IZ0A7x4XbSRG-hleTM1QSvHbqYbc0bY63hR7uBVKg>
    <xmx:Wfgya97K7D9rnsBntFagtA7MsWTbwMjWnzxuBOB3gxzjq3uiT5AEGA>
    <xmx:Wfgya080C9GyQM6rLSFePMUFQAr99VPOtDgP-Fe2CEye7Qvl8LeQ1A>
    <xmx:Wfgya0WbckF6QROS9KLE3mkOtjhbnqzTOa7FiNJpZGLyX_UjSPJetg>
    <xmx:Wfgya14CLnhWEh10UzLyoILp-hSiZVUJpbZVZg7kdnLe32PdmWRW_Rqq>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:01:28 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [RFC PATCH v2 02/17] smb/server: use a small reply buffer for standalone security queries
Date: Mon, 28 Dec 2026 18:01:25 -0600
Message-ID: <20261229000125.114080-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219063408.660226-3-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com> <20261219063408.660226-3-chenxiaosong@chenxiaosong.com>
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

> @@ -8829,7 +8828,8 @@ static int smb2_get_info_sec(struct ksmbd_work *work,

The patch does not touch it, but this check further up in the function no
longer fits.

	/* Check if sd buffer size exceeds response buffer size */
	max_len = smb2_calc_max_out_buf_len(work,
			offsetof(struct smb2_query_info_rsp, Buffer),
			le32_to_cpu(req->OutputBufferLength));
	if (max_len < 0) {

The descriptor does not go into the reply buffer, and only the sign of
max_len is used. Could this just compare OutputBufferLength with
max_trans_size?

> +	if ((work->next_smb2_rcv_hdr_off || req->hdr.NextCommand) &&
> +	    !IS_ALIGNED(secdesclen, 8)) {

Could ksmbd_sd_encode() allocate ALIGN(layout.total, 8) bytes instead? The
buffer is zeroed, so this whole block with its kvrealloc() can go.

Thanks,
Ian
