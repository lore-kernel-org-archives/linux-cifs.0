Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099512;
	b=3yTmCA+NOvnYCLs4dzaxkz0HnOubgy57/Vx0n7eT6aY7jimftMmf+H/5+ugeqk5riPNm
	 67HpmnhzwDQax8Q3YBAQlhG+fcs4bLA62N53e2uMc1wNXsx4t2sP+zwgN82DxnpkzbFkF
	 9tZBiyofpH6maFypGH2aQ6xZ2yMkSI1uR+Q4UhmAmiIdjB8sGd98al/hL9Z8jqPhVIcHl
	 eugUFSu5Ixf81NBZDdV1JNhCQyMlbZTkQP1hkxZOx8uNbsn/PBQnuxUCV1hcH0zE4zYoB
	 5Y7hDF6MHGqNsbmNojLEuyxBg75FZ+9mBm0Z+BT4f1TM3lxn0gySAAcUXDRaA+8vSLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099512;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
	b=h9XumNC3YPYzU0m1c9vNr8howxUYOao8I7I4xoDdeMFMbycT5PVUU4TnvqUlabhekI5J
	 VMhY9RFOWNqWStjKb+GsvA84UgLNbdRh3eau3RwX2fPpxw8TKB0UPZcplUCvGPWMFmkLB
	 RJqfD7Bg+2TNH1Gjl5JKpXhgANE/3QbfGUlXguRjF0wkrPF0t2IPLfoPkAwYadDVfuv2F
	 Qhien+/hkyNprjd6MJ/JH9CXDP7iIPbvSU2BQt1UO+RrdhJQAwGDYiLJwc9ws3aoVhie0
	 tbbg6HDUYe7NSZkmiCEp3VLz4MBX3uhut973FjSkLWqS3dvHAHDifiJ4a/tI29rnSGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="XdfTo/rg";
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CF9E606A32C
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 18:18:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CF9E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XdfTo/rg
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b09a83d12aso1146104a91.2
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 10:18:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099511; x=1797704311; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
        b=XdfTo/rgMzIcOXqI/v3KG208DOgycnKyfcfIcloB9jhl59QVdiExUmMTHyRg4anogV
         axMxg2XmdCQzbem11daXtO8ouOFwY7WkMMFs7352iXbQyhz7FJBxPjW/BDqZrGvEpch1
         Ek8THUC03afdhRW13cVo/hf5QHgGPfyqjuWf7MFN7mCk5IALs9t98OVxUkSKDOFRmPxV
         5CCLSO1aJS83YqsDStef279YWs9msOe8vvcKh9PNzss9KUyr0c0x8il2QcVMq1hDVnsW
         hNTersNTeX1mOab30k8lgkt2CeuHJYqmz8vQoKgzvxm86P0c0kbV3yIMB8QDowGMX3X4
         xWzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099511; x=1797704311;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SycOFY50ZNU6j7loF1acqnUDTlj5IgMMKuvS28mLkPo=;
        b=UAccSJikuOMpKG1QARnvuSjAimDnzojPEE4bGB49d68dRdL7LHcJr2G3Ysk/e0B2F/
         GO6Qn7Ngd4zp3faHv7+pNIsCPO+qOSjzxD00GpHsLV/8vXv4WiOFjMn3ACtZzXrYJou+
         VXlw9Co6Ngxps++gjKMXpu9FtyFcp5KdAMcbQ5n+/xoWHNsXywcLh6d+stV2U2vCWmx5
         XeuRjYf++Nh7PejjoeGrLEnsVIq3bEGPaIJ867XACAiPE+Bp0A95qCGUZDcMyZ4ZDGmh
         woZ/clb2E5ycFe6/92lDPDFCF//1DdHhw0hi0nGfIHVeS4kWi03ZMr+igEXFU+jYQF6w
         a41A==
X-Forwarded-Encrypted: i=1; AL+hErHdIxGf9jFTERvNgILn5bN7A8pHrzSpqoqQ2r9qIc9PvPhPuDKP3Ifx53c90OwiXBPAgyinyBMQ6mvX@vger.kernel.org
X-Gm-Message-State: AB4q+uGw33bBQzR475nhKTFxJSUXMAmPEQ0iUNVBAeTcb3x29IudOfIT
	vg56XzlIFjsJkCVArg2vvKa8hdb/lgqv6kZQ7ArUaspiSWVSPwv/mh7/
