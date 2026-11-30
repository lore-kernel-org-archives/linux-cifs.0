Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796002633;
	b=I6vq971/qJUS+SJ30Qg37Sphe4LVPUhp15CkyWYg9CQCSuzt1TCSNyZW8xxfvaaS89ss
	 PDM/11Lop97X7mTVNQzHefIEhtOhIh9hSL5L+Kq3v1sM/OoouHPR0wbOhmycRNDA4uxcS
	 yzsw0d3VbXS+NiE6ihG4+hUntJFsUYovwS/JRCOvlXr+PBYO7hlkEOPvmmwehefX4PFBY
	 c+k9y8pGAoqQexSLhkneOZGYeeS5K8pVx6oJAj7Mr7CUAH7QPPFh3qWwRRV5NBKN2qrrV
	 79C7bk8j/B8Zul7aTiFDlMhT+aGxn70Xe1rUXKxR8Z5MFkG/ypXiWwubg0XRMS1+QZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796002633;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=gTjGSYLN5yJRkq6SRF4cG+11xVQ6MKcDj9APYDLZp0U=;
	b=EqKK1TjTFW5zOTEQ77nWBLSJlH8z9fzr4DE2lnrjtPm3VLuKuX1luow+Nu1L6+AGhmdQ
	 aZdZJPg7rco1vemtID9aMtMt0DsYZ/7etikdkZhKGx/Uor3ckH85OhriqlqGM5uh7dDv3
	 EOohBzu8fhH0lUhb57fiMZvrD/P34QZoleNI4wwZ1DQp2fWXM/SYf+eEiVSLWBihaSXg0
	 FeB5UeYnuUAc1oHzUYoKddQtulO1gefl3mbiCENQhGFWjmH7vaaeinVePY2rUe0i6Jqtm
	 izY+JzvUOyahcMIGbwtihjddMsNObd36V20GIn2t2S1ndWoXfJI0FFRmYwqu4nKH7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=VDvFuoHH;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=gglUpoEF;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D04D9606A31C
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 01:37:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D04D9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=VDvFuoHH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=gglUpoEF
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id EC9C1EC0946
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 20:37:11 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Sun, 29 Nov 2026 20:37:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796002631; x=
	1796089031; bh=gTjGSYLN5yJRkq6SRF4cG+11xVQ6MKcDj9APYDLZp0U=; b=V
	DvFuoHHRH3GY8Aibb+eZc9rhueDJOmS33U6mlMWBntKLh44csnuMpuLV+4Bwi790
	gmamijWcE7AV43/y8INMxMSU7FWXXf4yIcS9DmCjsh7TUHW0fHFAuwx8/yjd48kp
	dIKasKwPO4YWityh+uo1hwWU1HSLCAzX5dsddfwGp1YP6HegoKN87EvuFkXqU9U2
	qN7dcghCXzI9SCmA8b72qp42IukgJE3VrO0JAVOZvtRkJBuIv25IDWrL1soayGi6
	c76JVoEhvXQlUpkHkW9yd2FKXyb7zG4WDoFZN8CWCqHydNQmc/ZiIcptP05DJNOJ
	0jlgaaMRwjyIbBTMyNhvQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796002631; x=1796089031; bh=g
	TjGSYLN5yJRkq6SRF4cG+11xVQ6MKcDj9APYDLZp0U=; b=gglUpoEFYAMIaXlMZ
	TZM1zpAtB4ZDVwWj2sJrkFn3+jLRyiHqv9EwjgnGxJAwaaZTRjUzdkxQK18YbO4C
	5MSfT9W/CpkHXZhh+uA1KWnxRv3RicmeIUUZZcgmKBkoT6slOIJDqvvGEjGESC1c
	qVEZIQnE4rJv9Gqcu8F8Z/1swqKewbX7+9IxRbqlteKpnBwWgtNzrkiLXS9f+xle
	I0choDO3YLuUbSPdNZnBCSA6m3/NvdqNuyE+k+E2emGXPB4I8AeIxK6lggN6IhSv
	w3wzYXP+Muo4K7Z+8SvwKY7ZkbJYiergkkNI/TyK6R+3oJgf07Q8fsILaAWR0snV
	gjPgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796002631; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:ZkmKAR19J1mRPwGdTU5/3yJqiTqRfE0lcyEtmiaWWw7LRMA
	/QnBXTxDz7L2Oocm2oucmb37CTiyOmwPd/A8xchbsc/I4dgBFq6kHZfN9D2hUA58
	7bPuENNcZmWKUjKQApQTm4bY6x+JuL6kUK9vtMN/G6qxS0KF2SpXna9mBkIp2q0j
	GHVCIknx2+0M0OMPZ4CbrPen1l57eSishTSWojFjIonEKlUc7PbxJz82Ils9FNfF
	FthkmekMQyoq/wZ4CLGqRd0Jo5G3UhLDEXrFzBbP+2cnybrTblFbLabGsNXkTorf
	CwVYimRc+bWGEui+sARHs2mnGJx1YpVi36MbFzA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:+go5VXqFO5v/quugZfqzws5VHIwyWEDTzvJIE9pC33I=:gTjGSYLN5yJRkq6SRF4cG+11xVQ6MKcDj9APYDLZp0U=;
