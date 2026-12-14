Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243842;
	b=RyCICQ91q2nW8u9Vn3K8W1ASVDsmUa2JLNWT+eLbJrAvOyL829lIsu8NfHmSl7cNXZDx
	 bRA3+T6IC9pszW5geEyHMJ/EVU57frRcX4SBpDp84afml14lflULF5V0qjEDTINaROq2F
	 slk0ORE1O9KynQ7YUMgWMUOUkM1hbfZ+9LHtgl2RadhEVO2Zm6KuIqgEU0ZpNwAiJdulk
	 6Fo4S6UsxF4Gtc+KdoNJdQmnQaV9UEE5yQqb1mGdh6rOfVsEEtWdqYERjwMKldzYUp4AR
	 8Kx95KQxINHy9ZfQRhKsojwrMWzV+6ulGzgPJ0DYOvk1oN9LRCztq344d+2Cp2qQbyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243842;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+ySdCu0B1IPip4DCnDSxRSwqRlRZn/DIorMSNhCEMO4=;
	b=t8msQmBMS+w/nQV/z79osnWWQp4b4xNDpQxZBIqzomHRj0oPePbiwwjizQIxf/fVle7m
	 AgqZ/aJwoErRzCfBLkDn/idl+UlDNSs890zuBsRYry6DnEImx6eSdbAbhs+KEvScDzOr4
	 XZ0lXFCcHPmck2C4rHAixewKfg8WGGmr0Yl7hQQ1UZpzjoFY00xHypSzR8zL7cVtdHgd0
	 uwM0ypuvBzFjrbyAomTg26s+9k7AdCMds9YaBfS0brwynEswB1uWLlq6szHowLRmr47x5
	 c9smcp2zY/zKS6XNuIFdKAh393o+1wZmEvVZkegiAk6ryZWMPcXGAuhvc4O91hSaBUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ficfY5y5;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4D59606A327
	for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 10:24:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4D59606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ficfY5y5
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc28257948so29802495e9.3
        for <linux-cifs@vger.kernel.org>; Mon, 14 Dec 2026 02:24:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243840; x=1797848640; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+ySdCu0B1IPip4DCnDSxRSwqRlRZn/DIorMSNhCEMO4=;
        b=ficfY5y5SLtuoVNd7yl37GU+Lbgg5YZK66PQviJG8r0wI8EBi8QY4lixR2/qF4GnBK
         MpE3j56kVBDn5qd4HRC8iwjPW5HGeXHSfAcfvu3pzlPQNc/MB3bFrLeTiOUgdwg9E+f5
         4Cpr1G6DFJNBidpYbu9Y58IquVMdvcp58THjSeCQBcy0vFs0Jop6Hz8DgTaSWdR+Xw+/
         EGIhzUcxqb/bDX02PdiyNusX5ESXPjUxKXfrkzmh099kSYodtV9LXo8FAcYTlYwW1+19
         qzZmYlOIH8bSXVnW3N6iuVSjNkbalKxpXV9UUri9x037wZGgYdykPvFKb+IzF7MgnRWP
         MVSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243840; x=1797848640;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+ySdCu0B1IPip4DCnDSxRSwqRlRZn/DIorMSNhCEMO4=;
        b=O+VdlHLf3C2Zb90yntIddTh2FWj2ofZePburRATR0VsCtiij5GDy9kIdoO2O+JtU42
         0JrcmiHc9W4ex7h2Sjuk3KGq38zomk8zp2iD0CkLoTVa/9M/LqP1dVXu1FHTTxCseTob
         WK3eX7q0UNDVUpx0nm5CVKig3baMANUr5auibHN4Nf9kxWXVGoA8Wwce8b+RuRUU6UrA
         gVbZJPQXfzveeCqZv52cm5lzaTMesG5xDjZLqepltjZyYJgIYnb2/ab8evtHmN6l3Inf
         LofFgwVXsvAhRjxP0CJTiKRfsmXPePy1A4qwamdnuLT5SxIv7QP0iAgAYRx2i2Kq+qWq
         Z2Kg==
X-Gm-Message-State: APuU4Z8zomeQzAMARKlEV+44mzT7ndqd3S7GNrNZmasmsgj/rkV9Z61E
	HdyGpZ2KgX/UfqHBXZ9v5NIYGoB0xX3qTdATnBRlgrnGA/lhdNjUTxNO08d3RjJg
