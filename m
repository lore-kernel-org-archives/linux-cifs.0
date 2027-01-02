Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798853215;
	b=wVICiFpk7nJ9i8/AR2DiyP8/hlkAPQmEXkGDs+FK4Qx0uQnURhPLYNiSxRrXkRIGNWxK
	 VDvJqKmmPlQYLALKW/2h96MJmpY67r1PTNbByp9ApjLvS0y/hkMhDObFS3E774ybDrE6Z
	 cvJCd8gX2r3nM/fEDxTckFyEw3YhE/QynrmHrNuJJnPy43TdJ/2MWnORrWnfip+B1MpcA
	 rc5Z98W+9OwxCJzDsdpv9RbUUKZySEhgesBy7GSEq8tluOOpwR/a9DPAE0VDaCdbu0HY/
	 IqVQc2ySRThr63FQCR9JOBRJWWBhtcEZqp2ZjoSjROIvflkkw71dqmIq3Crr+UNermQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798853215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yae+C9UX7gMR91/AcaCKqfR0FgXugQUsNnZZNbLx/nQ=;
	b=tLxbiWpLmpiRGuu40tpUFxrE6IvHO5cnMdTFqNXLMBww0ST1/tmybe3yYvIDQUFrLyyE
	 E5m7Y5J5UjX4dw82yEgmATrnQf3ue/HdJWjeogxroFbQyruAPURWI/gVojhsnFBY/lrQu
	 u2LOiB8q88mwgOjs03NKmucHHLIZrZmxZ5LBxWWpzR1X0lwrEY4dsB7pvTdBvhUfJrrxp
	 rSztDhZoiSpZk3mYugj8o+0MfKNoaa1DlCZDRN+Qq5ieGWs5dFQkcGrLRYjexF2skIafr
	 +5yy+TLy0ZkFSQaCLO6hX7jn2bycDi++Ui2rqaFogtvtfSOV6DyvyJ+7cYfXA/zD/qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ibsss1sP;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 497DE606A31F
	for <linux-cifs@vger.kernel.org>; Sat,  2 Jan 2027 01:26:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 497DE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ibsss1sP
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-15ea896ddc8so10917099c88.0
        for <linux-cifs@vger.kernel.org>; Fri, 01 Jan 2027 17:26:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798853214; x=1799458014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yae+C9UX7gMR91/AcaCKqfR0FgXugQUsNnZZNbLx/nQ=;
        b=Ibsss1sPTW1Ns/2XPk76ju+ncgflVi5/40yId9NBJLATVsid08VPdTu+F4gGslO14Y
         bFsub2O1tqM2YGRDV5CB78rwSObj7w3kZ1SaINsJjb2yxCvPGdAfgzVBvc30EjsG6EYZ
         R4XsD6k19bUb4imnyE5wIy1rZyqMoaBwWena1BkdyekUuo4yMMOBG2PKl0G6qwgmOyId
         pQ4U5pkh5QOD+tHPbLqg54TDwiqgytTZVH6XudRRmiPV6Vk/7pXpU+FTFfPUNFJ2Jnu8
         /+xLNrboX3+VEXrjF4JJp1I2AZZMF45GYOHB8c1j0dfOA/KPsHXYooD9KrX27kS2BrfC
         30Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798853214; x=1799458014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yae+C9UX7gMR91/AcaCKqfR0FgXugQUsNnZZNbLx/nQ=;
        b=bh5QbLssEMSovAd5rcdeOZmR1Sh00a8iVruNa6foPi06HIOjg1V3nJlNwUWANBsGJB
         KX10jz6q+IViguDlP3VR6ITZVKC+wmwNBO5dRePPrxbtc1xeITUGcPa517pezpmEOYBr
         4V7CIw1nfEdjyvJAWrBnXzqrDoc943p9rcg1ff8+lCi0JnRR3qhIOwaP5RtKgn8r6ZWd
         lVRClBsngoQof4mQPHXZJMlDBpo3zIw7kthbbgIAa8ZM289LZFbOns1cj6rVdMoJ9UXY
         zuq2DoQJjtGmuzoIb9DciCvORuOZXoxm/z7x1azPEI+4wYynOGJ7FY/QZDX3uTptqzTr
         xgPw==
