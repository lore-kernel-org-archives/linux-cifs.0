Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373757;
	b=anoqosfDLN6Y1DR6rZ1+O3IfJAhZVIgwr/fJPslR60FIWOMzkpBi3sn6SmnAa/Mx/SPs
	 VkAjcJugeJwpdsoDfuRMbFgTFQ8MbQ0bgzZg8QaHFw2ZLtowFzt0Ih+siNVp7xGd4ndbB
	 62G23Q90w5uHHmOfwgJza38eE4uhIO8iHTYwMtIjQnywLJK8YEq6NHcp/nfDwkTSN6Mz2
	 FWV5tvj7XNImiIUbqO2QxvaWwRj62o15OLfnx89Tu7c3B5O0x9lFLZkqL9CYOnu1OEiQT
	 nrz1SAn0zygda+1O3Ke7hjKDwDw+IJFb4IGY3bG9dPdEuu06BV01R6sWIRPS8XjtTCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373757;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D5KSLD9Mr0IP4VJQ2CV5ymXu7q4JsM13ylTrMNsKUfM=;
	b=qn0sy4pihE3KL71dV/cwJfOC1khbcf2olpvM7qI9oTos18kVrYz/QWjySfcUOVY+6P3/
	 vMPmQIRvnGkmpM6/iZx+FdTJj/6inl9xG+/M0ms2YMX7P+ZFOz5DkDu/C6L0oCHN82uhg
	 zlQHWf8BvumFfietLEhnOnVoLPPSw5KaBtK0E5Wr0g1GuRn+eCZyZ9Dmr+otIIyzoRIyr
	 8v0g9T/Ufn4kA1ohznvLBSmqqV/T0G3kpSjsZSwnWQa4xAmclr5LXqFLL4acuepSfvOZ7
	 d6UGYyw0Boy1iPy0+wOoDvv4DE1YMQ8sOnpQxyO/KR8fLLFSiOEWF2zxiJPtAMBOqSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wCEkgSL1;
	arc=none smtp.remote-ip=95.215.58.47
Received: from mta1.migadu.com (out-47.mta1.migadu.com [95.215.58.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC832606A680
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 08:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC832606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wCEkgSL1
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=6u3VsA1LUZUf7KhIVoi7wqhhdVWGsbTEYhjxtJ4KQEw=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796373749; v=1; x=1796978549;
 b=wCEkgSL1ikiSKP0Ij7F5M91IdWtzpk5vaW08xI3Mc4Lr1HP/VpgMWZhEqHl2usG9xQtEV1PF
 szctT/Y/WpiylWIesAQjVBaxFXQx6eEJ604ZlniDa7NFd2q3p5alicG9GoTuof+U1KAOZKmJ78j
 Wp+iPcpwd+DiSxqAXtDgIIxg=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 191d0c02516c847a;
	Fri, 04 Dec 2026 08:42:29 +0000
X-Mizu-Trace-ID: 191d0c02516c847a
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
Subject: [PATCH 3/3] smb/client: remove redundant MR release from cifs_free_subrequest()
Date: Fri,  4 Dec 2026 16:41:11 +0800
Message-ID: <20261204084111.1483103-4-youling.tang@linux.dev>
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

See the procedure below:

  smb2_readv_callback // I/O completes
    smb2_release_io_mr
      smbd_deregister_mr(subreq->mr);
      subreq->mr = NULL;

  smb2_async_readv // submission fails
    smb2_release_io_mr
      smbd_deregister_mr(subreq->mr);
      subreq->mr = NULL;

  netfs_put_subrequest // last reference
    netfs_free_subrequest
      cifs_free_subrequest // MR pointer is NULL

Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
Reviewed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/client/file.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index fc63b238391d..c7bb478d8baa 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -769,15 +769,6 @@ static void cifs_free_subrequest(struct netfs_io_subrequest *subreq)
 		container_of(subreq, struct cifs_io_subrequest, subreq);
 	int rc = subreq->error;
 
-	if (rdata->subreq.source == NETFS_DOWNLOAD_FROM_SERVER) {
-#ifdef CONFIG_CIFS_SMB_DIRECT
-		if (rdata->mr) {
-			smbd_deregister_mr(rdata->mr);
-			rdata->mr = NULL;
-		}
-#endif
-	}
-
 	if (rdata->credits.value != 0) {
 		trace_smb3_rw_credits(rdata->rreq->debug_id,
 				      rdata->subreq.debug_index,
-- 
2.55.0

