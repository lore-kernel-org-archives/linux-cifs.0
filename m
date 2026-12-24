Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074958;
	b=Knpe5+yEvBb8yddHEyZm/D8Rr+E2b4x67tZ0Jx7UrPG4/k1nGUaPZi4262aqrzwzjUal
	 mJZojg3AT7mZi35zhFHxg6QkSFsavDvHGUhXt+2sPeuiOGYqR1Rrpo3dLrA0nbagEJj1d
	 ktEgxzIhLlIuEFFQNjOOZhy9MEDiJaI57IGkT1cjhK+1njSOh/bpQYxAbvu1L3v71mgm0
	 UD0zvWcDFJ6Pv8ppQilCeR/NR/ZXYGX6FrQod4aTIDNQfrYfKgHt4qDHtCbUYQqjK9H7q
	 1zSvTxVXIaef8VRgMpuLa75Whze6cl3+6byeqdw8aFvSmFUFklR3vQn104W9iONP2Bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Byqa6Nbq+3HPuRmqBSETc/LtKOAOKmL9cGzaCmD6/oE=;
	b=X7W9rWc+VeQ6ViRTyOZMvg2ICdrIquWTmCf5z9d2HzJ5NPVFJowU0tQ68sK8p2lnwUZJ
	 JOWVMel8KRAv2kkGEjEq466ZZxiHYqGX/zfHEWeeLwdJ38j5x3pFh7mp/Mfyqz3iJEtie
	 4diQVKoW4gneqGr172KayOJZMI3w9Axw9BthhLWOy9WGf/4YjGdlcWP4KcoKMEE6ivRIL
	 KO/c9IM5HpbaPEwzGEJJKv1i/a1KaY7kaIYDQ0TOISxOwOWfEYV6Y+x2tTzomqPNjN1g4
	 hvMRBA1oKfwOA0P2d7Zqjx8iQ2abRz9MTdCH4zjU7W6CC4g1jFhUNl4pfhI9DDnJkHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1mvkneY;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84732606A692
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84732606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C1mvkneY
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38ab8092b33so3826800eec.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798074957; x=1798679757; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Byqa6Nbq+3HPuRmqBSETc/LtKOAOKmL9cGzaCmD6/oE=;
        b=C1mvkneYgKOB5K3MOqRf4rpke2nDUATqjQMufnNQYVi/OwKGbzTSiGsp8xuIsPV5y+
         J7Wzy/ipS2xmuFwT3b2lFVLA7WdFGBMTdQLHC8ypeztGZvScRL+Wmit2Bt73gAwlhdZj
         M4QUs3cJgwK0YBoF7Pc2X3ztgd7Qgc+vH67Y5uc9c8XwvdAKaauSpLT7i7O7QDtOP3cs
         raIrWlBdwVY5UEyU21xEa3SjQOzlph/FdZjMjP3i1dDN00UI/NcWsy30JLt6U4oBZAWq
         fYHXQesOd5gGfgaZk3T2CQNp4kFgRWjVjh/JH2M7+6RXytpsV9nl3BrbGL55ByHIY96W
         pf3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798074957; x=1798679757;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Byqa6Nbq+3HPuRmqBSETc/LtKOAOKmL9cGzaCmD6/oE=;
        b=bKVW1Pe5ivJRRscxnSQIL89sagiZ9IvmOw/Q6537C2Pix+7db5ECEu2yXoHJNDqHHG
         /n9/U1CJPQzFE/wm2ND+hbff/B1HJ5wtdbFsu/bNeDlDl8s+1HiBQoavKcH072QEitBY
         n74k/wEgZfaWvH4Fgz9ncHHK2H1Dp4vjri48XVfFS7lB+a3pNKiTCGhzs4A+BtmVlRaK
         olkp81z2p9xccC9p8U4jDQ0zvFzSdQJ9HyuvHcCEL7GBZLFtz2VxCJz6ZzKLG1m6eD9U
         5xEsgsm3kKsB0AAIfeO8W0hoppZhvWRu9eUrW0T2pKNtS4MR2O77EslT23ie1Dg+R87e
         zPtw==
