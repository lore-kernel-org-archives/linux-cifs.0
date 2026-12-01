Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.164
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796095696;
	b=nv+cmh63Y7HCZ5UT5lDg4jDJTXPbJCaXOMW1V/MZRYGgWaH4LSaU95RZqmS18+J4eywH
	 pVhB//B+96yoJGemeJqlrtqXSrScHYMgiNGUZrCEk74ljsTXDyQjUrbUL37NLgfNzCabY
	 bB2cpUnp8UocJWk/plyqzTIbgxpjR3d+RE5GabmD2eidjiqbD13KFs/eF1Z3SYa6LvpHK
	 Ktn1llXz0ieckNUFd2Gfwt9whsFFFFrWEb9WckAL7HHKz6cmPLVkjQy43DEt7dU2KoYxc
	 A7ee/+yjahma/6CsU6SzasV+Ddiugv+Tdc7ALSrYL5U5XMB7zwnxUe52cFXXUyysZuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796095696;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8/MsuLeu8sQaphdBaKhqMAoLOEDLDbX+dzfCk5ky1kw=;
	b=zXvnXvkfti0Rs1+dCYATaKQST3qlFAFSATqPAgfAfNay+xhBaAmBu/SOeNpXhZ0V+kcr
	 Yv2evdEiCMmvFP5FBlm3LZI34leRVzT+D/LDIn5b0ly7Kz1gFhjPooHs9PhOK/8l+gemH
	 spvt/wez9gSnhZ0C4EoCrKZpbYB3+lZTITtH52HrNvDLX6A3Mig8OwmWnhZT/Me8ZLCMl
	 bzihq8UtaqHqAAbccGtiXKqTq2YK1A8lWvfzXyUJdiUGK0oTiKxe2VQWLHVksdw1QEpaS
	 Hrr9y1mhNXiurfDef9nbts7lLHYlqsUiJw9EmjmefEXdBMSstKll2t1suF9XxaC+FVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="kY7I/WIu";
	arc=none smtp.remote-ip=91.218.175.164
Received: from mta0.migadu.com (out-164.mta0.migadu.com [91.218.175.164])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20D21606A320
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 03:28:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20D21606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=kY7I/WIu
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ID+nHLWj81WvamBRIV9no8d0HA6kuIgi9SVnIsG22xU=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796095693; v=1; x=1796700493;
 b=kY7I/WIuEHWmvQMo9DivefP77xkGVEjIs+2wUzEbGfA+raDAFDIGYQ3/0l94CWMiVEWMl2g7
 2eeixrcQLtpgM4XwmIhPSg6T4IDpbKK61UYgDd9kGpi5AMDJOUE8jh8jB9Rpv+gLWYNe+tTM1Rh
 LPXPV2lK1fnblkCV47lWYVME=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 89cc82a2c50009bc;
	Tue, 01 Dec 2026 03:28:12 +0000
X-Mizu-Trace-ID: 89cc82a2c50009bc
X-Migadu-Flow: FLOW_OUT
From: Huiwen He <huiwen.he@linux.dev>
To: linkinjeon@kernel.org
Cc: linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	tj@kernel.org,
	jiangshanlai@gmail.com,
	stefan.chulski@broadcom.com
Subject: [PATCH 1/4] ksmbd: keep server in RESETTING until defaults are restored
Date: Tue,  1 Dec 2026 11:27:45 +0800
Message-ID: <20261201032749.2224354-2-huiwen.he@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201032749.2224354-1-huiwen.he@linux.dev>
References: <20261201032749.2224354-1-huiwen.he@linux.dev>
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

From: Huiwen He <hehuiwen@kylinos.cn>

server_ctrl_handle_reset() can expose STARTING_UP before reset finishes:
a failed init leaves the server in STARTING_UP when reset clears the
mountd PID, and server_conf_init() sets STARTING_UP before restoring
defaults. Either window lets a new mountd startup race with teardown
and default restoration.

Enter RESETTING before clearing the mountd PID, and publish STARTING_UP
with release/acquire ordering only after defaults are restored.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Huiwen He <hehuiwen@kylinos.cn>
---
 fs/smb/server/server.c | 6 +++---
 fs/smb/server/server.h | 3 ++-
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 962f12e969ba..32a2201284f3 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -580,7 +580,6 @@ static void server_conf_free(void)
 
 static int server_conf_init(void)
 {
-	WRITE_ONCE(server_conf.state, SERVER_STATE_STARTING_UP);
 	server_conf.enforced_signing = 0;
 	server_conf.min_protocol = ksmbd_min_protocol();
 	server_conf.max_protocol = ksmbd_max_protocol();
@@ -592,6 +591,8 @@ static int server_conf_init(void)
 	server_conf.max_inflight_req = SMB2_MAX_CREDITS;
 	server_conf.max_sessions_per_connection =
 		KSMBD_DEFAULT_MAX_SESSIONS_PER_CONNECTION;
+	/* Publish the defaults before accepting a mountd startup event. */
+	smp_store_release(&server_conf.state, SERVER_STATE_STARTING_UP);
 	return 0;
 }
 
@@ -612,12 +613,12 @@ static void server_ctrl_handle_init(struct server_ctrl_struct *ctrl)
 
 static void server_ctrl_handle_reset(struct server_ctrl_struct *ctrl)
 {
+	WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
 	ksmbd_ipc_soft_reset();
 	ksmbd_conn_transport_destroy();
 	ksmbd_stop_durable_scavenger();
 	server_conf_free();
 	server_conf_init();
-	WRITE_ONCE(server_conf.state, SERVER_STATE_STARTING_UP);
 }
 
 static void server_ctrl_handle_work(struct work_struct *work)
@@ -695,7 +696,6 @@ static ssize_t kill_server_store(const struct class *class,
 
 	pr_info("kill command received\n");
 	mutex_lock(&ctrl_lock);
-	WRITE_ONCE(server_conf.state, SERVER_STATE_RESETTING);
 	__module_get(THIS_MODULE);
 	server_ctrl_handle_reset(NULL);
 	module_put(THIS_MODULE);
diff --git a/fs/smb/server/server.h b/fs/smb/server/server.h
index 7b7df3fafe5b..28704174d8df 100644
--- a/fs/smb/server/server.h
+++ b/fs/smb/server/server.h
@@ -72,7 +72,8 @@ static inline int ksmbd_server_running(void)
 
 static inline int ksmbd_server_configurable(void)
 {
-	return READ_ONCE(server_conf.state) < SERVER_STATE_RESETTING;
+	/* Pairs with the release in server_conf_init(). */
+	return smp_load_acquire(&server_conf.state) < SERVER_STATE_RESETTING;
 }
 
 int server_queue_ctrl_init_work(void);
