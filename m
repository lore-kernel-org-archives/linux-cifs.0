Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798417880;
	b=oB6GzJ4QdQGQmObQlJj+/zbzKfdc8R/eE8mugUKZH7QugoLHQRLpULsBSTEE8xYo2H2w
	 EbEO50GLYozB/TpaZ7L2nZvXxlui/9tzjG1WMINQ2pyBlh/j7l2ZiadCUHYZVxiFSNXHO
	 IvOdktCAIqlwJdFYciMBWRvuV78UpGUxIuPIVvggriduZ1LxTNbPcQh5+zGcFoJZoRBod
	 +HVDppl00ckBTvPt1Okx/htpIAo/kxd85dV8IV9olGTqMRneaPNPcRKtJF0cldUcKOlUJ
	 3QcKpHPhuhLwxh+Z5luqITmzdbXBPlmVlMqDlgOiEfJhO6ZGKWljI3Kf4g9Tqjg0C9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798417880;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=dsnLVDZ77NKQys6UNi/9tsFmyOU4x3N+HEuRjf6pdeA=;
	b=EI+UpbPZS2RgYdrCiOy43bJf8MSxJqn2FQU0eU18d6Wc+HtYqTnLsF3sSBiHu0WMbu0l
	 OddnsaqPsEPDUauBSIvrfvsBIOSJvlalHTX4Z2j0t0raeUKYwVUwmDIiAYQ0D+E5qpw71
	 jZq8fcZk6+kyAm0A4I6MbH3FkfLjuAI4uLvsn0CwJfi7zUb4dZGTAWNeIQxIlFl4WPXsi
	 aVjx8PmOBGVit/b5TTPZ/a5kYZLEiIymoNlEf70zRK4mdZF6dh/lfiH+Z2bou5Luu4EgF
	 gyYPe/TdpjeoDWcDdj03uZ8o8v3IuYaExzFCVohE8F/RphVgPkt12IdEpoOrYDOhVtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=hq1tKdZt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ueyMOjfh;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99193606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 00:31:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99193606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=hq1tKdZt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ueyMOjfh
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id BFCBA7A01A2
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 19:31:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Sun, 27 Dec 2026 19:31:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1798417877; x=
	1798504277; bh=dsnLVDZ77NKQys6UNi/9tsFmyOU4x3N+HEuRjf6pdeA=; b=h
	q1tKdZtWieQr2pKz8+IQG4GwR6foIexelONtjFUz2GavmZnLuXKGQmyLWlMyHVgI
	UvsrnqwztYhWH8TOpLUO5/GFn4/Y9A5d2Co5vwaL495IVOuwwOrsx0Vn9n+3wf3Z
	cqJyM8QaFJ8DCBEyOGQrK/GJz6wPmBYgISrY7SAauPu7kZUuKazAZm/NyD6LrQFa
	BBYdag6u3kgDSC1NivwwxUf9tnkgL9mROvgTijZEbip22uXXrBSolwcuTQrwlp2S
	X/sWltQl2CbT7N8lNNliTLy90KbNXxX9cQzhNvsM6ZHxQZfuy/suAZjXhnoAGVGp
	DQIOdKMVUMcVNlD0YmzZQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798417877; x=1798504277; bh=d
	snLVDZ77NKQys6UNi/9tsFmyOU4x3N+HEuRjf6pdeA=; b=ueyMOjfhetbZY9Tgy
	I0fEYudh7TExJRm+gWPOfv7MLwRisNDDACRzNj2zOlDu4RL4+qs0vKT8WVvmsr1p
	ahdPOKnltPgEmersLgO5MGDpD7Yz6zcVXaZX0kXUT3Zq3A3GBh/Picq1x2LKxlL1
	ah72MlKB7FVLFx6anqPEiP8WG5TKgQW276YoQiyJWQteZBwFCZdoF0sdcYlOUmHL
	0HktuP/hZCnucOsi+Lr7U0+N5kru8808FtKFA2w3LiHTruIkrFT3c8Bhejm4Yewb
	DmGRytqCVYrFFJ/b4Q0W0/+x7cXOmKUqqR0DRalrhmPm9GxMfeTlAcx2C959hv64
	LRRhA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798417877; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:bGh8OgiAwshS0eqovg/FvIDunLtmCvXe9PedqqCx4Y6NzoQ
	rbac4Zk4QGxXTn2PkjwDgpYgVdfdQ9wb6zMl83JQZVihusbQIPIfZ0X8l7WmuHrm
	yaCQq72QqQWXSRAiW9Yck2y+E/MaJGvBzA3z75G7C5rqGj56JwQcTEXV0AbmUAtZ
	nn8dr+1kpamcGqgcTfBrtIgMVHXNl9bImQ7r01beVHAmZgdpif16r4/OTl8KJAKX
	HSyIqacSFkkhtU/GdV8TMdSxS51t8UrjnK9Urd3zWt5bhUPKtyMyH10pE2IvnSFl
	Gc65kk/Gbb2+LfmIz6JBdQE/03WdPROl202XFTw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:qOi42gr2WF0xNL9sgpuEIfN38dmajFn20YAstggLZLc=:oIGdJr3bs4+0WhkxVFHwyeabl7yrFc0XsVTh37AyG2Q=;
X-ME-Sender: <xms:1K0xa0a4k9g1Ap-fs67E1HmczSXC0YkeAmyEXpzQ5JkwgGfEiEd2Yw>
    <xme:1K0xaxpeyoEWYgSFlgbSE4GHQFqMGrsXYXM7huNONnzjwdGiUI73ly8Q41pm_0IO0
    mCqtfl6TkXv7niLZqej7BO3RnL0atbg3_FefqTYsPJZWeA32IxeRxKD>
