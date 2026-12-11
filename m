Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996417;
	b=zz5N43/uTZgLglsQ65fVxWgNlpkT/lVrIcTt0oM4gXI91Si6nB/ZHrXDDFZDT+Lg0rOV
	 cvjJE7gGmcanuuHnCVgW6yPDM7Kt31AV440w2DJ9BdKQZC7hybMQltTugyYDB0gHUr/c4
	 +Qey86hiskiyeyw6tcSGjUvU90+paPsLILy3hJyh1G3uJrqANLK/bMC7PmQTpgx7m6K9y
	 8wsZJjT3/gdex1Wdwj7YZvi7fc0u6ku9zl3jkw5FY1a4+1d8x6eMM/+HLyA7adcZHFVtt
	 KbsIJlfwC42AP1a3QtOBpxYVmYHHMV7oS7BKSLZZ+mtELdjqWmKe69HQWUcRwdNigtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996417;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=;
	b=qB1O3VcImWNpYxfrTdQsKAVWevbJBn+q8CWHYehU67lifVjT5rhlBsJQB+whWrT9AVtg
	 ciGsY9llLEvLDsvVcrnu3VRTCjPvcAxgg1pRsmocuQ290jMFidb6bNUgPOfeivA74fsP9
	 WUEii2bYoIRaAgMsMkfAQkjkuozRpL7Yx5eb0Sxg2xwROIbS12CaCztiHusCpHTYlwFTe
	 puAKdeuMUmbQfEyKuz8/4wsr7f/B5tSIcpIcIsOmTzuV9ts3E1XLrn9JFMnKwKRPsen5o
	 Mfi09muOLE75jG4J9gxr/qAabRIpSNey7SJWhcDI9ZycSo/U2Z2PSPun3B1i4JRilJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=tnmtXoG0;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062A8606A334;
	Fri, 11 Dec 2026 13:40:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 062A8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=tnmtXoG0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=; b=tnmtXoG0yUhcY+Sg6EHXh+txWF
	m2nyoXcqDZzWYDD4jw3mpT4X1ddleXsZWsCMcpOYvkcqVFClZS12OYnTdiXZyfXogoVVhShTD9ch9
	hcIbMZE7xMd/Lcxs6j0+EWZ6zGpHXbujW+ch4wGQWsNnZk63dn69LI9Nggi0v6gGAtK9f4WXCZyUl
	OVC+sXwcW7a/+rnsOiCKrSTIjixuIoVUQ/rSwR/zQQLZVKAtB/joCVCHivD4LrlIZw86xQAD9jh4/
	Hc/8XJcC0TMa/ncI4iNqDPJYdY3jNUwgAO1x1kejZok3o/cceowMxRnoQYCrBJf30M4OeHPIS+0ua
	Yv80dduU1JQc95vCUErV0OpX5vYZIzX8Gel6/E3Au74YXeWoHE/ZoMapWLiJDnye4tc18t1Hhcnep
	TK6VHm1ZttHlX04gcWFVZXu+a8JLVGGYxDakpClPlXkXmKgRdclGwQNVCasW6r2qoWpYSbEJ5wHuL
	vbfX533Fk5aGmTfEi5VOxfgP;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc0r5-00000002DMR-42jy;
	Fri, 11 Dec 2026 13:40:13 +0000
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
Subject: [PATCH v6 01/18] smb: client: don't add a decrypted mid back to an exiting server
Date: Fri, 11 Dec 2026 14:39:37 +0100
Message-ID: <5f9c84ca9a7578912247a9f6aa7e99d188d5e4e5.1796995435.git.metze@samba.org>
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

