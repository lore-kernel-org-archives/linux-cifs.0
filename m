Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417083;
	b=SiYSURB+uCZpaqQyHe8oYjl6/UWgWvfp4hNNQ2x4F1fEmlSTfl4VWILxAMBr1I2p6UFK
	 xXFXMpuoLyFG2CmvX/Hkksns6D2TXM3U/yroSJaOmgyJ85tF5CTzq0+7ew08CmHWrsIwU
	 P+hzQtwFvhyBI0mvfSItzp4dQXS1nWVG0EUSVWtqUwH1D9z76tUnr3IfuDUMBggb9XSCO
	 t/SGC6/IygU5j/8wnWHcQwVojMbR+3tyOfsOiqMXSj6hG9KziL7s/XBi+YhmQCPcFsywv
	 9Q7chprAX9pkNvjOgtrQ4UETSWwmaR656SPO9YBICs2VDutOZULdTtaaXdQQMLJ88VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417083;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Petfw2dNMOYaiMgvwgsdPOP7jbmoRaPqPn4ighe1rxc=;
	b=ShDxHrhH0Dp+20B5cG3TncQvzP7ykJp34f+27vIR6iXxzVmztiEWrbEuPI+/SMX4Di+V
	 8R9r4dNGRdzG5uM4NEW/5xLSABBo+RGycgFkFfuyiz55+kO4QyGUl0wcvJ0nX3DBmadMf
	 vds4KdHJo29aZBxy0Xk3kXhKZJu0vRAzqo/zBd7MAqgc+fr6mMJlHOzq7aWOXrNh6rggg
	 ZL9tFL9Ir0XcxOsIw2VCbifj7rvigFbz0ESSCvGskdvZR4eDRKHdr4Plp/zER4lqrjIjU
	 YivkZHHrDKl/Sh9jElbDckwPzYLS9tTuXDNWWFBsYjUn8A49lbSVXKgl8eNiTXnqg3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=WagXIySx;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D5F606A322;
	Wed, 16 Dec 2026 10:31:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2D5F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=WagXIySx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=Petfw2dNMOYaiMgvwgsdPOP7jbmoRaPqPn4ighe1rxc=; b=WagXIySxnTzVy4AI7nOIxot/tK
	SA5NezlC5n4qqz7LVhyK50korwgNJdZQsTRe2tS/vFtAD5kaq6LE/HVNPyLIdkCSbSmDTr0rB8Zx2
	C9xBCgZOq9+dXeRpFoexmbzQR09zZ22G0t7pRf93eb+0VCtEzs64XHm1essA2gOAIjw5fXpe3GEZF
	ikBvg3aPgbUt98rW2xNT/S/7rpnnWz7Vr2RO04nu8L+MI6XNqPP1w3M/87IgBqnmes/awwNvn8LQ4
	ZeLyHIG5gcAxsMkZEFqPEHuY2oCMsh3xMQtccxEr7WriYrHtu0ju3LBlo2LB3JmBzJq2lq0/Tt9hS
	0melubIKlGJZZEqMx7T5IzfpnUS5KSAhhakckg8gIo/HF22vlx581dKbot2jj2zxpfJMSSWLD1yR0
	Ct4WDF2OTKxFBdrnTZBjpV3ZvRpnEM+ozOJbJVoB9dAE/k+1xneQaGxFA+T1fqSSPSaTh1g29Xv1w
	T1x7WZDW2Zloc4p0ycfKn0PL;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdmHr-00000003WeH-0eDW;
	Wed, 16 Dec 2026 10:31:10 +0000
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
Subject: [PATCH v8 08/23] smb: client: stop waiting between reconnect attempts once the server exits
Date: Wed, 16 Dec 2026 11:29:27 +0100
Message-ID: <099d15749b7a9f4b328d777bd137d1958e5c6ef1.1797416283.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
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

