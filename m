Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=132.226.202.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864259;
	b=tH8EF3+D1N4Bs43ku0miGXY4x1GzAUe08hKI7FMxRy0G+0m2bFpyTnIuqsQd/lGc7q87
	 hS9nvhN1WeC8p4w1nP2Bs0MuZUI675kjPAPvsiQz94obd71WxLgJXV+rHfjvS/Ci0DiNO
	 iNNgD3+Fp6BgWBSmH2Lm0etzA5ZCx9MkjbABVv7KnUel3X9xV3ahK206o9Tt2M1uGfQXb
	 /YemEDngUp0fXWZ32QIC2YYa9KQJsRFUEKa/FU5Jo/2XYCDI6n2pbNOLLWaZThYedHezB
	 /3m3PUZ9aAoD7q/fo1pc1G5urSvNoWmruQnW6JkU29cj+3ibnVmQiZkwJa/Rs2RurAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864259;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=8X937bl7edt5kjfrghnO91r+6FwQpptG5rHIZ/Pf5Q8=;
	b=5N5mDN4Kl32z1p7fCuil/CZqb/EUzhcXDdKKyGBCYqmvB/zTpdgZmgYOStR9OEUZp3Tq
	 uGZ27+IXsd+eW3Nj3xpU8yALgAW0k+J+FQbG/MRsgb9sLEs3Fa6N44a7+rkWmPi76h/EP
	 ojj8pDEd9k3JSvVED7p3+MJiG79EXa52jI4knM8WL4OjA0qkxzRivfQGffko/KapFfPyc
	 yBfXF7PVgDoTkseD9i7R7NdmwczgL67vqxF3tEfkwt2+1dNfHlm+UQHELwMiVCJlxFtIo
	 ARs8uAMphPFwv1iT8zZxTLTsYvUhp21b4dcwE8WMyfmIUGrYxqY4YK41WfivRr1xTEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b="Bp/1BEEq";
	arc=none smtp.remote-ip=132.226.202.154
Received: from fraori-sdnproxy-3.icoremail.net (fraori-sdnproxy-3.icoremail.net [132.226.202.154])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 5467D606A31A;
	Mon, 21 Dec 2026 14:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5467D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=Bp/1BEEq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:Content-Type:Content-Transfer-Encoding:
	MIME-Version; bh=8X937bl7edt5kjfrghnO91r+6FwQpptG5rHIZ/Pf5Q8=;
	b=Bp/1BEEqWl3kP5Seinzp4HlotGO1HXf0yL9RE+9D2ZIL5UaBpYCGuSEyPEyGTe
	P6Lt1gh/Y18HwXvKJsDTravGtW5QFzrO6VXsgSQy1juovMAQ2bSLq29A5nc5jV3Y
	U8J9pUNSweQfEy3+m0mHhmmWIwC7ownHSv6sAS6gZybCY=
Received: from whu.edu.cn (unknown [10.1.14.9])
	by app1 (Coremail) with UTF8SMTP id Bg4BCgDXhR09Oylri8m+AA--.35907S2;
	Mon, 21 Dec 2026 22:44:13 +0800 (CST)
Received: from [127.0.0.1] (unknown [111.183.82.25])
	by mtasvr (Coremail) with SMTP id _____wBH9Fk6OylrWtYxAQ--.47081S2;
	Mon, 21 Dec 2026 22:44:11 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>,
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH] ksmbd: avoid cancelling ipc_timer_work synchronously under
 startup_lock
Date: Mon, 21 Dec 2026 22:44:10 +0800
Message-ID: <179786425054.243262.1650776070432167337@whu.edu.cn>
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
X-CM-TRANSID:Bg4BCgDXhR09Oylri8m+AA--.35907S2
Authentication-Results: app1; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW7WF45Cw18urWxtr15Zr48Xrb_yoW8uFy5pr
	W3Wry5CFyrXFZaqFyDWFWUZa48uasYg3WUtrW8Jan7ZFs5Jw15tr4xtF4FgFWDJF4DJrya
	vw40v34S93W8XFJanT9S1TB71UUUUjUqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBab7Iv0xC_tr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_JF0_Jw1lc2xS
	Y4AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x
	0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s02
	6x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0x
	vE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE
	42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWxJVW8Jr1lIxAIcVC2z280aV
	CY1x0267AKxVW8Jr0_Cr1UYxBIdaVFxhVjvjDU0xZFpf9x07U7hLnUUUUU=
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgcICGsn9bQ9-AABsI

ksmbd_ipc_soft_reset() acquires startup_lock and calls
cancel_delayed_work_sync(&ipc_timer_work) while still holding it.
Meanwhile, ipc_timer_heartbeat() -> __ipc_heartbeat() acquires
startup_lock when heartbeat checks fail.  If ipc_timer_heartbeat() is
running and waiting on startup_lock when ksmbd_ipc_soft_reset() enters
cancel_delayed_work_sync(&ipc_timer_work), both deadlock.

Ensure server_conf.state is moved to SERVER_STATE_RESETTING (if still
configurable) and reset ksmbd_tools_pid under startup_lock, then release
startup_lock before calling cancel_delayed_work_sync(&ipc_timer_work).
Keeping SERVER_STATE_RESETTING prevents handle_startup_event() from
re-arming ipc_timer_work until server_ctrl_handle_reset() completes.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Hi maintainers,

I noticed this potential deadlock while reviewing the code paths on
v7.4-rc4 and would appreciate your review on this minimal fix.  Please
let me know if you prefer a different locking order or any adjustments
to the commit message or Fixes tag.

Thank you very much for your time and review.

Best regards,
Keqin Zhang

 fs/smb/server/transport_ipc.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index e8dfc42a1d08..f7c485187485 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -1028,9 +1028,12 @@ void ksmbd_ipc_release(void)
 void ksmbd_ipc_soft_reset(void)
 {
 	mutex_lock(&startup_lock);
+	if (ksmbd_server_configurable())
+		WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
 	ksmbd_tools_pid = 0;
-	cancel_delayed_work_sync(&ipc_timer_work);
 	mutex_unlock(&startup_lock);
+
+	cancel_delayed_work_sync(&ipc_timer_work);
 }
 
 int ksmbd_ipc_init(void)

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0