X-Gm-Gg: AZFdTZfR+3wV9zAjAeqVX4QQAIdWKPKId7AGEJQQRL4cO0vmbLWgQ80RP2hw2BU4CjD
	DM7zhOyhttnZA9d74x91tV+HxDGzPoJq5SSJUpv5eQWMR27gYuPQ/O2d7ULQNUI5rsVefWbgFmO
	9+jxkelitEiJEH3ZqJApkvDoUSR6HFmYe7/j823FYimNMWYRCtWE0qjIS1gItbMtwCk3TG2Z51K
	riX074wFnW0htLigFFpYoc4cc/tRVElRP3dCQ8vwapQi7uDTU1lqtrEkyz3mVgHFU8gNqOX2ESJ
	0fj4zawx8vL7/X56I8OsbTrHkPlNU8URHH92Txh+ZJohthZNX0DVS6TC6+Cc6KGmbsQDSzCqT4Q
	zBNx+Dg8IcVZnZijOuFWZue76/C6LtZ8M3pUhiJmiaKZtRyLVs/9ggH66kvKStzyBj0FOxTZh/C
	ByaMECFbsrsV2rGZQq2z//S0UJKlJUx1BSKeknpRqdSPF4R2ooKiwHaKn+ah1z4TFd5DtAvZ4/a
	RtfASGes6GCnVlcULetOEv05PdF1IeObJAUl0ORAy1KZwp/07dXrHDn9czmCB79ihnlsnWozHpX
	R9BLXIWESG06UvO0w0AnSgs225VtWpMYrfTPzUDrID9lsoIXWyjDaCDJj6XgjYVipgHCcbl1r7g
	3DKbsywBb60bkLMZMWGw0YTi6GQ6cQCFAJoDsv6jDDBD6MFjdbd0aNuI=
X-Received: by 2002:a17:90b:5246:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b8ea018310mr1127608a91.37.1797099511465;
        Sat, 12 Dec 2026 10:18:31 -0800 (PST)
Received: from localhost.itotolink.net ([42.119.84.11])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4c2b03sm9511156a91.8.2026.12.12.10.18.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:18:29 -0800 (PST)
From: Lee Seong Hyeon <ihopenre@gmail.com>
To: stable@vger.kernel.org
Cc: nicholas@carlini.com,
	linkinjeon@kernel.org,
	smfrench@gmail.com,
	linux-cifs@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: [PATCH 6.18.y] ksmbd: fix share_conf UAF in tree_conn disconnect
Date: Sun, 13 Dec 2026 01:18:09 +0700
Message-ID: <20261212181809.59240-1-ihopenre@gmail.com>
X-Mailer: git-send-email 2.53.0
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

From: Nicholas Carlini <nicholas@carlini.com>

commit 5258572aa5fd5a7ed01b123b28241e0281b6fb9b upstream.

__ksmbd_tree_conn_disconnect() drops the share_conf reference before
checking tree_conn->refcount. When someone uses SMB3 multichannel and
binds two connections to one session, a SESSION_LOGOFF on connection A
calls ksmbd_conn_wait_idle(conn) which only drains connection A's
request counter, not connection B's. This means there's a race condition:
requests already dispatched on connection B hold tree_conn references via
work->tcon. The disconnect path frees share_conf while those requests
are still walking work->tcon->share_conf, causing a use-after-free.

This fix combines the share_conf put with the tree_conn free so it
only happens when the last reference is dropped.

Fixes: b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put under concurrency")
Signed-off-by: Nicholas Carlini <nicholas@carlini.com>
Acked-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Steve French <stfrench@microsoft.com>
[ Backport: drop the ksmbd_counter_dec() context that does not exist in 6.18.y. ]
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Lee Seong Hyeon <ihopenre@gmail.com>
---

Notes:
    The bug was introduced into 6.18.y by the stable backport of b39a1833cc4a ("ksmbd: fix use-after-free in ksmbd_tree_connect_put under concurrency"); the mainline follow-up fix was never picked up. 6.12.y already has the same ordering.
    Build-tested only: make W=1 fs/smb/server/mgmt/tree_connect.o (x86_64 defconfig + SMB_SERVER=m), no warnings. Not runtime tested; no reproducer was run.

 fs/smb/server/mgmt/tree_connect.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/tree_connect.c b/fs/smb/server/mgmt/tree_connect.c
index 6d8f3ebcbc5..c769902ec55 100644
--- a/fs/smb/server/mgmt/tree_connect.c
+++ b/fs/smb/server/mgmt/tree_connect.c
@@ -103,8 +103,10 @@ ksmbd_tree_conn_connect(struct ksmbd_work *work, const char *share_name)
 
 void ksmbd_tree_connect_put(struct ksmbd_tree_connect *tcon)
 {
-	if (atomic_dec_and_test(&tcon->refcount))
+	if (atomic_dec_and_test(&tcon->refcount)) {
+		ksmbd_share_config_put(tcon->share_conf);
 		kfree(tcon);
+	}
 }
 
 static int __ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
@@ -114,9 +116,10 @@ static int __ksmbd_tree_conn_disconnect(struct ksmbd_session *sess,
 
 	ret = ksmbd_ipc_tree_disconnect_request(sess->id, tree_conn->id);
 	ksmbd_release_tree_conn_id(sess, tree_conn->id);
-	ksmbd_share_config_put(tree_conn->share_conf);
-	if (atomic_dec_and_test(&tree_conn->refcount))
+	if (atomic_dec_and_test(&tree_conn->refcount)) {
+		ksmbd_share_config_put(tree_conn->share_conf);
 		kfree(tree_conn);
+	}
 	return ret;
 }
 
-- 
2.53.0

