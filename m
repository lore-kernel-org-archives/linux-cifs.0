Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502588;
	b=JsJyOqfdWjY+x4UAMSQBi/wVXwvgpR2KWyNIAD4UoHCwby6M5Ms6mMsv1cPpav25d4L3
	 y1WBz2FnzdsQLu/tpTaKzoeVR0tXNtfpPqHyIolgIhEyR9pbB5KOO4AVvJANTw3g0uoxT
	 tI5zUvAAies44Jp8jJspzwygzy1xfnQy2OVxmnTAXfTWwQ3EvsR+ALRbf0/EYKg9cMwqT
	 MWZpC+wcHHAbsU1irb+cEvRdDcPstJt1Sm1Pc1stZUqmHLOx6IMgMawGJl2YVftPgkzv6
	 BozHhMHRLw521wcIq/fjGSgh9oC06lE4bTTE5CySM5kVzcLA7lI8ZmYmqktUKQgRAYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502588;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=kSHRS9onYzvoeNYRyibp0GK2Zczs3rn+jm0410UudAU=;
	b=aalB2fgrm5XfFlf0GrJxOdP8Xbj4YoTGF2JIsxTHtWdIb+iiePL2q/rJbja5fR+PkJQY
	 Whhd82Ue5YbvObOK053GWQPa+8Muak+JYlsCDtqtPOKsYD3rBEajmbv7PGGGuCOV2qxF+
	 mw+AkZDnJSkS25qRBu4ckB39KKW8aP8niFIu+4lvEzve5LuOzQSU7Gm232C+fLxFi47nr
	 d7dqiks4gkPJyBSv02NRDo80cAZ03KJ0xJhgESZcOxC2HBM8+dqM/JEzsnDwAP/jA7s8J
	 Hha2Pr9BCjxmZFQdcitzwowZxD6FOR1uDL8HAg5WkUub9d1cBsNExpaKgqLqRud/I1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=hNy++4VR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eJe3vJK+;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E41606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=hNy++4VR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eJe3vJK+
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 9B2DA7A00DE
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 19:03:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 28 Dec 2026 19:03:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798502586; x=
	1798588986; bh=kSHRS9onYzvoeNYRyibp0GK2Zczs3rn+jm0410UudAU=; b=h
	Ny++4VRL0Fy8AWWoP/RVQX79yU5MeKP7Hs/1kJ8KOVzcliqzD2u8m8/EXLHM2xED
	vbGiyZhmgbKoKMFDfe5br0nGLOttxD9yxVZJJ/dSr2aLFt85wJOvQDmuvaAjpsMJ
	DiVa2LS0Z9yaRfvGodlud28B+X7SC9/k7o6W3xCaY2aNWNFhaN5/50BjRAJjv9CV
	AnI84e/z/WSdJcOevp/kmp8+u8Egnwtw0G6ngXQzxGXpnUZoJW3vt9TglCiXMxBA
	iGpdD4j57urRLpqa9zKNqbQedrJnQFUwh67COqqYCWSunEoA8AEeLSgq5dwBfh+9
	9tDyFtunvNDj9Z0o3vVcQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798502586; x=1798588986; bh=k
	SHRS9onYzvoeNYRyibp0GK2Zczs3rn+jm0410UudAU=; b=eJe3vJK+N87tEHY3a
	es+I0HqhSOSeyVTc+m6vaS5DzUtP6FVo2KyaJZx/KDT3KP11+FZAV5jc58+QFWvM
	7ffbXxHjKfN6sAh08Z+/gVqapS9tiYrS1mBtiMHmyZfes7875jVdSu11Uy4sY+K3
	a3W4Po2aHUiM9yg1MZwRXzpnA7PH4TqVByGW7q4kf4nw8NZSn5joKn0EuVJXg0DS
	venAN3ydX41kdI7J0TRyvm2h+UTDmw8qeFVor0ZT4V8pMYPjPMPHuiq5pQD8qf9f
	k8uVmvwW9Syf+dUBzdExgF/s3KWZAa3OjwecL8Q0ZsWh1iNQ3/lk0eZjg6PuXV9u
	pzvFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798502586; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:bB+nuqVlxnHR9B03E28FDm0sACtyjTR6zoZ3Pa1MSx4gz6h
	VIKggPxMZQ3WIh1B7zU4lLoDKRj0h6sQ+04HItqZ65WZ8rC1DE0T72Ozx6GT1/En
	w7NodkXzOudnaA5WMzNfVmAWfnAHi0S3RzCo2D+8e4r7ItI9AI7HC8LGm1E8ueSe
	BqgUnk5agd3ytO3vlWpDs9tuvGdlnkzuFUaoPI1cmbvFwAVq+B5yF7nUipdq7Jvg
	28Le/4/NxXHz3jrrVgpIwZtDhkSXtvyMcWkOZtapZrs3pU4hxeuPoq7brkE/KCTu
	yUvjKYAgzhScjrzDORCKdbKkOKbYVLCGsDNHpRQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hx1pQxgHrYz8CeuxNozx/MXH3zUGmVxKNIFZ7gG/uJ8=:G009md8qcM+WuSxn53gAB3XoCM2Jvxw+G0JmxDBqc7A=;
