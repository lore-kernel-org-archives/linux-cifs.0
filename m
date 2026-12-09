Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820839;
	b=agrrgzSUJonU32jPZfmHMx/Z6XwSj51P0x/twfGkStiuyBdtPk3gq73+RjoDm0pTS197
	 9bG43IhzZCR8OELEU2khSY+0ypl0TPtuaJBGY0yAQmJ1A9Ah+NbjEIoSsxpRCzNcOE4QX
	 +csceLkT/3RdgmVl4kTIC4+fN0KnrJlvuEQcc5z6ISjgLmnRLwbs2tV+h7s5H4W90gsQX
	 9maM9o9IJmGWeK8fK7wJ+kfXKAZgyzTTOuby9KAyJjyKtz+8fspe1KW1eqnelBLcfDBs0
	 8I0brl/wJkbawMUbIRxuhlBL43I/Ec621uuA9ASnGIycFGj53ZDVVG/Zhc71lCzT9MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820839;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JaDYpzwLaqO9Q5uiMSYezjoVBjeJC93TY/7HRYumGlw=;
	b=jNGdUxUAZGDGwQdtW0EzVSHTmR7XeFyqgPs1xva0YDmtdt6pMg21Av9W7nIG1KKkX9qV
	 qTrUL9XTqQt86i5+qAjT6YJBhkMTewRgVM3hJXEO+wuhJQCNAKhNBD3asZc6GIbXbX2mM
	 Dp/0a6+lEFTSiWtEz6IfR6CD+nBPoWXsCYup00R4+UpBhdOMy9HZmR3b2QnjWm6BLdWvP
	 gKY2GGs7rcIeTAaAmbjfjU01yu+Bq97joVIz4m7uecasTfbmDmNaYr2znVHj8B/BKIxoq
	 1E7wuw8Jx7CwiC/xJVmDvwTg89YljOd8kpOM9a0IhJSOLyuxhqvnWCG2PyvPYb0DFZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Wlfc4+dG;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C38606A31D;
	Wed,  9 Dec 2026 12:53:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24C38606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Wlfc4+dG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=JaDYpzwLaqO9Q5uiMSYezjoVBjeJC93TY/7HRYumGlw=; b=Wlfc4+dG1MzCxF2XdAqQ6xogYI
	9Uxz3petpROttb+Cv7n5IRgnNXW0oYBLFJIGTEq59fAg4ALPnfndtsP2g1c03r78thTAN33ikf255
	jP2iBu3S4h0Mc5kMXxwrcvb0pqxr7l/3hi4VkdJA6lTxUS6miWum5XG0L0HgX1NihKdTK0qYNEFw4
	8X6m5TbyflElm/Jqf5YlS2s/P83L1IbCrZr8uHpRQ+9Ofb+K0lT1NnSqedIs0AGidI116igGM6ouf
	6B7XxOmcXOQdYZq1+PUGcsG6ztmVldU/OZRqQKDTvtyprLcVrQ9T26H6RNA4at8Nj6f8QE6xOPJPb
	Ez0CeFaKdm8D6SYbm/RlLry6H9/YCRjBJQ8emq4Ahw31C5kHXW3+2ngSq5XHxrYlS7MHQ+hJwkOE3
	x/SPUOPkelNQeoKz/lDkApV3aQxLLNIeJcRkged27VH1NZTCvMmG3T6+z19dXfOye9bzHmDD7FOkT
	RyZqGO3b9Qe978GpZKkqKZju;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbHBC-00000001aFa-2VF3;
	Wed, 09 Dec 2026 12:53:54 +0000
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
Subject: [PATCH v4 06/14] smb: client: stop waiting between reconnect attempts once the server exits
Date: Wed,  9 Dec 2026 13:53:06 +0100
Message-ID: <f097df2f14526053a459520549ea6d223bbc51ba.1796819475.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796819475.git.metze@samba.org>
References: <cover.1796819475.git.metze@samba.org>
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

