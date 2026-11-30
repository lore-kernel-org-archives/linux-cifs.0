Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796063754;
	b=UtDyjb2zRW3Sy1B3x+BX/YHM+TFHuNTdtq/13p/eWlsXy2IeYfRbLE/xpVLfmBetLISJ
	 vvWqfjg5ayiT53cptVoZnnsHuzJvoBCennDfu0Od8NY9qIOiYPKDIjri3UkXXyVQLE/CE
	 vawXAY1zYdVfy0stZ6VmFERPq5nxAXdEZOmakv1Vinrvmmz2XCQ2KeSiesnQl0/5kA/Sq
	 o+ZF9ymHeVpqm1M38jx+vdzyi5VYP0nGEJfxWnN3A0uUMfzaaXCbbBxw0nuKjK7NwXJDA
	 gtfloSsMa5lO8PP4RsCtNuK36owtSrSIswp2IUBmyKOOEzb6NKhnYq1T+XIBkaesg9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796063754;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ua0FUne4CBk6GxrFL+6yu3vDGaCGnYYzXcrt6cUsLuQ=;
	b=eyaSCtPXNR6vG3P2M4vb6l8ZT8JK1mQAeeMQPD/6B3zulwJ89aun7IDnggVJ6C//dkxT
	 qTM+0nwn1TbFFxfR7EFqOqvtmL4SJg8SkEC2X4AoTK9iMb2x2pxfyP882XnyP7RcTXMoe
	 5eGZirY4Oc/N8d23VDj6WT+I9vnsTJnJzrJalZ8q1elZflHLBc0L0t9AK3RmQtLJsT38F
	 +lul5d2xm5DekEFOxm0rWjOsnCC0n4p772RjwBGvrplji/JCerMPGs/1doXsA7jxKnTrU
	 AyDeS75UHPZpWcXtONDn2xV38nXd25ipLG0+1FFiKvmXkuHPvVC/uCt2viCfr/FhPCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR1XyF1f;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B03606A320
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 18:35:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B03606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lR1XyF1f
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8b271e573adso4623205b3a.2
        for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 10:35:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796063753; x=1796668553; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ua0FUne4CBk6GxrFL+6yu3vDGaCGnYYzXcrt6cUsLuQ=;
        b=lR1XyF1feFgsTlvIOZcLXD7GBc+xrQzwn6Cqwt5NXwNB8IAV33jpNuUiyNRTcQI9x/
         /6ol0+59tpsstHPxFFpAaqN10k+QbtyOmbnpaskYyrpaFNzA2EL6/Bn2tBW1zyfPwPGX
         GprMuH9Vwb3ji9/u9RcrPXkR3r7mKvBcN4B4dhNAgSO7dtY+xiN/XAn1pnYaQRJ/YVKJ
         7jSTsa1uUxFmsIKLLObVxwpQo0QmkvmnV1I+abl84H9l5REDrmFp7/LapCg+H4u1p2Hm
         CKcx2NKYJVaoFdzpM/htGNqIk/W9Sc8pnyoS1Y3+NXdttWo0dntDlzX87xjgbQ3s/9mC
         7f1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796063753; x=1796668553;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ua0FUne4CBk6GxrFL+6yu3vDGaCGnYYzXcrt6cUsLuQ=;
        b=Pop4socLMlJUZLOI2x3tChn4LvWwGRC6LG43RkDzb/fqO+gByHzSuYbGPH4ks4E2bu
         2GH7KC4zedrrxlDFDQ7BJ0IQIIwXuOGQzsCM2qgxgZkkukBkAjADwtld8x5tjVTxSqid
         oK9+zgnxMIyah3JEUqt2N+vApksWrjrUL0LNq2DPmxTG/VXeaBqysbeNsrED1vgH91Ub
         sTaDVrd8iWSDtb8GornYXnySsfXigUXbMn8aXqCPmFignQqOYlTJNqJLH0ySVIX9RhAS
         yA0wDP5mYl/QglRnensRXCSqLfrh9lTI89w4HT0hmxqU6Lc0a4rK8CEbJBRDIJvJi0UL
         1F2Q==