X-Gm-Gg: AZFdTZfECfP4nSNYiv7tMo0ELVaPZzKuC57+npF9hfqlzM6Z/nktilRKLejiJdE9aqN
	O52QuKXatMtHgGkTOFrEatYlDQMGjrzV3nr+hBoZBO9U9d4jxMhT3aMbBnoleW1U93PFlcXD1je
	bxR17hlN16rLQwGDlmVmQz10K6rBmumOdZMrAphYNY0Y6pw3ANyrBhDrDFnfVypyP3sXJvzkp9A
	bRJist+MjZNDbte2xOJ9dcT6MICAqkLQxMfQkhS0mO9Ape0fePlmdz+snCEKHBemk11a22hxKCg
	WwCeSC4+9uXlD8Jwpobl+DYwh0psxHkuxVqJ80uWaM82gXVC1ZWKR1k+Ys9P5ko7en62rTb0bvt
	sT8zM2d5qtHv6vGqzih6qi9RJh9veIVu9CMNn21QXRD3hyHLrYg6VPh9HDKpPNR8sFpcsddS1Lc
	Ek946DTwLCcBfybxRbVLrZzqG3/6ct/UbEmocAh++fGEO60VoU9cPIHTkTnGy52VkAko64q8poO
	rQQQtHseOQKKeFYsc9uGV3Vq9mtGov+P9396dvwtp3s5wwYFTLMDftRsgRkviu4qR5KqlDWUaCs
	VZVBIZkCbFAL9sHfrqbrKrcbd5rzqBNvQjgRmfLid2iWsxeStOMv0VJBWtF3+Snv/ad48b0/Qvg
	6KD70
X-Received: by 2002:a05:600c:19c9:b0:4bd:812a:58d with SMTP id 5b1f17b1804b1-4bd82464e47mr41535235e9.8.1797243839899;
        Mon, 14 Dec 2026 02:23:59 -0800 (PST)
Received: from SurHub.localdomain ([196.188.113.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28ae4e83sm302308485e9.3.2026.12.14.02.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:23:59 -0800 (PST)
From: Abdifatah Suruur <suruurism@gmail.com>
To: linux-cifs@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>,
	Steve French <smfrench@gmail.com>,
	stable@vger.kernel.org,
	Abdifatah Suruur <suruurism@gmail.com>
Subject: [PATCH 2/3] smb: client: bound SMB1 TRANS2 data area in Unix symlink query
Date: Mon, 14 Dec 2026 13:23:51 +0300
Message-ID: <20261214102352.73068-2-suruurism@gmail.com>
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

CIFSSMBUnixQuerySymLink() trusts the TRANS2 DataOffset and DataCount
fields.  validate_t2() caps DataOffset at 1024 and requires
ParameterCount + DataCount to fit in BCC, but nothing checks that
DataOffset + DataCount stays inside the response that was actually
received.  cifs_strndup_from_utf16() then walks DataCount bytes from
DataOffset, so a malicious server can make it read up to ~850 bytes past
the cifs_request allocation.

Bound the data area against smbCalcSize(), as the POSIX lock path in the
same file already does.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Abdifatah Suruur <suruurism@gmail.com>
---
 fs/smb/client/cifssmb.c | 32 ++++++++++++++++++++------------
 1 file changed, 20 insertions(+), 12 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 2936b38de98f9..ccda0cefc1022 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -2954,20 +2954,28 @@ CIFSSMBUnixQuerySymLink(const unsigned int xid, struct cifs_tcon *tcon,
 		else {
 			bool is_unicode;
 			u16 count = le16_to_cpu(pSMBr->t2.DataCount);
+			u16 data_offset = le16_to_cpu(pSMBr->t2.DataOffset);
+			unsigned int rsp_len = smbCalcSize(&pSMBr->hdr);
 
-			data_start = ((char *) &pSMBr->hdr.Protocol) +
-					   le16_to_cpu(pSMBr->t2.DataOffset);
+			data_start = ((char *) &pSMBr->hdr.Protocol) + data_offset;
 
-			if (pSMBr->hdr.Flags2 & SMBFLG2_UNICODE)
-				is_unicode = true;
-			else
-				is_unicode = false;
-
-			/* BB FIXME investigate remapping reserved chars here */
-			*symlinkinfo = cifs_strndup_from_utf16(data_start,
-					count, is_unicode, nls_codepage);
-			if (!*symlinkinfo)
-				rc = -ENOMEM;
+			if (data_offset > rsp_len ||
+			    count > rsp_len - data_offset) {
+				cifs_dbg(VFS, "%s: data area offset %u count %u past response length %u\n",
+					 __func__, data_offset, count, rsp_len);
+				rc = -EINVAL;
+			} else {
+				if (pSMBr->hdr.Flags2 & SMBFLG2_UNICODE)
+					is_unicode = true;
+				else
+					is_unicode = false;
+
+				/* BB FIXME investigate remapping reserved chars here */
+				*symlinkinfo = cifs_strndup_from_utf16(data_start,
+						count, is_unicode, nls_codepage);
+				if (!*symlinkinfo)
+					rc = -ENOMEM;
+			}
 		}
 	}
 	cifs_buf_release(pSMB);
