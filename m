Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=31.31.196.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796940337;
	b=h9NxX25O5ypNYLDqyCuVUpEO8vlTf3BuhVDNPts5D0zfHDuYT0HLU3jmkWt9o/cabdhv
	 f5rer7hgxq8Xp/PzgYHolxzmhGtVkrBvNl6/kbmyGPEbubQJR1qvPkEbmxxmdgkK7qmev
	 UxncUwTskD8scd97GbVMKnTlu66LamnXpUR+P13t/gdj7W58fNiD1VtOLCVtg22jPVtH4
	 zgy/WlJKQ6pDQ/HsLEyMq4GZjTpBED9q4Q3wXhU7WZ+iLxOnSkqKqXbSbN51AcpmGDFyB
	 +L4ArvsuFV0iUiwzwiI/0TNn3ikkxrmItWmPizKiwfHsTO6qLhnIXKNqPtJ3UFUqoNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796940337;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=o0OzPDvtYOdfAs4p0pqOyGpSf8ZJioItfg7ioAnt0Jw=;
	b=jMVBzQCHH6x7q/MKs2yUUkvADlIqDAt872xHNdV1as8sbj20OE/LLxO+JoqhX3P0VCZ8
	 o6BL4HkREINrA01vJLbFtudkwzfJ5dyl8GRuNlzODicmMRsRbIsOmoF073pLW1873Lal5
	 9dmDkaZo/Im6M/DIazaq5ae9pYK0tbFu3AW7SQSSpEm1L6eHPmcUh7P2D6nJurQjfl2Ba
	 lhXPYwr7dIdFBZYWv5ocrKNBd8UEUl3D94HVJpOdpjVtsvCm4eWFZLAFAnsV/3JrHzgpF
	 kPh+Wzr/hSee+4j93PcAmnRD5wW0fKojDymj6Km0axV8dNnvXO0aMiVFnVRLV6cF/cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=corebit.ru;
	spf=pass smtp.mailfrom=corebit.ru;
	dkim=pass header.d=corebit.ru header.i=@corebit.ru header.a=rsa-sha256 header.s=dkim header.b=T9YkbQ7y;
	arc=none smtp.remote-ip=31.31.196.101
