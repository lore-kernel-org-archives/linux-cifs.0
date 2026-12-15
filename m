Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797367132;
	b=xV2YJF8GliTXAuQ/aXB45sK1E0x72UNOORbxA1U8cnu43tid0E9mUmyHCQAfKkNXAvxp
	 peXNIpOPYVt+oTivFPdcLfTAliFgdDOXHvBKlaDyaWQwneyi8xIVQQcaNwKcbAT4zAU2z
	 nzNSLlbdc3uQfkgxljUV+e2407e4ZucgLjVec9arZOuHgVYCx7g9I5pptFiGOOE/eRtj7
	 Nxuo+SwOQZylWeVamdQ+DSzjOpKAlpHz0tClQIa26+cQEod+ePHsjg50F288Ct5mQWpeS
	 F6tfWSHfogkncLdRgm3qPDi/2vUeU/a3QLRY4n1gl5e/N64p73pjtzkxP4Q3O7mCDHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797367132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fl54J4/HFsCsmibKn6NCa8jUMoTPyTAzRad/jAVjvbI=;
	b=RjdgWq9C5bFg3HhnjZPxp8nKMHJUmZkGB8qhrTeWnnnhuUPdiqdGu1kuTBUd8tjlXzgm
	 HT4dg9S7Hlsq4KkfUxYxmJT2G7SyuKBw/wJsK02o6Nqe8F8xckDm/5nFi94KP9FC5xL2E
	 e/Qra+DdP6DvAa4bTnwkF2aXvE/Wi53TK5YogyaWWe4vw392ZZY+bMTwP4JrLNBI+zhoX
	 cHcl63gNl/EhUrN/mZa5TkMPuwi25g/7msTZuZ7/MaO1SOkFi8GqM8JlHw7+xg6TDg2wh
	 S/tnlpPaAx8zf1xZhN3EGbwq6f3eSTSJ8q/UcMVdb91Av/bj1P1QsaaRU8orGU+elJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqiGJg+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8294B606A31D
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 20:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TqiGJg+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 706F71F00936;
	Tue, 15 Dec 2026 20:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797367132;
	bh=fl54J4/HFsCsmibKn6NCa8jUMoTPyTAzRad/jAVjvbI=;
	h=From:To:Cc:Subject:Date;
	b=TqiGJg+MZ2IrKpgPeXNUW2/0JVDG/miLiFSftYaUa1m9KsrCjpl/4VP+glp5PC2DN
	 Nxe7QVwFxaVKiOefSKMgZF+QuT9XcpMzTVZI989Zd3QZuIWTi8QpFXEXoh00Ogoz1J
	 dtGxHOIAI2knwIiVbkyeoU6bb9rdy9dTMe8/8reBiwYOK4m4BhNybk5jziJk64R43E
	 cVFEI9v3rBvhKybbcn5FPEZqqSJ6V9n/6w6dIO6Kwv2w3n/czOkj1qat3i8GQOAY/6
	 HHlEfGgLR2gm0QYN3a/Vr6o8y+E1sEC5vs+cU5zAkcS4+R3jrxWCwwKOk3IZei2sJB
	 RiZAHislCNOwg==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Bahubali B Gumaji <bahubali.bg@samsung.com>,
	Sang-Soo Lee <constant.lee@samsung.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: fix use-after-free when reading /proc/fs/ksmbd/server
Date: Tue, 15 Dec 2026 15:38:50 -0500
Message-ID: <20261215203850.2196053-1-sashal@kernel.org>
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

Reading /proc/fs/ksmbd/server while ksmbd is reset or configured can
print freed memory. proc_show_ksmbd_stats() prints the server string,
netbios name and work group from server_conf.conf[] without a lock,
while two paths free them. A reset frees all three: a write of "hard"
to /sys/class/ksmbd-control/kill_server, a reset after the daemon stops
answering heartbeats, or one after the transports fail to start. A
startup request from the daemon frees the old string before it stores
the new one, which matters when an earlier startup request failed after
the strings were set. A reader that loaded a pointer just before the
kfree() then reads freed memory in seq_printf().