X-Forwarded-Encrypted: i=1; AL+hErH0XTHbQf2zkl8ZQ0G7Wozs6XaVlQWzfX8d0HKpw1hEmmdnSSPRSRc+3yFiKf2Ock6j4UBIeWYzF/5E@vger.kernel.org
X-Gm-Message-State: APuU4Z/3SSniL/BnPKYMf0Hw3txW/hCut/T/KZSqQLk6YtdOHor7aH/+
	XyGPnE39W+QyG0h8m9ZF8Wja7OqbkbQaCaOmttswB5EQMIj9X1RqBtuj
X-Gm-Gg: AZFdTZdp41eO8EkDCjwfQ7ceovFSXBs30eguGoH+wUI6k5eBno8uWrBV6xMcWMCE9VP
	iXd9CJw3bQnH56wMbRgazn29KVsAMZgNDGtPfXVfpFnIQ8cl2naxOsFK0NN+CxcI3zRSIdOUEP/
	XbT4ziv6dfEF8bISoxz5HuJSHYhapX9MDPmt4CB8sL/x3p6FzO0+4kFyceOB3phjR5Uisw3DSJd
	UXTi9Ot3TliYUlht3ihUv6FetJANWfqxKDYT8tdFzEGzpjgRbNJBoLuVKhDPJS9GK0auisQXX60
	Ya/K2GXYQW3vzrAOCv0hv8KDp0FAPOIxWLUMp75hrwg/nngBt6AxOFu95gRmKfySZlC3qdQ7rNl
	q5EAJARLKhtF6c9IfhHTgIuhbNnTjVO/6ox+Q/L7TGcc9Vkv6tBIPo5u0Y9E5g/GwbPmKWHG/xV
	6oavdAqFPbb9QfqKIFXcuzGVRtSChmstxHw4To8QX8Uv3rdJ1hLtAV89rKUuf8E6GeTqHGMsIDn
	wYHvyyjYywoD0o63DXoEscnzQUhmL83EfbuILPumuuzzGHAtoD8Q9pshcwMZbluLglOQmUejHec
	AUas1CLgui/QJKunEZRxAzgRF0XTTs2X33lY93OpDqOfUER0c93H+kN17HKJ2aqnBIsHsrgHTwT
	WZ5gHgeJOgW4a8674nbaXJerTLDoKR6B4s5JK2U1N3V70rWUZH0X9B2n+KvdPBsyB20F3cKGbCX
	5IHMU5EiGgT8k6euGtQmSDSRBC/lkOz/nkj2pVAh6P8t7XbYR4JGPQVy6fxYzKXw==
X-Received: by 2002:a05:6a20:a108:b0:3ed:bfd2:7e36 with SMTP id adf61e73a8af0-4014bb52e75mr40433286637.29.1796063753028;
        Mon, 30 Nov 2026 10:35:53 -0800 (PST)
Received: from sid-dev-env.cgrhrlrrq2nuffriizdlnb1x4b.xx.internal.cloudapp.net ([4.155.54.158])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87334890csm18343430b3a.33.2026.11.30.10.35.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:35:52 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Allen Pais <apais@microsoft.com>,
	Rachel Menge <rachelmenge@linux.microsoft.com>,
	Hardik Garg <hargar@linux.microsoft.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Gillian Laming <glaming@microsoft.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] smb: client: fix dentry leak and data race in open_cached_dir()
Date: Mon, 30 Nov 2026 18:35:50 +0000
Message-ID: <20261130183550.150287-1-sidchintamaneni@gmail.com>
X-Mailer: git-send-email 2.43.0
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

find_or_create_cached_dir() adds a newly allocated cached_fid entry onto
cfids->entries under cfids->cfid_list_lock with cfid->dentry == NULL and
cfid->on_list == true, after which open_cached_dir() drops
cfid_list_lock to resolve the dentry via path_to_dentry() and assigns
cfid->dentry = dentry without re-acquiring cfid_list_lock.

This unlocked assignment creates two concurrency issues:

1. If invalidate_all_cached_dirs() runs while open_cached_dir() is in
   path_to_dentry(), it moves cfid from cfids->entries to cfids->dying,
   clears cfid->on_list, and schedules cfids_laundromat_worker(). When
   cfids_laundromat_worker() pops cfid from cfids->dying and executes
   dput(cfid->dentry) followed by cfid->dentry = NULL concurrently with
   open_cached_dir() assigning cfid->dentry = dentry, the worker can
   call dput(NULL) and then overwrite the newly assigned cfid->dentry
   with NULL:

  Thread 1 (open_cached_dir)          Thread 2 (invalidate / laundromat)
  --------------------------          ----------------------------------
  find_or_create_cached_dir()
    list_add(&cfid->entry, &entries)
    cfid->on_list = true
  spin_unlock(&cfid_list_lock)
  dentry = path_to_dentry(...)        invalidate_all_cached_dirs()
                                        list_move(&cfid->entry, &dying)
                                        cfid->on_list = false
                                      cfids_laundromat_worker()
                                        dput(cfid->dentry) [sees NULL]
  cfid->dentry = dentry
                                        cfid->dentry = NULL [overwrites]
  close_cached_dir(cfid)
    smb2_close_cached_fid()
      [sees cfid->dentry == NULL]
      -> dentry leaked, triggering BUG: Dentry still in use on unmount!

2. Reader paths walking cfids->entries or cfids->dying under
   cfids->cfid_list_lock (such as close_all_cached_dirs() and
   open_cached_dir_by_dentry()) read and dereference cfid->dentry
   concurrently with the unlocked write in open_cached_dir().

Fix this by holding cfids->cfid_list_lock when checking parent_cfid and
initializing cfid->dentry and cfid->tcon in open_cached_dir(), and
aborting with dput(dentry) if !cfid->on_list indicates the entry was
already invalidated while cfid_list_lock was dropped.

Fixes: 5c86919455c1 ("smb: client: fix use-after-free in smb2_query_info_compound()")
Signed-off-by: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
---
 fs/smb/client/cached_dir.c | 39 ++++++++++++++++++++++----------------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/fs/smb/client/cached_dir.c b/fs/smb/client/cached_dir.c
index 2c6243cbe10e4..b9b6e2183d17d 100644
--- a/fs/smb/client/cached_dir.c
+++ b/fs/smb/client/cached_dir.c
@@ -227,28 +227,35 @@ int open_cached_dir(unsigned int xid, struct cifs_tcon *tcon,
 			rc = -ENOENT;
 			goto out;
 		}
-		if (dentry->d_parent && server->dialect >= SMB30_PROT_ID) {
-			struct cached_fid *parent_cfid;
-
-			spin_lock(&cfids->cfid_list_lock);
-			list_for_each_entry(parent_cfid, &cfids->entries, entry) {
-				if (parent_cfid->dentry == dentry->d_parent) {
-					cifs_dbg(FYI, "found a parent cached file handle\n");
-					if (is_valid_cached_dir(parent_cfid)) {
-						lease_flags
-							|= SMB2_LEASE_FLAG_PARENT_LEASE_KEY_SET_LE;
-						memcpy(pfid->parent_lease_key,
-						       parent_cfid->fid.lease_key,
-						       SMB2_LEASE_KEY_SIZE);
-					}
-					break;
+	}
+
+	spin_lock(&cfids->cfid_list_lock);
+	if (!cfid->on_list) {
+		spin_unlock(&cfids->cfid_list_lock);
+		dput(dentry);
+		rc = -ENOENT;
+		goto out;
+	}
+	if (npath[0] && dentry->d_parent && server->dialect >= SMB30_PROT_ID) {
+		struct cached_fid *parent_cfid;
+
+		list_for_each_entry(parent_cfid, &cfids->entries, entry) {
+			if (parent_cfid->dentry == dentry->d_parent) {
+				cifs_dbg(FYI, "found a parent cached file handle\n");
+				if (is_valid_cached_dir(parent_cfid)) {
+					lease_flags |=
+						SMB2_LEASE_FLAG_PARENT_LEASE_KEY_SET_LE;
+					memcpy(pfid->parent_lease_key,
+					       parent_cfid->fid.lease_key,
+					       SMB2_LEASE_KEY_SIZE);
 				}
+				break;
 			}
-			spin_unlock(&cfids->cfid_list_lock);
 		}
 	}
 	cfid->dentry = dentry;
 	cfid->tcon = tcon;
+	spin_unlock(&cfids->cfid_list_lock);
 
 	/*
 	 * We do not hold the lock for the open because in case
-- 
2.43.0

