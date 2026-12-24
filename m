Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798137630;
	b=ATMWE8uH1zKLPumduTFObcOFVPRhYn1nMNHtyhCHezjU09TTGjQm6BAMo4a+uMAZRVYL
	 0+XODrRM9c5UAfzW9m+ZWBM2/gQ9ze8AWIdsNQbVqs6gQLEi/WWdEnQkbMF5SRtWEjzbb
	 4XOU9tAljrEnuRNHFziPlRsBBmu0rJ32ditumdbM0rj9KP0s7TnXjB9481fsSVTz4FBSx
	 Ce6JlnBa36UJ0cq9FeaFLXUYAUX2WhKV287LaOgzj84CVrRAXguTpGa3Ccfb1Gj9PCNCd
	 wCbLLpPp5eQmhicZhbrDJx6IQoXbqCmnondgey3qZl+lLCqvfvNP83BvTrhdalQWF1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798137630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2omSp79LU/Sfjg1Su9nynBoZCzwbKvo80x+/I8+SdHM=;
	b=lj3CJpizmSoZFct4cNQ5d1F/ZMGsknqGOKS9lNFXEXxYUhT8RpVHo6kKI+V2ZkpK8jiS
	 hLxgjmZJDYDxhGEHYFzU76r3eWAv4pP8i3x3U8il+qPR3R1puS22q+DOoxhaASXiJLDXi
	 2lLI5MoIFP3iUSgTnMDggxUV7GIlYNtSnVuSbMO6zp0VBQt5Z2Dv/gqPqqxCUMGmFQo7P
	 /GaHRHK5cLQkEdZiS5G0063UhvIehbQrHKQqLxCIiJzGEG/TOreYPFSA7XLRzz701v5m8
	 XI8yWRH/+dQt8/dWa+DN5udqDSUlx9GHseg1yOH8vC/A95CZOtyScfXCpquuEg+RvUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=opensec.in;
	spf=pass smtp.mailfrom=opensec.in;
	dkim=pass header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cOl9zLXz;
	arc=none smtp.remote-ip=209.85.210.52
