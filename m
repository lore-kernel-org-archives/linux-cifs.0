Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=159.226.251.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797908262;
	b=cOhtFw+GjFZq/cFevIgSO4eiRx+0wI58Y3JmOlU7zAvlWz0Hh1y3g5bMLlTU9d/mLOhy
	 pKg3DQFoszS3D5J4Lewg7h8q+G2465YWpsZCGjyCwXcb27UWPi2Vu0SHezaZtzbMxJF7k
	 oMkQKYtMZJ7gH46C4ktlN2o1gEyA5kqSjlWijB1NzdXfTyrcUadGHqMTrLyYAt34JLsxV
	 +rvNWUhsWq7QyR43Rz3SN/b73TlNyB9P31BU2tW1W0Tv8nFNz5BIhGGIblYuVuv93yiCp
	 bjlGL+T0x1s6o9DWIdsuvkNe0t4wV4jSVqJlW9lOUjRYHDPquTPL3YElzAQ1WOIH94w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797908262;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:
	 X-CM-TRANSID:X-Coremail-Antispam:X-Originating-IP:X-CM-SenderInfo;
	bh=z7tlUgQ2InjTWWXgNLednCUgSYBIUFqb4lJRNJeznd0=;
	b=lMfdN2Q8iu6FuZmA7sFJprI+Pn4akVhU3CvsjarjXgJ5M2Lq/+eZ00ejpt+otrpujAF5
	 dMPM0eA34ROi0k26f4p1IPLaEJm9uiJAJMdvM+eaYOzXPEevyIXFaG4vGbk3H33MVQndT
	 uqWo+zoeWmEfwENWcKSFFajn4iNxOiKlyuWEtgKtHkxMqyoe3VE664+C/c4KKskN3y5G8
	 YdIHoLW8b2F3MxyGkXhnxAWuQNht5jokLbNowfsOEmTeJqiNPs4NBN/A4Yf6l5mS9eIAS
	 uiTa9IRVeKgnL8L9yvHZBs0YiZNAM7lQT7PjdhHFeU9NWTEAXGo1mP/EEiGDALms+yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=otcaix.iscas.ac.cn;
	spf=pass smtp.mailfrom=otcaix.iscas.ac.cn;
	arc=none smtp.remote-ip=159.226.251.25
Received: from cstnet.cn (smtp25.cstnet.cn [159.226.251.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42050606A33F;
	Tue, 22 Dec 2026 02:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42050606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=otcaix.iscas.ac.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=otcaix.iscas.ac.cn
Received: from [127.0.1.1] (unknown [124.16.137.194])
	by APP-05 (Coremail) with SMTP id zQCowADXN0EZ5ylr3nmSAA--.12527S6;
	Tue, 22 Dec 2026 10:57:33 +0800 (CST)
From: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
To: Namjae Jeon <linkinjeon@kernel.org>, Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>
Cc: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] ksmbd: remove lockless waitqueue_active() check after atomic_dec()
Date: Tue, 22 Dec 2026 02:54:20 +0000
Message-ID: <179790806011.1290947.7545973987673546199@otcaix.iscas.ac.cn>
In-Reply-To: <179782946959.3834726.17245384094853828538@otcaix.iscas.ac.cn>
References: <179782946959.3834726.17245384094853828538@otcaix.iscas.ac.cn>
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
X-CM-TRANSID:zQCowADXN0EZ5ylr3nmSAA--.12527S6
X-Coremail-Antispam: 1UD129KBjvJXoW7KFWUZrW3CryxJw18CFW8tFb_yoW8Ww1Upr
	4fZFW09r4Fq397Gr48ZFnrZr4Uur1DuF17Gr48C3ZrKa1rtw4qyr18Kr1q9FyDJrn8Gry8
	AF4DXws8uayUZF7anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUmIb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUAVCq3wA2048vs2IY020Ec7CjxVAFwI0_Gr0_Xr1l8cAvFVAK0II2c7xJM28C
	jxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVWUJVWUCwA2z4x0Y4vE2Ix0cI
	8IcVCY1x0267AKxVW8JVWxJwA2z4x0Y4vEx4A2jsIE14v26r4j6F4UM28EF7xvwVC2z280
	aVCY1x0267AKxVW8JVW8Jr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8Ij28IcV
	AaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0E
	x4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwCY1x0262
	kKe7AKxVWUAVWUtwCY02Avz4vE14v_Gr1l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Y
	z7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zV
	AF1VAY17CE14v26r126r1DMIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4l
	IxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCw
	CI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnI
	WIevJa73UjIFyTuYvjxUk5r4UUUUU
X-CM-SenderInfo: 5zdqw5xdqjjk46rwut1l0ox2xfdvhtffof0/

ksmbd_conn_try_dequeue_request() calls atomic_dec() followed by a
lockless waitqueue_active() check without an intervening full memory
barrier. On weakly ordered architectures, the waitqueue load can reorder
before the decrement and cause missed wakeups.

Remove the unordered early wake_up() check and invoke wake_up_all() from
both exit paths in ksmbd_conn_try_dequeue_request(), so the waitqueue
lock orders the decrement against waiters.

Found by static analysis and manual code review. Not triggered at
runtime and not tested on real hardware.

Fixes: 43fb7bce8866 ("ksmbd: fix broken transfers when exceeding max simultaneous operations")
Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
---
Changes in v2:
- Unify wake_up_all() on both exits and drop unordered pre-check.
- Add Fixes tag and restore full maintainer Cc list.

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index 0fcf90b87..6040fcceb 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -373,19 +373,17 @@ void ksmbd_conn_try_dequeue_request(struct ksmbd_work *work)
 	struct ksmbd_conn *conn = work->conn;
 
 	atomic_dec(&conn->req_running);
-	if (waitqueue_active(&conn->req_running_q))
-		wake_up(&conn->req_running_q);
 
 	if (list_empty(&work->request_entry) &&
 	    list_empty(&work->async_request_entry))
-		return;
+		goto wake;
 
 	spin_lock(&conn->request_lock);
 	list_del_init(&work->request_entry);
 	spin_unlock(&conn->request_lock);
 	if (work->asynchronous)
 		release_async_work(work);
-
+wake:
 	wake_up_all(&conn->req_running_q);
 }

