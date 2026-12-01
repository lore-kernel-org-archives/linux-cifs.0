Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796096184;
	b=piUr50lUHQFgSsbf0aqCJQLDIkTwQSGaEmmpR5xU+ih2Z6cwpVb4e6AN7jdZl0d64JW7
	 YS0GkTMoX0IQQ6Is3vMdXCi5PMbYQ15n05KBvRIxIj4nRPotEuke/HbZMpSOsYAgR3Pjy
	 f/TWorlNIGFTYiN8SeGkdNjEjJ49GsVC5VDvESN0wSrEyTITZdsji02JrPTo3GdAO14Ab
	 tv7OgViKQEOjIYTsj2gS2rF9sz4Yo+MYGi/dJuDiETZ3WwBqviIky1hQN7FZvHr0QZ3z8
	 FnlF4fFwrghuDimgnpnY/tkglKkBERnECqafOS0Vq/yNc2iSHgg3SXHnlHivtrwweCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796096184;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=x8onjYX4+1fDgg0bx1zJoeV0H6IUa47zus6nohz3QA0=;
	b=JX+ZTgMwkvsF3yYk6sIYU8mxYlJ+sBnshts57b2yXPTIJ3lFxzs7iCuWZCxB9r3/ZPZZ
	 UFHgDEf695Wk2boICyeqj0+8bXHcfUA4BS3srk8R3p6pTBY8cQIf8hoWoLlP7UntVRAdk
	 Dn1Q/kavsCFZs1zcpKaF6ND2qRlQ9n9WeAG5pfvDR4y0UYZTL26eEiN4mHH5v7xs3uPZa
	 ZQoOP2nXXn4gWF8b3Za+066vG5URsnDeIczG22vA/EFxlpHzWHw7pm1wI+4l9VW0KJgKF
	 bzk5WjXYBVB9F20D0VGrJ2gRiRIdurM1E//KjskZHxNmvOgaqaIQDL9MrKoEMHFgNDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=Ye6L0708;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=qWIIgNYE;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8BBC606A31A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 03:36:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8BBC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=Ye6L0708;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=qWIIgNYE
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 824EE14008D3
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 22:36:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 30 Nov 2026 22:36:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796096182; x=
	1796182582; bh=x8onjYX4+1fDgg0bx1zJoeV0H6IUa47zus6nohz3QA0=; b=Y
	e6L0708SJT3bjLa5M63hrRXjiecCtcvw8RLfaeqroKWDeznt9IqmPl+tO8mBHapO
	zUir2vndNg6tfMeE4Ysr2qDpP9jLecZgIRUF27ZF6s3gksPKCpLmFb3S73oxDzOM
	rZIPmi57KfGpXizhFGxGCpWC3brGScjfsplhN3pjFO6fHZf0//vVNkpKjQqdx8ob
	cV7q/8q/kOiGicW90jF56Irp3WS86p9vyNSYqh6ZG/QjZkXp1BT3eTe1aPGmKR82
	c+qqZ44Lr+dQrIXomhtCvbGslZmCGoyczv8qvpL4fN4fFA5ZztQuM3VP8LvTVd78
	HK3TjG+T6+liHrEkoKkJw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796096182; x=1796182582; bh=x
	8onjYX4+1fDgg0bx1zJoeV0H6IUa47zus6nohz3QA0=; b=qWIIgNYE6Vi8IlgXB
	CySlhEDxWsDJ7unQFKmb4rWqVCa0Fl7hGvLkAMeVgkZa3gBEtneLZCoENNu5r4JQ
	Iq1gLPs3teBNc4PcxZ+lLiqXgV3HjAeIkxu8gjQVMO5+gEuqQLQaYmF7WuJUNUGm
	k2EJLCXzAJvD+RDTOM+bnqF7Zs0OkdfBWPFj++BSOArrDA3+lJTEqn/m44U4rmOB
	MJ1qzFlx1E+LQdWQrO8kIptLwJYUF7fOFarmElU5bzidkZE0meH5R85FbTHX8SPS
	hhV33HMDh4Vm/bB/kj+a7eAcCZ3V9xP8gzQmSKlEsFUDI4C8I0rNYNxhVM/smsUn
	iDJeg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796096182; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:EAIQUupDjoZIZXHSq9q0jkKx6I4WZzlgVD2Lq4OLT7qxooU
	sIQEG81d4OB2my4K+rrFB6k5km4QkQpqXVvXWCCKFGKP2FT+Y/jueN5iAoR48pNk
	TefTKkdrrTS+rYI5JZJmNF2/qAo0HKdta1VdumTbqVowsffWf13F6LiPvnNbSBH5
	Ycmy7hheLmwFQDBHnN8jv4EiZCbeapgIGngYJylr5P8M7gthXgJ38tvHEfX6K/MW
	u85u7og5tqRUFt/qAyxcB+4rUyaYJ4SWtfUUCUfyo39KziG9bbK9io+awsf8Ydhw
	H/McqNj0RC3xWui1PbAADByZNF0ixmzG8u+LJpw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TtrkKpF8XOmEIqMDYRcsRBcynEwsnFFOWqH8e68FT7Y=:x8onjYX4+1fDgg0bx1zJoeV0H6IUa47zus6nohz3QA0=;
