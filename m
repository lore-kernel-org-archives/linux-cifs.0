Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436444;
	b=jdo0wmqSVmsiShTRCEPcIOtn5XCZrOiJKaYBueXE0WQ6g24vqbQYqqhwbxO2Bp1S/Uw5
	 b5Yl+aVH82wAkacHDvmAItL6dQ974iBCMRX5nJNgAZmTew1QHYILxsulyPSJrjUIMb4dS
	 zEUNVqkra4T5YOf6aLBRHwEdRsDc5De4VT5Z8JCrCbYaUOpnyt77p5ar4c//90AUR8BA1
	 O838gZAAQRZpZGU4OqiYNSSU7VY1LZcwxJMt1xRv38m+RM09BgdXfnr8/b8evaKkrJaRn
	 jmpZ6gHE5fwSHO51KeyVDuYXD++oJmOPkOq3EEzF7DKwv53Z/tlMjfEIDPMLwHylbNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PkynyCCv8aCN0C4oQXgYV5nv2oQpzYTlKUehDbHtbZ8=;
	b=PdIki4I/AC/HIIsTv0+ddVyUe4o6BYdk0ILe6wXbpy8dKiSCnUgBUvbkk5IvfApxzBlv
	 LPgKKMQZIDaZbmh2Ah3fATHnAsbSU5DZFiG/Nx4esduMadYBbNhLVdHOkfuwB61Jxu8Hr
	 5dBWA8DC0neUFOBXIbgAm2WalvNwBSrSFW9V2LPB0L2jFZLBKhh3yN4zaY58Wq2lY307C
	 15O2wdi0gBc1h9RIXIPH5JFPTuYxZCD6LNLgOmOmrEOiJqxewDdYHw37IQNgXGSWFUMhy
	 hEEQSfmWCipm+bsqxZzEKy2SNevcej650TGk/xOjUl2qs8ys1KF4dVXazCiZptEmRFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZw5K8Of;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3B9606A322
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 15:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lZw5K8Of
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771ED1F01569;
	Wed, 16 Dec 2026 15:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436444;
	bh=PkynyCCv8aCN0C4oQXgYV5nv2oQpzYTlKUehDbHtbZ8=;
	h=From:To:Cc:Subject:Date;
	b=lZw5K8Of+2m9twdL77Lj3XTUFordZ+uz2jZQdVVmjDDa7pBTZ6E2kypvW5h6cipzg
	 BOqwEDJ5XWQHKR5XNkRpO6gE8nOBEDX5y+PYBkNQAMBGg3dz7schGPNz2nRMBuG4vW
	 dHTr5WOuZbykuyApIZGU7ydOi3/BWa8QkXJCQI9AxmWOXABjMOXgpIe5cnxe4l9WJQ
	 5T8+WafuIgYdHhC/8gLZt2b8A/HYm7Cf4/7bgQQXDeCiGX+zezLQ5Ouc9X7VdQakNH
	 nqaWl141QH1vwe5hw9AqaovS3FWKPpzcCLNT51HvbeHBlPckYMf6SQlOucTl46iKuN
	 AVahrvJSyGCoQ==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: don't start the server from an init work that a reset overtook
Date: Wed, 16 Dec 2026 10:54:02 -0500
Message-ID: <20261216155402.897340-1-sashal@kernel.org>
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

