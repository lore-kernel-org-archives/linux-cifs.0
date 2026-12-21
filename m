Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797829506;
	b=vixq9raMYTfEBgxdJBZ3Q6pcH5DPnB/U/jSNWfHDK1DndW4WK3x7N72mjdysktV4YWWM
	 S9T7yW7v7X5mjUhd4/WMtg3YeY4tFUnDuw5S2IVFJ8+SPmII9SMS77w16kckeXPFwBAtP
	 FA9SH4+oO8YrZ4T9PSxq7e/jOGKcuvHPpsS7L02/Kiq0PHjwViiptUc+2WZ/eNYCCamKv
	 3Xbda4L9wpWE406ekhLWQ13c8JOXZpfaNYCbNkeio3Y8cqpZDyK/iSFhit5seszEEe5jv
	 ehsgPTjetDMs0GIbpPUfkmEI++bT/+eRIuG7wmgn+PojMc2XeRC2hZ9ywBefqPxgRtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797829506;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=hWJYLE0QIringbo0GtU88bpct2E8xWVz69UDdKu33uA=;
	b=cy6XUgj2C3eY6cgi6irCZQB8yt7ksJyM9YWZP9ojlBiljkPA6Tks8ki5k//buWYbQLk3
	 hqDavxMoDqn7iDibPAmtNQeOc6uEixoCWA19tup423vkpUfpINJ+7vZoumlOgvL8p0HOV
	 OJyy50i3QP2gvoPUAll7pia6uWykvdsgA/C1nIn+CGRLOiQkmqYaNV5nxqQmVNQeLbGJo
	 fODv740NRxjQrg/TqHbSq4oYNaa6TwKPL4SO5aj5NsxyOxWtK4I1sLQydRMEwoMf9wHJK
	 ZIF3Gn8x73ar2Jz2Oby0vT3tE8zXs9cp7e0sIJA4AaUTy4wUQlTpDSu+B0VA8YWGrOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7C5606A332
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 05:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B7C5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowACnCkRdsyhrn4eBAA--.2269S14;
	Mon, 21 Dec 2026 13:05:00 +0800 (CST)
From: wangyang <wangyang25@otcaix.iscas.ac.cn>
To: Namjae Jeon <linkinjeon@kernel.org>,
 Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>
Cc: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: add smp_mb__after_atomic() before waitqueue_active()
 in connection.c
Date: Mon, 21 Dec 2026 05:04:29 -0000
Message-ID: <179782946959.3834726.17245384094853828538@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowACnCkRdsyhrn4eBAA--.2269S14
X-Coremail-Antispam: 1UD129KBjvJXoW7KrWxZw45Kry3Zw1DKFy5CFg_yoW8Xw4rpr
	45uFW8uFsIq393GrWkZFyUZ3Wj9F4DWr47Gw48C3W7Jws2q3yIy3y8Krn0gF1DCF95Gryj
	vr4UAa97C3W5ZFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmlb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW5JVW7JwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2
	z280aVCY1x0267AKxVW8Jr0_Cr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07
	x20xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15
	McIj6I8E87Iv67AKxVW8JVWxJwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7
	CjxVAaw2AFwI0_JF0_Jw1lc2xSY4AK67AK6r4rMxAIw28IcxkI7VAKI48JMxC20s026xCa
	FVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_Jr
	Wlx4CE17CEb7AF67AKxVWUAVWUtwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26ryj
	6F1UMIIF0xvE2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r
	1j6r1xMIIF0xvEx4A2jsIE14v26F4j6r4UJwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4U
	JbIYCTnIWIevJa73UjIFyTuYvjxUgMUqDUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

Insert `smp_mb__after_atomic()` between `atomic_dec(&conn->req_running)` and `waitqueue_active(&conn->req_running_q)` in `ksmbd_conn_try_dequeue_request()` (`fs/smb/server/connection.c`).

Affected Location:
- Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
- File: `fs/smb/server/connection.c:377`

```c

void ksmbd_conn_try_dequeue_request(struct ksmbd_work *work)
{
	struct ksmbd_conn *conn = work->conn;

	atomic_dec(&conn->req_running);
	if (waitqueue_active(&conn->req_running_q))
		wake_up(&conn->req_running_q);

	if (list_empty(&work->request_entry) &&
	    list_empty(&work->async_request_entry))
		return;

```

Analysis:
missed-wakeup defect in `fs/smb/server/connection.c:376-378` (`ksmbd_conn_try_dequeue_request`).

Verification:
`herd7 7.58` litmus verification: AArch64 release-only clear before `waitqueue_active()` load yields `Sometimes 1 3` (`0:X2=0 /\ 1:X2=0`, missed wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>
---
diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -374,6 +374,7 @@
 	struct ksmbd_conn *conn = work->conn;
 
 	atomic_dec(&conn->req_running);
+	smp_mb__after_atomic();
 	if (waitqueue_active(&conn->req_running_q))
 		wake_up(&conn->req_running_q);

