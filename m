Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797643402;
	b=XvgYyk3nkdnvMP1BFCnDknjUX+uTIqQz8en8TNXC4CD4IIEHGEI9he71mg5rwENR7VBu
	 cDcRDT7d62h/5rbIlVbZJJYs39FXLwZabSVllNzI7pylFLW0O70qoE2Q7fTmNSM++ChE9
	 w9xBr5foV3mebjjnWmyw2LATQoCM7wozYK6ed3vhs2wLWeq5lH4v0STuthjaUme/cXVSt
	 Fc8xz3w8RAwRbFZ24+ZeYRuYJO2maJdvNX8dmQI2gaoSsDDWoCVuBMU0ojIoVP/T4TbiF
	 QWvRzrnt2RUK4WfbyGF7a3jrfNXfIB6Yb6ZH8Ex7SvU1dzxhAP+ETZQY/PpWyOgJC5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797643402;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=3yxvZJ9ycvklu22+pWrhpwOJuiEaFB3fdcndEDLbbVw=;
	b=JyH0PVowZLT7LqS+FDH03Cb+fKGvRywE580uipTtG4blEyFCXddsojAeXaL/pWKBCOJd
	 vjhzIYLCU6xjpIxA5Y8znwHKdQjWyqhGoAzuoRyjfSNMVMsyJdPiv3xeHtq1Fhn7GfPVf
	 3DhQkVZnU/cXR8hYHOlBn+IilqSj90aovtNxwV2aKSmPkFh3grCP6G+gIEm+PlTcm7ZG3
	 bKKRRers3oRzvmlZv6ueEkpPv2diV1QD6S570lU+UAv9eFjNNaFFzwDxfQJCvyWQ/YGuf
	 dwVr5DuT1jAHmqhlWOVEOmBLUeEXQ12U+0p/wy4Nse1AhCgx9LrFJJJshqbhVAjGaEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=mdFJ3sFs;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C1D606A32D;
	Sat, 19 Dec 2026 01:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C1D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=mdFJ3sFs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=3yxvZJ9ycvklu22+pWrhpwOJuiEaFB3fdcndEDLbbVw=; b=mdFJ3sFsLrsumwGuzK18bfgmkt
	qxSvUKTq+53f9NSWHD+WVPqzlhp7VckYF2Kt/x0JJ3TOKS1aa/mqecP2SC8Rm4TtRs370o0A0jYTt
	2t44aHGtffCBr5yGd+J+rfcWjUCLXHQNgREsPlZHzHL9A53dPIl1m91e8kgZPg2hsuof5hwUGdxkX
	6l6kHchx9uvK7ZeGDtnW7rwNVuXhmtXvIG+q7vCIUAFbb7//mzIwLkMOikoyjkUdYEcPcL3/oEByY
	oRYexkh7THjGnv+xUXfvKPeaZl/klitJ/mM19kW4+85mvPgpvOBXVVE+MEb1Qiq94p7uw+AM9jIi6
	mQ25VJ9A==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xejAG-00000000wrY-28FE;
	Fri, 18 Dec 2026 22:23:12 -0300
Message-ID: <dfbeeb32f2094a762b802b988d55eaf6@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Yifan Feng <evanfengff@gmail.com>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, Steve French <stfrench@microsoft.com>,
 linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
 linux-kernel@vger.kernel.org, Yifan Feng <evanfengff@gmail.com>
Subject: Re: [PATCH] smb: client: fix the inverted setuids mount option
In-Reply-To: <20261211224026.66995-1-evanfengff@gmail.com>
References: <20261211224026.66995-1-evanfengff@gmail.com>
Date: Fri, 18 Dec 2026 22:23:12 -0300
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Yifan Feng <evanfengff@gmail.com> writes:

> For an option declared with fsparam_flag_no, result.negated is true for
> the "no" form.  smb3_fs_context_parse_param() stores it in ctx->setuids
> as it is, so "setuids" clears CIFS_MOUNT_SET_UID and "nosetuids" sets
> it:
>
>   # mount -t cifs -o guest,setuids //10.0.2.2/share /mnt
>   # grep -c setuids /proc/mounts
>   0
>   # umount /mnt
>   # mount -t cifs -o guest,nosetuids //10.0.2.2/share /mnt
>   # grep -c setuids /proc/mounts
>   1
>
> Before the conversion to the mount API "setuids" set ctx->setuids to 1
> and "nosetuids" set it to 0.
>
> Store the opposite of result.negated, as the options next to it do.
> ...

Applied.
