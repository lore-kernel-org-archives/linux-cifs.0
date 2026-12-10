Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945581;
	b=l0nvnL//lz9vK8qIQbf/XNv9rY3N/RxiF2E0PRW8iM5H+1NjzJcO543ilbGICEDRPcML
	 Gd6Xhltgfa9XirUtqzcxe+jL4r9Nky0XgjakXxC8U/QK5spwhhQ2v5udBOGabj6ntenN2
	 2Q7W1/PFb6MTbZFfJ5BNUWc1IE/EmNBobJHwzCbZNt688K4oKlAHfYvbUh58NcNK+8kP0
	 lRoo6RRYnKDGTH+i7/NzBVskGTnomXigHwbOlvwEyEsLLnVhp1gnw8zrf08G2oDSipWcM
	 SRp7+M6nMsgh4lnCWoTrYTZkXD7sUUGFc+FgPSSRu/4ZC5TIK+upzb44UlKfa1TbnCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945581;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=oMKO6BFKml6ORjKFASS2m6hbJnxk/+QK/RzeTAzutw0=;
	b=C9IuPtaNJqlI7ZzrJVV977ER+NU33pll/roxOBYXxyLvgLE6e8bTZvERDO4e3DvDQgfs
	 JTWfSzOv0UJqnQmDaaTp5/KOt6nRglJv6zMaMViEQBB54jPRwqY/0ZKVO7h671KPgxnaD
	 7UnubxsB6EAQ/60AGivT7sYvDjNDpMhxOh61CDRB4HRMN4DsJ4p6bQSJUYKn4nFXH+Pet
	 3OlmpPZOWP4V/IJ529JbPW1L/xEp87EpMk4MJ4pQeEMwCoIbJvBwfDUYDGhj6l9LUgd/w
	 fTFrbWlWLPs0g9COKrXT6cr4q/5xQ9+Bm8Pwk0qEMi9aniLvp2+8WTcYyYwQ1gRoogQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=H961NEEm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P4xv88x2;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C027606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:33:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C027606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=H961NEEm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=P4xv88x2
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id 7E4CB1D002C9
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 18:32:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-09.internal (MEProxy); Thu, 10 Dec 2026 18:32:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796945578; x=
	1797031978; bh=oMKO6BFKml6ORjKFASS2m6hbJnxk/+QK/RzeTAzutw0=; b=H
	961NEEmKiz71EUsqt/yLYCOFgPewXyLh3WODDuHnBEegbbCc99M+OHXvztx8pk/2
	dUEaH5c7tCTiMrmVW/YM93XJ1afodva8wqoF+uzcOYJCjICbaEfG9HHrbBFU4KYC
	jCyNNcJrdoTpVnmS+Je2yAfQjtea258q+wPIPt4mpSygAPfq3dzBG+F+CSZViMNp
	vS0aCUQe8ZL2wfcq5oYqHjWdVZJ0ZRF7K5+dRCvFd2S2oD1fS/C1imPz6XBJjuYY
	VSivut1JK64qs79/OZFY2rxaS4bUnySzXcNxmVsMQzYaCBgC+w7mxdWhH4sEkn9y
	EtrWSYM/0MUid3sNi6Y9w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796945578; x=1797031978; bh=o
	MKO6BFKml6ORjKFASS2m6hbJnxk/+QK/RzeTAzutw0=; b=P4xv88x2W4DetQn3O
	0jQwSB+Xzs2W6AQiwMjVXQdTsFDany8dwxVfOLJ+DeHG0Oyu8wSyIr8e6r7xjvgp
	NWbdV/z8dCwAcYa2UCSyoo9vWryg3315UyAFE06y5SRUA7xz4Nu/9TZQtSVxzFDN
	Y4JlV+UeqxmZPKKiaDsmY/hokBRz0DJk34cLnDdft88oDdsLxwlnkR0FSGr+jZ6n
	w3sR5rmthR1UwurkMvhP2Q3iaUo64WqFV4n8fDPY7TE9t7Gaa5dWwQgVdgyH40B3
	DevBjUrwrqWr4FxBEFOcsVawxaVyHNlbO3gia4NZdmnqYrP8U/HPzzo4GUA6jcEc
	CuugQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796945578; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Xgo/C2Bws3ypplrVyyXPkT3pvaaqvyTzUcmbGE9QdPIu9me
	5bKMtX1LaFPCO8TmO9sNVL2gh/jTlQt97H+a23uPxAUzlatVb+KQXrCHy503NjcI
	0+keb+5RqGD2TV25ykfuocFgGjNXocax6AA8YC7qUw7AW5jxCmBi2si7BKl0mB++
	H8rT4a8IkF1O7QQQ9zbmPLqx3zpnE7rb5WQN2sGYullv5JJTzjIinrrBZtvuUjWc
	cNdoTR9d+H1qr/3SMlfLS2KPCfJoS89eP35ljClxEAkcO87K/ziiRKCjEnC9uAXT
	T4L047zQ7pzM3YiO/Qpz3naCQQTMUKSefeORx4A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:GjH3iHmDXIGmD3qjJe5WsYZi+p4YdlprjcIa2l76ZB4=:ESy2+pnJ7h0ZHYJZ5bxyZm+D/2xPiH57GXqHjRG5+ts=;
