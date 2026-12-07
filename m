Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796629537;
	b=tydpalSGY8GK6poxkszEZxh5uD1qOgsXbIjunLGrjoZyA8bxbqQX1ezCw6KYtfoHZOSj
	 Ytx8Tq1tBa8jWZm1oniDuTfcvIyJzZGkw08Fyd9mXT8RxQVrrD5TrLrStmFjuG9aRdKNC
	 PQb2wgwF0nltdUua5sXjzXpTKm12WN2HfdI2qKgmUQjbK32ssZDNv5OIy+XX5fUosva1a
	 AsvcBw1YOJikHWhRCxTajAx56eEwNekG1/7W1nGaY1X/W8xPGCvNluwJ4LfT/kmT8LRp5
	 s+5B15IlsKvnbuAiaXvWCYlO8VzAcIUdpVHk3rXcKQAX14QI0PtaTJLnUPTeuIjqTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796629537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=KVvYFdgkgVqx+8qyRoE5LpdGLXOVUk/KqKFql2pocnY=;
	b=NBuJdMIX24Mj31E0IN8vi7BCXUx+d6k6ED4fZ3wIViXdSnKqxIGTwqEucFF3ZO57+bMB
	 lM+IWakbHtiJH5NnRofzetQbdDsA8lz2Guz+DPDy89Nbxf13Y3WxRR9n7C39SppR3vGRT
	 pePgBFWJlLhkryjV0rY8UEKOkyoQSWkuspHVwNra373fSq3jJ8q0/cTrh/ddRgUPkAVBN
	 DP2o6sPx3UXB8YfISgniVxdMz+g5MzJmt97mYvYjNhgeBEYE342ti+gnIWy2XZ+WheHtN
	 LOCseVofyubWX3geMMSIn//RlvhAnoOsiiv3zSrISr1iBXQZPFqgqwQu6ibFfP6wEOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="mQ7KOnI/";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A7F6606A32D
	for <linux-cifs@vger.kernel.org>; Mon,  7 Dec 2026 07:45:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A7F6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mQ7KOnI/
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4a35ac4475dso19160385e9.2
        for <linux-cifs@vger.kernel.org>; Sun, 06 Dec 2026 23:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796629535; x=1797234335; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KVvYFdgkgVqx+8qyRoE5LpdGLXOVUk/KqKFql2pocnY=;
        b=mQ7KOnI/ermDxMS117u+uyMNiP5vKz202NOyLWmmpfCxv4kLLdQ3gXNxHy2h9SEN/I
         JE4g/XcHvoJEVbQlTE9ZLzrBUSCDSs8jLY8bvfynZ3o9gq9qUqc9CraY8LTdBixYesIn
         KQ/ZBT5eGELwO2r/pZYS3ccHgdeXqFBRpSsGhFJJMI53IdTNoIvLXMlGGRMtxSgyAAJ4
         2xDnoAoePf9VJ90ZqUIVsjS0aKKN3YFSKmQTphwYk2h8G+isLrz+gY+C0OQrxJ+Z8uZM
         xjNdlS1KStBoUxCqpbFKo/Wpc06QQNC4kTtDaM0zd2xlUm8K7pQBbmE9t02LYgnLngYw
         uQmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796629535; x=1797234335;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KVvYFdgkgVqx+8qyRoE5LpdGLXOVUk/KqKFql2pocnY=;
        b=tHFmOhpaETzKrr3a22+i5zaKCgEB7rFBwxfFwmqQ6Lw8bg6dPtddH/V5DPSkXVxcl1
         wf4vYkjX1/m0VJwKLL0YTi3cLTtXN4VuZJTpVWQzp8bY5FWCapGrFLKdfs0f8hQ/UVBL
         G9WdvB5eINGNZ4oBAAPg0LsR/Coyut6TZdKRackggZ2OUOEBjuGnmTulu45Sd6vHj/jy
         fL+l+kD+sKJR0LVipKEMqPaGau6/0XgnM4X0tz7IzOnP4H+kiIWnk2ghNtV/fYD2e3w3
         zjy5aCWGF0R5BslpmNYnPaQ6p8IWvx3cDHuYYdbpPcmFeqUBMSvezPfHL/oRVT91mnIO
         0qZg==
X-Forwarded-Encrypted: i=1; AL+hErEIUlMQRJvUPhIsqG8PRuiSmouPtHGvm0l32wCMbxlVsW6LNdljNolPgusUOkxOsfzqYpaXn3LdKTWM@vger.kernel.org
X-Gm-Message-State: APuU4Z//8kgijS7W0rpsFdfMHX8b0Q3PXODTjeTygB8nNyE1FUiBR3aB
	bjttwnN4xY699QmshSrNOme+dsFMpdmU36RUEegkaTPFnDb3Zjfryy2Q
X-Gm-Gg: AZFdTZf4SpgsCklUtRZyZNNyTG+X7zBIZcPG3Y2fcan6RouwdhJhjqBvF1AsP+8Vcke
	D7ARr1IXvFZ3kPtUV+iwOQ1uOH8MdcGBsG72QtZArUNqG0tRKO7ugU5KRW56QtVGGDEPkPCcqcU
	qB1wTVL2bVBsWhCIODrJ5ctopWPbezHRPgUvr8kD15V3U037C9lKGcAodOO5lzYd3RdwL9fcaT+
	/Lh0OlDYYPe0ArUhr6TPOtCFd56UCflYVjQ5vtRugXHBJXZBCFaXUbQnOJn6Bw8prH4U3KatXSX
	9lQSKkyGHEV4l7s4r1ebb2MzC6rRRiZya/ulcd1PdeR4PCDGiPe+4h5SEocb6bjAPcwQ9xrCzMw
	oX7KKOWKDj8gZkK6MKODU1H4opccvxUk6zZ0uRqe8IfWXzkFabtTvSz/ZFUyUKGFETDWfbYZf4Q
	mOB7m+d8p5giTJcv/e8U7vgx6oYzwVtQAJxYuPVqktFrOzn4CAkNZetSTztAhSQ6hB6JJVusRZJ
	EHxLjlYTrIjno08tWtHMCp1nW4gdfBmLhV1Pau53Bq+pQjP6XXIV+DFRQu40nr3Qte+wkVkKzL5
	C4QoUJn+08EW4X7EL5/vf4i+W59soGqahB7M/aPrABjiwp22Z3wA5UvHIdrDAlTCupI+I0F/Cuj
	nDhKWtw==
