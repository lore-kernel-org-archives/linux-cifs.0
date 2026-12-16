Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453633;
	b=mLvYQUPfE5vLYoEhsO4Qr3CCm/m6D9S9L+8V7UTZyRkdkPELhcYA3xRN3U9u33LBT745
	 KtDX5thXnFZjpnHM0D4rpavix7prtiYBlkYznJSvV7r+T8C0I5omYGT+4eKIDTebNvPO/
	 JcEw4xaaFmIT9YJVdV8Gq3txbXqZANErHjQx5Peb4VKunqLF8Lv4qU2kGkQuPu4Nxl0DS
	 EeiA+FS6BzprrRafQs8MaUrKSmFD7PsAt1whuBuCW6c0qo/khJ1HpI/BEUZcRgpTaMddb
	 1JhQT9pAS6jaaXcxyJjwFEhqxzJDyaEKcrseT3BzX6E/dT+jBtS0ftL3WxQbFUv7MBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453633;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=;
	b=sTNij2xX+28tmKRqAeWLMX/OzrUnbVEc2oz//yNKDZsv0py34Qfy3bH2ZfwCXVPSK7HD
	 4gnCzzJszgjxsNv7OjrjZmAt25DPp+sfuhwUp1P5lUoRW347j0wJ7Db/aKmcPEqV9pG4V
	 e8nxLMyVXJQu9vqCq8CSq4xLgFIT6Sx5egIlz6OPIUjkyV0upPGFcbuvO1PtQnhf5yTya
	 jcpD6/o0P2d91JFyBKs5I8C4uSNjYVxp2NKvCdziXBjhK+xrNUiAriLcKvdMrOmQy2Nsq
	 WN8ZGQPK0vI9zs8djmtpfH0DJft0tmJYVrxMh1e3jro7LfkzJdyWX0hcP4W4A9Uv2Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=hOHpgpVy;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76560606A68A;
	Wed, 16 Dec 2026 20:40:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76560606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=hOHpgpVy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=; b=hOHpgpVybTUPAGQ1rtzbbfCBNB
	OOB+ATNttB0oxQof1OlUpdjwsk75beOLbkviCs1Fvu8MbWWr6oXpie/qYMoPt5dhzvFbiNa1LNWS+
	udofKcnkjkOXUY41pCQMhHeCKFT6bFpENLU7Gwc8/RJgxK4H5WErLa4cYVLxyrgRzKsHCZKxfVua3
	wpHazUtnlTjKy+/U3Tpp2u/eNePOsUEox5W/OLUeTNo8vQ+jAuBOfQqXTZ1OjK1nQNRWhO8t1T5tj
	GZ+belaDGuaW+CTMDj+dyA5xpk4JK6+/LOMCHWHB0dDN5VNWFWCFok9OyEo1DXiG9Odh530qS8rAO
	I7le7cTJgL3G/PXZ6T+yqjye+a68AOFffXRuqG7tD6L+Yz+y9/XVXOFpMIoBnlKJfPmnLX+uUJWft
	8O3lWRBis0B7NG6oqhuNcQll07AbYr7gw26tjq10TRcH3iGWSccUhx8GLvh/rWh/doj4kyl5DZAua
	hkOEFYif+6n3KVKnRwFq3YzD;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdvnX-00000003oeQ-20AA;
	Wed, 16 Dec 2026 20:40:27 +0000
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
Subject: [PATCH v9 01/24] smb: client: don't add a decrypted mid back to an exiting server
Date: Wed, 16 Dec 2026 21:39:32 +0100
Message-ID: <7e1d5dfe11bf99e80a0c71bc170ab8275c491d4c.1797453367.git.metze@samba.org>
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