X-ME-Sender: <xms:qTYba6uU8S1btx8qqzq0epQ3u0RkIS-29Wh0dIqySPRrs2--BK8Kyw>
    <xme:qTYbaxvz3_Gpg0CeOqZIrcaaVBPTfRKgZd4l5altA94KpcpUrGbvaTC0ZwWUCYzuU
    HTWWZFtjJeqYpFGqcsjtkpf4kIiE9UxwvEsdaK9X-jjDj8TsXFpzUOE>
X-ME-Received: <xmr:qTYba4Cg7KIVnbvEovuMrdH7j_dGbd44JKJvVg__u9tPirUqJ2hRA3iRA3Tt8xYP>
X-ME-Proxy-Cause: dmFkZTFCVL3ogt9B/oOXzix2hD7FVHqpV9cLsyF9umoUL4hx9b8iYNKgt3N+nXbBpdWPev
    BQW+n8Ccajv4HhNohNi7PWNAVQUjDyASZeb4ZYaovGO3Q5U5dVs3JReD553jQ9Mtllj//A
    1Sfm4xO44Gf8AjCOSCY+oPGrvoFPKO3XrRG2minIYxJnLhW0CaI5t6rLX5l5vj+Uf6gwI1
    dVhGGZgozphQIcaGXrhAD0+9MtOqmC+pJZ33JZNuGXLarco2fKGqaaEPSFqPIWG7ZBSvB+
    Wupwl6NPF7jWWvyo7JBLktiD/jpNzlx7hdLqr6fuddMd529Jvp5WPUbvpYmf9/ly++dMsd
    cn0FDarWsN3/9AfnR4jm2phncI/7fmc+q/FrC4FWsUipJoxwWqDq0+Z6BiD16d14yQu9g0
    NIrUXYeyHt66ljM1YPU5LzT61dZuk6hLR0+e3YzT1/s+q/KBq8i9uihCj3/vWg2CZoXVF4
    mKnmNA4PrLpr6cjYNYgC+MUGY9OgkOaHXf0j7/3GfwGx2ivUprGmWYw9YshKY6pnDEG8ms
    Dr6SQBENd/ycEW/0TXxaQ90YrqFvQjklyn2A0ZlNs4+JZdt6GqCUj6wsYcYVV+fCOtbaWQ
    yr2yk5eyk+E68V342F6idYpn2ik/8Q+TK+t6RmO37j7XkvfSu3l6mlJMatpA
X-ME-Proxy: <xmx:qTYba7PEonuKdrvjKPeaxFkVCSEWzOUaNlkEg98IEfcJy1Nb2M3JCQ>
    <xmx:qTYba5xmv7dMvncM9aGPAx01qsUdUcSGZL3Q3112lNb5syzjucBW3A>
    <xmx:qTYbazU4zGQ6XYTGK1FHK0vAvcGGc7n2VA5U12cv9d7gNsSma3IjEQ>
    <xmx:qTYbazPoKaAVbqdLfK-ujDZxUJnpyfy-R7yOy6xNTTZMOjrtzxHd5A>
    <xmx:qjYbazgtUT6rN4BPhkgqHWsR_7_oX4TLwTaHNeTHhkaXIPU3-nUCVsrW>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 18:32:57 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Shawn Shao <shawnq1@163.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: check rights for requested security fields
Date: Thu, 10 Dec 2026 17:32:51 -0600
Message-ID: <20261210233251.3014277-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210052933.439708-1-shawnq1@163.com>
References: <20261210052933.439708-1-shawnq1@163.com>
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

On Thu, Dec 10, 2026 at 05:29:33AM +0000, Shawn Shao wrote:
> +	/* The descriptor parser may consume fields irrespective of these flags. */
> +	need_write_dac |= dacl_offset || (sd_type & DACL_PRESENT);
> +	need_write_owner |= owner_offset || group_offset;

Does this refuse chmod from the Linux cifs client on a cifsacl mount?

For chmod, the client opens the file with WRITE_DAC only and sets only
DACL_SECURITY_INFORMATION. Its descriptor always carries the owner and
group SIDs as well (build_sec_desc() and copy_sec_desc() in
fs/smb/client/cifsacl.c). These lines then ask for WRITE_OWNER, so the
request fails with STATUS_ACCESS_DENIED.

Thanks,
Ian
