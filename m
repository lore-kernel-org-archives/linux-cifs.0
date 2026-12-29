Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502599;
	b=BCf+cZl+BDupAlYtRfN3bK/8M6XIhSjjx/DG6rOW59aui7WghYEect/KIrp+1hwMmKms
	 yzP0dvk1b+G7BC24p76CEVqkWvcDzA7i8Ob1mEUixHmK5oCW777t8TQaDFZYu3J/jqASN
	 Do3KCOlzdMbLyGk/OTb2DnUMZQtwERGwKp2YHYffQMZ7XalyaD/Gmp0hmaHSkZds1mnoh
	 Rx7aaHgRF76Dw6TJboOPDzxA30aDZfEUL1NIfiVSOBCXEIjy5Oz+1thWkb214JUBy7hcc
	 iGqsqqmD3l7lmNAiq4oQi19p+PeBUPT9G6K37zBWh4CHAra3rsp6Ja888KcsPE+hxrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502599;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=R1OSMbvNPtI6XDuANSOq+/L4E56jqtvkSdPj34rV//E=;
	b=on78lMNqLiLfaBWXIs9gzgJI7Nm4nDjVsj+Ws5Kdqsj2d3xm8biHFFRR+6OD0RUhSEha
	 fGB3rB34cEVLlwRdN2t6++jDcgIanIzAPK9Uw7QxtwZ34KaxIrOwgdEf7+YwE9ug2mDS0
	 euXQy78iiOFOmfLwVAfX95bmctOcnA820CmOZ2FpuFz43JmLUrzaTsazsETPNgAPXez06
	 7+plwN76nYOVy5Z2oNazg/u28Y2isgfpcUffBsRbDNQAl7v6ViW7GlCcbchoLduEQRHCv
	 R4cFdJv4LnZb3Mfkf1nu99pSR9DGlDy53fXMM9w5ubtB614ATIlkE7VPqr2LB4RoS7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=n6NqKJaP;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="3t4xxj/p";
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7630B606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:03:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7630B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=n6NqKJaP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3t4xxj/p
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id D3DDE1D000DC
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 19:03:18 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Mon, 28 Dec 2026 19:03:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798502597; x=
	1798588997; bh=R1OSMbvNPtI6XDuANSOq+/L4E56jqtvkSdPj34rV//E=; b=n
	6NqKJaPK4xci1kqS7WbhI3403t0t93ipmCxC6tQi6/wp3y8bRNPSFOapN6/GPp8a
	oEsSnopseUQ6GHlOx+Mq+SE0vkiIJX6YPuwGpls3ZC/T2AGJEBsQYtgZHTPiM519
	ce9ZtpTtYKiALfbQLrF/0xnwhUxo28MS3xuwjBaY78VerPhzIUS0vvZR9Km6a9Ce
	XNcqLXicWbf2smBqN/HH6ZUZkYMCgV2YElpqPf5htbLE/RxDoupE7W9h5LqietN+
	ufg7mZQ85Uflmm6g9zwbiz/R128/dl6dndWDYxUWigTHac3vEpNO3vufW7brYKqV
	akslizOQlCVFRsZi+E5VA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798502597; x=1798588997; bh=R
	1OSMbvNPtI6XDuANSOq+/L4E56jqtvkSdPj34rV//E=; b=3t4xxj/pIpSvo/9nd
	2uM8k54UAKYhUAywz4Llpx99X+xgdzelw1jf2n2prnZdIYD/FKkWam5P7uceEtiO
	RvJT/e+VK3wwQV4lsNLCZVlskMeg+jPvOhgHPSoubZiWuOcx433USl7c0oUdKdBR
	zOhmpXHVUEz3y1G9E3ncdwTQP2Yxq9kZ9Asy/ignyYgZQmsVpAk4TnJVIHz2JiSt
	swb3EaqIiM8okpTWKzAg418iFwPR6uIOCWj2QYn8rgBCEaAHQh3H07XVJHgZ9esa
	fOycWtFD0kfrVIQAUarNBtGgzaXsl8+fPHOlEEKNvVXB/0sM/ZBzwpxIpwn4pG9N
	5ofDw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798502597; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:TpsFHPLNAnypk4WiT0/aUCI1FtB2ecruAMzrwTPjj6hKVOK
	IG5IICrpiizAxOEdJYdQmzAzlRXovMts6W8iiFoRkNzM7HfpskR1PAS0hF1vQs+9
	/XBVBhULZTwdbVNSQgXvdAQGnMM9ViBS9FTPlo+IcME5cfg4c7AggsE+VK09GNcZ
	0Yv9IZyISPWHf3qLc9rseLT10N7ZSJfKsf1+83qjSGGV/PFPQLuIxkn8AFmsDgiK
	96AcvYojDJ0fb/vmGqeKWh5D61eSYw7+4ky0ngfjICcRr2+ijPUt+HZZN3zv+92I
	HU1oR5iyNzaoGEpi8duas7RkTl8RJeiKsq9IaLQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:3lRxgp5IVKywU1YWaSmNKbLBXgUc7+sSGD/e35QZXnQ=:f/YuVFcf0vmxHWtrPGumRe2Zs6NZr0ufM1O/0kOfL5I=;
