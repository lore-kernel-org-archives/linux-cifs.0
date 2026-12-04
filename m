Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391248;
	b=VoUYkeiKlPbheUODDcKFoCU6qx5cBq/2cyBJB2mV1/zi72wh1khbsePMuk29hCsXNItp
	 ABa+Apuk2mb2la49Hp0D2Xs73ogmmz/4cxGMh2+SXK14c6F+IWXtIsH3BeB2KygX8D2JO
	 oIfjQgXvhQiHukR5BXr7Im452S1JIqa7hfbEJ22SMiVLx8FRrB2Q27EcYWm6eLww7TpNS
	 Bnz5St0gkT2nEUXCCTumwbGiAmrpaQY+3Ktmvqj8x/5E5YnhGs7XlZOVpbEQP9KgYavQI
	 yUJSUrnsbtXqUBJuAc58ZNy7JtqRiOjKyGjkz3w/ya57APG1u2ZHNkEGlLnJ1rgjnqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391248;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZRtgfJ67Vbxo07Y7/cAN86awAgDgHhqp+GTNAhFyRVE=;
	b=zgtT1v9nnXmQlfVTVBuaoJFK61gn3ous0pOAxRrM1+SHy052yhxxSXt9lSybavAiqnzk
	 nDU2Q5En9NtLen2GStIqODv2bx5Tp6sTdNlu4yxSx3t1qZefWV/PSwXTyLKmJVEsl1I0u
	 cvTD16JJqzrorimapnWq6AQrEek4yymp6Cb6dvLzKSYx1Vn1m+R7eEbV7UNy1fPPl2XrV
	 hjxo+9S6qdC+mLgf5x7jW+DeG0/fuhGO5hODvdkSuxMnUe/s9RiSbJ7qbW/fTRu0zddk8
	 PAmbJRuFkfpsmrBbB3PITNv31wbv15eYhoB63b95Ft8ERGD3xg6gm0zLrMzSh649JUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=uoSILeCm;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E3E6606A32F;
	Fri,  4 Dec 2026 13:34:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E3E6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=uoSILeCm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=ZRtgfJ67Vbxo07Y7/cAN86awAgDgHhqp+GTNAhFyRVE=; b=uoSILeCmGEX7fm9Qi51VKDsIV5
	8YzwmzvpJvZnHLGm6gBY6AWFNb+fegckJkFuilJiuhuECv0CfNJQPeub32MN7yp2bFECFpR6eZR3W
	qGR9vMVYVlMHMXMwzIzDR5BLfcOE0UfplloyBdkKDgSvmHDn48y+5pLov0AmbSiGsWVHuq2Xufh+k
	eN/ja0pWmdvdI+TtsBZTThOH9pg/m0ZFZA6XsWUocdHr7cQrI36meTKj6pH69XfjkZ8k5I/6y2Jlc
	XDLro9/G3mmEy49K34X6/4fTktxM166rTQzLUZumDNJNco0Yr/GUYKRXVYfwoYIrkx31R495d5m6S
	z50dnmKLl/qfLjA+9V/o03M5KZlCrPtixJLOCaoWQxFlwmHwg6hT6Sdu9luw0d3jU8sc7YclchLuN
	S+pzGc/WL7RmWV/H7WtwRvrjXmY2bRW0pcbdQi5ybU2xP3pMJuDiFQUIk69tb9we37UoZLhFRN8/N
	I5CqsbZIMM8yoDdngHwQMdKy;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xZTQK-00000000I9L-1iTx;
	Fri, 04 Dec 2026 13:34:04 +0000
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
Subject: [PATCH v2 04/12] smb: client: let the decrypt offload work hold a TCP_Server_Info reference
Date: Fri,  4 Dec 2026 14:33:29 +0100
Message-ID: <c61a46841b6a8f55b8c98e9a394583070068a74b.1796391093.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796391093.git.metze@samba.org>
References: <cover.1796391093.git.metze@samba.org>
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