Received: from server138.hosting.reg.ru (server138.hosting.reg.ru [31.31.196.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FD6606A31A;
	Thu, 10 Dec 2026 22:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6FD6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=corebit.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=corebit.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=corebit.ru header.i=@corebit.ru header.a=rsa-sha256 header.s=dkim header.b=T9YkbQ7y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=corebit.ru;
	s=dkim; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:Cc:
	To:From:Sender:Reply-To:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=o0OzPDvtYOdfAs4p0pqOyGpSf8ZJioItfg7ioAnt0Jw=; b=T9YkbQ7yw5EyCpwdgcMnD55rqj
	9927uB2JvGGsfCsp+gv7A5rOpywayjB8xdVI5aCu6hXEXZaQrH6pEUEBb6z0WMxbonSQ7ibioVnOu
	/to2eKfgNH6vZKoWgyhtEXUoeApHtvWoi6K5nMoKJW+Z4fWXdtC/X026RjKKejf5QHvU=;
Received: from mail4.hosting.reg.ru ([31.31.194.19] helo=mail.hosting.reg.ru)
	by server138.hosting.reg.ru with esmtp  
	(envelope-from <aivanov@corebit.ru>)
	id 1xbmGN-000000072wA-23xM;
	Fri, 11 Dec 2026 01:05:20 +0300
From: Anton Ivanov <aivanov@corebit.ru>
To: stable@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: lvc-project@linuxtesting.ru,
	Ratnaker Gautam <ratnaker.gautam@kuleuven.be>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Steve French <sfrench@samba.org>,
	Paulo Alcantara <pc@manguebit.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 6.1/6.6/6.12] smb: client: validate NT transaction response layout and offsets
Date: Fri, 11 Dec 2026 01:04:38 +0300
Message-ID: <20261210220440.102109-1-aivanov@corebit.ru>
X-Mailer: git-send-email 2.47.3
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

From: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>

commit 83d0d5e0ca22233c75daf139ec0063b9d2ff1ac7 upstream.

validate_ntransact() assumes that the response uses the fixed 18-word NT
transaction layout. A different WordCount makes get_bcc() locate the byte
count at a different offset from pSMBr->ByteCount, allowing the subsequent
bounds checks to use inconsistent response boundaries.

The function also turns the 32-bit ParameterOffset and DataOffset fields
into pointers before checking their bounds. On a 32-bit client, a large
offset can wrap the pointer below end_of_smb and pass the one-sided pointer
comparison. The caller then dereferences the parameter pointer or copies
from the data pointer.

Require the expected WordCount before reading the byte count. Check each
offset and count against the received SMB length as integers before forming
either pointer. Use subtraction after validating the offset so that the
range checks cannot overflow.

Reported-by: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>
Fixes: 0a4b92c05ed0 ("[CIFS] Add worker function for Get ACL cifs style")
Cc: stable@vger.kernel.org
Signed-off-by: Ratnaker Gautam <ratnaker.gautam@kuleuven.be>
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Anton Ivanov <aivanov@corebit.ru>
---
Backport fix for CVE-2026-99380
 fs/smb/client/cifssmb.c | 32 +++++++++++++++++++-------------
 1 file changed, 19 insertions(+), 13 deletions(-)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index 3ab798341f0f0..4a06923b2efa4 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -3313,9 +3313,10 @@ static int
 validate_ntransact(char *buf, char **ppparm, char **ppdata,
 		   __u32 *pparmlen, __u32 *pdatalen)
 {
-	char *end_of_smb;
 	__u32 data_count, data_offset, parm_count, parm_offset;
 	struct smb_com_ntransact_rsp *pSMBr;
+	size_t buflen;
+	char *end_buf;
 	u16 bcc;
 
 	*pdatalen = 0;
@@ -3326,37 +3327,42 @@ validate_ntransact(char *buf, char **ppparm, char **ppdata,
 
 	pSMBr = (struct smb_com_ntransact_rsp *)buf;
 
+	if (pSMBr->hdr.WordCount != 18) {
+		cifs_dbg(FYI, "invalid NT transaction WordCount %u\n",
+			 pSMBr->hdr.WordCount);
+		return -EINVAL;
+	}
+
 	bcc = get_bcc(&pSMBr->hdr);
-	end_of_smb = 2 /* sizeof byte count */ + bcc +
-			(char *)&pSMBr->ByteCount;
+	end_buf = 2 /* sizeof byte count */ + bcc + (char *)&pSMBr->ByteCount;
+	buflen = end_buf - buf;
 
 	data_offset = le32_to_cpu(pSMBr->DataOffset);
 	data_count = le32_to_cpu(pSMBr->DataCount);
 	parm_offset = le32_to_cpu(pSMBr->ParameterOffset);
 	parm_count = le32_to_cpu(pSMBr->ParameterCount);
 
-	*ppparm = (char *)&pSMBr->hdr.Protocol + parm_offset;
-	*ppdata = (char *)&pSMBr->hdr.Protocol + data_offset;
-
 	/* should we also check that parm and data areas do not overlap? */
-	if (*ppparm > end_of_smb) {
+	if (parm_offset > buflen) {
 		cifs_dbg(FYI, "parms start after end of smb\n");
 		return -EINVAL;
-	} else if (parm_count + *ppparm > end_of_smb) {
+	} else if (parm_count > buflen - parm_offset) {
 		cifs_dbg(FYI, "parm end after end of smb\n");
 		return -EINVAL;
-	} else if (*ppdata > end_of_smb) {
+	} else if (data_offset > buflen) {
 		cifs_dbg(FYI, "data starts after end of smb\n");
 		return -EINVAL;
-	} else if (data_count + *ppdata > end_of_smb) {
-		cifs_dbg(FYI, "data %p + count %d (%p) past smb end %p start %p\n",
-			 *ppdata, data_count, (data_count + *ppdata),
-			 end_of_smb, pSMBr);
+	} else if (data_count > buflen - data_offset) {
+		cifs_dbg(FYI, "data offset %u + count %u past smb length %zu\n",
+			 data_offset, data_count, buflen);
 		return -EINVAL;
 	} else if (parm_count + data_count > bcc) {
 		cifs_dbg(FYI, "parm count and data count larger than SMB\n");
 		return -EINVAL;
 	}
+
+	*ppparm = buf + parm_offset;
+	*ppdata = buf + data_offset;
 	*pdatalen = data_count;
 	*pparmlen = parm_count;
 	return 0;
-- 
2.47.3

