Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084007;
	b=exVAZqjpuz93uHM7ijoj7p9w4N46ejRVGOaaBUmDhTk5cqsjCK+VdTOZ2jVHpZiub2g6
	 rmvl8JwuFAdmxfrlH4DZw5gsimhqOkbJKdv8Gr7G03dTzTSWeXahR0FHMrBW9AkPi6NXJ
	 SgjXWBBTM0f2bR8WUQGwg37yaqjZ6a6d7qzgj5HJsjX6t5wpOq/jrm2Lws/thwJK5PWF6
	 sBNO6Z667nb1jFftq3icy4QVsw3mfrJMh+MAo7uqnitVaY0ouKn+bbxjnMyvV5xJ0gkoK
	 Z6hiY4CbjOndIuchkd6UkN1BLQwUyJfUOPJbZ0gw94FQNDY8wTIZk3F8MTsXlseJPEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084007;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pFbBELwT/Aj5McxStsJfaGFWH6/kiIyTijrRp+tsA2g=;
	b=d2Nzu4SUHMGwoN6s2HIGc88rFJiabn6EPrxwCuhnzpx1MTZLuqKCqVr/uYdH1TdadheH
	 C/HRuLTOSfEi4S4t9PVYoacAmGFD4+De/yxMPCU4O3v8PnVoRsC4vtIwoNew5NPB/btTr
	 YkI0ynQD7IX88UcZ/WaXIPkQdbuvSovxz2T6GJGX9XPFXjfzYtizFmGuYkrRt9UTK77Xw
	 aSA1jpUQ8rGhzbpc72UlaezAeqtqHCw7wklcPbE67ORpx5ax5b6SDNOrxifR9e2F3JZgh
	 xNYTR8mNfB3r5+JLPua7mVWrcdFx3XEPvJgciIGc/o9egYwfkHCVShjG/yMuskKpyEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwtLuj2V;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33BC2606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 03:46:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33BC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UwtLuj2V
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b5ffcf1681so3339533c88.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 19:46:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798084006; x=1798688806; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pFbBELwT/Aj5McxStsJfaGFWH6/kiIyTijrRp+tsA2g=;
        b=UwtLuj2V8+MaR2wKzmrB86+IG+yAldb7tMDBpgdXARdDwN6k1ktq5zLqMlzXIl77kH
         mcn8BW2blY/4b7E5R8/qoHIwMhDwboI+DCXqSM1cWK220a+SgFKodwizErubYZgYF16P
         oe9bYc6nIyDx4hS7pnrJhf13bz+UPrqF8hhbVCu+0Ijf6mkbjZW6C6dKp6aJIST+tEqY
         SMjcl84Wj8MoXv1FJbWK0vM/2BRtLAJqg1iL+JYeUsJFUvZe9T7MN1RXy5IWwMkBg43U
         8EjwRMQFinxruFr/9HKuyy7RbuydrjeOnyBKuAiysE/AWrbOZNwRMEq7czVdeyGBqkcH
         7Mlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798084006; x=1798688806;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pFbBELwT/Aj5McxStsJfaGFWH6/kiIyTijrRp+tsA2g=;
        b=ZGll7p231v/+H+6eZmi/dJ36/7SzlQ40d7zfryfLTW2RKj7+YReXlfGzVijuGr6OCx
         9QXZZvXha43PY2CtAx8yFS37wVuCEQL+mTvxj7UyfoZ1b39fDKRWm5ueKt2mjSFSgMjJ
         YRXtYfPplR+Z8w8DL5nH0tGtVVULnu4XoWOt7WwAbT6jZ5FUDHPFC49MXm8LKjGC/VLF
         pNjh3DxMWw9b6dN5vA1PdVrS9A90Xius+7/EUnqcV2wwvbET/KF/FQJm1DdHXLf+F64S
         0kg9XZ1Q2bUAxTks7+G/VubHEXKoYVfZC6ux/J7ugAT6t+cIitvc8IjIdwr9X4cogZvH
         Yb2g==
X-Forwarded-Encrypted: i=1; AL+hErHS6Pc/jbqnMCqwCxI0xYwTSLjU8LuuhyoQBBLG2VkDtaad72e0yaQw2MtgrhmoPVTDKDabzofxWEzW@vger.kernel.org
X-Gm-Message-State: AB4q+uEC27lpvMo8Qvtw+y4zJiasLKNJr0rDLvnan1VwNwSorHM4hTU8
	RSasQGCnd1WsAvyE2iEDKjue57SZWHrTLIL5IYTza0qjAc7az/lDTpvT
