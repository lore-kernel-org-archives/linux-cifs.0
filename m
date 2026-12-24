Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081577;
	b=RvQ3AGvjZ9dAErnpylkZYZvZ8obqAdGXfTpyMuHZZtf3sGKkvm7kAuF40nTgN4K8Q47i
	 WTrF3YPAlubE+uQXyNn8cciPi2nDJT4NVyfU/bZIxcLWpeWJ1fKmKgggbCnbDBd5xrpnH
	 blOgJYh/x8vEeQEfswD2BRVXwW4iAD6TL+/0A4J6hF/+M4DE4LpWp/iREZcNHRs4jhdvK
	 OU8TVtQByMBmF56iM5ACkJbZLN36eqcmRr3Hkpqgvwucw4A/zZ5JKspoldzke9iZsU4yl
	 yyF/iiZ4reo2WkrmKOwCKTAhrX8Fkq7FzO4C7L1e1Fznnhmv6au2zRsrVwie8G4d8VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+U5tdX4Enx2LgzH5yb2RuSrscXj9xWataorLiPMxjuY=;
	b=VNr6UwUrJmKBJoukmwWzKgkldetyT/UEEOB7qSHKptTeuqODyyGXyWmnAOicZryt+r4+
	 ecw99eC0/9K3PztweMamYGp/UgmGufDDZlaFJr3wrNY67dP+H3s+Tdmmb4wiHDyGJWi0H
	 EJUugyt3lKF7uGZf6Et/D6fL9+8nCKX8qIDzz7yoiGjQWK7/VYGv+BCeWYIHhd6hzgddW
	 4b9dQJfGRiuNmfz6YQU4eGyEKQfT+PGg8yMZr7IRxFv+hlu0+umpg15wZr9PjsiidExAD
	 iAAdiwTnVdRAA4xR7SzVkdZxWMZufMOKdDFWs0bD4TlBDDsThhQ/th3WtCURofUIs6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwBVme3D;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6902A606A333
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6902A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NwBVme3D
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-3282db206d3so1452195eec.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 19:06:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798081576; x=1798686376; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+U5tdX4Enx2LgzH5yb2RuSrscXj9xWataorLiPMxjuY=;
        b=NwBVme3Di5s4avQwqmsbvs4pMI+WSG+n4q7lgcvUximKAoT8AiCxZmamqv65hAcZX5
         SgWXYw2mRNENE6RVLi4l3Kxit0YwEL0saseOlpqxfb80HDBMAzu9zBnRtVpuS5wIOFjr
         ZdgezeoEsf2WWK6rU/WZ/7h4USaQqX9X14mttkbrqx3LA1lo3rRt0Bdj6Vf+kALLH7CA
         NZsDF4yIS9Xq1g4PiY6M353Rt1OTD7xtsIeScWRMlsFzp2mc47ibapWtTcC7rNvYdfke
         vi696F2G7diqbrbETRCz5Z/m9GhyxP/HW0urElVUabyyexrC77LNOlqrcEIpK1sNOR4y
         Y4rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081576; x=1798686376;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+U5tdX4Enx2LgzH5yb2RuSrscXj9xWataorLiPMxjuY=;
        b=h4Y3oRoExk9u3mjp8beECC8pn7ApMU17zRfnlBgi1lxFdkCiscITnCEFYV7uslbH/1
         iiCrTH2HpUdO1t40gv3axg4sg7p/piw6wXgIT/LVxr21R0Tsk5h7yPJpnjJBz6deOYxZ
         m1oiZ94CZrE2Yyi7Hrscew91DnnP4ergsfEjOf/CiMyc8hhjO9KDxtU2eJ7tEesztt6p
         CWmZgNXjsEJ+RC9af/ub4CnNL1tTygxCSONl9nJiR3IGnOzWMKCZWSEfrDlXxZBkVssW
         Ytbwemqgn4YxgjoqmSH3l1hJq4LPg/TsBLha9iyoioBOUxPEh7X/ecKBr7tjT/rRZBlL
         S2mQ==
X-Forwarded-Encrypted: i=1; AL+hErHNKLd5vM9T2XAfYFgz2AlBOOg7SRq1nOWKkssgjRV+SvlntCeELWzb5XtVfNkSSDha5rTJbXu8KDpj@vger.kernel.org
X-Gm-Message-State: AB4q+uF4ekwJkmW7RD/J3t8yeFtRmXNnbrFskXTCC8gWKRuRGfLCdKzq
	aNVKHmIGME5+Cfx0Nb51xTjXHLVV0eDaaVqk1bTlTtIGzCdZX1eOky9F
