Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243843;
	b=HfXHxEhCipd9nklUcx/WGvo5UYl9sGRN2tGR3UcdG7BhKiTgYPyvafO6SFuKjA43lTYN
	 I3FkkQv5UOvc/+igCnXbZqH/G/CsmnZECQt+84WIxVd9XQeWi3rJbG4SbcDILmenq3lXV
	 FDwH0NJeN6if3HWP6I8sjHqOYUX7Hr2FciywmwyRMLOb3JkvzQ/rr2/KSxxg0KkpwCGYf
	 tNBt+uQkdRkUQtl23mIaOBYuypYHEEpfQ7s5XcX94m7P/Q07oG02C6aWPdUBpDIxT5n/g
	 7Z8NI1zJIT0KUzsI8SkFvVb/o0SZcL8UZJxGZMQ4mUN8i0KFK2tYpSbVdPcQxw6WCXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243843;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TW6aHgKky4877fZ2FBAhfeNhRtevBELZJowjfTQOwkk=;
	b=IVOKpQMdW0/qXRmhjL8z34jgoqDDL7vjH09R5VgbenKIXnKZPNxzqhA1henkH1AkVgKO
	 WuGBmqfOmc7z/HrdGANPboPaHvOG3Ui8HkOlwh+HFmfC43Av3Tfu/swASLTsXwsnINeU2
	 XAOvSaNU6U8gCSI8G9IJGpIL2pI3NXQkMmgxb8rehcGuHY3Qt99PfjctYOK0P9xu+UZJg
	 ZEXQZUkhfVzwTG1FcXFBeDU/AOJqazCESaDI60odSMVZK3FJJEfw86CPEcgKT5IyAqXbB
	 LEF6OFFTHYPdhFHJflY6hFraIuHslysnmnkUFK/RvtdikBGuZ7mF9ilsFGQnhMV4QJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZnzxB1m;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86295606A327
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 10:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86295606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AZnzxB1m
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc3442ac14so13132685e9.0
        for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 02:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243842; x=1797848642; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TW6aHgKky4877fZ2FBAhfeNhRtevBELZJowjfTQOwkk=;
        b=AZnzxB1m2GxDHd9KLqrrugzXAxWrapxWwzr4UH+PmhhYaP/o8Nry8GkTHvsU/m8M2w
         llUZF5mmFzc3LYwU6WK0E/LxxKmtgcIqJ5k+mFwdnI19hZEotJr+qgfhxVvN8kmxZVMw
         tvyIcQAZEyuM/QWIwOdpJUR4i8jNCTdMTwO1zaWepGK+KAbSn8LEzCpUibbvrf/WBE2Q
         v0p38Fb4rgvEz/8krXe4m2hBcpYjBT1XXXhozkXDz1pJp6ZwuZV6NbELbzOXw4EQb1Gb
         arcf1kzDBRek4my3Ekis6jxhBDrV2wEyziW0X/4BGTkXlp/pdb0FuUsWFSz9N46azomA
         02LA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243842; x=1797848642;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TW6aHgKky4877fZ2FBAhfeNhRtevBELZJowjfTQOwkk=;
        b=RdP8yDGcMcHzEw1b1mET2UC+j9gW23+vZ6fvo7BhEn1M7e3rVcDZwtvZTKmeruLKYQ
         GZBy8TlUqasxFavxB8E3y7SAfMeyvS76enOpZpHkWzQepBOot1SRkb3I1NxkFUjMRorZ
         /eNavo75IDY9aRT39IkdCohxrMqE4872l9QU/XiiRrYx1ebnCAa0co55NlJKJCKGMuqX
         m2qum9ozT3ld8lyWfYPygqQ4twfuZdiXbGfwEILa0NJlwYJjKlJNDIbfl0/gTMIeOuAn
         UHZKbRv5MLPlCOIuPTGicgnWhSCqIH80XpdRkbHc/RPq9ybd2XhQcbZPy6j+e+J0W4QH
         hXCA==
X-Gm-Message-State: APuU4Z9W7XJh71bJQdiRrE710TI3g2ql1BrDKWP0DL5nDy9dqb9iyZW/
	Bsj9oyPQ01qiutHddPFotFn6flrBF5dyfobGFgi8SNMNESe8yz59m0GELn20FjDX