X-ME-Sender: <xms:tkAOa3VGJI3CSBjCzHJC0R9mVvOC5fptL-jpAPRm7WkiiUf1mcqLGQ>
    <xme:tkAOax0iaRgAushlwFnUxZzb8CCLanKocTjWDyIQIJbcJA-JCkfW6EEbHaxelDz9I
    i6dJ9Qx8OPgSixDMnB5OAE1VA0q58e9eHbp1fgw7v29GC3A9LDr9Ggq>
X-ME-Received: <xmr:tkAOa1pwaV0EFig8zniDkTNMSpZ7Eylflb7wCWHE08z99CqpHpNq7-sWPOoWUmiP>
X-ME-Proxy-Cause: dmFkZTE5vRUmRVqt3sOoIAA1Zy0L64F6Cv5BAK2srAnfnaCEeq/8e+beponwNpp1UXP9Iz
    Oyz1JZjRujb+hIDV2YfGKSkhnS3NtGi4BmL6nZslVyeLBNJKmhmW1NdeC2DwPh5BAPZETn
    UAedHNNsGm5QQdzxsdISP2p1Wytpw826c/yOfb5pvmXdWC8YyQS7oWduZrse3exw2C0X9i
    E+RYi1Sx32+q76cq/HuPiHNVFvNUuPuCRZVoXLDycYjjXI/e50CRjql9xL+IfVNY37clGG
    IU3nuoFsFKMS3UoVLebox+3llKY3+TpqOEt8bPUKSpuKiKZ4/660Mmt9MElt60URJK3sPz
    bM3m1BZaJdtgSCz/BPMEtL4HO1iP+mj1BEca79V0883MQmXBjJq6Gtoxum1KcHJB4DYT08
    nvividpMyp5NYGo9oQDxYeePRRGBbGA3+qsCmnTLmMe9oh296ME63+bC/BxmjUiNoWgm/X
    goasHo55vJMaGdx0uKB24jZeWJxEkjaDKfwWw2C9soHqfaNh+m0lznvh/qkG2Tr7MFAHfN
    Id9jBz4QyJOUjt9aokQbONI2taFHTd3L55qsbLsxzQEHwZa862d7cYbS+Fs2wJ4FprC+OI
    Gr8EKKmdcyLGijrEH25DDBWmL7UWGd+7HpQjlA0eSG6TfL8RzcB0VMAxJvMw
X-ME-Proxy: <xmx:tkAOa4Ugfa5A1WWBYtt2hon7fan6CAwJgOuXyqnXFc46Ni4mclOkHA>
    <xmx:tkAOawYrz04lfIKjPVA9CCREuhqhlklNvOu2nmj8YMsPjYIaEBsxMw>
    <xmx:tkAOa1cVst5Uw_atsF9V2nlaeRyq-pOBPEuRmqL7VozAr8_6eoeOJA>
    <xmx:tkAOa62bDWMMrRuYUHigJM-sMp_VBsg_oiEsNoydrxb3R5jkBJvbxA>
    <xmx:tkAOa1aFqkFbPHV9QctH19iJRBJffO_LFtD97SBhZ27cUvAsNocCX13X>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 22:36:21 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: nanx95726@gmail.com
Cc: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@kylinos.cn,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2] ksmbd: reject a short NTLMv2 key instead of truncating it
Date: Mon, 30 Nov 2026 21:36:12 -0600
Message-ID: <20261201033612.2177557-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201022641.4744-1-nanx95726@gmail.com>
References: <20261129135541.378902-1-nanx95726@gmail.com> <20261129155607.1935125-1-icb@fastmail.org> <20261201022641.4744-1-nanx95726@gmail.com>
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

> Ian Bridges reproduced that with a ksmbd-tools
> entry whose password field decodes to no bytes ("alice:A") on
> ksmbd-for-next 4543a3349127: an NTLMv2 login using the all-zero NT hash
> succeeded for a normal, non-guest user.

That login succeeded with v1 applied on 4543a3349127, not on
4543a3349127 alone.

Reviewed-by: Ian Bridges <icb@fastmail.org>
Tested-by: Ian Bridges <icb@fastmail.org>