Received: from mail-ot1-f52.google.com (mail-ot1-f52.google.com [209.85.210.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C20606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 18:40:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C20606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=opensec.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=opensec.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=opensec-in.20260707.gappssmtp.com header.i=@opensec-in.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cOl9zLXz
Received: by mail-ot1-f52.google.com with SMTP id 46e09a7af769-866bde3393eso342637a34.0
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 10:40:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=opensec-in.20260707.gappssmtp.com; s=20260707; t=1798137628; x=1798742428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2omSp79LU/Sfjg1Su9nynBoZCzwbKvo80x+/I8+SdHM=;
        b=cOl9zLXzdceLPUbKBbz44bpNtqJgeaLvRY3OGYmLTDRVzIV6Wu+S9W5c5PXgeOeGll
         L/GhW093T/3Jle4ZS/CyAKRTA7xorl2P2Q3y6JGI9G+YnqlpRQktMfzTpsmTwJH4yisi
         hhbT7CgrYOPEO4lXRVYL4vUC0vgeNqcglVznStYNMTLHaQh/9GRgT4VdZr6R/QGrPgwS
         FxyxqMz+/cFVXom8GyJv0A6bcwWEiHw22kwZl85sYna3T2EIdKyv07p8L+2QxcPh6E0F
         wiJYsq0fUqA2NnrVzIf4DmZgxJ3NVz+9ies9rszuzutkUXaiH2vfLIjFmUYKVxyBwcdB
         vxQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798137628; x=1798742428;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2omSp79LU/Sfjg1Su9nynBoZCzwbKvo80x+/I8+SdHM=;
        b=FZbSpVlB2oUH09F6LAhVxRMWpVnXExihhSRJtnVVsJ4oEEc/0GjQevP7fcS6IhWXVN
         uB7L2LKmMG87DlR1JAUQn9TYIy+X1IyqdFrYT1y8xLEAoznbLRIhcOoSPHH56QQOi3s2
         zJPmrkF5d8JZELiChOufHVpbGTGxc2bwDbyjM9WXfqfrCzv2WzS9FBJwpioQIf30WiVY
         wkYPOObGCqNwgjCLqCJMwtBAkY/lvNOiZLgjYyTuqvJ7R9D0s5QeJaG2NGjPIj/ZAcdR
         LVToTlUgaUvH81gqcbBGpm1dTtAs9Z3mcCTKJwTwePLVWZoXk18qyK0z3+1UafAGAGP4
         Vu8g==
X-Forwarded-Encrypted: i=1; AL+hErHLFrJYSR4HsA5c/uxrkVYyOmal2/6HcRXqSHB6zRkTglj58aohmz9bov6vM97MwOtTMz6R0RCRlqqM@vger.kernel.org
X-Gm-Message-State: AB4q+uHeHLffttN+IqZ4cG19Bmud9nNRwLGT4XCFMYyChIJUyWG9jPLl
	fEKWWHtag8XrnGdfWzrk57EHoRMxElQIXCvw6WIkAhCr/AG0lIoXEksnSzUdoNhIyyZI
X-Gm-Gg: AZFdTZfdyRVSnfVsIykr+heHCTXp63kPQQqU61KrwMwu7purMm+Jekx7M0Lztw89KaM
	E78yBSKPHnnSXz9mvBUchZ7x4JG5ADlls0qSV3lTiepV2FtrLX9FCAfr5alMiK2lCJCb644ZTJ3
	v8RGC6U7FZ+ENI2Prx8PZ+70TXFelWU439KJpoCE0fjz19qgBJ45eAjgLZz/AfLomaeVn3AI5/q
	5FAhy1ADG7iI/AW+vfo10ypqG7Sk9iINUB6RC3VaumDYakQHdzUKkNo2x8J5wDQO27HXocmu6zN
	JfjpE0ozxzjR2AnBSgvwz3MctltlVXS8c3ReqRpqIoNuyW2DCMtAMoFgVIRq3UaIZHXhxQ3/yGL
	OoeS+Z+5U71jXeoFK8qpAu7DdZABy9RvKEmb/vcAO/XQhUBkfhLu5yGC4T9a4dxFtkI6SEQh60m
	5BPKBQlvZWMwI/9WI9q5TJlZxwUgcmmz7ZAMX8tcJGEU7aUaOdh19hXDeIhsR8ZwITTJMPoZuB4
	SRs6KeBQs5FnHg/jJzZfA3tyu40iE9KMnLHyZ2a7SQzkXF1CaFUfFu7KS6TMhp1hJ4r8i0x0YWr
	gbpXnwASkrLtOWrZ7/8vY3uNcrt+vh157wIPLfR2F+P4OAd57rZAzancc8BnLXvzbYQSk9L1rrH
	vlsgx84W5Hp5P3GcR
X-Received: by 2002:a05:6830:2b12:b0:85c:4897:f2ff with SMTP id 46e09a7af769-866840406a3mr8655074a34.25.1798137628431;
        Thu, 24 Dec 2026 10:40:28 -0800 (PST)
Received: from m66706.contaboserver.net (m66706.contaboserver.net. [207.244.246.6])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d200eb5sm17982314a34.20.2026.12.24.10.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 10:40:26 -0800 (PST)
From: "Kushal Khemka (OpenSec)" <security@opensec.in>
To: pc@manguebit.org,
	linux-cifs@vger.kernel.org
Cc: linkinjeon@kernel.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	dhowells@redhat.com,
	samba-technical@lists.samba.org,
	"Kushal Khemka (OpenSec)" <security@opensec.in>,
	stable@vger.kernel.org
Subject: [PATCH] smb: client: check the length of RDMA read responses
Date: Thu, 24 Dec 2026 12:40:22 -0600
Message-ID: <20261224184022.251474-1-security@opensec.in>
X-Mailer: git-send-email 2.53.0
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

On an SMB Direct mount, the client believes any length that the server
puts into a read response, even if it is larger than the request.

For a read done with an MR, cifs_readv_receive() takes the length from
the DataRemaining field. The bounds check that follows only covers data
inside the response itself, so the length is added to the subrequest
unchecked. netfs then marks folios as read that belong to later
requests, although those requests are still in flight.

These folios can be dropped from the page cache and reused while the
server can still write to them by RDMA. The false length can also crash
netfs_read_collection_worker() when it retries a read.

Fail the read if the server reports more data than was asked for.

Reproduced with an unmodified client on mainline, over software RDMA
(rxe), against a ksmbd server changed to send a false length. Data from
the server ended up in 512 private pages of another process on the
client. In a second test, with rsize=65536 and rasize=16777216, the
client hit a general protection fault in iov_iter_revert().

With this patch, both reads fail with an I/O error, no private page
changes and there is no crash. A normal file still reads correctly. It
was not tested on RDMA hardware.

Fixes: 74dcf418fe34 ("CIFS: SMBD: Read correct returned data length for RDMA write (SMB read) I/O")
Cc: stable@vger.kernel.org
Signed-off-by: Kushal Khemka (OpenSec) <security@opensec.in>
---
 fs/smb/client/transport.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index ea1f4fe42..c47a15292 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -1347,6 +1347,13 @@ cifs_readv_receive(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 	use_rdma_mr = rdata->mr;
 #endif
 	data_len = server->ops->read_data_length(buf, use_rdma_mr);
+	if (use_rdma_mr &&
+	    data_len > rdata->subreq.len - rdata->subreq.transferred) {
+		/* more than we asked the server to write */
+		rdata->result = smb_EIO2(smb_eio_trace_read_rsp_malformed,
+					 data_len, rdata->subreq.len);
+		return cifs_readv_discard(server, mid);
+	}
 	if (!use_rdma_mr) {
 		if (check_add_overflow(data_offset, data_len, &end_off) ||
 		    end_off > buflen) {

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.53.0

