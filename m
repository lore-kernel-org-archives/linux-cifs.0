Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401551;
	b=4hVQ3b9Ml0U0UBLglKniyVddrsNeoIpdJ1DHHV4paywI32zHWOZKMa+90D/lfK1gr2mo
	 k1cNcWbE/oFGDTXvdoy9o3jHclT3uH76Vzq4nTR2Gl56oO4+ZqJTiFgBizWk1OTJCUkjd
	 AjZBMPzmDa+qobHUD4VVdb8Wa/PJx49HpFpPLSlwNgi5jFZZ2Rl3Yx2ZDqqyHrDG4P9oO
	 OiruvSf5i+fxHeEf36w+eMcRzKPc6xb2tS6DvLRJWF2dY1ZBOZsXkeBrZJld2ZZaQv2g1
	 apq404HcJ94VpZNWFKfy8oOvscOlM+dEMyiLIYSAQgzuT/RJB1vWbQgP/a3FOAcrPBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wlq90X+17DcbByRBw5qUrzu3Gtz1iv99kx2EGknqVB4=;
	b=ZUjnXxbRBbWtxfaDydVHnz8Os1kkgSnTeqskN1pw+WQLlu5V/NS9IX6xyF4yFCThCnxE
	 LHfdIacsiaBuiJ2XKgE43qx/nWdFDTbq/6CMLve05sFpGvzlr08rl1Wjg5RPuSzkRu/y4
	 ealt5xjwQjO6Jpo5cdK4wmLXIgwMe4CXBYKauprYHx+JZYSdJCIFHfjCT5UHQp9O1uiH9
	 uWdAM0wDLz0ARyLycrh81iSRM/sn1GrxNS0RtTKAwnRjhSNf7SIA4e9HgmKYx4byalTWq
	 13jo4LQRRWObZTq/31mtUuNAZE8Rntvwa62yevJJX0HJncRHoxfrslfDMl0UCX+l7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPLLVnFp;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA64606A326
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 06:12:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8EA64606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IPLLVnFp
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55eb0cae896so13888471cf.3
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 22:12:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401549; x=1798006349; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wlq90X+17DcbByRBw5qUrzu3Gtz1iv99kx2EGknqVB4=;
        b=IPLLVnFpbPjplxXL61HPphk1K7ZuKIeFZ6iVoHwJyikxRpFL1yRLclvwy9ktTFlBOv
         dPVkXeAhtLmDDsisTNRgYxkENokq/5oJV0rq/smi3IjNmOg4Yp4kWsiH/kDqMDMVKF8x
         z/PXoS6mdBuTTlBkQtJo6O/GNDa9C1qOLcgeVbicgmPMtOypeMxCDAl9VlDJz2KNK9H/
         L4NxRpkSBIjg6Vz5O19NYj9KrF/ckvinoXMYELfqkUjCRaM9QdEgFuxrfT95cH6lmclh
         uxZXwwyDU5Fp6V5hRcdTAA5vVgz8Yik06oA2Qoc26z88oQ9WR61B9mWGm4/GbNlhvlmb
         vXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401549; x=1798006349;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlq90X+17DcbByRBw5qUrzu3Gtz1iv99kx2EGknqVB4=;
        b=W9nBJ5dQ1HP05sveG5+XZ8v1KtnGVT1SP2/63eDSL3jw3mg5LDAQ/G1ItcfnMYQNbd
         KSYqcwG0iiz2iKAdNPvwIUsmaewE+t8ajsOJDtnTZb73sFO7mwR0ZckGlD2LTQAVIYe/
         0D47pWnxmZchr2t1FVD4KtxB3N8X9AGhIEgSLvtJpKswd600D5v9Y+q4wJwM9FfUCL+i
         Lbq38E8fHhDaUqikDGu66Pgl4VBC23UPWcihGIa4iHejUJjfs8cTX4mDjZOFNbw6+GAH
         sHUnnCUijM/ggZznFd31CzHrmGUOsV0jeRd7q5LtkUq9gLqxCw9FKrO45k30z8BU/63V
         H4xA==
