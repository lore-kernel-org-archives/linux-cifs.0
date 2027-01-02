Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853216;
	b=chcxK1Xk0CyRerY94ptDSbnGLAsnTrjQuFNQmIQmZrUjgHEOEwYwLrXX+WVfLCQtuxgg
	 Ls8ldiCSsK6PXxgGJw6yUxxINf2P+wNi/dS5bAImwVaaoIJEJe4xckkl0HNySwl7R7Ivs
	 ah5ZLN+XKiaptcEkXJ9CKnd2mmNI2juM51Lm9x1pde1xUv5frzlBPGADP5PqSY9vYHkJK
	 eNcl6dpHyxpXQ9Xnip8TVw/USrEVLh+FDmPW9k3laSsT7L2Wb7wmYU7zE9NWhCYLOya2B
	 CpBCKf6aTjjDXLBU+Qjd+Lz2Ue0pijCrz/zAsjsFhnQ0ZzS9dvlsaLSWENmwL8pca7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SGO+DkFONCLUXLS4TW2ou1HkZWmM4A6Fxv+KEkKDcco=;
	b=IUj/LPb52Y4O19TSd3lRhPdppEhqXjaXmA+NlXuGVbkhz/r6iWjSV9N81m2jrP6fWKuG
	 wTWlitEA7PEmSyo0IQ1OWSLibAM5qhWqgm/re3vpydWRGPcaimY02/BjjZ8xJffmhIXDO
	 YiJS360CnNEH3AlwcdIIhWFy090htGyWudDApDZC8G5C0gou3MhrfcHwDbb8WI4SiPyr8
	 zouFwBJvwHjEpQBSMkQ8lqCz9CDOLgM9vmwEXmnYADtq2jv/r6MPz3D+UMjvb/kpU0fhc
	 7E5WSZee+k3fANRNZtZEk9+6LcybpDBZNPxm3uXs9PHkHFPoBB2aA3x6xzerqQ/aScw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ouoJi6RF;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9712A606A68A
	for <linux-cifs@vger.kernel.org>; Sat,  2 Jan 2027 01:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9712A606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ouoJi6RF
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38a2a394335so12110585eec.1
        for <linux-cifs@vger.kernel.org>; Fri, 01 Jan 2027 17:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798853215; x=1799458015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SGO+DkFONCLUXLS4TW2ou1HkZWmM4A6Fxv+KEkKDcco=;
        b=ouoJi6RF6ibd8/MHpadB3hDXCWxPI9iV13+qju4h1kz35Q4hT03BQdgbTQPj8qqw7s
         4HU5VmdyvN8oI1M4j9Hc5G3rvbnRreaPVO8QGsG922yCMRdO4HMNgzALnnqdfMN766oY
         cCrrbRzYiM9vyPc/44XQIIfPyLeswvGXf5cupvbEIw3bQ5wEJW1XTrsA8rQd4uR3MVXS
         Aby4tPTwCJv143pqtV7XClwvCt+DmNGjDTZMl+Zv9cFBQtsfZ8o04j9RZZE/aiiMF+zY
         6JBOYjAjfYnpH37vXWuDOft1pGW9VGDz9bIFcPBY1GDLRd2/9uqLWV9X3e1i13TV/075
         53/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798853215; x=1799458015;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SGO+DkFONCLUXLS4TW2ou1HkZWmM4A6Fxv+KEkKDcco=;
        b=HujPj+CVqSlGvg9OWvnBEy/wJtqEjESh5VvAPSafM7GjHPJz381C7maRlTNcriCt8k
         WO9N62J8yDyKAKedDlppOTH1PlKK3c2i4YNq7FACOGDBKelN90h0y6LIRfbq//WvE4cz
         cC48yQ9qUiqqOMiXwoc+TZvkRSCUSJAaEonevKXkZTVxa31rdhnSK+rkJ8/j5THPV2uu
         Oa/ktUmKDtZ39SRegKKXHnc8sG8zUHvopKVIEATbpI4ZrBFdhJu5y00PP2g1XfRCQ/dw
         31wT6xuM+d5CexO9NvpJhOj8zp0HDWg7lrycTRSBp4FUzWypQWGuUKGXdsGt/8kXWJl6
         W0tA==
X-Forwarded-Encrypted: i=1; AL+hErFoqVFx2DBDnqQpfMA9HTAwa63utOZf6cMHdxMExpqnPn2kRerg9zW3Twz1WAPyd/jbMA9zeLBqYFx1@vger.kernel.org
X-Gm-Message-State: AB4q+uEsvzsOT35MfEb6iU/nObKSWU9TqtSdqVO9nmNsbvsr6sWvx+ss
	AAJd+PJxKSpEgxuEH0gz0945GxqdmwP6cRI9cGd4YAf5ttfEmJZRUPgD
