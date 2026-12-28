Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798440006;
	b=t663PYGGUy7bA7CGzQMemmVdyaiv9avagCwSuSDxxf3pVDN0o6V5F8QrzS5cOFGP45uU
	 KULhnQ9kFWvJ+YzDwstcpLsDZRkOTe9bmuEzxbmuRlXUvmYBAAfpptYc9SfFNPyGxONr3
	 L4EEAAqrGr+tef0/qVPsw5+Re7nRu2mgKQmTXbifC3dhPl+ANrkcM18naaex+i2bq8CZm
	 T6PUhgYU+RcABmMCDELReYFS791M/ZycKkCKUiamZGbabZGGWsn1wVH3rjVMGL3NOYnfq
	 F3Ni7aTvKduo2Wkon5pDq4cMNJ1Ua885NufQOjeify9Hjhkn8XQjMVLsUp+bT2Ndg/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798440006;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=1p3TrBy0rssxaNSeeN//uhzn2YJavdBfW5/kWeqm6WU=;
	b=neVfs0Dbjgmj5aDx//k/T192Z/pLXcqbles1Idwo6SMdEpMrFc53tjy5UhwDe9wzjkmI
	 snmpNFCJP9xVpRRiKOHmNYA+8SCt2LU9gKdmxXR5u7EXOhCrF7vhHlWDzVHWJcduIOOK3
	 HUxNPrgZwUMZGcMavPg+PozOLh1UW6Ut3WRsqRqdtSx3o2yHHDSopLchCq9Exk1D8WIVg
	 aEeNPsgFEA6/AVq98Xx0HhWhCAon6I0GeVA7HqL2Cbembpp1tBadowlzNLb8JjWMsUb83
	 wb9weh7encUBuTYqMu7Ms/rdLSyc1+ajy0k/rt5ikTbERlrTYhWPkcumXm3akPuTMLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2B59606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 06:40:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2B59606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowABnykMvBDJrXRURAQ--.31278S2;
	Mon, 28 Dec 2026 14:39:44 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Ian Bridges <icb@fastmail.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>, linux-cifs@vger.kernel.org,
 samba-technical@lists.samba.org
Subject: Re: [PATCH] smb: smbdirect: add smp_mb__after_atomic() before
 checking recv credits wakeup
Date: Mon, 28 Dec 2026 14:39:44 +0800
Message-ID: <179843998406.2749863.11210245100436633331@otcaix.iscas.ac.cn>
In-Reply-To: <20261228003058.1250807-1-icb@fastmail.org>
References: <179782992660.3852368.8174383745939519888@otcaix.iscas.ac.cn>
 <20261228003058.1250807-1-icb@fastmail.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:zQCowABnykMvBDJrXRURAQ--.31278S2
X-Coremail-Antispam: 1UD129KBjvdXoWrury7XFWDurW8ZryrXF15XFb_yoWkAFg_W3
	4vyr1vv3yDXF1jganrCF47CwsrC3WxKFy8WrW3X347t3sYqFZxGrWvywnY9w4xGa47uF9I
	kry8GF1xCr1akjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUb3kYjsxI4VWkKwAYFVCjjxCrM7AC8VAFwI0_Jr0_Gr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVWUJVW8JwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z2
	80aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28I
	cVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx
	0Ex4A2jsIE14v26r4j6F4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x02
	62kKe7AKxVWUAVWUtwCY02Avz4vE14v_GF1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2
	zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF
	4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWU
	CwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIda
	VFxhVjvjDU0xZFpf9x07b42-OUUUUU=
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Hi Ian and Namjae,

Thanks for testing this with the stub RDMA setup and tracking down the
transient -1 window in smbdirect_socket_wait_for_credits(). That clearly
shows why adding smp_mb__after_atomic() alone is not enough when
multiple senders contend on bcredits.

Dropping the bcredits.count == 0 && credits.count == 0 check and calling
wake_up(&sc->send_io.credits.wait_queue) unconditionally makes a lot of
sense to me: it avoids the transient negative count entirely, closes the
weak-memory reordering window through the waitqueue lock without an
extra barrier, and matches smbdirect_connection_recv_io_done(). (If
avoiding the waitqueue spinlock on an empty queue matters in the refill
path, wq_has_sleeper(&sc->send_io.credits.wait_queue) would also avoid
inspecting bcredits.count while providing the required smp_mb().)

Namjae, if you prefer dropping the check for an unconditional wake_up()
(or using wq_has_sleeper()), I'd be happy to send a v2 with Ian's
Reported-by/Suggested-by tags—or wait if you prefer changing
smbdirect_socket_wait_for_credits() as well.

Thanks,
Yang

