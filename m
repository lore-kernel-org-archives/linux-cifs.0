Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453682;
	b=zmADxbGBq87KiYLMmyynE7Uqw1WFMSv6NBCtPdXoh6kP6xZTId4aHB6rF1+WRd7IG7XY
	 hjy5r55brVZrPWK2djiy7Qy2V5Zw25lfOP2DU8NEA7igFyijARYMgPVaDEJdTZKCQnx5M
	 CTO2XQvVRL3XGUnVnEhYGqZMSDl+O2FJp3sUmt2GysLihisnfWTtnpTqvH/pCGVh9DBc+
	 rWs4j2lJ7qNivCc1JK/RLrmyRBR5E2TbC2TocGxugDmlClaEMx0VN+V3ORCcgLFPxMXOV
	 0NTV2VribufGJvwPQN8wIK69cik9BUVAChMzfrvYYcfECXkLUSNIBOQYJ/9gS40kOgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453682;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Petfw2dNMOYaiMgvwgsdPOP7jbmoRaPqPn4ighe1rxc=;
	b=4Q9hYlO4TMjeQeDWo/o4+VDZCskEA+AE/XP7ZdabxhnH+Wpm3wPzakJhqZjxseYQypL4
	 juVEYWaXiOQj1Mw0CfaVgrAqUOq8PoKKNWyqwRQ0Hc1f9P9BHtQf8ci7PSB/yeKLJDejL
	 N00RB5qVb16jTKe+PkGLh4Oun22uZU8kVr2v7jUzRPXt3BC7YJKA9kmqCbrYCBQ0Pr24T
	 jE3uUrps3CpMKsLYqSEj5L0ddali3HgNsTtSorNYx48on/Gd8sNHueER8dGUDMvWgfDcu
	 gQyqEkqMq3//PF8U2zqVnjFkFenysyJ1+6SGbI2oz4KVX9o5WAwg2x0YRpWHPxxR9KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=E44T0Xcl;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2839D606A6AF;
	Wed, 16 Dec 2026 20:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2839D606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=E44T0Xcl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=Petfw2dNMOYaiMgvwgsdPOP7jbmoRaPqPn4ighe1rxc=; b=E44T0XclX/b28YljrmOjtYeXAc
	rtnQ27dpiT31dszQ4qZ/k4xO4vU0cqGFywtYCC5/wigYjzjdEv/zcGYSz+VLNgSEWZKpKAS0sRU7u
	puoY7ubVhv/dfaPsCKjEFROxLsAg6zl/vnfLnUHxp7x8w+ieLp3oXvFw2vd3EW75a50Mlmt4iGgbX
	AH3/T2cdUe1PFfGVSVhBYMTwmnrooLlPvKwXnHLC47jxKc5tsBgFTDrXkMyKYQfoJRmvPLFsbLbqK
	eW7xcLBqWNNVMIjSVqne/cZ3PeQi3iu1rnMzwJfsOIPXrRw6cRL/o8QkTsGeTPvoq11dRctDHES4D
	3QEF9yetEpcawck0iZLytFsx8AFp8kRFlrGwmiIglYtQLH6e7lLexwIQRQcflxKBLQhgQYl0dJ8j6
	ZrpVMjhUYMhw/qyzCd7P8+uTvj2uPgR6BeG2L3IcPyTuxP8ahvH3vW82JOovXiprFcjUCpHg3Eb+5
	C4TPAe5SIwFE51mBXliyOBIx;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdvoJ-00000003okg-1COp;
	Wed, 16 Dec 2026 20:41:15 +0000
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
Subject: [PATCH v9 09/24] smb: client: stop waiting between reconnect attempts once the server exits
Date: Wed, 16 Dec 2026 21:39:40 +0100
Message-ID: <22a5756e7ab2e6dc2757ca3e1e404c9c98383488.1797453368.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797453367.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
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
index fdbd89855f4a..22f4d256445d 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -394,6 +394,22 @@ static bool cifs_tcp_ses_needs_reconnect(struct TCP_Server_Info *server, int num
 }
 
 /*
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
+/*
  * cifs tcp session reconnection
  *
  * mark tcp session as reconnecting so temporarily locked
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

