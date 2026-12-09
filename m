Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796820817;
	b=lgkG6a5PgcMB1r6GbkWajA2b2y26VALRVR4XuOonNsfRB8ZlK4MvitQuN7eO4NP8UrY+
	 kJl5vsjdLdGFYUGs9IM+RVJXG8Jhi3PCXpnqqRdCcMIHHCLiVwBvqHpOVLXMt2MqsnCyu
	 IJCe4OmfiLgRRFo2RhJbjrJrLHdjRpPAlRGbc1WvNIb172CQQ13OzSSu3wKPPMrdmbHtD
	 O0hntU3Nf/xreiWyR3PbY4kpRl5HX2oG7bua8XTlWZUSQpXAcKhgr7I8NBDgwXF0pw7N5
	 SRQ0SXa+2yDE3ROg8nJhyUOJCV0S5IN49I6D4D39zKkKptLeuHc2xdoh2ihVgsm/FNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796820817;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=;
	b=RBFO+3VNwQZQ9ull7p0zvhyYTwqJXlq/SbVN3e/5D9sXTO0qUhYR7p8BWC7/f/JDrmfl
	 2oyRdxDLPs0V/yLjRK/5JF0ISqHgjcu/wlIHEQgUQv/4KdbTH5JgXhUsOvnyO6v9rsrxh
	 AcTFqUmXOfO6zfdX6oquTnHS5BO7hUgDGCECKvT5T8VpCock+lTrIXuNskq+r1uYRr5iS
	 Dt8Zg/M+X5FOd+FygCGlYrUgGrubF5dghEPuMK/3eBj7c7jsJqDHgp+HeNKwehzgx4tc5
	 17UsHGMxKm3BjByp7wTZl/omny6mf28MtVxaqU7AUfZ1bMjs9cdwmqpm0t8atxKWomg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2tpXkdFn;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD217606A680;
	Wed,  9 Dec 2026 12:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD217606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2tpXkdFn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=; b=2tpXkdFn2R/8k1QEGugzOvyuar
	3AH/aK+iIJaq97Ga7WRQqQpJNJU/NC1pjROXpY62kDk+PMWadkeKlP7t8K3e5KHfkjCk0hhZSv6tR
	nl/Xr4+JeWarI3uMxuZLMMWioNPQXceZSu8dw35A9oRrTDgiFRurEF96JwXaQMSuQD8QY7llRSrkj
	qw28FZdwR+zgAq5c3PCaWaW/7b/R8MttFfpyuYkQcynHVQiOTbq4EMX/oIbq1vD3m+wTAYyeCvEiR
	QMdfOEEMS3yYI9X1ceCp1LDNnU7Q/MtWck6DGQ1wQo0inLUPoUaP64zROO9zx+eO3uGJWH8bAkQ8i
	2uNaCfPx6GG1aDLSec6O4c3+I1IjRiYzbFhkzKx11arGhMkDl2EQ8OvnIQc7DXy1OZ48/ycObzj1A
	71dM5PwVl/1UEbH6p/JBJ1gni0uawaQVs8r2EW7tEFC775Yweqz92nFyK60RNLt+ek6BVBengelT1
	GkY99yEMrLV/uRSSJZBR/zpo;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbHAk-00000001aE2-2acQ;
	Wed, 09 Dec 2026 12:53:26 +0000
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
Subject: [PATCH v4 01/14] smb: client: don't add a decrypted mid back to an exiting server
Date: Wed,  9 Dec 2026 13:53:01 +0100
Message-ID: <6f2502bbfba14b6304157f1ce5bb5d8e14347536.1796819475.git.metze@samba.org>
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

If handle_read_data() fails in smb2_decrypt_offload(), e.g. for a
STATUS_PENDING interim response, the mid is added back to
pending_mid_q, unless the server needs a reconnect. The decrypt
offload work runs on decrypt_wq, so this can happen after
clean_demultiplex_info() completed all pending mids with
MID_SHUTDOWN. Nobody completes the mid added back then, so the
request waits forever, and the mid keeps pointing to the server,
which clean_demultiplex_info() frees after its 46 second wait.

While the server is exiting, complete the mid with MID_SHUTDOWN, as
clean_demultiplex_info() does, instead of adding it back. The status
is checked under srv_lock, and cifs_put_tcp_session() sets
CifsExiting under srv_lock before cifsd exits, so a mid added back
before that is still completed by clean_demultiplex_info().

Fixes: 1254100030b3 ("smb3: Handle error case during offload read path")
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
 fs/smb/client/smb2ops.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 8783738a31ad..91a32920aeab 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5384,6 +5384,18 @@ static void smb2_decrypt_offload(struct work_struct *work)
 				spin_unlock(&dw->server->mid_queue_lock);
 				spin_unlock(&dw->server->srv_lock);
 				mid_execute_callback(dw->server, mid);
+			} else if (dw->server->tcpStatus == CifsExiting) {
+				/*
+				 * clean_demultiplex_info() may already have
+				 * completed the pending mids, so a mid added
+				 * back now would never complete, finish it
+				 * like clean_demultiplex_info() does.
+				 */
+				spin_lock(&dw->server->mid_queue_lock);
+				mid->mid_state = MID_SHUTDOWN;
+				spin_unlock(&dw->server->mid_queue_lock);
+				spin_unlock(&dw->server->srv_lock);
+				mid_execute_callback(dw->server, mid);
 			} else {
 				spin_lock(&dw->server->mid_queue_lock);
 				mid->mid_state = MID_REQUEST_SUBMITTED;
-- 
2.43.0

