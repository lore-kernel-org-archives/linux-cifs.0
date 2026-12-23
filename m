Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798048755;
	b=kkMpKOh8w+aqUdVw9yUXAvlSprwPBL+fnXxbw/gdqT4Zyn4KnlpIBeUpYlP4DoiaPi5d
	 BFwrf/TYfydRfUNFlnnYQzwf7D8Ia5CjiZdJroyrDFS9ZlvZzAXhb5e+2etDDKQTfy39I
	 yuqvVJUSRmYOMKmrFYbepK7KfyiGnvVYWZIX2VgmADuNiHd6TCvFs8kIv8ws69xRRQ7Js
	 fNNbzgnYd1Fckmfn6Ldt4IqHr2aOBxPw64RnmcvfnQDKiw+yO4lU8f2lnRU7jR3/zbHJH
	 Nvc3pZmWbGNplFAeDlHQphkau3CuTxhJbWQT490OwcIHKjVvS1o9f5S2GNYjVTJhlhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798048755;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vJpaq4/7txfmEfaJeH9QXLspesLMamEEmah5LlVbswA=;
	b=eQSgV3VgmqShXpmtn5ktf9GOAtcI7e1CPfZ3HwKZ7lpFvjIPjQcBZXvNdfLNYfvWHVon
	 cInxHBY3hsBpupGuJKxhn4WCHWfOpUmAqhZCtgsjqOA7C8LZEt+zC9cihMLi3YEhgHqQY
	 2hmAm0rFQDZqv9k1n7NCTULUfB9BCrdL0PsY3ToGdrrH5jQAutV8YdNKk2ds6qlqtj7aY
	 39l9rdBvKYHWEIbm8l+tNaB/4cBt4OzBISX75mnGlGD1f3FtbPawqWRN9t2NMzRxPfozs
	 yQaN9BfDOu0nUQokFelHnNuqGb7LD7izdIIrRpQ+zSouE2mlPyQl0ZITaMKY2x1Zdcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Szsab668;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AF1606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:59:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AF1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Szsab668
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso3699974eec.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 09:59:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798048754; x=1798653554; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=vJpaq4/7txfmEfaJeH9QXLspesLMamEEmah5LlVbswA=;
        b=Szsab668WECbiUi0G4qA4AlK5rKkrQshSsUODZGn91uFJr62S/H/NYE4zd4/VG/sK8
         WOQuxgzklzXjVMiqjiQ1IZzzrlKDluLEqQrirpX/1O45JkH61f6Y4rdc5fX5QKHlpMTu
         GmBQISdXUUiSLiWWwGaZ+tKNNpsIRFzpVzPQnYWsUw82suOPbqEVujytiGKjR3lZOX0p
         WEMF1kjJ2onlnI+AymPdbwSkzzPESwMf8isM6z46UHQ/6PZeF9RJNS2j+EbnWGmEnrvj
         hBetEj0xelKHNebx3DHOY7u/PvZsHZoRwlFnxKAnkhkbGeSnPzwycf4+veHhV+gxA2xA
         lCpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798048754; x=1798653554;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vJpaq4/7txfmEfaJeH9QXLspesLMamEEmah5LlVbswA=;
        b=eIVj0uZbCMzgMCLsJvU/ZHVbH32dwNqjWS5+a93EIsmCSTJ8r1sq7HCFTk2w9Gmke5
         eP5j8Ma2PzR1Y/e3kMMMO/+HZ0Anyvt0FEeILiG+gmF1HC9/m7C1iPP2SOlEMQXw6AVz
         ep9uQY7k+u9Evonr686+UK4YIOP3kfaq8drR+NGVkqccu6jnESss+BFM/yzVef/99h7r
         sFE1nuieFkSfBhkzF0l58RVRnNC1A3cC9nbyDJRVkZzF5atJKPSE7OJYxTcsIDR2hZSI
         o6CyvqSr50+sXP5WwRfojbHoHFoqLvFv4sFinHOKZJ272PvmHpY6iTjiJkNWWClUF8Ur
         A4cQ==
X-Forwarded-Encrypted: i=1; AL+hErG8m0buA/JXBnVITxhctEPe5jCtOBgG6sQlkDKn0Gcj1PbN/k7a0zMpXB4zOjTw3jliGk9TqgQrnPD6@vger.kernel.org
X-Gm-Message-State: AB4q+uEdVLk0mHxVPX71NanWFJcmfJPK4QrNSQjlCYMBjrdsCKiqSY8o
	VBfAStbvdw0cf8jEMOuuWAJmLIO8Aom1j7hMsz4YgY145YKkgcHjiORA
X-Gm-Gg: AZFdTZdA9uZVTslEtczlTxY1/eAKIDFa1vmM4JLGoV7SEkq8DS3as0nPW1r96c/wMNf
	4cs24MbR7Z0bnwZn9kLuxPcNvOWxEi+EyIADPCesgkV9r7IdFYMGpyZqSK1KWBQCE0haKYEN230
	M4oTNtMlw1zuWNwGnWE3kLf34m7t8s56+R2VD2dU/HLY3lv4Wz2I42O2Xykx/ICph26QtAYW2Is
	LQdBVszKakqekGQKYfPgSqC18iVLgxA6y3/sN0Ul9jqf2gxYQK1UZERJPPM38QKhAHQq1RARUlV
	UrsfQlxX1ciGdoTbotiJMRfRBZ9SPMYF4myj75/5Zn+960F+MF9Vjar3/K4kBBRdu60dvxN6x4v
	pmdtX6ilzMVT43021JjVNKomeLbCCd5aQTjdnr4d6pcGG4aGbY9E/bbG2POEJ2OzZW/p4gj/TPO
	K0RsYMM2OTTvkJROijN7hbWCRcxXKH2L9uaiUxjfY3g6NJynlxX+9iuxEN2gjBqEC1lRpUnzQth
	RK420zMhrgEcXZJIkYw6XgZoWMn4E8Xphb49pNVht7QWe02ya4pIwytnIGPoqlD8/+2wkZpZvTX
	xm9FIQF2VpRsT5EM6DLZ+DXB/MS6gO2rTrUEXmhgbSq+Lupz+4zVt96P+uYbGEP9Bj6NeHZ0BZz
	eL6OwJzi0B+mm5XA=
X-Received: by 2002:a05:7300:4349:b0:38a:c775:11b8 with SMTP id 5a478bee46e88-38b278484cbmr8533065eec.7.1798048754268;
        Wed, 23 Dec 2026 09:59:14 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3652besm45791550eec.19.2026.12.23.09.59.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:59:14 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 01:59:10 +0800
Message-ID: <20261223175910.94103-1-zhuruofan.zrf@alibaba-inc.com>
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
and return an error to the waiter.  Keep other commands such as echo and
write on the existing handle_read_data() path, which rejects them
without invoking their callbacks with a NULL resp_buf.

Fixes: c42a6abe3012 ("CIFS: Add capability to decrypt big read responses")

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..5f51fb0 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5522,6 +5522,15 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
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

