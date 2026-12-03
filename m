Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256229;
	b=TIe/RV2AAk8w15hNibkmGgNGnT+qs82IGKp2a1U6AB7+hp4nilJ0viBOu2yKvB0+3zZ5
	 ufVnMg74eHGqcp/u0JvaT9WqMX6231h6kw6vW9lPFwrNEpa21V7LEv4hQrJ4ExS67l4Ns
	 LbpQPkNNBCeQfa2lxdWGLxVJslTAemhp5PvOAVg9/pYjsisQ/YJ8H16EelcFnLHqfcQzL
	 UkAbjoA8t8e1Ic8eX98E0VUGRd5JdswaZ4ynjuvwBe076rs+kt68GIWQ1Zjfo5GvrmhDe
	 BV94fkhgXeU7DgodF94jIU1eO0wRR9Yr6Hyhg9/yxdNpptZHlV/TTdeo0XS+ch4nf8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256229;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=cAGECPWK7i/NwYTGIqxUuMV2Z2ZDbdkmPiXlmV32VHk=;
	b=GVHF7ALS0jGvDDVfluKrFGCiTaG9YvLuGyyV4MPjsSR0/fwODmnC2G4GbQgSb9k8ATwi
	 eWZFclEnp2qlTnhrVpruRbJHJWdvBqgHREc2OegprTzYhUb+rUTgHfbh4XmSBi+ZOgs1g
	 I41Zaqa82Z6T8j+BfgJoiJz3ZPqe3doXSczwYNGbj12UQbA02i+N7/OzDWOkk3GtPLuMQ
	 /9MCQORIsTHbcgyFbmwByRDO/LLZWRCrBKE0TiY8/yHKKWlviONyat++Ucd3RsGdEqaQ7
	 gWskkDu3eS3GCqZ9AJ6xDjt7oN5454TPMt/CrdMjGG9upjVSAHE8r8kgBUuC+tT8jPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=iD5YBj21;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=MlTgQhQH;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EFC2606A689
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 00:03:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EFC2606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=iD5YBj21;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=MlTgQhQH
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 3205CEC036A
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 19:03:43 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 19:03:43 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796256223; x=
	1796342623; bh=cAGECPWK7i/NwYTGIqxUuMV2Z2ZDbdkmPiXlmV32VHk=; b=i
	D5YBj21084HxoNPiYzwPTUgfZEE9AVbjCajP/fIxPeSp/2zR13z88GiiBWJYzeK8
	BvoPYdnDPr0rU04ZRVPDxgSbZ9mgisJq1qskgguLsgxGkHxvWOQrYO2Wxfqd737v
	JsQZKh3MqpMiHV4/YLDzvJqNlykVJtcAWT5jTtbiq1BOWugZ1+s5WF2q+w/kI1o0
	et1MjoQ5Axmwo7qQLCUhf2qijtLmuVeQxQxOQhwuL6yjxq+tJ5uZMSoqACPeWOyw
	eq+SkeLxQJtglNkzlUwLbvOkI+8hQw/gW2FLKaGt2xUlRkpNValH2jbTOPfjQTEy
	fMsxvwXM/qSCkP8n9SHKw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796256223; x=1796342623; bh=c
	AGECPWK7i/NwYTGIqxUuMV2Z2ZDbdkmPiXlmV32VHk=; b=MlTgQhQHR8QCbsfVF
	njnM7sdr+OvhJZEsdZVGP2aG8ik3Sp/P33qo6MZ2vhIiaYOku2T2HVBBHJNxI9rF
	2hjJJV9/DGR9vNdVNUuLI+FBCPW7Zr61fBbjtLt498DpLvUWSSXMOcR7KdPQe5uL
	QjglZ71ZcLwsQ+84FuaKBj1pcQhxPVoPUcod4K1zoTjoBnaz58zMX8TvOyBn16ZK
	Q2+xmq/gXCXreOi9MBal5o7pQMR7ZNMihGaro9Uxz5syZfwAzZrOuW6KJOEu7GO0
	w95zXUVg7FnZ0zkU6VS1S/nUH2Yg+NtGbRta8jby24ILJlUzAd97JhpGPk7d+Mv3
	ptWFA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796256223; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:OVEsjBI1vVwFedPPIvYRHdKVONAtHWy+yevL/7OPT1eFOgH
	sCvGt4Fxoo1VpH2Od/kfQ5AAxV/yyBWq8sQAVxczp3/OoEImSjDohGMkfbMKJVd+
	r6OSPGi3Ec9/LHp5hv9yVbTuq89+RZDR85oec1feMKf2k9AF78jCDZiLEgW/vF6z
	g72bEvN7FiwKZke+sGOzUF83z1xLBaqe5JOBjZv7TJ7t9/X7lnpWSRFV3DYJmA4R
	XLbl3n+koMVZeD191BBp9KADsPlEH0aXK+GmA/snFevVPKLA0LHNpL41w3GvPWEq
	W6JB8mgtlCPt93V0s2/5nULAvzJh7EoFBN1kGxQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:2s0LtSoQRIKKwAww1+SXMBwyHkVtfH3RUxaeuHpZGOY=:cAGECPWK7i/NwYTGIqxUuMV2Z2ZDbdkmPiXlmV32VHk=;