If "hard" is written to /sys/class/ksmbd-control/kill_server just after
ksmbd.mountd's startup request was accepted, the reset can run before
the INIT control work that the request queued. The reset detaches the
daemon and frees the netbios name, server string and work group, and
the INIT work then starts the transports and sets the state to RUNNING
anyway. /proc/fs/ksmbd/server shows "running" with all three strings
"(null)", and the first NTLMSSP SESSION_SETUP from any client that
reaches the port dereferences the NULL netbios name:

  Oops: general protection fault, probably for non-canonical address 0xdffffc0000000000: 0000 [#1] SMP KASAN NOPTI
  KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
  CPU: 2 UID: 0 PID: 50 Comm: kworker/2:1 Tainted: G           O        7.4.0-rc6 #1 PREEMPT(full)
  Workqueue: ksmbd-io handle_ksmbd_work [ksmbd]
  RIP: 0010:strlen+0x1c/0xb0
  [...]
  Call Trace:
   ksmbd_build_ntlmssp_challenge_blob+0x1b1/0x910 [ksmbd]
   smb2_sess_setup+0x5192/0x8bd0 [ksmbd]
   handle_ksmbd_work+0xb6b/0x2290 [ksmbd]
   process_one_work+0x907/0x1650
   worker_thread+0x4b5/0xd10
   kthread+0x32f/0x420

In that state a new startup request is also accepted, because no daemon
is recorded. It starts the transports a second time, which warns
"notifier callback ksmbd_netdev_event [ksmbd] already registered".

Writing to kill_server needs root, and sending the startup request needs
CAP_NET_ADMIN with the default CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN.
Once the server is in this state, a client that reaches the port can
crash it before authenticating.

Make the INIT work do nothing unless the server is still starting up
and a daemon is connected. The startup request records the daemon under
startup_lock, which the INIT work now takes to read it, and every reset
clears it while holding ctrl_lock, which the INIT work holds too. An
INIT work that a reset overtook therefore does nothing unless a new
daemon has since connected and configured the server, and a second INIT
work finds the server already running.

Found while reading the code around a lockdep report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
In 7.4 and the stable trees server_ctrl_handle_init() returns void and
the same check goes in with a plain return. There it also needs
61318a4efa916 ("ksmbd: keep server in RESETTING until defaults are
restored"). Without it, a queued RESET work can run in STARTING_UP, so
a startup accepted during that reset can queue an INIT that passes the
check after the reset has freed its configuration.

 fs/smb/server/server.c        |  8 ++++++++
 fs/smb/server/transport_ipc.c | 10 ++++++++++
 fs/smb/server/transport_ipc.h |  1 +
 3 files changed, 19 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index b3d22883d8396..b2108aecbafaf 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -612,6 +612,14 @@ static int server_ctrl_handle_init(void)
 {
 	int ret;
 
+	/*
+	 * A reset that ran after the startup request was accepted has freed
+	 * its configuration and detached the daemon.
+	 */
+	if (READ_ONCE(server_conf.state) != SERVER_STATE_STARTING_UP ||
+	    !ksmbd_ipc_daemon_connected())
+		return 0;
+
 	ret = ksmbd_prepare_request_wq();
 	if (ret) {
 		pr_err("Failed to configure request workqueue: %d\n", ret);
diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
index f2335145edafb..2542d500a48d8 100644
--- a/fs/smb/server/transport_ipc.c
+++ b/fs/smb/server/transport_ipc.c
@@ -1051,6 +1051,16 @@ void ksmbd_ipc_soft_reset(void)
 	cancel_delayed_work_sync(&ipc_timer_work);
 }
 
+bool ksmbd_ipc_daemon_connected(void)
+{
+	bool connected;
+
+	mutex_lock(&startup_lock);
+	connected = ksmbd_tools_pid != 0;
+	mutex_unlock(&startup_lock);
+	return connected;
+}
+
 int ksmbd_ipc_init(void)
 {
 	int ret = 0;
diff --git a/fs/smb/server/transport_ipc.h b/fs/smb/server/transport_ipc.h
index df94ba116d434..e54be2a9ccd2c 100644
--- a/fs/smb/server/transport_ipc.h
+++ b/fs/smb/server/transport_ipc.h
@@ -47,5 +47,6 @@ struct ksmbd_rpc_command *ksmbd_rpc_ioctl(struct ksmbd_session *sess,
 					  void *payload, size_t payload_sz);
 void ksmbd_ipc_release(void);
 void ksmbd_ipc_soft_reset(void);
+bool ksmbd_ipc_daemon_connected(void);
 int ksmbd_ipc_init(void);
 #endif /* __KSMBD_TRANSPORT_IPC_H__ */
-- 
2.53.0

