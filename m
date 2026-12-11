Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996451;
	b=5CPpHCdRUCdf9YW2UBq+/99zp/usrTJIC7BeUZ26ZwalzClpu4hIhgInO5n+bPZsl/34
	 4jSUW6PtpGM0Zn3fD9JNUntqjvnrcywohPM/tmQtx2u8Nv3wpm0MzAP1n1riwzdSMPAat
	 C4GT5hXFNKv/zymfvX1Myyug2DFPIv2GrOjn94Njn4MEYoOVSBWruoUBlS2LH0/XsnosN
	 k/xks7sIBR2i1Gga9uL8I/EY5ikfoXM6HYvDFt4zLeCr8k5Cpbo0QcWJNCX8Z17r266lm
	 uWN93qX3jBw7PjsFbhdfWSC5KOuASxSn3Jy/n24xU3ptoYFEhRhWuEBAMBYPTdlAq6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996451;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9vUOOSCKNhbRBy5tUcrUBU+fjMQ34d0abZSLp3JOR/I=;
	b=sZ1gh+8yRXrvqDbixhzCV9stmOC8CfMyR/PQyJirQw/bUWuXNDlH0jXdmW1bECgPr9o0
	 8TDDt4S9KTXUfAUisNd+fiE+uxdFHmx6bjMLA7rS8ZckiDBuGn2r8Zcl1WSu3J8vF2Jtd
	 rJMz/fyJkPKesQGy38ZDikrcLESlJQn40iTM5JhC5YC+e/oJavR9KhWp8H5pyI4dHDozt
	 QArDEd+BGaAqZW7OB3fSmtB76YcTsPM5xJfXgMuMF9faUMtszLisFAXCqIyxL1u9bq+Ny
	 ewEV0Enjd64vVlifTm6nN02cEN/jGjB9JrpNlUOx8epdte8DKX5F+rtYLuABKPm/1pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=h3PkQYCF;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA05B606A329;
	Fri, 11 Dec 2026 13:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA05B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=h3PkQYCF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=9vUOOSCKNhbRBy5tUcrUBU+fjMQ34d0abZSLp3JOR/I=; b=h3PkQYCF1FYHueo+YgwsvvuTTp
	xT0SITuO/kxvcOqxqlhTkRd9E2I1lCt/8siKIWYEaMhWBKZHfxVdR2A5nSbAV42Vxz5yP6zU/Xz8k
	lOzIqMJguaFbUNuqHqQuGn3JmvahHfeflyPwovvtT+gcfMj4WnJqS7wiZNRjO4cKvqGzg+DJztJfa
	k1op3oitYJA+MN52xeTMhU/RhtkoZmTIwcEjB3uX38vG9ky3lgOYV373g/bGR/CvJGPQhWB6dBCHo
	NpCzSsFpfEpXhZmsYTy/gx9Vq40wrodmdaybfNsX380niIIP3RzZP+rdorfAakKZ5UXbiNF2Btfxs
	HxgHNVsltl9NKazdcl0eyXJvjosefsgOuGbpA+rAiBmfFTwsBY1/A7nE+e/6CaJAWnPE5Bs0BhOuD
	4O4UCBty6FTs0NFKxcYmZuonASs3NN3fGHRHo85t1dC0hNDMwkOEqIjvlIdC2S7EVPpRJv7EXhge5
	apXCQOyKZ9GUTNooXCxzo+n4;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc0rc-00000002DOu-1BTz;
	Fri, 11 Dec 2026 13:40:46 +0000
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
Subject: [PATCH v6 06/18] smb: client: stop waiting between reconnect attempts once the server exits
Date: Fri, 11 Dec 2026 14:39:42 +0100
Message-ID: <4e820ae30d3e3251f28600dc6444a64c7a0c7b01.1796995435.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796995434.git.metze@samba.org>
References: <cover.1796995434.git.metze@samba.org>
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

