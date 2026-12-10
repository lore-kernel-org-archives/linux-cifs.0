Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899679;
	b=MKxRqkTbwMpKM2tUiaehx16y7zvKtrPPeIbqZIANYszQRAFmp6AAHeiDN02rfBYm4DNX
	 21ROlFKFO0B/CXavK4omSQfO7Nz1+MVSb4ZPahGmz/5TixAeY4igXhFVQnZG42RIlfspS
	 RFzk+vGO/BlSuVgtK3vxH1jCsai6u1mG7zswnb9CgwvJ9/jxhmldNzGPMYH5KFEG18ojo
	 lZ5Y/599PizqWRNFaFne3f4AGsp/5f/BKqdBdu/e8RmxRzkL1QAhUwVu9wWC0GG2CsNq2
	 QTs68zwhur7EdO1Oo2tOWZJr8OxPo9NO7tkpO65HBv0P4V9O1+bNHnsQKHixh71DSuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899679;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9vUOOSCKNhbRBy5tUcrUBU+fjMQ34d0abZSLp3JOR/I=;
	b=P6/phQrSRySm0ra/rUtsjrOIU+5JuT66bvvetyu6FwU42P9SDPhhgHWk0MK2CIcLrAy4
	 fhD3O6NN2wWFKVfNMbwJcdoaVLDL1WuCSvDya8jnC5K9ovroxzq4oMsK7XCeLYnN7Mwio
	 LZrx7OuvSIr5ZxxfEangMAbhubN5J/hkkJ9AG6qc05L6zfY6Ux+JSuSt7aVK+dRV0dOhO
	 42ozE/qat6TDgwRDX8M3Sd1ZwukmVkf++uQ4N5/WBmOZ0+f8T0H6kb9jsynvhNOCTRfFI
	 SsvPKA5Bcw6jRLasOLcAzYuDWM6X6hLnLIypqJNZF2pMizIynFxtSf4yVF1zA128ftw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=u+p2ti+6;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0AC606A31A;
	Thu, 10 Dec 2026 10:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF0AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=u+p2ti+6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=9vUOOSCKNhbRBy5tUcrUBU+fjMQ34d0abZSLp3JOR/I=; b=u+p2ti+6txbLXOoBqPFqyKC7od
	bps4ly7NDhY9kv/65ynzye/tKlF12PEzIB3lyXCLwVal1EUmd64UupKgfUvS6e+l25BRcsmY2oEL+
	D65aKftAv6yqrz4UJwA7IdDX6+guqFk1U4iDgyZmDI7N+naJe6T6NwWkchxFihDgEMGo6a5q+RJAv
	QSbF1nyJaaYJ4DWHE0JusLdEJQ2cxP1AsidYhneyrNo6hc9QFVzNnimgjAXw7k71lw6J7PIDeeBzt
	N6Mzn3nx1dvVAvWvedCasP6niFuoF7yIcwDP7a8b4TVqAV4eJPAHEYuphsXpd02avcN8Fe8mt1Axw
	I/RzjPJNAMFDRTW0feqRHZoLRy5KWaSNXWmKJ8wTFAITWvti3mH4AVrCrb3IwkyEdtdUDROzEU1hx
	Xfq8PI635pJIONArFdefjPeaQcI9Xqqbxj/o/tqn4kdGphC+9lqye50xAywsDXQQvZAultVp9i5Ev
	2fsRpRYju1kNkcgZG/6OQ7PD;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbbgm-00000001qLU-3rrP;
	Thu, 10 Dec 2026 10:47:53 +0000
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
Subject: [PATCH v5 06/14] smb: client: stop waiting between reconnect attempts once the server exits
Date: Thu, 10 Dec 2026 11:47:04 +0100
Message-ID: <4e820ae30d3e3251f28600dc6444a64c7a0c7b01.1796897634.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796897634.git.metze@samba.org>
References: <cover.1796897634.git.metze@samba.org>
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