X-Forwarded-Encrypted: i=1; AL+hErHT7fmREKsVdyPjKfBpjps+b4zJHTPNfDlj9/fby3JQKobj0U3sgJREDAKeG+64Oc+iuCWwyloByG/t@vger.kernel.org
X-Gm-Message-State: AB4q+uF1RB+cd95k6rk6dfJ7tCiHqpE8Wfk3Nr4pVkubLDplMYConnUd
	YT1j72AdnC+n+ywNdTNoDMrnsVa/eduzq8X2mEp0pgyIuU0/LZq6Ruj80v0AaltokXY=
X-Gm-Gg: AZFdTZdIeY0O+wQe6rHdDnINvenTbJuUHCG6W8em7zROnqobK2u5Mn/FDoH8TTLaFaA
	ZzjKVbqm7uUxhvPgmJjGIZWVM56XFVbqGGNMdjX+55HyUWmnIS2m/gqZQOR1agBbm6Yfqfmnr7f
	1MyxJhXTYWIB9qBhK+pbuc5bM+h1X2cAsrwZvpCvgx6kXAquxPMuaj+nhfol2jph5+7+MBSx5lQ
	t0rU5yW5E2gpsrU0mab5+z9+JJrG0EiRoQzOvQMB6/CGO/CglXV0wgUwSJHUpAgjLAFmYfb7hCk
	YYckoqmCnQoKRk+h2VQg6lNX1TOPjxTlMSPZbB1Z5Q8gyD2atYyezvByxGn9iZpqx6CCw3ZVcB1
	uNimL89l2D2nmWvJOGYpdBkHxWdI1UGO4MP1J4/l2TTGRGwvxvKnlTMraiqqSIcmgCf7e1DfpVh
	BvpUZ9TqYnjfRBSnaOZwRKWEmm/8MFSoacsQaVRz+rlZ3AjWmK/UFYSLh1mLG1adJ4SKLo49UGp
	w5C0vK+MGrKAoFmG/5qOOLdrHR5nBGL7lbDTUXZ526BD5QIrAUwTD2Pq7j0ZTGDUU+G65M6o1gK
	fZA9wius+fec7fDKjvYX1+q9l+NjTtS8M1rDdqskKUXSj35OmPnN3hKn
X-Received: by 2002:a05:622a:5a18:b0:535:9686:b9e9 with SMTP id d75a77b69052e-5603fd763bamr18207681cf.11.1797401549479;
        Tue, 15 Dec 2026 22:12:29 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-5603e09dd98sm12333361cf.10.2026.12.15.22.12.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:12:29 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v4 1/3] smb: client: flush dirty pages on writable handle release
Date: Wed, 16 Dec 2026 01:10:41 -0500
Message-ID: <20261216061041.1316dd57245463b3@gmail.com>
In-Reply-To: <20261216061041.be6eb077c79257af@gmail.com>
References: <20261216061041.be6eb077c79257af@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dirty MAP_SHARED pages can be silently lost on munmap, process exit or
unmount when the writable file descriptor was closed earlier, because
later writeback finds no writable handle and fails with -EBADF. Start
writeback with filemap_flush() in cifs_close() while the writable handle
is still open and the mapping has dirty pages. Each submitted request
pins a writable handle in cifs_begin_writeback() until completion, so
cifs_close() does not wait for it. Using WB_SYNC_NONE avoids waiting on
writeback already in flight, with the known limit that dirty pages can
still be lost when another writeback holds the inode writeback lock or a
folio is already under writeback.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org # 6.10.x: 1d1981b7910c: smb: client: fail writeback sends and reopens fast when the server is gone
Cc: stable@vger.kernel.org # 6.10.x
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/file.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 2cc54cc15..3c35f2f97 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1990,6 +1990,14 @@ int cifs_close(struct inode *inode, struct file *file)
 	struct cifs_deferred_close *dclose;
 	struct cifs_tcon *tcon;
 
+	/*
+	 * Start best-effort writeback while a writable handle is still open;
+	 * each submitted request pins its own handle until completion.
+	 */
+	if (file->private_data && (file->f_mode & FMODE_WRITE) &&
+	    mapping_tagged(inode->i_mapping, PAGECACHE_TAG_DIRTY))
+		filemap_flush(inode->i_mapping);
+
 	cifs_fscache_unuse_inode_cookie(inode, file->f_mode & FMODE_WRITE);
 
 	if (file->private_data != NULL) {
-- 
2.53.0
