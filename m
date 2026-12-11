Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017943;
	b=J8sYZqR/grF06xYcN+D3mxZV6TjTni/hfjsefKcVlL6+2f661VlHKOdiRj3Ah48mj/hB
	 Sx1wTZl5uhJXE/bg0r39JXHVdxuIUc40+HoPgA614wo30f5X/gyWpgNGhyxvwTrmRN6mm
	 HtekrYw7CmUj4bUGXCPoY5gHQcTS3020CeOAClw3qKKkQ8kVOgFRYigk5IdLQwj1j8DOz
	 cStVfmP13FIHCkobkBzrQ1vF4tI0po/LyPr/0QCdYw8gBhRTcaKPjgGIN+ktYc6N58eaT
	 PpK561pjxRS5HHKlkN+Z/so5rjImd3vIrZzkXFeCVqpofuiPx8ZQ+5ulaFRdUQVotxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017943;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9vUOOSCKNhbRBy5tUcrUBU+fjMQ34d0abZSLp3JOR/I=;
	b=hqTquZnkMDr5vtrkQ5Kh8SNAs3DTSfx8FclT0YSosJgEYoPvEZ6V5V0crYe+nJUVM5iP
	 DDNh16s0oa9yK0i9OOjUAz0y+4JMVvOjlchwAfrYCKGgpWOftwjRLkThqvAlO1gUoI/iT
	 xKH73tDzYdJmBhuIaldpXweEQ0tik1ZGzVTBG7kOZoJWq8mq+ALtzZGY5iKSn9sXYmnQg
	 ROO2RQ+cx0t07A1S7ZkXGX6e++s0oZ/8lyNal8WBZ0On9uesGS1NVg2lyKI4QOvIdL19q
	 M2S7knn3qeCWp9JWMaqM6lLcf5ybXJ5UY3RkscagE5zSi9kRwAvtpuv6Xgx1rhNxTpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=pjvBP+Mn;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D074606A31D;
	Fri, 11 Dec 2026 19:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D074606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=pjvBP+Mn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=9vUOOSCKNhbRBy5tUcrUBU+fjMQ34d0abZSLp3JOR/I=; b=pjvBP+MnUb7aAFERuluAVNu45K
	aQIRWUe2SZFfN5XPuvMq7NLIijWwryac1prLdi2HtBXzPOtOLhzsB9HoM1BK2xDLnbHrZRZkiovEO
	C93OJJZsKsmJTY7DNqI38hG1rxWWieavrTPHxsnwLR4dfz/itQDH1vl8tFwWRMUxNPx90Po5JPmkI
	HNi+UR9Htg/wvhzEABCRYWR67N3EpEvUcfblCw5Kq4ynTI3vjjNmrrzXv/93dTEoTjwXowlHsxeow
	BxXd4834v1ej4ps6mPl7uymuLTSDRf/ZDU0Isx9h2fFYfMK7iYmOoS+05404I/u/My8tW8y2EB2LJ
	C0dyPthfv9i/mZPel6xeaBnmezxQLR5PZ7jHXGWaYdIKjrsgIzJvhacYAv0ez3wCSjxW629ewPXrh
	h8Eu9Y3WP/qm8pTm/3gqJqYC576WwYuQ+RFB0DLXZnUVZpPJO0bIomIdVeVph6PsyrNFT6/XqCVFE
	M46bkCMizsWfKp0BNO7X2wdl;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc6SJ-00000002Hht-2PkB;
	Fri, 11 Dec 2026 19:38:59 +0000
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
Subject: [PATCH v7 06/19] smb: client: stop waiting between reconnect attempts once the server exits
Date: Fri, 11 Dec 2026 20:38:04 +0100
Message-ID: <4e820ae30d3e3251f28600dc6444a64c7a0c7b01.1797017646.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797017646.git.metze@samba.org>
References: <cover.1797017646.git.metze@samba.org>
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