X-ME-Sender: <xms:3rEQaxMl_RMSppKxMYzJqUfOiDsH9_oivPgXyxgFYUTZWI3BY6ZbaQ>
    <xme:3rEQa2PfaZgll7DTCEf2gcLkEMrvJiSzkIMhJAw6StfSsPWb-eHDDvTQbvGj5rZC4
    XVvSmp3pq3AVAGeLPtvFf_IQ0NXcmxBKF3-K8wsmLqQCqCjE9EUBCBN>
X-ME-Received: <xmr:3rEQayjrTrhbyiED3gyHsnbs5y1UiyxTN5YRhw8Kigm_cGCXJ1iPL4yZSjG4vsGa>
X-ME-Proxy-Cause: dmFkZTFDE+ktQj5HCXzAn6zXcDe4vP15UNU4r+H4EXL6fHsV9vb9lch41pIxMNLejggJv2
    EMt3G/29zHxgO3q5fL5+yCM5O8UZke+hUm1EDL89kVD3GVaJApWVom2LZB+dJe4BrhNutu
    Dvr3TfJRhzOgS97uAy87XJUCrTVZo2/W9qG2m44x+XC6XFwdDxlx7WgWGH+0+LlZo5aPlJ
    oU0T+MKcSnCDwFVKFZaO3UefE/1B0KuevXtdwtCepxN1i0jSm9/Kuf0zQ+bocG7zOETSdY
    JUcelCP2olWiHcFJVGesUrRrjvR2wt1ITlpVIvXkjhDWLFGDa3SYJ4b4TU/W6H4AuITXHy
    Z1FW5DkcEeMIdT36qHBNMuQ/sETFkgs2SilyOIvS8tZ4LBtnigA2VuYOS8ZxvNsxGnxkcl
    jrRbDcsCPcRlJL2QWQ751LRxU9VG/rlx1ECB9bxF2P0wQ1tcg0wVBFSO9rjnGaqD89NLTZ
    Fb80n0MqV6wdZ4EhZCRqNkVrOeXEMz/STglhf4fycdjnC3eI0Q+JnaCKsQqEdJiIyeEaQa
    kVVv4AqXK0RrB4wcqIBJRmN3BZhH3L+O/s6el5KQqmmJCnpBdgba8iyvBwwviPFIvVfI2H
    uy2qH1NLoqAmovh6XiL8oBnTpQkrkiUNx91VzOScwi0YrVNmo5XbZCCv2aRw
X-ME-Proxy: <xmx:3rEQazt-b2jfHBIquAxFDoW7NLCblPgliw6ygumD3Y9_Odr7ff3dRg>
    <xmx:3rEQa4SV-nIqespex7iwvOJQNGi3DWRidTbsxABl8sN3GZUhMtADOQ>
    <xmx:3rEQa_2gA7eJXBcWWoeiwGgIGESJ-lfOJei0vuIMxoZqnwRdviJ8NA>
    <xmx:3rEQa1s1RXLWfJF4HZJud_dInuAyqVi8Fh57-2aAsu3xVrqiVFObUQ>
    <xmx:37EQa2T9dLTjoHI904JX9ApxxmxXpnsHm-x5oD0P9BoTQMNthSgbGlnj>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 19:03:41 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: bobmcd@tuta.io
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: update fp->conn under fp->f_lock in the durable unbind and rebind paths
Date: Wed,  2 Dec 2026 18:03:34 -0600
Message-ID: <20261203000334.2592162-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261203-fix-k1-ksmbd-fp-conn-flock-v1-1-8b9a9957e6c1@tuta.io>
References: <20261203-fix-k1-ksmbd-fp-conn-flock-v1-1-8b9a9957e6c1@tuta.io>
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

I tested this on ksmbd-for-next 030c481c019b on x86_64 with KASAN and
multichannel enabled.

To hit the race I used a test build with two delays. One holds
session_fd_check() after ksmbd_vfs_set_durable_owner() and before it
clears fp->conn. The other holds ksmbd_app_instance_id_matches() after
it has read fp->conn. A client bound a second channel to its session
and opened a durable handle with an AppInstanceId on it. That channel
was then reset. A LOGOFF of the session started session_fd_check(),
and a CREATE with the same AppInstanceId from another client entered
the matcher during the first delay. During session_fd_check(), clearing
the oplock reference left fp->conn as the last reference to the
connection.

Without the patch KASAN reported a use-after-free of the old connection
in ksmbd_app_instance_id_matches() in 3 of 3 runs. With the patch there
was no report in 3 of 3 runs. session_fd_check() waited for f_lock and
dropped the connection only after the matcher was done.

The 16-byte memcmp() in the matcher is inlined as two plain loads,
which KASAN does not check. So the test build also checks those bytes
with kasan_check_read().

smbtorture gives the same results as on the base, and KASAN reported
nothing during those runs.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