X-Received: by 2002:a05:600c:19d0:b0:4bb:a9f7:681 with SMTP id 5b1f17b1804b1-4bbeb6fce55mr183713585e9.3.1796629535343;
        Sun, 06 Dec 2026 23:45:35 -0800 (PST)
Received: from SurHub.localdomain ([102.213.68.141])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe003108asm351131995e9.1.2026.12.06.23.45.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:45:35 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>
Cc: Steve French <smfrench@gmail.com>, linux-cifs@vger.kernel.org,
 stable@vger.kernel.org
Subject: [PATCH v2] smb: client: reject oversized SMB1 SET_SECURITY_DESC data
Date: Mon, 07 Dec 2026 10:24:18 +0300
Message-ID: <20261207102418.22837-2-suruurism@gmail.com>
In-Reply-To: <0123330912f899e2f60ea647d767880d@manguebit.org>
References: <20261118125249.25375-1-suruurism@gmail.com>
 <0123330912f899e2f60ea647d767880d@manguebit.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit

smb: client: reject oversized SMB1 SET_SECURITY_DESC data

CIFSSMBSetCIFSACL() copies acllen bytes into the single cifs_buf_get()
request buffer at data_offset without checking that the data fits.  The
request object is CIFSMaxBufSize + MAX_SMB2_HDR_SIZE bytes, while
SendReceive() only accepts frames up to CIFSMaxBufSize +
MAX_CIFS_HDR_SIZE.  Since the ACL starts at data_offset (equal to
MAX_CIFS_HDR_SIZE), at most CIFSMaxBufSize bytes can be appended.  A
malicious server can return a security descriptor whose rewritten ACL is
larger, and a chmod()/chown() on a cifsacl mount over SMB1 then either
overruns the request object or fails late in SendReceive() with -EIO.
A userspace setxattr() can also supply such a descriptor directly.

The SMB1 ByteCount field is only 16 bits and covers the 3-byte pad, the
8-byte parameter block and the ACL data, so also reject data that would
wrap it.  Keep data_count 32-bit while doing so; the descriptor length
and the on-wire DataCount are both 32-bit, and truncating it to 16 bits
would reintroduce the overflow through a different path.

Reject data that cannot fit before the memcpy().

This is the legacy SMB1 counterpart of the SMB2_set_info_init() bound
check.

Fixes: 97837582bc1e ("[CIFS] Allow setting mode via cifs acl")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>

---
Paulo, I checked sashiko's review; v2 uses the SMB1 frame limit,
bounds the 16-bit ByteCount field, keeps data_count 32-bit, and
corrects the Fixes tag.

Changes in v2:
- Bound the ACL to CIFSMaxBufSize, matching SendReceive()'s
  CIFSMaxBufSize + MAX_CIFS_HDR_SIZE frame limit (sashiko).
- Reject acllen that would overflow the 16-bit ByteCount field
  (sashiko).
- Keep data_count 32-bit to avoid truncation (sashiko).
- Correct the Fixes tag to 97837582bc1e, which introduced
  CIFSSMBSetCIFSACL() (sashiko).

 fs/smb/client/cifssmb.c | 16 ++++++++++++++--
 1 file changed, 14 insertions, 2 deletions

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3946,7 +3946,8 @@
 CIFSSMBSetCIFSACL(const unsigned int xid, struct cifs_tcon *tcon, __u16 fid,
 			struct smb_ntsd *pntsd, __u32 acllen, int aclflag)
 {
-	__u16 byte_count, param_count, data_count, param_offset, data_offset;
+	__u16 byte_count, param_count, param_offset, data_offset;
+	__u32 data_count;
 	int rc = 0;
 	int bytes_returned = 0;
 	SET_SEC_DESC_REQ *pSMB = NULL;
@@ -3964,10 +3965,21 @@
 
 	param_count = 8;
 	param_offset = offsetof(struct smb_com_transaction_ssec_req, Fid);
-	data_count = acllen;
 	data_offset = param_offset + param_count;
 	byte_count = 3 /* pad */  + param_count;
 
+	/*
+	 * SendReceive() limits an SMB1 frame to CIFSMaxBufSize +
+	 * MAX_CIFS_HDR_SIZE bytes, and the ACL starts at data_offset,
+	 * which is MAX_CIFS_HDR_SIZE.  ByteCount is a 16-bit field, so
+	 * the data must fit in both limits.
+	 */
+	if (acllen > CIFSMaxBufSize || acllen > U16_MAX - byte_count) {
+		cifs_buf_release(pSMB);
+		return -EINVAL;
+	}
+
+	data_count = acllen;
 	pSMB->DataCount = cpu_to_le32(data_count);
 	pSMB->TotalDataCount = pSMB->DataCount;
 	pSMB->MaxParameterCount = cpu_to_le32(4);
