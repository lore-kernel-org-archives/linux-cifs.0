Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612449;
	b=LZ+Ht65Sk2CAK8XbiY11KDGbszXdlm0AinMi/YEj0bbqPLvqnJy9o3d3/1NsOCsQcI02
	 XD4wcDUtFPghe6ziFwUAmbw5hXyz8gRiiIMBhHRO54bMhmTWVpTpq/fVli150THYUySeS
	 eXwAlid1pzHrjy4PNHCTkLRBkLknUKhw6/arHtHYF2V0d3wMTSvYl/u/NBJpfZ3niWYe3
	 FXpdfd9oRJ8WxW6pvDTLYpCLhMF9R8S5U8eyBj89S+Un4An6H1+06I6jbRAe2xCOXUZKJ
	 i4n0kTWz403kLWVoadD1R+6JvcHUglY25NwWrE7ztetNBj+vwLGx8pFqwXTsco5crIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=E29PImKCsfvkAFkQNPbU0uEUjXbhzdwTl0LrLAninjs=;
	b=PzzIkQh1wXZIZS18c7ewDeSzGLrdAZVRYzBK2RX0hxyUQmXMXC1h7WLe/yja2qk0n1v2
	 V+Lm0wpvI3ArKj0IsImgvG9NYNpuR/Px7AOeBxWK0k6GxUV+cYg9DlGDxZjF1BHFXNXaa
	 6vzWZXkmBdWY7/xEaM0p0Drrzt9aac2suRZ0n/J5QOlgQsrBLm8erIdACBi0SY2FeGjN+
	 aYZtWauXMGRToZSp9tubtgi/EYBgnq9TTemR2A3uMO79uTbzVWCOHIck2OHR+iKlVNy+r
	 IBIDoWvrqQn7jnouVEQRH8tD1x6KgjYqKpdrdoC7F9gLjJRkU90I68A846x6x9Qar3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpqS7zeJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A74A606A32F
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 16:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MpqS7zeJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCE111F000DD;
	Fri, 18 Dec 2026 16:47:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612448;
	bh=E29PImKCsfvkAFkQNPbU0uEUjXbhzdwTl0LrLAninjs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MpqS7zeJcQoEeuEY0cLDzeObN649LDJoJPDuuKgqeJqEgAW5hICXa0/qA4yFKOD92
	 9Tj7vT5Um9U5hTc4X675mtBvvTbzfxnY9NvZ9QYq7htH1avDAsMQ/VQ/iKDdZpPbZk
	 Q6XmwUdO2nwBdMtkj3zeXOz/VlDW0miZglmoaBMz353pzZJOP6Vy3w40w/SZEl5NAR
	 PjqpBNjBwuRZpX4ZUU2oAuOOeGeeWryC5bW8JXSOCkGv1TV36cXAvz6HOMbe3e6wSG
	 d3DYeVQiDpV1YsZM1FGwFYyqxsq7MH3ZJVAZJckHYQ8j19H7f38P2htrazNbQlBCwr
	 Zx6iGtgB0WBOQ==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 3/3] ksmbd: take the durable scavenger's module reference before starting it
Date: Fri, 18 Dec 2026 11:47:24 -0500
Message-ID: <20261218164724.3543767-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218164724.3543767-1-sashal@kernel.org>
References: <20261218164724.3543767-1-sashal@kernel.org>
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

The durable handle scavenger thread takes its reference on the ksmbd
module with __module_get() from inside the new thread. It is started
from session teardown, for example by a connection thread whose client
has disconnected, and that thread drops its own module reference soon
after. If rmmod runs in between, before the scavenger has taken its
reference, the unload goes ahead. ksmbd_server_shutdown() does not stop
the scavenger, so it can still be running: it reads global_ft.idr, which
the unload frees, and it runs module text that the unload frees.

Take the reference with try_module_get() before the scavenger is
started, and do not start it when that fails. The reference then keeps
the module loaded for as long as the scavenger runs. A reset can stop
the scavenger before its thread function has run; kthread_stop()
returns -EINTR then, and ksmbd_stop_durable_scavenger() drops the
reference itself.

Found while reviewing a fix for a report from slockdep.

Fixes: d484d621d40f ("ksmbd: add durable scavenger timer")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/vfs_cache.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 18ef8bdc2272e..72ef420de8e8d 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -1966,8 +1966,6 @@ static int ksmbd_durable_scavenger(void *dummy)
 	bool found_fp_timeout;
 	unsigned long remaining_jiffies;
 
-	__module_get(THIS_MODULE);
-
 	set_freezable();
 again:
 	while (ksmbd_durable_scavenger_alive()) {
@@ -2080,6 +2078,12 @@ void ksmbd_launch_ksmbd_durable_scavenger(void)
 		return;
 	}
 
+	/* The scavenger drops this reference when it exits. */
+	if (!try_module_get(THIS_MODULE)) {
+		mutex_unlock(&durable_scavenger_lock);
+		return;
+	}
+
 	durable_scavenger_running = true;
 
 	server_conf.dh_task = kthread_run(ksmbd_durable_scavenger,
@@ -2089,6 +2093,7 @@ void ksmbd_launch_ksmbd_durable_scavenger(void)
 		       PTR_ERR(server_conf.dh_task));
 		server_conf.dh_task = NULL;
 		durable_scavenger_running = false;
+		module_put(THIS_MODULE);
 	}
 	mutex_unlock(&durable_scavenger_lock);
 }
@@ -2108,7 +2113,9 @@ void ksmbd_stop_durable_scavenger(void)
 	if (waitqueue_active(&dh_wq))
 		wake_up(&dh_wq);
 	mutex_unlock(&durable_scavenger_lock);
-	kthread_stop(server_conf.dh_task);
+	/* A scavenger that never ran has not dropped its reference. */
+	if (kthread_stop(server_conf.dh_task) == -EINTR)
+		module_put(THIS_MODULE);
 }
 
 /*
-- 
2.53.0

