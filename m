Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592731;
	b=dFDOtnCWsHtGsqlfJuD/49FthB0EtNFyl3mMvHYNbk9hJCje1YktKMZtZDE2Yf6uOF4c
	 exIG1+awbAFfNBTaSzMljajVkJQB97kvvOmz5BlQnebHD2sVI5VDdnQIMsieJIkIURdsQ
	 I6WqQDet4SaGZnpJf8jKKa8NLlgqhUtIo5EytjsiVhc0SKjf4pY7Ibeae+148L4EeKzM0
	 af0cRLuPBnud9s8hFuCZY9o/j6mg15g9ximOo8slp3Nh7qQiIUPhLXJH6qzuwIEziPDLy
	 wkVKVMSIs/WLLtI7u2Vq10Nqj9Gb128wsFg5EG0rYp3sjs8And8qLNN+Z3eJVJLYgUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592731;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZRtgfJ67Vbxo07Y7/cAN86awAgDgHhqp+GTNAhFyRVE=;
	b=hSS/Ge3iWnoqgmlzENuth3WCgc19/eWMBZDbiN0bMUOewlg7ujVZc05Fa7h11xDhKKdd
	 fgwjhuVizgxQ7FuNmoROIRBuI3Ovr4FafgL7q0+7iHBQVdMKKEAZYw1YrctwiG4KZEksd
	 8tngc1tcIeCA7OkryUkD9dC85o6RCX51Y5CHqzra6wFQZeoOaWHrAjvsl2oaOHXES+hnq
	 V2eU8EOIGfarQ4jwqwOrIVttNlJ6HTGzHq1WNOUimSGG26elmuL5EP7LYTP/r89LnuBEI
	 4qn7u5OU801jAFhRTQfe+L2sbbtt2zLVkfxVML4Hvt55mIevjZI+KaEFH1ywYKJP3dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="ab/fkjYU";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70D85606A31F;
	Sun,  6 Dec 2026 21:32:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70D85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=ab/fkjYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=ZRtgfJ67Vbxo07Y7/cAN86awAgDgHhqp+GTNAhFyRVE=; b=ab/fkjYUNe4c4HAdOVXBJmrzbt
	z7BqCkpXtUecrW8TxlEw1KIf4h2Y3iwIemfZ2p3wud90/LOXJnRqgKaeYdYWpOVgo00b6jDRvlIdN
	GvGvJ6n4oYumxXMdvTvAG9SyGM8ApJhQr/fiJmlpa6qrvP/2wsl5FInhNjoTgRDjfGARW4QBBwLGQ
	O8NB8n2YSEG6dAI3l04rI5/3vBVjQpY1TtodZaaUQD4Sk7z08wr58sd5Km7qPYULPK4vsQo5HIoJ3
	QS1YktOQ5CcgYJAYAubqRSyaB/ks2giL9xJkrVNMzEUyfflw6I2bUUCKtJn292vgHrj28KJEQnRyN
	5dhxHFzmzigRT41ydevduYIvA0XsZpNMhwTFyKuytcXc2jGEMSFERZnUIOPZb8omnUe+74ju30Mm8
	Y5vxaHYA0gSlBq/yysQT2DLah4jzjAB89zK227WiOh+igAzd8YsBDygjnm/gAlkGcAmQEPofgLOzX
	ZqswO5PLjfNAx3PsCTSxsqZf;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaJq3-00000000q7J-1cr2;
	Sun, 06 Dec 2026 21:32:07 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Eduard Zateev <hackerowskiy@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 04/14] smb: client: let the decrypt offload work hold a TCP_Server_Info reference
Date: Sun,  6 Dec 2026 22:31:23 +0100
Message-ID: <081eaa77abc51efb67a5963456f6d458733c55fa.1796592506.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796592506.git.metze@samba.org>
References: <cover.1796592506.git.metze@samba.org>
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

receive_encrypted_read() queues smb2_decrypt_offload() on decrypt_wq
with a bare server pointer. The work doesn't own a mid reference until
smb2_find_dequeue_mid() found the mid, but it uses the server before
that for decrypt_raw_data() and server->lstrp.

clean_demultiplex_info() doesn't wait for decrypt_wq, so cifsd can
drop its server reference, which can be the last one, before the work
runs or while it runs.

Take a server reference before queueing the work and drop it at the
end of the work.

Fixes: 482c117c6dbe ("smb: client: hold server info until cifsd exits")
Fixes: 35cf94a39728 ("smb3: allow parallelizing decryption of reads")
Cc: stable@vger.kernel.org
Cc: Eduard Zateev <hackerowskiy@gmail.com>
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
 fs/smb/client/smb2ops.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 91a32920aeab..3dbc70cb52ff 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5344,6 +5344,7 @@ static void smb2_decrypt_offload(struct work_struct *work)
 {
 	struct smb2_decrypt_work *dw = container_of(work,
 				struct smb2_decrypt_work, decrypt);
+	struct TCP_Server_Info *server = dw->server;
 	int rc;
 	struct mid_q_entry *mid;
 	struct iov_iter iter;
@@ -5413,6 +5414,8 @@ static void smb2_decrypt_offload(struct work_struct *work)
 	netfs_free_folioq_buffer(dw->buffer);
 	cifs_small_buf_release(dw->buf);
 	kfree(dw);
+	/* taken by receive_encrypted_read() */
+	cifs_tcp_server_put(server);
 }
 
 
@@ -5491,6 +5494,11 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		dw->buf = server->smallbuf;
 		server->smallbuf = (char *)cifs_small_buf_get();
 
+		/*
+		 * The worker runs independently of cifsd, which can
+		 * exit and drop its server reference meanwhile.
+		 */
+		cifs_tcp_server_get(server);
 		queue_work(decrypt_wq, &dw->decrypt);
 		*num_mids = 0; /* worker thread takes care of finding mid */
 		return -1;
-- 
2.43.0