X-Gm-Gg: AZFdTZfN+8F7k04bRnPbDrAEI2Bxeppu7wJcqZufCqMtCp0bbup0f00KGOhduYCpmNA
	nMx2csoG4yvqcXWT967skINQUYJ2L9K56u0aECLuI5bls/k0+wEcgwbKtrgdDnJa6QQTA3FeWBt
	WsOKd+wZ+eObItstV/IlPfYbFBNWwqhciS1JSIxjYbMkzWu4BcmDqioEYMB6bq91iXPZTrdRCdh
	CrK3WDUv1aN+DoJY4CuYOSBLfrfP8WaJHxhMvIKy9wFbRMzIzuRek2k9yomGEtEG92DcCHinLyq
	wSpsGl71r6SJ3K1x1Lgap2JbPQLErrKJabEMobh4iouq9b/muAA8LAF2msEpAY/bgrMh9ZhdFJh
	+oIZk1knqfSYf0hLnx3v4vFEkGBLnfVIAgDLc4saru4yLETOLUquegBufqkefrmFvF9577AZhl9
	qmdnzImI5pG+TWeRkNu5/eSN9lJnvCNF700XEvll+I3Ke4O+t6mjYOYZ1+slUQL+7pcgASn/+l8
	r9FBYxNhPk+JesHZhg+ihbKIjZUblbkNbPDaHXiNReX0W9wscp0PNkFgW4QDD5k4chyW+QB8KAv
	lb8O9D/1AA/boLJQEO+RgOF8cOITP37dTeo1aeuW82kL+8OoK5fyzTv0xCa4arkuAS0N++KJoPe
	DPKtnTMMwY1V68sdU
X-Received: by 2002:a05:7300:d70b:b0:38a:6aa7:1523 with SMTP id 5a478bee46e88-38b278d06afmr11202240eec.8.1798081576466;
        Wed, 23 Dec 2026 19:06:16 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm49079970c88.10.2026.12.23.19.06.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:06:16 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 11:06:12 +0800
Message-ID: <20261224030612.63253-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

receive_encrypted_read() assumes a large (> CIFSMaxBufSize) encrypted
READ response belongs to an async netfs read and passes mid->callback_data
to handle_read_data() as a struct cifs_io_subrequest.  For synchronous
READs such as the related READ in smb2_query_mf_symlink(), callback_data
is the waiting task_struct, so a malicious server can make
handle_read_data() write I/O vector fields into task_struct and corrupt
scheduler state.

Only route the response to handle_read_data() when the mid has an async
receive callback.  For a synchronous READ mid, complete it as malformed
and return an error to the waiter.  Apply the same check in the
decryption offload worker smb2_decrypt_offload(), which dequeues the mid
before calling handle_read_data().  Keep other commands such as echo
and write on the existing handle_read_data() path, which rejects them
without invoking their callbacks with a NULL resp_buf.

Record the header credits on the mid so the compound callback accounts
for them with the normal clamp and in-flight decrement, run the mid
callback before waking the waiter, and wake only the mid waiter instead
of all response waiters.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/cifsproto.h |  1 +
 fs/smb/client/connect.c   |  2 +-
 fs/smb/client/smb2ops.c   | 28 ++++++++++++++++++++++++++++
 3 files changed, 30 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index 15123c7..b9e98cf 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -133,6 +133,7 @@ void cifs_mark_tcp_ses_conns_for_reconnect(struct TCP_Server_Info *server,
 					   bool mark_smb_session);
 int cifs_reconnect(struct TCP_Server_Info *server, bool mark_smb_session);
 void smb2_add_credits_from_hdr(char *buffer, struct TCP_Server_Info *server);
+unsigned int smb2_get_credits_from_hdr(char *buffer, struct TCP_Server_Info *server);
 bool backup_cred(struct cifs_sb_info *cifs_sb);
 bool is_size_safe_to_change(struct cifsInodeInfo *cifsInode, __u64 end_of_file,
 			    bool from_readdir);
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 064b70b..77648d4 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1003,7 +1003,7 @@ dequeue_mid(struct TCP_Server_Info *server, struct mid_q_entry *mid, bool malfor
 	}
 }
 
-static unsigned int
+unsigned int
 smb2_get_credits_from_hdr(char *buffer, struct TCP_Server_Info *server)
 {
 	struct smb2_hdr *shdr = (struct smb2_hdr *)buffer;
diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..8a9c703 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5389,6 +5389,22 @@ static void smb2_decrypt_offload(struct work_struct *work)
 	if (mid == NULL) {
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(dw->buf, dw->server);
+	} else if (!mid->receive &&
+		   ((struct smb2_hdr *)dw->buf)->Command == SMB2_READ) {
+		cifs_dbg(VFS,
+			 "Unexpected large encrypted read for sync mid %llu\n",
+			mid->mid);
+		mid->credits_received =
+			smb2_get_credits_from_hdr(dw->buf, dw->server);
+#ifdef CONFIG_CIFS_STATS2
+		mid->when_received = jiffies;
+#endif
+		spin_lock(&dw->server->mid_queue_lock);
+		mid->mid_state = MID_RESPONSE_MALFORMED;
+		spin_unlock(&dw->server->mid_queue_lock);
+		mid_execute_callback(dw->server, mid);
+		cifs_wake_up_task(dw->server, mid);
+		release_mid(dw->server, mid);
 	} else {
 		mid->decrypted = true;
 		rc = handle_read_data(dw->server, mid, dw->buf,
@@ -5522,6 +5538,18 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive &&
+		   ((struct smb2_hdr *)buf)->Command == SMB2_READ) {
+		cifs_server_dbg(VFS,
+				"Unexpected large encrypted read for sync mid %llu\n",
+			(*mid)->mid);
+		(*mid)->credits_received = smb2_get_credits_from_hdr(buf, server);
+		dequeue_mid(server, *mid, true);
+		mid_execute_callback(server, *mid);
+		cifs_wake_up_task(server, *mid);
+		server->lstrp = jiffies;
+		rc = -1;
+		goto free_pages;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