X-ME-Sender: <xms:uvgya-gQSyyr3dnjjRRh39b38ECb-fuwk4hqiF67IYPhbZullK67yQ>
    <xme:uvgyaxSn1BGJ1rc7Ag6iXe-Iq1mCIhCmkKkXnaJxXMpQkFDWbXPN77In95PHjKqx9
    k-COJCP9tbzAmDKx27jcLJmodceNVgXFFw2rt2P1P_tx8-ChdAs-PW0>
X-ME-Received: <xmr:uvgya4X3Wu89QXCU9CsZ_nMlMBcwrVFWU4-L5-r8MCxLVLtNCO4qa_iyvTP3PN3X>
X-ME-Proxy-Cause: dmFkZTEPFrirEn0MNYZ3nWrpHM4gAgTiuiQW5yNf/djPSpfUGdks29LfOGl4eb2NTei4xl
    b0D8qOVoSPawOOLxcFH7m5d5Jwq+F2nS9mP/S1Ddf2LSfOAHl3yQcowVqPY5AqCzTF4fh1
    c7iLJgrizUBWJZGcP3ySp2XpIbFEZt33fjmWk9COMHUZtUlJxYEmSvWGdxCCnWPKJCUECh
    H1GQmOSOUe66fbDiCFVIxhQ4PxS08doma5DQkp6A6jAn/sldcfCgERtkhMV9W/fWnL1aj8
    xCg7MA4DkaPWBOU5uRpAqqDPJQCG9VdkQDmkNKbiwd0fCdam0TdOKD+xA+HtsbvsQqaEIe
    n0dPW5u8VGGPZdd34Qg1LB6RaSzqzj784dKz30r32EI5mTHcYj83BpiqaFp9yYjFlkK7yU
    Z+r7QEeg9CZvGA4pWnc+nJYkF4klPpxK6pjkyS4NKiGi3X8Py4F2COWouxZmKUlibv8o0b
    0GNQBgameetXXoQUauoyHwwajP1wfuOqYhFC3h9afte64mSQ1lih4235dJD6oGVwxr5++V
    gH8LKJdGgLy9uhOxnCeVYWKCvWBxyq4w9C5p0GREOqD1gVBLRexqzrzM8pl1Ep4T+3lFo2
    ohsrwShwNLQJ9lvJ988WwcCt+B15lH1aImX9CjaSWt/CLsTFryvB99enGjNg
X-ME-Proxy: <xmx:uvgya9RPaLchujPkc6Viv32PB34qs2pL8h3CCfICRV1ItBsaES1Ppw>
    <xmx:uvgya6lJR4ZTIj8jIidWrK3zzU5OKLd66pQzw7rfkqzgiRBiqO1LyQ>
    <xmx:uvgya76SoQAsMOvbT4FEV_0Q_Rbi7ftrLrvrynX094FCkCZFVTwKoQ>
    <xmx:uvgya4iKpO2yWbB3OJJP30ulaNZTCdydhZyVuSPB45TQgmwBsi3Flw>
    <xmx:uvgya_FnMen_socRZs22gAHnmkT3oFqUf3vtzrPL3z2YX9A9lIREN9rJ>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:03:05 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [RFC PATCH v2 15/17] smb/server: use small error replies for unsupported FSCTLs
Date: Mon, 28 Dec 2026 18:03:00 -0600
Message-ID: <20261229000300.133092-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219063408.660226-16-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com> <20261219063408.660226-16-chenxiaosong@chenxiaosong.com>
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

> +		/* These requests currently return only an SMB2 error. */
> +		return hdr_len;

All other codes that smb2_ioctl() does not handle also return only an
error, but they still get the large buffer. FSCTL_GET_INTEGRITY_INFORMATION
allocates 4194752 bytes for a reply of 73 bytes, for example. Could the
default case return hdr_len, so that the six codes are not needed? All the
codes that smb2_ioctl() handles are already listed.

Thanks,
Ian