X-Gm-Gg: AZFdTZdc3qjWgYqquvlG9XgGYgop85YKYpOeP5QfwjoEHUuxFQ3beMolM/JNIygOCok
	XEdijki4GnHChrUbzvr3/UCM6MYoKP7YryP2oGC0uGC1pQmtaYy8iP/LXh3jk9AYiw2hvFo7wdZ
	pfC3eVGV8dRazPlFIiwtWbhGgu8du6vGv/5xHSI7g3LGc1/om7ydQBGTQmlkoY/5J0MI7zZ0Dcj
	bQbPd7APQF0L1SMT+N63z5f3l/K90cZAiktylpW70pmoDcoA5lZHHuvZL92jpV426qTeHbKNQ1n
	MkjcDNDro88Nq4HikxK1b63404w58hT0lWFiJCWSoHJFVY4eF/khJeZAtuouTpKwURrrmvPgDKl
	ukH+EF2uijERr3Ed/NKYuNyyLZrgk3iixdBCG1aLKe7RGbRri7H59NdIb3n8f19Y6w5JWqv9ZNi
	To5dbKje/hpFfoyxAmSiYrQOJloxT//6oriW4XKTBBkOF00uIir81hcv/eDCAp+k1HkIivJVp0H
	jOlfWqoLpyn5+fWG7oj5avGN0V38LqoSRlEaACUunuy2/GFk3IE6u9ZAlWZm8vhkRS494nUyPNB
	bxyOrkQ2w+kX8DiQQvB0v1ngAJuTu6Kf5GxTszySrB1x12yh29zRail/1zdBYRed+T8FPIyGXu1
	BPi26ktePpecMiQZZVFwKxuEdkjUn/oJER5OT
X-Received: by 2002:a05:701a:cbdb:20b0:1ba:9ee4:112b with SMTP id a92af1059eb24-1c9b8f0ccf4mr7028497c88.17.1798084006272;
        Wed, 23 Dec 2026 19:46:46 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.133])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm49328693c88.10.2026.12.23.19.46.44
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 19:46:45 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 11:46:42 +0800
Message-ID: <20261224034642.98437-1-zhuruofan.zrf@alibaba-inc.com>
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
receive callback.  For a synchronous READ mid, atomically dequeue the mid
from pending_mid_q before completing it as malformed so it cannot race
with the decryption offload worker handling a duplicate response, record
the rejected credits on the mid so the compound callback accounts for
them, run the mid callback before waking the waiter, and release the mid
before returning success to the demultiplex thread.  Returning 0 without
a pending mid preserves chained-PDU framing and deferred reconnects.
Apply the same sync READ check in smb2_decrypt_offload(), which already
dequeues the mid atomically.  Keep other commands such as echo and write
on the existing handle_read_data() path, which rejects them without
invoking their callbacks with a NULL resp_buf.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/cifsproto.h |  1 +
 fs/smb/client/connect.c   |  2 +-
 fs/smb/client/smb2ops.c   | 40 ++++++++++++++++++++++++++++++++++++++-
 3 files changed, 41 insertions(+), 2 deletions(-)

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
index 54f6d54..027a2fb 100644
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
@@ -5517,11 +5533,33 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 	if (rc)
 		goto free_pages;
 
-	*mid = smb2_find_mid(server, buf);
+	if (((struct smb2_hdr *)buf)->Command == SMB2_READ)
+		*mid = smb2_find_dequeue_mid(server, buf);
+	else
+		*mid = smb2_find_mid(server, buf);
 	if (*mid == NULL) {
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive &&
+		   ((struct smb2_hdr *)buf)->Command == SMB2_READ) {
+		cifs_server_dbg(VFS,
+				"Unexpected large encrypted read for sync mid %llu\n",
+			(*mid)->mid);
+		(*mid)->credits_received = smb2_get_credits_from_hdr(buf, server);
+#ifdef CONFIG_CIFS_STATS2
+		(*mid)->when_received = jiffies;
+#endif
+		spin_lock(&server->mid_queue_lock);
+		(*mid)->mid_state = MID_RESPONSE_MALFORMED;
+		spin_unlock(&server->mid_queue_lock);
+		mid_execute_callback(server, *mid);
+		cifs_wake_up_task(server, *mid);
+		server->lstrp = jiffies;
+		release_mid(server, *mid);
+		*mid = NULL;
+		*num_mids = 0;
+		rc = 0;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

