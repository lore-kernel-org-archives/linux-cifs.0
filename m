Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810602;
	b=5NOP5+Y7spbfuutBkZLnXbJpcOPTl62gl6o0BnuNe/uzsNGgUkuUGBWmXhbpWbG3lqBS
	 jXfL+8dUmDffIbq6sPDfNdk8klOKGOaC2vUOSkqneyHz8PvFQrTLju5twBIbCjVCYg7CA
	 uHhnYgVojTwELCXi92R1UOPELMq1CEJMAMiuTkZVk/PMamPvcvZdxQUFZCwGA7N3NQ71B
	 xuh0krThYVkUgnGSd/nGEh6qFoR4cbfd0jLXg89RmiGri9THDO1LNtRvLqaR1iCATXao+
	 QpCnarWbOyQalboKfqI/NGjAOOUhq5opSKamX52adCrc2a6FMRdDPO4CxC0F1EE43Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810602;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=rYWeoN6J02EKxtq1LPFF/u/LF4Ij4FUPDakT6sdJGyM=;
	b=MqsY6Ha/E944zmBFcBO36WFZfzj55yq49mGEJQUAxKlDLl6gTH+F1TwvlSl0RgyoQNmt
	 7QBmgx+P7axGeZGAPylldo2k+vnUhFppTwLVXh2is4onbQyBccagmOzgWJtfkndY+yWkY
	 gG2WYwacBGr3p98B/AYXABHk/jeLmpbT17zev2pWq09yVT4IRuKN5xwQlbIZCGofzz0OJ
	 rPwLLKNezdLjiWASJym+gGLSwDVKu2TcopssbdyL9uGmwzZ+JqD1om2UGARxHsvBvvo3o
	 5tp7gT3cjAFDsDnj7XUdZO6BhDjD6UEM+F+sZ8nSMDWxLyIK9iRClbicny7FZMX7aWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=126.com;
	spf=pass smtp.mailfrom=126.com;
	dkim=pass header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=E7YhZPC8;
	arc=none smtp.remote-ip=220.197.31.8
Received: from m16.mail.126.com (m16.mail.126.com [220.197.31.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25297606A31F
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 13:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25297606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=126.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=126.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=126.com header.i=@126.com header.a=rsa-sha256 header.s=s110527 header.b=E7YhZPC8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=126.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=rY
	WeoN6J02EKxtq1LPFF/u/LF4Ij4FUPDakT6sdJGyM=; b=E7YhZPC8a3GjDkfUEu
	OmrrBggsk3u5+DI47MCGTwdaFRw4OCe6y0hL2kezTvDqC/l2B6V83Gn4vNAnN6fr
	4FLxO+hP4gqXJZlb7f9Ddhnvn5Cp790OM59Nr7HwV6p66kmrQcEzEthfDAQo9Fy9
	QG6THS+ZTsNSK2mgSt1P9U7nA=
Received: from pbo.. (unknown [])
	by gzga-smtp-mtada-g0-1 (Coremail) with SMTP id _____wD3P4GkqzdrvKKgFQ--.60480S2;
	Fri, 01 Jan 2027 21:35:32 +0800 (CST)
From: Zizhen Liu <pointerliu@126.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH] smb: client: size smb2_compound_vars.io_iov for the padding iov
Date: Fri,  1 Jan 2027 21:35:32 +0800
Message-Id: <20270101133532.3268532-1-pointerliu@126.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wD3P4GkqzdrvKKgFQ--.60480S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF48WryDAFWxJF4rKw1UGFg_yoW8uFW5pF
	W5KFyUCr98Jw43W3s0yayfuw40q3yjkF9akF42g3sFkFW8AF48A3WUK3W3AFy7C3yxur17
	Xr1q934Yg3W0vrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U_3ktUUUUU=
X-CM-SenderInfo: hsrl035huox3a6rslhhfrp/xtbBlwS8RGs3q6QT0gAA35

In struct smb2_compound_vars, io_iov[] should be sized to hold the
SMB2_IOCTL request header, input data payload, and the 8-byte alignment
padding iovec appended by smb2_set_next_command() for non-last,
non-encrypted compound requests.

Currently, SMB2_IOCTL_IOV_SIZE is 2. For an SMB2_IOCTL request carrying
non-8-byte-aligned input data (such as SMB2_OP_SET_REPARSE or
PASSTHRU_FSCTL), SMB2_ioctl_init() uses two iovecs (rq_nvec == 2), so
smb2_set_next_command() writes the alignment padding iovec to
vars->io_iov[2].

That write overflows vars->io_iov[] and overwrites the adjacent
vars->si_iov[0] member inside struct smb2_compound_vars, matching the
intra-struct array bounds bug fixed for qi_iov in commit 740619915257
("smb: client: size smb2_compound_vars.qi_iov for the padding iov").

That write stays within struct smb2_compound_vars and si_iov is unused
on the ioctl compound paths, so it is harmless today, but it relies on
field ordering and would corrupt a live member if that changed.

Increase SMB2_IOCTL_IOV_SIZE to 3 so the alignment padding iovec has its
own slot.

Discovered by an LLM-driven Linux kernel vulnerability discovery tool
developed for academic research.

Fixes: 72c419d9b073 ("cifs: fix smb3_zero_range so it can expand the file-size when required")
Fixes: efac779b1c69 ("cifs: Add support for FSCTL passthrough that write data to the server")
Signed-off-by: Zizhen Liu <pointerliu@126.com>
---
 fs/smb/client/smb2pdu.h | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/smb2pdu.h b/fs/smb/client/smb2pdu.h
index 04e755d2cdd8..02c5d6229d9e 100644
--- a/fs/smb/client/smb2pdu.h
+++ b/fs/smb/client/smb2pdu.h
@@ -175,8 +175,9 @@ struct network_resiliency_req {
  * Maximum number of iovs we need for an ioctl request.
  * [0] : struct smb2_ioctl_req
  * [1] : in_data
+ * [2] : compound alignment padding
  */
-#define SMB2_IOCTL_IOV_SIZE 2
+#define SMB2_IOCTL_IOV_SIZE 3
 
 /* extra iov for the alignment padding smb2_set_next_command() may add */
 #define SMB2_QUERY_INFO_IOV_SIZE 2
-- 
2.43.0