X-ME-Sender: <xms:R9MMawAmTZNmPtUKWZrtwqIvK3kAAPd7FNO9UQQ0Zug-LdWnj14KTA>
    <xme:R9MMa0wyyw6V6qIPZHkUGoISzzXfZP3DlesNYqwJqAzm_JxcMhGQUzjM63dVUfenP
    tmdWDK7VVj2caxMIMySlw-MggZr4TxAd7IN0cpKM1siyXWrLt64_i0>
X-ME-Received: <xmr:R9MMa12OCA2W3feTwQxIv_RTTXPkRKnSPQ2xHJH5QAUKgiaRUeqTmpPRcI_RTprO>
X-ME-Proxy-Cause: dmFkZTEEQAT/Xr5c9ZV7joHb9cVdiXJzdLxtHNFznWaoDETFQpzfmKmUUgYcC8og4ggf0J
    uxB0YdPcfMmOmzmdQp0ULgj1TZ8ci4mDS3uYO6hkTtq4Zb6HZYFzZn7+S7ZpbTsLy3GRcu
    NhehrMViP1BtCxPh/N24JhKtmpNjAK/xBd2WAmaTuGRUAqRSy1NC9vgvHcbI2co00wbvT0
    5u1QlskU9aviXYwQBbwUWmi8RlCerREhJ+yCbAqhMQh9oySIe+Vw40VX/A9FmGzoAB3WRS
    FJteOvcJBTjKHGijWE2TFCOHC9mW0HIslcXTUQ+ymePJgD5Fd4UNjrs1/5HX0AKpLtfCOe
    svqJe4RXgT7qz0E3Nax10+F9X6OwLiDPIMK8UluY42C5YeazdX0MZmywbGvWCUCkXUdmD/
    TRh+hhgIVDQnnaggiB74oegN8mVXiq/Nrf6X56GCQ1NNF8PaL410EuNxbG85DbbiQAm1TA
    3Gdjdpqj4xMOpR/g5XFupiDrpTL78ffgrrAsDYV939pg9eM0GO7S0LGafmnI/T9bHsJuTj
    +XVJZzEJk4Xn/Hc9sAB5Dlar69kQJB0KYEPj/sMAskBA0RoHoZAnMcJdtDv+KD6DbAfRV5
    yUTXGYnc+Dd20u6yfV1y0EjXtwB4pU0qatFgBUuBl5fxu+0FcnkKER9cRfBQ
X-ME-Proxy: <xmx:R9MMa8yZ9670jFrTYp6V_5xLXGhYrCMZ1UoZ5WieJzEWxJslkL2u5A>
    <xmx:R9MMa0GYXusWYmoxTNLRalVfJVYuXGkNcqo7ut4DnQ3_SrjGmtBa0w>
    <xmx:R9MMa3aZSkDJcqtyMc-JdNZ4dWeQzcHGDwTEHbP-8JBFhNGGrUFonA>
    <xmx:R9MMa-C2RaYHbFmi9fVoii3wb_Gf3l2SeLZWYgzdgfwjqF7IL_0Zgw>
    <xmx:R9MMa8WKeGuTHcccaUl9SkgtMMItilYITt7UJKYQHjLeX-X39e8__9ys>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 20:37:10 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: nanx95726@gmail.com
Cc: linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@kylinos.cn,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH 0/2] ksmbd: bound the NTLMSSP negotiate blob and validate startup strings
Date: Sun, 29 Nov 2026 19:37:04 -0600
Message-ID: <20261130013704.2010925-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129144648.393564-1-nanx95726@gmail.com>
References: <20261129144648.393564-1-nanx95726@gmail.com>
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

Are these two patches already covered by fixes in ksmbd-for-next?
Patch 1 addresses the same issue as 068c7a64d190 ("ksmbd: bound NTLMSSP
session setup challenge blobs"), which checks the capacity inside the
challenge builder. Patch 2 addresses the same issue as aac9da478d42
("ksmbd: validate startup configuration strings"), which checks the
same five startup fields inline.
