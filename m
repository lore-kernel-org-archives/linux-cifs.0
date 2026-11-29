Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963700;
	b=Az03aBmjQEAuOFv8Sl4pEGd6+LI626Xnsj2aPjVIfZAUneJHxL6/0QQFdKs5VwsXlSp1
	 UOrSxCdQpFafxFEjJ7X1Y9ZiyLffrQC0144joRSKRjNeD/GVhBBXr8JgMHil6ATCvFFz9
	 SgxK6eaJVtX3UMvoPAVsj1K/beRX9gKk2l/iCq92tiXldx9vvWYF5s9ktmV3bZtDZmhUw
	 fSccLZaJ/4qSQQN1OaQQiUgwx0yzyyqmsQvxl0C5G6FfJpV5W8pkUFRU5/LQC8md1Q/rN
	 qQHhjWAmWSU5nP1JFGTHC4SfgL9P+AMopd4hDZuGZJeDBKJnh7G243Gx0u+XAmFkJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963700;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Cl2N+fCbza/e0Sdx0tHxNyQUcvPcBdwxBKKP26Fwl8Q=;
	b=iciifpqwseAdEVmAJWyyoPspR0SU+s/ckRYPAC5ibBNH4cKCcR1Hc/nfs8+PjkUwWUmP
	 XoOfuoOInymil8D8P1Y3XS9vnXXkHNBNJ2/O0Q3i1V9lXGfErbc3NvOW1OUfIVFIoErAw
	 erLURyp6qhCi2bE6NxYdNzijPuANk4OKgEg8SkwUjIvvewj3sR9ei9RycZt68HAqHcvhP
	 oRIX3J+M8r//JzZWIg4JNuFn92uA1K4YDvS3BiOdqFq+pQPp4flb6bbGpPFQphQA/xQfP
	 GFHNbqKQcayQkjFbkuYugf11JgwlbiqWvcSCePVUoXX/QoH+Tlv/NlSELQoXB5cFKAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Hj/R6xuV";
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E78B606A323
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 14:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E78B606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hj/R6xuV
Received: by mail-pj2-f7.google.com with SMTP id d9443c01a7336-2f0c72f9a1fso32453785ad.1
        for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 06:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963700; x=1796568500; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Cl2N+fCbza/e0Sdx0tHxNyQUcvPcBdwxBKKP26Fwl8Q=;
        b=Hj/R6xuVf3Buz8MpSZCnjAVB0YLojpVd6WorcHZLtsODEFZJJb3zunoULpfYuo1uND
         b8ACE9esq+IobqzcphhZE4V2RrZaWqhiU5XbG6Q8qdbF888ceFIuVSQuu+ztG8c60m7Q
         aj6dhsfaDCQS/oZ71qr1k+OlsMR3djtj7NVkXRidRLBXG6BADKnQLzurRezsuSXDjcI5
         RPgyoIg3No0P3gNvZ+rqeNafROPq2NuM9TBvC3PlJ3FzuaaT7Elxw5nEhrNwvRWaiDSU
         h+hVmqCTsHbup2IXMB2Eut3bXsLPdQZ2EMDjiWz+yYPwpH/dkGLhS8owBJ/1oKrIPMx6
         W/og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963700; x=1796568500;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cl2N+fCbza/e0Sdx0tHxNyQUcvPcBdwxBKKP26Fwl8Q=;
        b=v2rAwJnhHiwdd6xhy8uroYEZXdULk6JXqf3I7TM4vic+8AzWVyOd6DAIYl/80GyEkM
         GgxJUL816QDt+zTuBx7bp6WxkL1IHF8fiRCaRq3tx4C5TOle80QrZtxEnf6tmaVruRI3
         I7hEr0fW5phCo50BNSj/i94pTcaJ/GvfY/Qz2JV2lhArwC0g9xcjUuzoQPETt37O+gRK
         +GPCNZGGfb4cJrQjDLxTEsw+pVuFu4kL7e+iVzFIfT1/RChUXSJ/vf+5CSmVjuQHvHwX
         xBK3u6739O9gIGWpjgK6I/5Hkzljwz7VX46tCgcIif0DTIonHrLFwyl+RznSlEzE4Etr
         SvZA==
X-Gm-Message-State: APuU4Z+HvKPLfMbwwdKd1pfyblUBeK5paIwI0KmM+VMzEBdH4q5wcd+n
	0miiRPU+gTgAVXiteDE/GNLtOCci1NsMBt7l1tOwItNTbSCgu+5y0dzy
