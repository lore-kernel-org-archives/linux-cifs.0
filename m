Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373746;
	b=4j2Ph0/U/0TWNtDo3YmwfrfgM3RECIy5xMsU0DFnKhPNXAkV/ddiJ3IpIMhGpWktM2e9
	 x1FyXYiq+mcTQ1sARRZRGrT1K3iuPJhOXOw+04YAiW46TJKsVHS4cxemERQfXiI2CKqhL
	 swmx8d3wkju2fBWNLOS0gv81mCWjkoF8sYXPGWg9xYaOdwp7u/WGk54BwuPLTrgGqRh2v
	 XVOpHQOF2ISvMOC1aooqsdl+DpwSgplAbKr2r0qHJ456j5Zr4dLFuJeIirri4pw/RbhSe
	 u5TOsrrWFa1O87I2DWH2YpT+ogXxmuWmASybJZqKN9ctm/SxHD/mOGNtWQBjNyX7u+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373746;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qPnTVtocPZ7bIKgW4raIoIA5WIS7v/ZZrL2lP+2puvM=;
	b=n6sIYLpKqTXca1shEeDGJVlir8bXd0i76of9LUhM6ZO9l7nZoijjs16amvwr0ogz8+UG
	 TYJdDgaVMZq/qMi1jM+qCbTYF530kVlb3kQY2dFyCt5kbb+2gBCfrubwStjbGhsZkpZ/R
	 vFa2cQDyxPXdkbd9Ma638q3ybr1D1mkwgjxPe2dEEAInGlLDI2UPR1nTn5WnThiRo/QH/
	 TvJ5I2RaEcuJNnp4CIFRbzdhsR51iYBG44O/4lJ5gjvzLay207LYrR+XlnqXcQDzvvv2J
	 Cph+Cpnx/SJVmmefGDLLXLWtXVqSdrG+/VoVJUZ9bDgko7JJfF/E6YAZ+gxi4LdQsWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xa90xsa7;
	arc=none smtp.remote-ip=95.215.58.39
Received: from mta1.migadu.com (out-39.mta1.migadu.com [95.215.58.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1E3B606A69A
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 08:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E3B606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=xa90xsa7
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=xZkJdgqaWPV/H/8aZBwS4eHG8Ve3y3JikK4Xe5EILk4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796373742; v=1; x=1796978542;
 b=xa90xsa7xxQ5nj1nyOiVaximFajt8Q3XY+vT/5yUnQr4MKu/L9cYZlremsBZqCeNQfWFwTV+
 rVBHtUZIABhZHREliceQjQr0Fh2w+ev1A2czUkNPms0/MnZTxOiBIGWOutgZzzuLbkMazPyi16G
 da7qP84E904l7cr+XUjDxwXQ=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id b88c4116814aea4d;
	Fri, 04 Dec 2026 08:42:22 +0000
X-Mizu-Trace-ID: b88c4116814aea4d
X-Migadu-Flow: FLOW_OUT
From: Youling Tang <youling.tang@linux.dev>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	metze@samba.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	Youling Tang <tangyouling@kylinos.cn>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [PATCH 1/3] smb/client: factor out smb2_release_io_mr()
Date: Fri,  4 Dec 2026 16:41:09 +0800
Message-ID: <20261204084111.1483103-2-youling.tang@linux.dev>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261204084111.1483103-1-youling.tang@linux.dev>
References: <20261204084111.1483103-1-youling.tang@linux.dev>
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

From: Youling Tang <tangyouling@kylinos.cn>

Preparation for the next patch. It can also be folded into the next patch.

Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
Reviewed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/client/smb2pdu.c | 37 +++++++++++++------------------------
 1 file changed, 13 insertions(+), 24 deletions(-)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index dc2d0915268f..74309e063403 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -4775,6 +4775,17 @@ int smb2_new_read_req(void **buf, unsigned int *total_len,
 	return rc;
 }
 
+/* Return the MR to the pool before netfs can retry the subrequest. */
+static void smb2_release_io_mr(struct cifs_io_subrequest *subreq)
+{
+#ifdef CONFIG_CIFS_SMB_DIRECT
+	if (subreq->mr) {
+		smbd_deregister_mr(subreq->mr);
+		subreq->mr = NULL;
+	}
+#endif
+}
+
 static void
 smb2_readv_callback(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 {
@@ -4864,17 +4875,7 @@ smb2_readv_callback(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 					 mid->mid_state);
 		break;
 	}
-#ifdef CONFIG_CIFS_SMB_DIRECT
-	/*
-	 * If this rdata has a memory registered, the MR can be freed
-	 * MR needs to be freed as soon as I/O finishes to prevent deadlock
-	 * because they have limited number and are used for future I/Os
-	 */
-	if (rdata->mr) {
-		smbd_deregister_mr(rdata->mr);
-		rdata->mr = NULL;
-	}
-#endif
+	smb2_release_io_mr(rdata);
 	if (rdata->result && rdata->result != -ENODATA) {
 		cifs_stats_fail_inc(tcon, SMB2_READ_HE);
 		trace_smb3_read_err(rdata->rreq->debug_id,
@@ -5221,19 +5222,7 @@ smb2_writev_callback(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 				  mid->mid_state);
 		break;
 	}
-#ifdef CONFIG_CIFS_SMB_DIRECT
-	/*
-	 * If this wdata has a memory registered, the MR can be freed
-	 * The number of MRs available is limited, it's important to recover
-	 * used MR as soon as I/O is finished. Hold MR longer in the later
-	 * I/O process can possibly result in I/O deadlock due to lack of MR
-	 * to send request on I/O retry
-	 */
-	if (wdata->mr) {
-		smbd_deregister_mr(wdata->mr);
-		wdata->mr = NULL;
-	}
-#endif
+	smb2_release_io_mr(wdata);
 	if (result) {
 		wdata->result = result;
 		cifs_stats_fail_inc(tcon, SMB2_WRITE_HE);
-- 
2.55.0

