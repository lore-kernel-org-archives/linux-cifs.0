Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829978;
	b=GBUGEV5x1/3JnKyRaBoU4wN5pXZKXgHWuXilYjvyJs0/HNue1qiVFv+vxODheqQ9HGu/
	 coJ3k+dTCP7R7K21DXMRbM+77ra3QUFLdXwtTbbz27+P8CnnlVazbu3HILR7nTycYpaIs
	 LWDYOMPr7UBbS8rzeHs5N3S42dpjo/o83gn03YL2vGZGc+rV+e8B0mnu4fd7KDzhJmGcA
	 ij777uar7gH2Zkv42sTZ82xijBVwk2J/XshUMiazkr41hH7CaiHbOVpUFyVEFfGUkIDcJ
	 CbijfotCoZ9UnTtGWSM9eFIKcYUjLp9hrMIeTXRszeq0ql1VzDvpXWKBRoNww1ciezQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829978;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=GdQB4Z0ui1CMmbL2Mja7b1REWitD0tWEYpyPdYomlWE=;
	b=iBCaHfTyUlPWL+4s1Q0ZgCTZEsErQTlMMIZPc2dAZtmWOGaS2/n247kdr1Vlst17DAKR
	 dDNdJiAYOcZSpggIXGl7rE/cOuJtZbjn1m0cyP2GwwFxmB5mENZ2IyBZnLFLGj8rKe6SS
	 76bhyoXNEhWyroIH4pjpvSZLPvJoKYBrSv7PlDiOrQ/MeRFFD6wuHJtbCKDSwjhJvSv5g
	 mQrtpJkC49U85pWnKQxz1nWE5AnNb+g4Yw3VAMou5En9F7PKYjVqHXpmW8Hh3u1P5Ubuh
	 qaogm9589UiKWBal6PNc9SWje4hYJ+LiyFaATPgrm1BcXyhLmLGZbJBx+cPtPwDY2jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F1BF606A31A
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 05:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F1BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowAAHLUYmtShr6Z6BAA--.2313S20;
	Mon, 21 Dec 2026 13:12:52 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Namjae Jeon <linkinjeon@kernel.org>, Paulo Alcantara <pc@manguebit.org>
Cc: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org
Subject: [PATCH] smb: smbdirect: add smp_mb__after_atomic() before checking
 recv credits wakeup
Date: Mon, 21 Dec 2026 05:12:06 -0000
Message-ID: <179782992660.3852368.8174383745939519888@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowAAHLUYmtShr6Z6BAA--.2313S20
X-Coremail-Antispam: 1UD129KBjvJXoWxJr18Zr18ZrWUZry7Ww48Zwb_yoW8WrW8pr
	Wj9w1IgF90qrW7WwsxAF17Can2yFZ8Cw45Gw4Fvry7J3yI93sIvFWkKFsrKa4UC3ZxCr4a
	vF4UCay7CF1YyFUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_Gr1j6F4UJwA2z4x0Y4vE
	x4A2jsIEc7CjxVAFwI0_Gr1j6F4UJwAac4AC62xK8xCEY4vEwIxC4wAS0I0E0xvYzxvE52
	x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUXVWU
	AwAv7VC2z280aVAFwI0_Cr0_Gr1UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrw
	CY02Avz4vE14v_GrWl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2Iq
	xVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r
	126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Ar0_tr1lIxAIcVC0I7IYx2IY
	6xkF7I0E14v26r4UJVWxJr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2js
	IE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU5-vKUUUUUU==
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Insert `smp_mb__after_atomic()` after `atomic_add(posted, &sc->recv_io.credits.available)` in `smbdirect_connection_recv_io_refill()` (`fs/smb/smbdirect/connection.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `fs/smb/smbdirect/connection.c:1754`

```c
	atomic_add(posted, &sc->recv_io.credits.available);

	/*
	 * If the last send credit is waiting for credits
	 * it can grant we need to wake it up
	 */
	if (atomic_read(&sc->send_io.bcredits.count) == 0 &&
	    atomic_read(&sc->send_io.credits.count) == 0)
		wake_up(&sc->send_io.credits.wait_queue);

	/*
	 * If we posted at least one smbdirect_recv_io buffer,
	 * we need to inform the peer about it and grant
```

Analysis:
Dekker missed-wakeup defect in `fs/smb/smbdirect/connection.c:1748-1756` (`smbdirect_connection_recv_io_refill`).

Verification:
`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -1746,6 +1746,7 @@
 		return 0;
 
 	atomic_add(posted, &sc->recv_io.credits.available);
+	smp_mb__after_atomic();
 
 	/*
 	 * If the last send credit is waiting for credits