X-Gm-Gg: AZFdTZceaxt8Qov89fOogSdEeQRlNN3Up3yHdrjSK73imkLapo2S2J+vst8PcQgUKRM
	Mdtx+bvZp+VGltu5i7oUuERTYjpqRLZn/UCm6fdZ/R4IBHKPhQ3TRuCmZad0UDgyfG/zgdpKTP3
	0vcfF2UjiJ3udPiwXsdUwVxyySKpNLh9Nqhyq9MhREhwy3UmiOGb8uAWmab1kiC1cC2N6RuQA87
	9UTZYHVI8hhPecYX/mHvIKn0agHCnxHOUalHuZvRkRCsIblQSizN9U6Sf89UH7odwsHESsxA41I
	nAQz++sHU9w/L7mlDJ/HfjSX8RqnKwIaIUhKHla1TEpGzeRnRFwimNwzIMjBFXhl4S1eQlcqeFr
	uMXAtiU2QgbjkbsWNrvVkdm3D7KIGDEdd2Q9PWg5tm2Vp/h/uEVdkgLbCxJO7VMCdM6H0aReMMD
	KRHJAPDrPAf/dtNqRAtUwWa0fIuXLAP0bho0G5m8EcxkVV6SzAjoK9gPlVJcPp2Jp1rb2/SwFlF
	S+lT4vx6xMKIq5+2ouV3qc4BAmDxjhPlx5+uFZ8j+UiYSyyZmfHqXV1z6REnFeHCeZLEOJyuOB6
	n6nr8YPaZxQub3TId+DSnlBIG2BcIS7m2lU1jgGbMn6OOBghZUwlLi43RIMZXg==
X-Received: by 2002:a17:902:fda8:b0:2f1:1420:24d3 with SMTP id d9443c01a7336-2f1142025famr85129195ad.52.1795963699909;
        Sun, 29 Nov 2026 06:48:19 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04f8aca00sm140895425ad.38.2026.11.29.06.48.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:48:19 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: smfrench@gmail.com,
	linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@kylinos.cn
Cc: linux-cifs@vger.kernel.org,
	Hang Nan <nanx95726@gmail.com>
Subject: [PATCH 1/2] ksmbd: bound the NTLMSSP negotiate blob to the response buffer
Date: Sun, 29 Nov 2026 22:46:47 +0800
Message-ID: <20261129144648.393564-2-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129144648.393564-1-nanx95726@gmail.com>
References: <20261129144648.393564-1-nanx95726@gmail.com>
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

smb2_allocate_rsp_buf() gives a SESSION_SETUP response that is not part
of a compound only MAX_CIFS_SMALL_BUFFER_SIZE (448) bytes, but
ntlm_negotiate() builds the NTLMSSP challenge, and its SPNEGO wrapper,
straight into that buffer without checking how much room is left.

The blob grows with the netbios name: it is repeated in the target name
and in every target information AV pair.  The non-SPNEGO path does not
look at the length at all before writing, and the SPNEGO path only
bounds the temporary buffer, not the copy into the response.

Build the challenge in the temporary buffer the SPNEGO path already
allocates, compare the final blob against the space that remains after
SecurityBufferOffset for both paths, and fail the request with -EINVAL
when it does not fit.

Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 36 ++++++++++++++++++++++++------------
 1 file changed, 24 insertions(+), 12 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index fe17d4061237..9cf2376e02d0 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2214,25 +2214,20 @@ static int ntlm_negotiate(struct ksmbd_work *work,
 	unsigned char *spnego_blob = NULL;
 	u16 spnego_blob_len;
 	char *neg_blob;
-	int sz, rc;
+	int avail, sz, rc;
 
 	ksmbd_debug(SMB, "negotiate phase\n");
 	rc = ksmbd_decode_ntlmssp_neg_blob(negblob, negblob_len, work->conn);
 	if (rc)
 		return rc;
 
-	sz = le16_to_cpu(rsp->SecurityBufferOffset);
-	chgblob = (struct challenge_message *)rsp->Buffer;
-	memset(chgblob, 0, sizeof(struct challenge_message));
-
-	if (!work->conn->use_spnego) {
-		sz = ksmbd_build_ntlmssp_challenge_blob(chgblob, work->conn);
-		if (sz < 0)
-			return -ENOMEM;
+	if (work->next_smb2_rsp_hdr_off +
+	    le16_to_cpu(rsp->SecurityBufferOffset) + 4 >=
+	    work->response_sz)
+		return -EINVAL;
 
-		rsp->SecurityBufferLength = cpu_to_le16(sz);
-		return 0;
-	}
+	avail = work->response_sz - work->next_smb2_rsp_hdr_off -
+		(le16_to_cpu(rsp->SecurityBufferOffset) + 4);
 
 	sz = sizeof(struct challenge_message);
 	sz += (strlen(ksmbd_netbios_name()) * 2 + 1 + 4) * 6;
@@ -2248,6 +2243,18 @@ static int ntlm_negotiate(struct ksmbd_work *work,
 		goto out;
 	}
 
+	if (!work->conn->use_spnego) {
+		if (sz > avail) {
+			rc = -EINVAL;
+			goto out;
+		}
+
+		memcpy(rsp->Buffer, neg_blob, sz);
+		rsp->SecurityBufferLength = cpu_to_le16(sz);
+		rc = 0;
+		goto out;
+	}
+
 	rc = build_spnego_ntlmssp_neg_blob(&spnego_blob, &spnego_blob_len,
 					   neg_blob, sz);
 	if (rc) {
@@ -2255,6 +2262,11 @@ static int ntlm_negotiate(struct ksmbd_work *work,
 		goto out;
 	}
 
+	if (spnego_blob_len > avail) {
+		rc = -EINVAL;
+		goto out;
+	}
+
 	memcpy(rsp->Buffer, spnego_blob, spnego_blob_len);
 	rsp->SecurityBufferLength = cpu_to_le16(spnego_blob_len);
 
-- 
2.56.1

