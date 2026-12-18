Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612446;
	b=qeZgP6VwtRN9tht71WY+SQb2pOCW+eEL4tkkLaPN8z/krJliosk56lVrks74U7p+YY5U
	 cSS24cnQYeBLa7i4DkpCrhxxUNS0AXdx+yU99yPfyPKbmvu2VrvV4t3SfG9203ycaI01C
	 LZnBF7997ayQAtf6CoWV1ILnE3BT+g31hWnfK6qI23wL6gSLynU1DfQ1H+8UGo6D0v2+W
	 AceAKA9eFAgDWYKc+djLgtn87K3exw8+gkwpJc53zzUozUXyrtBmd97bORRWSY2MiqFOc
	 zgtnZnopRXmBV9/E0qgnbld4MypD1VoteB/ieimgAMPrZgy7cUk1mSjh5wtNxnSWTkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Heq/yxUB0vdC0reifz2YCuNxLAg5ACHJW/JN42ihdfE=;
	b=DfyXlVQ+hEJB51BAsBaCxS/huU5e/RiRgPucs4H9Ex7U5+ZulpZWnM98R3vNGLGbTRx3
	 LeK86k5DDukDQrvdJArgRpcaNCZNm07wtcYkGUo55Hsi9JV7cOSDE7fyXi/zsEtwenRM1
	 gytsxc1s+cYt2TOI1w2EsLcGjkpYpfi+ObnywEXZX6Ybh7jUlnwOdjRZQQhX1arTs8RdW
	 VRQRjiDN6IXCTQXtEMXhm+qNHUazITpdkcbris5gMDi9wyeS0l2m1c6lJgqVa8ag2J19J
	 +630yG7Vo7jIEyFvU4KXJnflVw4kQtmhnI0yyaHQ9KTBUkQlwMyWdQDo1/1XqzlrGfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVuBO6Oq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE994606A685
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 16:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IVuBO6Oq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 045E91F000DD;
	Fri, 18 Dec 2026 16:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612446;
	bh=Heq/yxUB0vdC0reifz2YCuNxLAg5ACHJW/JN42ihdfE=;
	h=From:To:Cc:Subject:Date;
	b=IVuBO6OqZJRi9AMdN5n1NHZEHTVCo1n4ypzMUK/+I1o9gWGS4tv5qNlQ8S2FOeSsT
	 V8mu0kpqCsmfsxRV0rNIAfvPGJ1evBpmu32gysXjPDOV/M2VGwbBMg7GrgS8/4Wk64
	 EaCc++b3YI5gzR2Lo7t/nRI6hdHZa4ve03MIJZ7oYOqLHs9JdDS5GaWLuMWMgS0L/h
	 3d4hPfeAjfar7SD3demXttEHOo2A5FsI7Yue+IEPzZ0knnXJgeX8Npq1XC6wsHloG3
	 StkTLfgIbZ2d8C5XSG8xm8OY34s6lxhvYtH388x/x6bqZEI47Dab09897uftDi2WyD
	 5kpazrKpAvn5w==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 1/3] ksmbd: end connection and scavenger threads with module_put_and_kthread_exit()
Date: Fri, 18 Dec 2026 11:47:22 -0500
Message-ID: <20261218164724.3543767-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

The connection handler thread and the durable handle scavenger thread
hold a reference on the ksmbd module while they run. Both drop it with
module_put() and then return from the thread function. Once the
reference is gone, an rmmod that runs at that moment can unload the
module and free its memory while the thread still has to execute the
rest of the function. This can happen when the last client disconnects,
or when the scavenger stops, while the module is being removed.

End both threads with module_put_and_kthread_exit(), which drops the
reference and ends the thread from core kernel code.

Found while reviewing a fix for a report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Fixes: d484d621d40f ("ksmbd: add durable scavenger timer")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/connection.c | 3 +--
 fs/smb/server/vfs_cache.c  | 4 +---
 2 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
index 9c54acf5e6b92..093d7cfd7191a 100644
--- a/fs/smb/server/connection.c
+++ b/fs/smb/server/connection.c
@@ -889,8 +889,7 @@ int ksmbd_conn_handler_loop(void *p)
 	if (default_conn_ops.terminate_fn)
 		default_conn_ops.terminate_fn(conn);
 	t->ops->disconnect(t);
-	module_put(THIS_MODULE);
-	return 0;
+	module_put_and_kthread_exit(0);
 }
 
 void ksmbd_conn_init_server_callbacks(struct ksmbd_conn_ops *ops)
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index ac8a320117922..18ef8bdc2272e 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -2064,9 +2064,7 @@ static int ksmbd_durable_scavenger(void *dummy)
 		goto again;
 	}
 
-	module_put(THIS_MODULE);
-
-	return 0;
+	module_put_and_kthread_exit(0);
 }
 
 void ksmbd_launch_ksmbd_durable_scavenger(void)
-- 
2.53.0