X-Forwarded-Encrypted: i=1; AL+hErGSwJEVvK5lzqDUJIH8NnUxsbBQnsYh8dXiRxYZM6THo9ZJY8raC/bA+eZJtaC4rtKe71JaS3Gh2gNs@vger.kernel.org
X-Gm-Message-State: AB4q+uFpecc+nKkI2DzxxDX/8O1nV+xfbo+uS7tFrjgcdQ44VMb2veUu
	ynl29W35j8vepPtK8iGHRG44wWpb8lGT7NCHFfL1+J5KXXdddDrmfbSUys7CYMqI
X-Gm-Gg: AZFdTZcS4sWvEiz3sW83ZUMiHZ60bsSd+cgQi324xmp0UoFTRWUwaCkm7w2RJ4r8myD
	X2GiIqEKCES73lQGzb0rETvAPNkgssD3zE3rGRjy9qGlt2alTG0U+yWEwGeYY1iPmNQEQDNYLH4
	RTHbvIX36g+xVtXulJZtyQPIKBDYDVnAIPNrUEZT8Oj0V/B/yRiTYa2t8C2hiNj1D54CHzw8/Ho
	rntpD1/k6vIrvTD9vFNnrTca/EPEqsSODqdNF6NxAg+GSnl0/RYtHB4Gvj3+RLGJCPxnT0GDfQ6
	j2VwU7EvbBEvYTt4N+4xP6ja/aeN/7dk3KTwdKHnVRuemQaUsf1D5F6ZHOopasuJ0UITieyZGW2
	EjFscMhic3pIo46Dj/trhHpgX0VpQoJaZFIl/0oURAM5PzfepT8jaNI3Nvx9AKk1wOevZfAZg8j
	e5CCF4v3spEFTsRd3YO2oVScVsGNPOQUNqpYpzXGVlyEiAhbWalkJIlRQAsL0HA5yTSwSamqXCO
	Gf+o8ddom2Rz3JXNuovvOAAgrQ/AvIiIzSfnukKyJCbLDSWtOmHuGzwLm8fQqZMV5IopYrUVyXi
	WObECljGY7RVcF0y40osqU6oN2Jn08hphstzRytky3EuEuI2vj7DCe5vM345aGPmDOOP+THINft
	KVD1YCJp7EZDPHeNwSZ8q3EAZ45qxJpA8E2t7m1iucbU=
X-Received: by 2002:a05:7300:80c8:b0:38d:ae9:2fcb with SMTP id 5a478bee46e88-38d0ae936ddmr41893451eec.26.1798853214076;
        Fri, 01 Jan 2027 17:26:54 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38ab4b131c0sm130693783eec.4.2027.01.01.17.26.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 17:26:53 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.12.y v3] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 17:26:45 -0800
Message-ID: <20270102012647.370076-2-macncheesetay@gmail.com>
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
[ Backport to 6.12.y: drop the decompression, because 6.12.y does not
  support SMB2 compression. Keep struct smb2_hdr as the minimum size in
  smb3_decrypt_req(), as a smaller payload is only valid when compressed.

  6.12.y needs the checks without compression too:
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

Tested on 6.12.124 with KASAN: requests that caused reports before are now
refused. Bytes behind OriginalMessageSize are now ignored, and a request
whose body is not part of the encrypted data is refused. Before, ksmbd
processed it. File sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c  |  8 ++++++++
 fs/smb/server/smb2pdu.c | 22 ++++++++++++++++------
 2 files changed, 24 insertions(+), 6 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 11d5c33..25a2f3b 100644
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
index aec95c9..d5870f7 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -9647,12 +9647,12 @@ int smb3_decrypt_req(struct ksmbd_work *work)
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
@@ -9664,7 +9664,16 @@ int smb3_decrypt_req(struct ksmbd_work *work)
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
@@ -9685,8 +9694,9 @@ int smb3_decrypt_req(struct ksmbd_work *work)
 	if (rc)
 		return rc;
 
-	memmove(buf + 4, iov[1].iov_base, buf_data_size);
-	*(__be32 *)buf = cpu_to_be32(buf_data_size);
+	/* Drop the AEAD authentication tag from the inner RFC1002 frame. */
+	memmove(buf + 4, iov[1].iov_base, original_msg_size);
+	*(__be32 *)buf = cpu_to_be32(original_msg_size);
 
 	return rc;
 }
