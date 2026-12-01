Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143866;
	b=EXuecdwgGL8EWFHZbJ91KMjCYyH66JNtmCndK1eS7T09Y+qemExmsiyIKonY8j493AWc
	 jMJSVgwbDHpuXnWAkP2KFRHkXbosaYnj/Tcr6jQoJNgJ699DMRv59lAHU0SfJeLb8hael
	 RP6kXgGVQv3nGS2bg5/rGOsZsSvZshV5qE1J2rD3MsTddMBuyEMJnNA3I4d8aoeYrVKZ7
	 FlFTsvEKheTlWRZ7UAqzOQJgAZv8qKGsZNC56VI0HaGz2VSfrm698q50F/lhlUB7InVv8
	 UL7u2p9eSktzIsl+tDosHz0ju2Wkqn2DucDDv7FI4sXYlBv39PRgXyAb2KUTZZEBD3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143866;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tBR56YPZO20d+pVfsS1FjzvqrBee7fcWGwH2zkuQlgg=;
	b=qTxBhIRvW/gfoksm4QUIlvMtgn/0dvH+Z5Nti9XwplNqUEm9DYb5tR2VIkhw4byX5qzn
	 C6IFmZ1hPnSd4IUIsajZkwwyS5rRbeff4P9ZV4FUOdjfqu5+CKmc7L9nM15wYn4u7lLBq
	 DyjDA1DX8JPwl57APFTQenoPyT0EcvT7zqyq4D2gxlJ1poq0ZUH4Q0kXSAs13x8foSjTi
	 F+0VYTxq49FiQ9Wn3EMtPz5yT4NKsSNo3+Fe6buJFXSCO9vEGbrVHUR02nvX3vz5sgzsp
	 dsRytz0IBGebopND4Nb++EsGKxo5CGH5sQ2x+b+HVx+HmwrWib7bqEhbvrnqinAlu1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=BRpcF52O;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80079606A31A;
	Tue,  1 Dec 2026 16:51:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80079606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=BRpcF52O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=tBR56YPZO20d+pVfsS1FjzvqrBee7fcWGwH2zkuQlgg=; b=BRpcF52OUzNUNCBTP/0yTHU9Oc
	b3oAV4AbN+Ov/AQWA3kroFIexDYdd1UZQAt6o6kP7iYVTU29wgqpiBTm0SIiuwuCDByBRGDCWV8+f
	jOIM3CBXQOFwNx2eq20JLJXciA9EPwWUcStEpOLFd1Y+44CMMWJAfYxXEZ0vcEksLOkT09HJq6DAa
	c2NuesJYqSQBGay1omlTPxFJzHAxuRcmOUmkGZrudvyYDH54CqOJ/XiYXrql6CcPTeRykHRCFVU0O
	65sGedOBk1OA/pFWLlJpkIL1VsD7RE4m2Ipa6x8lvrrKADJQYCUVzY3LhnoIDFnoonLAG/Mf0BCP4
	fy9RmK761Scm2C+OeDEcLe8bphRX18EegkFvBfIZJOyePkE27NLt/6Ga5iJCEtt2SI+iaAzkz0QwE
	WoD9MU36Qt8MsZOWswenQAc4CAUTtKnZ0peHTn/bNLfecsI9y269YR1zgHPuljlv9gtaswKF3OBf7
	li2YZqZYKGiNM5h9MPY9IhgN;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xYR4I-00000000MdR-1Ez8;
	Tue, 01 Dec 2026 16:51:02 +0000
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
Subject: [PATCH 1/5] smb: client: stop waiting between reconnect attempts once the server exits
Date: Tue,  1 Dec 2026 17:50:42 +0100
Message-ID: <6ea5250477c6c89dd733aaf028d653280e57b70a.1796142565.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796142565.git.metze@samba.org>
References: <cover.1796142565.git.metze@samba.org>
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

Use wait_event_timeout() on server->response_q instead, so the wait
ends as soon as tcpStatus isn't CifsNeedReconnect anymore, and wake
up response_q in cifs_put_tcp_session() after setting CifsExiting.

It's not interruptible on purpose, as cifs_reconnect() is also called
from user processes and a pending signal would otherwise remove the
delay between the attempts.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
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
 fs/smb/client/connect.c | 18 ++++++++++++++++--
 1 file changed, 16 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 064b70bf1fdf..fa2bfab5e77b 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -446,7 +446,13 @@ static int __cifs_reconnect(struct TCP_Server_Info *server,
 			/* If was asked to reconnect only once, do not try it more times */
 			if (once)
 				break;
-			msleep(3000);
+			/*
+			 * Wait before the next try, but stop
+			 * waiting once the server is exiting.
+			 */
+			wait_event_timeout(server->response_q,
+					   server->tcpStatus != CifsNeedReconnect,
+					   3 * HZ);
 		} else {
 			atomic_inc(&tcpSesReconnectCount);
 			set_credits(server, 1);
@@ -579,7 +585,13 @@ static int reconnect_dfs_server(struct TCP_Server_Info *server)
 			/* Failed to reconnect socket */
 			cifs_server_unlock(server);
 			cifs_dbg(FYI, "%s: reconnect error %d\n", __func__, rc);
-			msleep(3000);
+			/*
+			 * Wait before the next try, but stop
+			 * waiting once the server is exiting.
+			 */
+			wait_event_timeout(server->response_q,
+					   server->tcpStatus != CifsNeedReconnect,
+					   3 * HZ);
 			continue;
 		}
 		/*
@@ -1769,6 +1781,8 @@ cifs_put_tcp_session(struct TCP_Server_Info *server, int from_reconnect)
 	spin_lock(&server->srv_lock);
 	server->tcpStatus = CifsExiting;
 	spin_unlock(&server->srv_lock);
+	/* stop a reconnect waiting before its next try */
+	wake_up_all(&server->response_q);
 
 	task = xchg(&server->tsk, NULL);
 	if (task)
-- 
2.43.0

