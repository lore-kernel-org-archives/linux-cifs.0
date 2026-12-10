Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899666;
	b=AmKzhYpMvM3nqGlxamRxufP+O/YwJ15YblcbMniKP1M4Z88nxCsIJfrgsJ84U/POEkFF
	 y5tYv+i9K6oPGShfJRN6IWlhlzw0yzuT9OS7DpNwoQWj21VN6ZPgRPwXhKTH4Dy0P9KDC
	 hyom/TvnJ8vLP0tDKXd4M7nSV5X7S6hZnoRluzBmXzjDG3g0W/odQ/BnWkprxH77Jb7xx
	 b4RO24hJrcqw0QI4VBSQ6hFWNX5k3ce4DM/8aVvL67Bk67vBFMSgwyvddxZ4lG8qxcxjg
	 BMf3oTGdFuSM1P/N6ObiMKo30iyo25QTzF4wdasZIFZibKibJFAZUGIyOdDrxTG7AsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899666;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4IVgpcGWu7F8iB5H9GN0aP0v09ClD+alUPEGXP/mHWI=;
	b=Xs7+zRl74looKeX7TH8uzvmEVAAbKy14Un6ZB0sesZmZZnkD2VOgxkEIchJ8w/ALxvAB
	 ssPl8DJdt+DH+EGTzy+Q1hZNlBCAe2q3tJiq43ABnWV0JVLsWxBUJVcxrsrRsUyNAOQhE
	 B+zE58vQCGDW4+Y0OmPJb5K8sytuthXN8zoIcTSavwlDwRJhpmM2W4ygNRPAt1Y/0/O9d
	 B60e52hd48fqBQHAAC9yNl62BoMx1JVVFzrET4949ps/+dhm1qV+nuusKd3yygAr6/hJV
	 E0yvj31+kvR2zlyKs1HaJb5C23iOZ3ITyCeMq8zBVbuqn13hEl2KeYoG0BOoLtfo30g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=uvclYTsQ;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABDFC606A338;
	Thu, 10 Dec 2026 10:47:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABDFC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=uvclYTsQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=4IVgpcGWu7F8iB5H9GN0aP0v09ClD+alUPEGXP/mHWI=; b=uvclYTsQGL4wZbWLYPhdv4YcAj
	hrX9WNNHXBRqczrkiwYBtprSjLP7jwB7u55yGOAln9gd5wWZgXYjKWdXNgD5/LAa4V2USRMeKh/wd
	OKCjvNa25c4hicBXtSw1Rb8lhh7BN035jylSi1LIvAVPsLp9YhOinvrpe39hgPceAf8sIGcDSFDPj
	dnSCMQv09pY3EtBrOIsotXFhSRzdAAcb0XM9KbzHhoCEzPvxS5bdN7o8wRCm7ChYhOYEBsOS3lTlw
	AQBUemPbRCFlFVZeOrIVQTr1XULl1ikNajLHWl9dihJU69YYovWuHaB3AqtDGnt2kw7piRzX0veVb
	KwnrHUscGPHqiEEstz9YjyEPIL1RFQbrV+0ZmXZIU8yoVcNcX2GmyN0jT8DWbMsfmQrfTt5vRP71B
	zpWJgfs1kKr+Y3tEXw+ykZVJRUdycpZv6ACk7E62GYr6pkG94bQM+t1YCpev0p5RlpdEGEvg0yDZs
	bJY3vO5U3Lgn4sCcUWhx9ZGf;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbbga-00000001qJY-12kr;
	Thu, 10 Dec 2026 10:47:40 +0000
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
Subject: [PATCH v5 04/14] smb: client: let the decrypt offload work hold a TCP_Server_Info reference
Date: Thu, 10 Dec 2026 11:47:02 +0100
Message-ID: <548859597c2d170049a72a7477105ff21a72a8d1.1796897634.git.metze@samba.org>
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
 fs/smb/client/smb2ops.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 91a32920aeab..a9c8f9974635 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5416,6 +5416,21 @@ static void smb2_decrypt_offload(struct work_struct *work)
 }
 
 
+/*
+ * The worker runs independently of cifsd, which can exit and drop its
+ * server reference meanwhile, so receive_encrypted_read() takes one for
+ * the worker, which is dropped after smb2_decrypt_offload() freed dw.
+ */
+static void smb2_decrypt_offload_work(struct work_struct *work)
+{
+	struct smb2_decrypt_work *dw = container_of(work,
+				struct smb2_decrypt_work, decrypt);
+	struct TCP_Server_Info *server = dw->server;
+
+	smb2_decrypt_offload(work);
+	cifs_tcp_server_put(server);
+}
+
 static int
 receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		       int *num_mids)
@@ -5431,7 +5446,7 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 	dw = kzalloc_obj(struct smb2_decrypt_work);
 	if (!dw)
 		return -ENOMEM;
-	INIT_WORK(&dw->decrypt, smb2_decrypt_offload);
+	INIT_WORK(&dw->decrypt, smb2_decrypt_offload_work);
 	dw->server = server;
 
 	*num_mids = 1;
@@ -5491,6 +5506,8 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		dw->buf = server->smallbuf;
 		server->smallbuf = (char *)cifs_small_buf_get();
 
+		/* dropped by smb2_decrypt_offload_work() */
+		cifs_tcp_server_get(server);
 		queue_work(decrypt_wq, &dw->decrypt);
 		*num_mids = 0; /* worker thread takes care of finding mid */
 		return -1;
-- 
2.43.0