Reading the file needs root, the kill_server file is root only, and the
startup request needs CAP_NET_ADMIN with the default
CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN, so this is hit by a monitoring
tool that reads the file while ksmbd is restarted or reset. With KASAN:

  BUG: KASAN: slab-use-after-free in string+0x4b2/0x5b0
  Read of size 1 at addr ffff888006385940 by task reader/308
  Call Trace:
   string+0x4b2/0x5b0
   vsnprintf+0x3aa/0x16f0
   seq_printf+0x197/0x350
   proc_show_ksmbd_stats+0xf6/0xb00 [ksmbd]
   seq_read_iter+0x2e4/0x1280
   vfs_read+0x6e9/0xb20
   ksys_read+0x111/0x250
  [...]
  Allocated by task 310:
   kstrdup+0x3f/0xb0
   ksmbd_set_work_group+0x4e/0x80 [ksmbd]
   handle_startup_event+0x94b/0x11d0 [ksmbd]
  [...]
  Freed by task 310:
   kfree+0x1d8/0x5b0
   kill_server_store.cold+0x6c/0x12e [ksmbd]
   kernfs_fop_write_iter+0x374/0x590
   vfs_write+0x4a2/0xf70
   ksys_write+0x111/0x250

Add a mutex for the three strings. Hold it while the proc file prints
them, while server_conf_free() frees them, and while
___server_conf_set() swaps in the new string, which is now allocated
before the old one is freed. A reset stops all connections before it
frees the strings, so the request handlers that read the netbios name do
not race with that path.

Found while reading the code around a lockdep report from slockdep.

Fixes: b38f99c1217a ("ksmbd: add procfs interface for runtime monitoring and statistics")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/server/proc.c   |  2 ++
 fs/smb/server/server.c | 17 ++++++++++++++---
 fs/smb/server/server.h |  1 +
 3 files changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/proc.c b/fs/smb/server/proc.c
index e5a9158c09bd5..23791041ec969 100644
--- a/fs/smb/server/proc.c
+++ b/fs/smb/server/proc.c
@@ -146,9 +146,11 @@ static int proc_show_ksmbd_stats(struct seq_file *m, void *v)
 
 	seq_puts(m, "Server\n");
 	seq_printf(m, "state:\t%s\n", ksmbd_server_state_string());
+	mutex_lock(&server_conf_lock);
 	seq_printf(m, "name:\t%s\n", ksmbd_server_string());
 	seq_printf(m, "netbios:\t%s\n", ksmbd_netbios_name());
 	seq_printf(m, "work_group:\t%s\n", ksmbd_work_group());
+	mutex_unlock(&server_conf_lock);
 	seq_printf(m, "min_protocol:\t%s\n", ksmbd_get_protocol_string(server_conf.min_protocol));
 	seq_printf(m, "max_protocol:\t%s\n", ksmbd_get_protocol_string(server_conf.max_protocol));
 	seq_printf(m, "flags:\t0x%08x\n", server_conf.flags);
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 064f99427ca6f..266f1bd47827b 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -42,19 +42,28 @@ struct server_ctrl_struct {
 };
 
 static DEFINE_MUTEX(ctrl_lock);
+/* Protects the strings in server_conf.conf[] */
+DEFINE_MUTEX(server_conf_lock);
 
 static int ___server_conf_set(int idx, char *val)
 {
+	char *new, *old;
+
 	if (idx >= ARRAY_SIZE(server_conf.conf))
 		return -EINVAL;
 
 	if (!val || val[0] == 0x00)
 		return -EINVAL;
 
-	kfree(server_conf.conf[idx]);
-	server_conf.conf[idx] = kstrdup(val, KSMBD_DEFAULT_GFP);
-	if (!server_conf.conf[idx])
+	new = kstrdup(val, KSMBD_DEFAULT_GFP);
+	if (!new)
 		return -ENOMEM;
+
+	mutex_lock(&server_conf_lock);
+	old = server_conf.conf[idx];
+	server_conf.conf[idx] = new;
+	mutex_unlock(&server_conf_lock);
+	kfree(old);
 	return 0;
 }
 
@@ -456,10 +465,12 @@ static void server_conf_free(void)
 {
 	int i;
 
+	mutex_lock(&server_conf_lock);
 	for (i = 0; i < ARRAY_SIZE(server_conf.conf); i++) {
 		kfree(server_conf.conf[i]);
 		server_conf.conf[i] = NULL;
 	}
+	mutex_unlock(&server_conf_lock);
 }
 
 static int server_conf_init(void)
diff --git a/fs/smb/server/server.h b/fs/smb/server/server.h
index 7b7df3fafe5bc..3f3edb84e06ff 100644
--- a/fs/smb/server/server.h
+++ b/fs/smb/server/server.h
@@ -56,6 +56,7 @@ struct ksmbd_server_config {
 };
 
 extern struct ksmbd_server_config server_conf;
+extern struct mutex server_conf_lock;
 
 int ksmbd_set_netbios_name(char *v);
 int ksmbd_set_server_string(char *v);
-- 
2.53.0

