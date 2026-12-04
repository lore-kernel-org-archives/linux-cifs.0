Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796373755;
	b=3MIFxB1+ofrmqVL7HZytDLNgIayH3Z+ptOf3ck+qfh3gagXyumqGvj6mzY0m01SfTWX1
	 5nadLZexf9SeqOP/QuCQERS/h8qJYOKsDbFoYyj5dGYnNrWfhyTR8zsFpNK4UfHGEJ0cx
	 Xwl9tDOXiCQVUuy5ryOLvLPLc4MMHXjHjncpsnJPbt3U+82ZKz30cX3+aul8eJLkWJgJI
	 L7vF/2l7I2zUKPrEfocSQ3Kz/KpKShFYnAS0dFLJ3P1+fgdrcJeAPn/bbiH67wIFzl5iw
	 bKhXxmQuhACUIUqORXSAIxa8+2/lGSJ6dHRwIGn9JIIbgfjCcrJr3InovcWrZn4rKYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796373755;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gHM+MpVSXI1h0y7BeUAkw6+7YCjujlhGG5Bazj76Y58=;
	b=DTvn8n/DS029yT2wGcDF2SaHRRji3c2BDnUG1+Bv1h+lY5KENuJNE5vn63lH+x4fA5Xn
	 pkH4FOjpdRMr5BkjWBUDtPis6MC/H46iGzaigEEQuaKAL5pgwmkP1wanXg/dMXKUGT9Q9
	 WSo+VkyHomYfneuS7j29sJote6chE76yZVZhoTrVxEODSwo4/OuQykFZpvT6P13LnHXZm
	 1rVoeXO2zSFxlAyG6CWnzndNDSBsEFg4O1QfHvZdHd8OS+bYNn3lbG46x4okcTSCqMwi9
	 6WLOcL1HolaX2jblfxV7Wl2E+kbDxX0KY8BCmatvW5eTv/86cecgcDha1dbvHGK4QPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="W/t9ZIZa";
	arc=none smtp.remote-ip=95.215.58.42
Received: from mta1.migadu.com (out-42.mta1.migadu.com [95.215.58.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCD3B606A68D
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 08:42:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCD3B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=W/t9ZIZa
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fO3Vv5rb2IDKSgLRK2TE636NyxIYTPDPWd6wBhVSOgQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796373746; v=1; x=1796978546;
 b=W/t9ZIZax11cYM6DLTQBap/emxwfOXInU9bculiLvvBAfA8iqzor09LBnlvBNA5FtknUKx3Q
 GpKrJ1OsVwE83+IZEVoHp4CtNInvF9NKowSJVuE+AbWdklHP/ygy2n+UzB7KuJaCdLLD+0MMtEX
 e25Bxv7W64kFcmPbf2bYChn8=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 01e432e2911b1047;
	Fri, 04 Dec 2026 08:42:26 +0000
X-Mizu-Trace-ID: 01e432e2911b1047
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
Subject: [PATCH 2/3] smb/client: fix refcount leak in smb2_async_readv() and smb2_async_writev()
Date: Fri,  4 Dec 2026 16:41:10 +0800
Message-ID: <20261204084111.1483103-3-youling.tang@linux.dev>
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

  netfs_prepare_write
    netfs_alloc_subrequest
      refcount_set(&subreq->ref, 2) // one for the list, one for I/O

  smb2_async_writev
    wdata->mr = smbd_register_mr(...)
    adjust_credits // fails before submission
    __set_bit(NETFS_SREQ_NEED_RETRY, ...)
    cifs_write_subrequest_terminated // MR still registered
      netfs_write_subrequest_terminated
        netfs_put_subrequest // drop this I/O's reference
          __refcount_dec_and_test // 2 -> 1, returns false

  netfs_collect_write_results
    if (test_bit(NETFS_SREQ_NEED_RETRY, ...)
    netfs_retry_writes
      netfs_retry_write_stream
        netfs_get_subrequest // take an I/O reference for the retry (1 -> 2)
        netfs_reissue_write
          netfs_do_issue_write
            cifs_issue_write // stream->issue_write()
              __cifs_issue_write
                smb2_async_writev // wdata->server->ops->async_writev()
                  wdata->mr = smbd_register_mr(...) // old MR reference leaks

Fixes: 69c3c023af25 ("cifs: Implement netfslib hooks")
Signed-off-by: Youling Tang <tangyouling@kylinos.cn>
Reviewed-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/client/smb2pdu.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 74309e063403..8defc8bc7ae8 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -5017,6 +5017,8 @@ smb2_async_readv(struct cifs_io_subrequest *rdata)
 
 async_readv_out:
 	cifs_small_buf_release(buf);
+	if (rc)
+		smb2_release_io_mr(rdata);
 
 out:
 	/* if the send error is retryable, let netfs know about it */
@@ -5439,6 +5441,7 @@ smb2_async_writev(struct cifs_io_subrequest *wdata)
 	}
 
 	if (rc) {
+		smb2_release_io_mr(wdata);
 		trace_smb3_rw_credits(wdata->rreq->debug_id,
 				      wdata->subreq.debug_index,
 				      wdata->credits.value,
-- 
2.55.0