X-ME-Sender: <xms:xfgya_d6cCGD7VlJJ2iGbeGrT-LqMTuQ3ZIbn2YH9PESsy6n6aJHaw>
    <xme:xfgya0RAe2fHAa3pl3PhuuPrITww66OapnYbe8whcGrIIWzyuMaZvrJfDOuB1NcHp
    HK7TDJltb0xt7I0hP6S7TAA6PV1Ul_1pDIDw2ac-rj4omJTH3c3kzQ>
X-ME-Received: <xmr:xfgya-sydJV3b2iOqvZ-xs5fx1juQihUHHUeNPJ9xbBwHbgwJAD4Ul493n6VnVIG>
X-ME-Proxy-Cause: dmFkZTGV4CL6SA0qpmB6k+WDXECfYwq3HFOOMul+SfXu4Dzu3qyLzAp80thF2PzfC6urtH
    mLKftoPiyROeyYM10SWkh0vi91jbmD6oMV+/PLI4mOGBrL1GBLveQAgHwDY4eV7nXNTttP
    fXqdalljcZcQTAJCXWwkQHC6u3vQMpQBYiihkwTlTTNQsqbMBEhIutkFsvq2GM4AvVF+Z6
    fD1tsMxzYMpMmQczomf/3rRxEOJchjvdaJzeU9+UzNWTKN2iP3wOHmrRSstkx1tVri7xhs
    p+aMtx5Md6rCyYvBm6DVkoozPD8T6jfJCBmOb1/1vemlorvLAb12Vd9zeZV4GAw00Azmgj
    lXBNZrol+JGHpW32iZGT6Mlud3zA8DYmjd6yBDaJ3VM9vz3hnlVm4WGSEZbWesOjKb9i5+
    MiJuoUxJsRhmfu85t4eWTYLo1kjz1dZzTAAaA2Mp1yq6YgcENr9Rz/fZTB6YuAe30aV+EL
    WmDIJF3x3G9BQYw8glxzmKFqCW4zS/61zWBsoWoXl/QnkL6TEv1iXa3+TkCyeRc+O8AFGq
    Kx3cBF6VYCD1rRa94d8XnD4WCk06pkLLkm++jYtK1KmlsNiVpQTrkGFZoUK+8X9lQF+rQQ
    +Mn8Wg5QelvKgss1pjO4gQCJPOIvU0Y85IVcALJXEbaOMil9Vta9uUDNMwgg
X-ME-Proxy: <xmx:xfgya9ftxTfyTxRF-SlCT9av_6hQF1fUHVfmHEFBDxbB5Kx4Axe8Zw>
    <xmx:xfgyawb9Z2-nXo5loZ-PIs4u9llWwAACW1J5v9_PM71fOUF31BoHVQ>
    <xmx:xfgya3Yd2jKZinKgIPahFFlAUJFvLD1X5sX9pD4f5aiM8DttuOCqRQ>
    <xmx:xfgya9Lf4Zw_hjv5xI2hLn4KAFzCxemlzlWDxlYD4n7qxkyvhXjL5g>
    <xmx:xfgya6aWAu0En6A_t2Mlylo3Tsv89Pgf5p9jwb4VQzsH31W62PqMjDBO>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 19:03:16 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Youling Tang <tangyouling@kylinos.cn>
Cc: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [RFC PATCH v2 17/17] smb/server: shrink compound replies for unsupported QUERY_INFO classes
Date: Mon, 28 Dec 2026 18:03:12 -0600
Message-ID: <20261229000312.134653-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261219063408.660226-18-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com> <20261219063408.660226-18-chenxiaosong@chenxiaosong.com>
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

> +/* Return the reply bound without the RFC1002 prefix. */

This is not a bound on the reply in all cases. The function returns 444
bytes for a security descriptor or a long name that is sent from its own
buffer. Could the comment say that it is the space needed in response_buf?
The comment on smb2_rsp_bound() has the same problem for standalone
requests, and it does not explain compound.

> -	case FILE_ACCESS_INFORMATION:
> -	case FILE_BASIC_INFORMATION:
> -	case FILE_STANDARD_INFORMATION:

This removes the 21 case labels that 10/17 and 11/17 add. Could 10/17 and
11/17 be dropped, so that this patch makes the small reply the default in
one step?

Thanks,
Ian