X-ME-Received: <xmr:1K0xaxNJ8UqkQ8-Tvb1xPjc-WjGOglUNVOqtiTwPaRzOE7Z7H-IwM7HEorSAA_AO>
X-ME-Proxy-Cause: dmFkZTFai8kiV9ZAA6EJSnRo5o+Joh5dGYS3WPIvjO9zoQszCSG2lj3g6XhpBo1C3+rlnn
    xVMLPwimTV6Ty8sxBT9SmSwKUlDwQdBiaBTmOfTjJ6btvwXcUdMeo0aBMUS4eNeMvPYWoA
    Vu/ynsy2/MGb6UDtRZOs3CMBK0PiQSGtN7Qdsdg+/pOWkg6OV0udMwNqchWAxz+hcwRIWr
    1lxq+XQYOHuB/81JZp//S87ZFSbOucHTd9ppAU/K2urWokwJ30dOpaqDqYZO4Xn9kbUmHW
    ytx+g1RrTo9jMFRak4fRlPCSpn16u/xOKIVZ3OyHF3EIfBUsf9r+aPs1upQmTLJs5Fqkml
    6CQWnuz7kF2o/Rlvu2BFFwa78hlJ2wIXv6+E8PFJQYipP2xhYYe1XWUsFQ/2sw67Xxnkkq
    2Y2KL/TDcgaXXq5V1Ysa+GeSJ+HgewYLiKg4hQKT99vc08Gd7v6GxGNdNzs85kL607CRqm
    XVdlNYyqddbih5g63DJrvDpKRBurX4gLRxr+vl3Sghmecniv2OQgQRGMt3yHzzF2+BOnvq
    6Gmq4h45hcG3ra+Y3qWO2D4b7LA06Y1QfRgmNO3Zd7ZbRE0uYbhfZTFARrMcrcZAeHWECM
    pmgfGKTbGnCKF9I18NAScW3GXx/+WedwNv1zV/ZF/AxiezFmW+V7Re9ey4aQ
X-ME-Proxy: <xmx:1K0xa0qdlhZi7fgFVZCyo6ReUi3wFhMaSlAxThLxI10l5wLrJeMEcQ>
    <xmx:1K0xa-dIXmPdO1MdBqMfzainThIZJJci0rwAQS6BoIg9GDAAkWR3kQ>
    <xmx:1K0xayT05d2hcOTlK7boVgmrroesbB4_ATlXwye5jPsIFLkpaLdZlQ>
    <xmx:1K0xa_amS9F5kYOiQeETNmKvAGWeGxPDnMVgzBuHm_1C7jLsPDWMwA>
    <xmx:1a0xa_vfEBxzqyJyO54R94eheF27MCNEiP-0KbA4IRsLe8hRECuaPMCR>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 27 Dec 2026 19:31:15 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: wangyang <wangyang25@otcaix.iscas.ac.cn>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] smb: smbdirect: add smp_mb__after_atomic() before checking recv credits wakeup
Date: Sun, 27 Dec 2026 18:30:58 -0600
Message-ID: <20261228003058.1250807-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <179782992660.3852368.8174383745939519888@otcaix.iscas.ac.cn>
References: <179782992660.3852368.8174383745939519888@otcaix.iscas.ac.cn>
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

On Mon, 21 Dec 2026 05:12:06 -0000, wangyang wrote:
> 	if (atomic_read(&sc->send_io.bcredits.count) == 0 &&
> 	    atomic_read(&sc->send_io.credits.count) == 0)
> 		wake_up(&sc->send_io.credits.wait_queue);

The wakeup can still be missed with the barrier, on x86 too.

The sender that waits for this wakeup holds the only batch credit. When
a second sender asks for it, smbdirect_socket_wait_for_credits() does
this:

	if (atomic_sub_return(needed, total_credits) >= 0)
		return 0;

	atomic_add(needed, total_credits);

Each of these operations is atomic, but the pair is not. Between the two,
bcredits.count is -1. If the refill reads it then, the check fails and the
first sender is not woken. It keeps the batch credit, so all other senders
wait too, until a later refill posts more buffers or the keepalive drops
the connection.

I tested this on x86 with the real send and refill code on a stub RDMA
device. The test starts with one send credit left and no receive credit
to grant, and the first sender takes it. With two more senders the wakeup
was lost 20 times in about 341000 rounds with the patch, and at a similar
rate without it. With a single sender it was never lost. I have not seen
it with real SMB traffic.

Could the check be dropped, so that wake_up() is always called here?

> 	atomic_add(posted, &sc->recv_io.credits.available);
> +	smp_mb__after_atomic();

Without the check I don't think the barrier is needed either. wake_up()
takes the lock of the wait queue, and the sender puts itself on the queue
under the same lock before it checks the condition again. So either the
sender sees the new credits or wake_up() finds it on the queue. This also
covers the reordering that you describe. smbdirect_connection_recv_io_done()
already wakes the same queue without a check.

An alternative may be to keep the check and the barrier, and to change
smbdirect_socket_wait_for_credits() so that it only takes credits when
there are enough. A loop with atomic_try_cmpxchg() can do that, and the
count then never goes negative. I'll defer to Namjae on that recommendation,
though, since that would require touching a function that the waits for
the other credits use too.

Thanks,
Ian