X-Gm-Gg: AZFdTZcNp4ayFNJ+Ndt9PrjZhSmqor7bQR5Qt3tFSR6piDTKwk8BG8NvMxu0LZ+FXat
	rHXQMpzetFX5FyJERr6P2z6gToF4lyg7XruSjyK1+D/ELTWGTGgn7UwGxbY1PcdDSolJ4+e53r1
	7DJqmCdcRpXBhaFHREOgS6nCQMfW99oZaO4DTUnsoEgsjPjYLfJuZa+HX/+FjEy7dULv9+Ya4cO
	OV8lbIAzdl+yi+YHize8EJSTQcI8kOV+ITNfRx/ZVhfUmDlWiDi9pqXZ9loRlk8yZ5ASZ7OAOQb
	25DQa0diowy8W4//Ys8t9MOKQzEPtPE/EQCipsp4bVLb56MKmXRwWMb2OBNkgcqvj3tql8bkXzI
	DSLTc9zvu+Ren+B67m/5vSDBtciWAcZ7KvyOEAs7fW8acuWpUSdMJbGg/UV7Zc7qoNLvlcZdHSX
	hj3my3uF7yYEVMYaLMI8/D+QruUakyqUvMsN18QMfKiOTEa5wud/OXset1aNddkzuSqLkPy8K0F
	BL8OYDOuYqcYo7fTx/nbhM25Ijoc/JibY4DaX7DxLVbY9Nh9zeQT+x0EM8sCTda7RQbK/gOurMd
	D5TAGfB1P7LpoST8YQ+65MnDBuSwDDVIFBgJ1p1z3pQ/PP/Y1CUWZz6M4H01g4Le3ueSLWonvrc
	aYCm/arMH++BeLtqLFPQukyQ8Mf6yjbH4Jne5IqzNI+U=
X-Received: by 2002:a05:693c:2d82:b0:38d:5ce7:e0a1 with SMTP id 5a478bee46e88-38d5ce804cemr24143236eec.1.1798853214735;
        Fri, 01 Jan 2027 17:26:54 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm130693783eec.4.2027.01.01.17.26.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:26:54 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.6.y v3] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 17:26:46 -0800
Message-ID: <20270102012647.370076-3-macncheesetay@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

SMB3 permits a message to be compressed before it is encrypted. After
decrypting such a request, ksmbd must trim the AEAD tag using
OriginalMessageSize, decompress the nested compression transform, and
validate the resulting SMB2 PDU.

Share the decompression helper between the connection receive path and
the post-decryption work path so unencrypted and encrypted compressed
requests follow the same validation.

Fixes: a08de24c2b85 ("ksmbd: negotiate and decode SMB2 compression")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ Backport to 6.6.y: drop the decompression, because 6.6.y does not support
  SMB2 compression. Keep struct smb2_hdr as the minimum size in
  smb3_decrypt_req(), as a smaller payload is only valid when compressed.

  6.6.y needs the checks without compression too:
  ksmbd_verify_smb_message() accepts an SMB1 NEGOTIATE header without
  validating the message. Inside an encrypted message nothing refuses it,
  so it is handled as an SMB2 request with unchecked offsets and lengths,
  and ksmbd reads past the request buffer.

  An AI tool was used to help make and test this backport. ]
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Changes in v3:
- Also take the OriginalMessageSize check and the trimming in
  smb3_decrypt_req() from the original commit, and correct the note about
  it (Sashiko).

Changes in v2:
- Restore the original subject, commit message, author and Signed-off-by.
- Document what was left out or changed, and why.

Tested on 6.6.167 with KASAN: requests that caused reports before are now
refused. Bytes behind OriginalMessageSize are now ignored, and a request
whose body is not part of the encrypted data is refused. Before, ksmbd
processed it. File sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c  |  8 ++++++++
 fs/smb/server/smb2pdu.c | 22 ++++++++++++++++------
 2 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 2f5c0e4..c361373 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_abort(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_abort(conn);
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index f7f7c65..d02dba8 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -9627,12 +9627,12 @@ int smb3_decrypt_req(struct ksmbd_work *work)
 	char *buf = work->request_buf;
 	unsigned int pdu_length = get_rfc1002_len(buf);
 	struct kvec iov[2];
-	int buf_data_size = pdu_length - sizeof(struct smb2_transform_hdr);
+	unsigned int buf_data_size;
 	struct smb2_transform_hdr *tr_hdr = smb_get_msg(buf);
+	unsigned int original_msg_size;
 	int rc = 0;
 
-	if (pdu_length < sizeof(struct smb2_transform_hdr) ||
-	    buf_data_size < sizeof(struct smb2_hdr)) {
+	if (pdu_length < sizeof(struct smb2_transform_hdr)) {
 		pr_err("Transform message is too small (%u)\n",
 		       pdu_length);
 		return -ECONNABORTED;
@@ -9644,7 +9644,16 @@ int smb3_decrypt_req(struct ksmbd_work *work)
 		return -ECONNABORTED;
 	}
 
-	if (buf_data_size < le32_to_cpu(tr_hdr->OriginalMessageSize)) {
+	buf_data_size = pdu_length - sizeof(struct smb2_transform_hdr);
+	original_msg_size = le32_to_cpu(tr_hdr->OriginalMessageSize);
+	if (buf_data_size < sizeof(struct smb2_hdr) ||
+	    original_msg_size < sizeof(struct smb2_hdr)) {
+		pr_err("Transform message is too small (%u)\n",
+		       pdu_length);
+		return -ECONNABORTED;
+	}
+
+	if (buf_data_size < original_msg_size) {
 		pr_err("Transform message is broken\n");
 		return -ECONNABORTED;
 	}
@@ -9665,8 +9674,9 @@ int smb3_decrypt_req(struct ksmbd_work *work)
 	if (rc)
 		return rc;
 
-	memmove(buf + 4, iov[1].iov_base, buf_data_size);
-	*(__be32 *)buf = cpu_to_be32(buf_data_size);
+	/* Drop the AEAD authentication tag from the inner RFC1002 frame. */
+	memmove(buf + 4, iov[1].iov_base, original_msg_size);
+	*(__be32 *)buf = cpu_to_be32(original_msg_size);
 
 	return rc;
 }
