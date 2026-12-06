Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592742;
	b=v9bFde/dsvGr5cG32QjVh1JxQ2ur3BRoxHCq7uxY2PPOyYzK2VHiRMrChTVyCulavE/q
	 lHERwAwONjM7WHWXmyCrZa4BCn2isLaNPGoXCN2E75g7nRwmrK0SQtk38bIcFSp35f/Ff
	 grEyb1kLciMGiMP4Iv0nmYT/3wwBdtcZsPMJZExuKGIc8M41p3/zuXgOYR710Og5XCwRP
	 tJXSj820yur5V/y7sRJPNT50polWOgRwd/0zHn6eSyUgY8R5sD1tK1mcTOpUj30Ad+s6L
	 7AhTjXdmMVEnQSrvrmnWpdOm7yikhD7IkwKpvTvtPZxVozGhPLrLKLkHISdRGgWbR+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592742;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JaDYpzwLaqO9Q5uiMSYezjoVBjeJC93TY/7HRYumGlw=;
	b=GpID+SKskunAABy5ucBKTiyOA1e3CbJHf6Ls2lPCAHgKs96HGDTgXz0N9QQlmTHghlj/
	 gbR/9ULhiDushVRHIH631V0ohN5NvpXlN9RMsZxXCHUsvqLGHr4X97F758e75msE2Pkjb
	 UhFvUlPapLzYK0diSKVX5AnCzIBc5OV2AbSbFMxoXo8j218aqCxTrHlRKNhqGRryQFuIY
	 1mn9mN3h0zoIjhX2YQcQT3ayMpfZwgKI5q9H1bMxynIFh//0SBB+4usskElsKV6S3zhfP
	 gYIFGHrPchPpRz1DFZ0pye4fjfTdUbgCFZcSlVRFQCv3kt49aog1qVrGTwOhaHyJQ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=235ljnfM;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1684A606A322;
	Sun,  6 Dec 2026 21:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1684A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=235ljnfM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=JaDYpzwLaqO9Q5uiMSYezjoVBjeJC93TY/7HRYumGlw=; b=235ljnfMmgwkTE/382hAq+TgUL
	LWXQKFdkiYwjQ1WXC9On5hwlnly10rcHncWQDZiPh9yi1A/rudw2ryPVTSyKOepHm0dkqtPtXQU5g
	siM+ukyTavCsMJk0piqx2PsB54u7X1HHinQ/FBkyw1ULYsqa/MLmAcIZENo/GofsuhRz7Y1Ya0tbO
	h4/ryYTnxZ0jSYj1gJUqJOdAMs2MCddWvFrQLetdmr3mAClzkM1CQAxXsD6t84gUChEca269/Xrzz
	/fBIbUJWNVJJvUFqkQNVjfnoc2WXBV2T6/d7boy7IA8+LAnwTdEPqw9cuF9R3unhnRB+VvQdiBZQ3
	uHbLwXake4jzq0VeWR325JVYtSwXTxxjgODJ/utEt0LlSAWKaxaC8mhXIQDF+jbaLIURfFv2uV1ge
	0L6OH43yidNeGY+VYJturiZ3dZwU0ch1BNzs0DGKdNzhiOXIJmKZYAro3mWHzQQjHYwPQfPFj4gez
	Ut6mqQGy49YHyBeejH8PMeqy;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaJqE-00000000q8G-3Bug;
	Sun, 06 Dec 2026 21:32:19 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 06/14] smb: client: stop waiting between reconnect attempts once the server exits
Date: Sun,  6 Dec 2026 22:31:25 +0100
Message-ID: <116ed6dbc418e3f016ddbbb0198eec35475f6b55.1796592506.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796592506.git.metze@samba.org>
References: <cover.1796592506.git.metze@samba.org>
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

cifs_reconnect() and the DFS reconnect loop used msleep(3000) between
failed reconnect attempts. Once cifs_put_tcp_session() marks the
server as CifsExiting, e.g. during umount, the loop still slept the
full 3 seconds before noticing it. The SIGKILL sent to cifsd doesn't
interrupt msleep() either.

Use wait_event_timeout() on server->response_q instead, in the new
helper cifs_reconnect_wait_before_retry() used by both loops, so the
wait ends as soon as tcpStatus isn't CifsNeedReconnect anymore, and
wake up response_q in cifs_put_tcp_session() after setting
CifsExiting.

It's not interruptible on purpose, as cifs_reconnect() is also called
from user processes and a pending signal would otherwise remove the
delay between the attempts. That's also why the commit in the Fixes
tag replaced the interruptible sleep, which the SIGKILL ended, with
msleep().

Fixes: 0cb766ae629c ("[PATCH] cifs: Do not sleep interruptible after socket connect failure")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/connect.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 97b06d24dfa5..a9531b487e82 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -393,6 +393,22 @@ static bool cifs_tcp_ses_needs_reconnect(struct TCP_Server_Info *server, int num
 	return true;
 }
 
+/*
+ * Wait before the next reconnect attempt, but stop waiting once the
+ * server is exiting, cifs_put_tcp_session() wakes up response_q after
+ * setting CifsExiting.
+ *
+ * It's not interruptible on purpose, as cifs_reconnect() is also called
+ * from user processes and a pending signal would remove the delay
+ * between the attempts.
+ */
+static void cifs_reconnect_wait_before_retry(struct TCP_Server_Info *server)
+{
+	wait_event_timeout(server->response_q,
+			   READ_ONCE(server->tcpStatus) != CifsNeedReconnect,
+			   3 * HZ);
+}
+
 /*
  * cifs tcp session reconnection
  *
@@ -446,7 +462,7 @@ static int __cifs_reconnect(struct TCP_Server_Info *server,
 			/* If was asked to reconnect only once, do not try it more times */
 			if (once)
 				break;
-			msleep(3000);
+			cifs_reconnect_wait_before_retry(server);
 		} else {
 			atomic_inc(&tcpSesReconnectCount);
 			set_credits(server, 1);
@@ -579,7 +595,7 @@ static int reconnect_dfs_server(struct TCP_Server_Info *server)
 			/* Failed to reconnect socket */
 			cifs_server_unlock(server);
 			cifs_dbg(FYI, "%s: reconnect error %d\n", __func__, rc);
-			msleep(3000);
+			cifs_reconnect_wait_before_retry(server);
 			continue;
 		}
 		/*
@@ -1789,6 +1805,8 @@ cifs_put_tcp_session(struct TCP_Server_Info *server, int from_reconnect)
 	spin_lock(&server->srv_lock);
 	server->tcpStatus = CifsExiting;
 	spin_unlock(&server->srv_lock);
+	/* stop a reconnect waiting before its next try */
+	wake_up_all(&server->response_q);
 
 	task = xchg(&server->tsk, NULL);
 	if (task)
-- 
2.43.0