X-Forwarded-Encrypted: i=1; AL+hErEIkJggVgRMa1Fiypf94uph90TS87oL5/6S176rjjOLJWLrvZYlix5lh1atYLFqYT11Pt6S88yezgDj@vger.kernel.org
X-Gm-Message-State: AB4q+uEczCbqIpxHo6hOtwPCTw/+Brwlk7If3W1oBxLGWzh7jGsZIpmj
	AjwQlYBsaT1gt2v7VQ5NkIhYJTy62VZqpQW/EdAUx2MwWPxiFAjFnyO6
X-Gm-Gg: AZFdTZetnMS/w1RTwG/HJYLWgfValsn85PCnUMZ08aDM2KJmO/I3/0hQ4AdvM6cgxCc
	hCZApLy38vTfIqg2ZoDPheQPrL8YMVH98WRNu3nnYsbrtblml7pc1jSiFq0lef9WSaVTHvh8Qf6
	PONmNOy51/xCZTMJa0dEoUkG+tYbIWiAqyKPR2O8ZYk4Rl46Yt4il9a+qlnmqHlp+gzT0UX/GaG
	ROBefC73t9H+WQF9jJyFk3mRv5Epsrce/x50KU98tYKfW8l+tQ1cMQjvRLyo3jhUczd2+o71mt/
	uryccB6Db/saXCEq6yUQg8mqy9TBGub4Gr0l/Be+Yd37gePF1l+MDZkCAeYlYxMXnOa9o8nHdhe
	oc04K8P6CSy4toI6dwJTtSNIpNSDOAjji8z/LCJ6hFx12Pmt/CRSydp6HctcYQ/LsTzbEo0f3gh
	AsZKH0a0dqqxspUm+Viz8ByNhWV1RllHc4mx3vljGiWdkhYXE6plxbD/Cgd2bwL1/dW35LqHbDp
	j3Hn584TExgBVwWqOG1DX2lD+mupwzdHAIzgajJRQEvIys13AXKVtRjAXwNJju83xr9W1rEhY+w
	xCFtxA+ygwNjKV0W0FxeIeU3Vhn5j+0Cyisx22JNJT0PJ9JkT8XPF5trCY3p7FlIcZtx92hgjVU
	3YuX/WDEI/SkWAzo=
X-Received: by 2002:a05:7300:7313:b0:38d:19f9:e110 with SMTP id 5a478bee46e88-38d19f9e322mr1948533eec.23.1798074957201;
        Wed, 23 Dec 2026 17:15:57 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.134])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d047cd103sm16078076eec.0.2026.12.23.17.15.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 17:15:56 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 09:15:53 +0800
Message-ID: <20261224011553.59370-1-zhuruofan.zrf@alibaba-inc.com>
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

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..02438f8 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5389,6 +5389,17 @@ static void smb2_decrypt_offload(struct work_struct *work)
 	if (mid == NULL) {
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(dw->buf, dw->server);
+	} else if (!mid->receive &&
+		   ((struct smb2_hdr *)dw->buf)->Command == SMB2_READ) {
+		cifs_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			mid->mid);
+		smb2_add_credits_from_hdr(dw->buf, dw->server);
+		spin_lock(&dw->server->mid_queue_lock);
+		mid->mid_state = MID_RESPONSE_MALFORMED;
+		spin_unlock(&dw->server->mid_queue_lock);
+		mid_execute_callback(dw->server, mid);
+		release_mid(dw->server, mid);
 	} else {
 		mid->decrypted = true;
 		rc = handle_read_data(dw->server, mid, dw->buf,
@@ -5522,6 +5533,15 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive &&
+		   ((struct smb2_hdr *)buf)->Command == SMB2_READ) {
+		cifs_server_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			(*mid)->mid);
+		smb2_add_credits_from_hdr(buf, server);
+		dequeue_mid(server, *mid, true);
+		rc = 0;
+		goto free_pages;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