X-Gm-Gg: AZFdTZdzykjW9/BMdqg6UZHTlREsU5+zO7U5qELB3lVNGz71Wox+8xK8qbaDWcNClSJ
	EGZw7c7qgfmWK/m2bzctcKr9YmI2kcoMF7hR7SLDhDcgGYxaaPhNesk4x0+tf/ZaXhWK8Vgjs1Z
	Cyw+8LfPedwL+kf1zopau0bOpwCxW35CuvXrrsn/SHjRrsk0fCnUx5M1ZYGvuP5HLfA3KjOVg7Z
	s20KrhNZ9F3gbS9zvdeXi3ARoly8GuIgb/gFc3YtdlWyPj2Oz3jmW40Xiv1ljEa58pNCtdNMLML
	106kLLTdeSq+3sq6kPQ4pgNuF6FV1xly1bQZR/lntXzj9NtEGb+KMwxieI5i7lg0/YSfArd/ecU
	Jbz3tggbqfcHl4IlWX5rRGfqDXco8V8dfLXwiyDszqTmFlZa3sgkCZ1pA94b+RPFaQt+P85jmki
	4lKQnonDa0dxs9b2ohvEX2UJ14sR4jr48AkmQELDrvfSzkB71c75lv8vSvKMwCXQ/W564zrOi4n
	FC3nx+ZbksLy6BnswK7lFh2LB8EGKnP3C6N1sRDlqPDhv0TOyw/uix8qlIpaE/RZ1VLvmdvFId/
	2H6dFyyqN8sNTpDeI3D/Hzy4HhLWC8aTODmAaazfi4NlnRZj4IJ0VotjLjuV13xo0bUf0I7bwW+
	kG97E
X-Received: by 2002:a05:600c:468a:b0:4bc:2ae7:6dad with SMTP id 5b1f17b1804b1-4bc34d7c74fmr116530365e9.23.1797243841883;
        Mon, 14 Dec 2026 02:24:01 -0800 (PST)
Received: from SurHub.localdomain ([196.188.113.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm302308485e9.3.2026.12.14.02.24.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:24:01 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: linux-cifs@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>,
	Steve French <smfrench@gmail.com>,
	stable@vger.kernel.org,
	Abdifatah Suruur <suruurism@gmail.com>
Subject: [PATCH 3/3] smb: client: bound SMB1 TRANS2 data area in POSIX ACL query
Date: Mon, 14 Dec 2026 13:23:52 +0300
Message-ID: <20261214102352.73068-3-suruurism@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214102352.73068-1-suruurism@gmail.com>
References: <20261214102352.73068-1-suruurism@gmail.com>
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

cifs_do_get_acl() passes the TRANS2 DataCount and DataOffset fields
straight to cifs_to_posix_acl().  validate_t2() caps DataOffset at 1024
and requires ParameterCount + DataCount to fit in BCC, but does not
check that DataOffset + DataCount stays inside the received response.
The ACL parser reads up to DataCount bytes from DataOffset, so a
malicious server can make it read up to ~850 bytes past the cifs_request
allocation and leak heap contents through the returned POSIX ACL.

Bound the data area against smbCalcSize(), as the POSIX lock path in the
same file already does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
---
 fs/smb/client/cifssmb.c | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index ccda0cefc1022..5c6e3d81210b5 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3546,9 +3546,18 @@ int cifs_do_get_acl(const unsigned int xid, struct cifs_tcon *tcon,
 		else {
 			__u16 data_offset = le16_to_cpu(pSMBr->t2.DataOffset);
 			__u16 count = le16_to_cpu(pSMBr->t2.DataCount);
-			rc = cifs_to_posix_acl(acl,
-				(char *)&pSMBr->hdr.Protocol+data_offset,
-				acl_type, count);
+			unsigned int rsp_len = smbCalcSize(&pSMBr->hdr);
+
+			if (data_offset > rsp_len ||
+			    count > rsp_len - data_offset) {
+				cifs_dbg(VFS, "%s: data area offset %u count %u past response length %u\n",
+					 __func__, data_offset, count, rsp_len);
+				rc = -EINVAL;
+			} else {
+				rc = cifs_to_posix_acl(acl,
+					(char *)&pSMBr->hdr.Protocol+data_offset,
+					acl_type, count);
+			}
 		}
 	}
 	cifs_buf_release(pSMB);
