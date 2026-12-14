Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.206.16.166
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245017;
	b=JJLYmasfEL8jIHEnMPeiG1zboZXUPUWWVYVBtAyJmwQnAwZY6LMrAMA2hkMua1yjFSrf
	 fnnXKQ3drbXxjQ/7dLPoNDd7PJcp2QGN+atjV15pA/C8sdc0Xa60dmKC+josdvrAw6j0R
	 E+gNdKp7YB/x5K7NewmoogHw4lBkwWGiGGt5xvFi/9HNiLHFO/Kh4HXYl/lA4E9JO/4Al
	 2kreNdVywzRQY3BH6HY735sG3dWBZx71QqVcsIy5XBxxE7zaxuKqKc7o1oSw+mmUn+VgX
	 00LZ3KRk+WajwBA06wGTuZWqZvhDAz+M5N1nrkLIdmxuLKgvhGPIbUJ2EVT5xfCyVVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245017;
	h=DMARC-Filter:DKIM-Signature:X-QQ-mid:X-QQ-Originating-IP:Received:
	 X-QQ-SSF:X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:
	 X-QQ-XMRINFO:X-QQ-RECHKSPAM;
	bh=nXlDiGv1o4e/q6ppUDmbPua5x3W02W2fmfUgOi8lFjo=;
	b=l5HEbG6edSTxE3Z2JNJOL8BuQq2EontmgL+li/x1GDddbLa4+D8t8NSLm8Hu3uwj8LKn
	 h8PbetQ3+AL+QKFSpPRbXkAhFo4JkbcgzDeNcQr5YiaJuFDV5oLQTi8t59xpNOCRodF8z
	 xQBduPLt2b8CQjQG3VuY6DK6mwwjqd14EbU5anqr/+x5wqzmAXNXJjFqCGq37E3ntqQlX
	 /rskCEKK3HchgFeTM03izP3yqjSV2x7UkrG4Hm56Sltt3ZQT4BBhEH7QXsWW7ZOetmpiG
	 JOeAmfsNJ6rIVDSWIeO0m2MlId5aTOCbti4qRsqWt/0l+nlaoC5LeBLFh18HKgiQZSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=uniontech.com;
	spf=pass smtp.mailfrom=uniontech.com;
	dkim=pass header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=cxgnEnbJ;
	arc=none smtp.remote-ip=54.206.16.166
Received: from smtpbgau1.qq.com (smtpbgau1.qq.com [54.206.16.166])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCD68606A31D;
	Mon, 14 Dec 2026 10:43:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCD68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=uniontech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=uniontech.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=uniontech.com header.i=@uniontech.com header.a=rsa-sha256 header.s=onoh2408 header.b=cxgnEnbJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=uniontech.com;
	s=onoh2408; t=1797244973;
	bh=nXlDiGv1o4e/q6ppUDmbPua5x3W02W2fmfUgOi8lFjo=;
	h=From:To:Subject:Date:Message-ID:MIME-Version;
	b=cxgnEnbJNiunIwcMNaobKMzB4pFe0p815Fmnfq4pi3gyl7QmiqtMCw5myXDJpmRaP
	 vMTEggCIN9/g4ZxDhgRfpK1v9mjPiqrUkco06dl3N9lBGoAyRGokPMky8BIhm1Hsrn
	 u2d/tleaRdADcrHU/XDhLNjdDX/fP7Ql3lg5y5IA=
X-QQ-mid: zesmtpsz4t1797244968t80e771db
X-QQ-Originating-IP: JhoLh4+3+A6zrzOQyaAnZUEH0tIQ4T2JcqR1Fhxr4do=
Received: from localhost.localdomain ( [113.57.152.160])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Mon, 14 Dec 2026 18:42:18 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 1
X-BIZMAIL-ID: 4198042952960237925
EX-QQ-RecipientCnt: 7
From: Wentao Guan <guanwentao@uniontech.com>
To: sashal@kernel.org
Cc: stable@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	linkinjeon@kernel.org,
	chenxiaosong@chenxiaosong.com,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Wentao Guan <guanwentao@uniontech.com>
Subject: [PATCH 6.6.y && 6.12.y && 6.18.y 1/2] smb: move create_durable_reconn to common/smb2pdu.h
Date: Mon, 14 Dec 2026 18:42:12 +0800
Message-ID: <F6B0936603C469AD+20261214104213.2074899-1-guanwentao@uniontech.com>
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
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpsz:uniontech.com:qybglogicsvrgz:qybglogicsvrgz3a-0
X-QQ-XMAILINFO: NSLLE03HT0sGXWWH8jWTy9ArZj72swx+2y8IQVTULjHHmwkCjk8W65rp
	0n3OqmmZBYQnpKS5oajTxRpn8Gsvn/ZYKBQDDqbx5rmlQU8gCFOyK8FXTItyIx5FJHvm3MS
	9iuRCWZDHk/RBews+YuQ73q4Lf3Vaj8xphCVOGqjm1zO2a0rNjHLt5+hVP6+bzkzUjyU5PN
	F5shXiXX17N28WdhGFq1FWxBlCnL9jC8OK7ZnAIWR28tbRx4iMqPrlTs5TFocpkHHB1RMwv
	tbnZTgAO6byyIgm/JdPsFgy7RtJnfzjkRzP0X8AaMpnFDrQ7BzOYNmF8+Qq2E1ldtpKbP2r
	n54FRA/ok73KfYFxnSfz/ggL6OCiv9i7PaUJYMiYY+We3luRTR3+SIYDGL1BW/iYJQAcb5z
	1ZyhBxYSOSwdBnlNqQVO2B3EfmLjl7QmzTK2r8Uo0Tjy6A2yOc+9+o2r9jLxhJGe1k2ohKK
	B8kAQOofG6DJPfrzdig596R46+jKhJZiGWTqgwyy2s4S6YQkD2zYK1XYmSQYhGh0p+f2Ux2
	HW1dQjDuN7r/v7NZ5A1aJD+FD4JULr+Vadc34vVAbVcA1znXt+me67Sdmj9Dx+ziNqzLMJ1
	2It8kOV8/yVHh/jvB36eCZ18+0WZveJee1FZu+xUSvY8WW/EDqqnX8TTUlUmmyhE1aCNVkC
	ekqU1p+9ANhqmJB0JrzIuDNogayht9xmcfkUbxwYzrSFNDMQw2+HWKOvU1um/sxgDsxwn+b
	ihZJhmiZ61gyT/P82M3er15DEPZoIzl6nWim8SbRx4/dHz5/sZ+Iayllj+fxkvzG9EhfFtb
	XfVH6nvY24YSmI49P8yBmLoxYIa4v0pSjNYti4pjx5WZ/gZVS384h2DBjyoPu2aN/zYawZi
	3IDpvj5neKrxzupQGwfvS2kiv9W86BcmA4dXw4Fy0Uj2RX9tdyDXlQfVErQ1Cs1kID1bOAt
	5aFX24H3mLPSSLoJBNeATG46kaLgXS4Frpofu2+N93TEYOxPqzCjXquQZc/sThGk74tC6xO
	h1XCZdlIcr0Wr4Dvc2rhB0LeuGbsWdqnl717hYNtPGzuHJHZMfHH/q/EtltKXO9zJRKFlAO
	A==
X-QQ-XMRINFO: OWPUhxQsoeAVwkVaQIEGSKwwgKCxK/fD5g==
X-QQ-RECHKSPAM: 0

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

The fields in struct create_durable_reconn_req and struct create_durable
are exactly the same, so remove create_durable_reconn_req from server,
and use typedef to define both create_durable_req_t and
create_durable_reconn_t for a single struct.

Rename the following places:

  - struct create_durable -> create_durable_req_t
  - struct create_durable_reconn_req -> create_durable_reconn_t

The documentation references are:

  - SMB2_CREATE_DURABLE_HANDLE_REQUEST   in MS-SMB2 2.2.13.2.3
  - SMB2_CREATE_DURABLE_HANDLE_RECONNECT in MS-SMB2 2.2.13.2.4
  - SMB2_FILEID in MS-SMB2 2.2.14.1

Descriptions of the struct fields:

  - __u8  Reserved[16]: DurableRequest field of SMB2_CREATE_DURABLE_HANDLE_REQUEST.
                        A 16-byte field that MUST be reserved.
  - __u64 PersistentFileId: Persistent field of 2.2.14.1 SMB2_FILEID
  - __u64 VolatileFileId: Volatile field of 2.2.14.1 SMB2_FILEID
  - struct Fid: Data field of SMB2_CREATE_DURABLE_HANDLE_RECONNECT.
                An SMB2_FILEID structure, as specified in section 2.2.14.1.

Suggested-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
Acked-by: Namjae Jeon <linkinjeon@kernel.org>
Signed-off-by: Steve French <stfrench@microsoft.com>
Stable-dep-of: 73cd6295d01d ("ksmbd: fix durable reconnect context parsing")
(cherry picked from commit 5003ad718af7705d6a519445a897843fac88167a)
Signed-off-by: Wentao Guan <guanwentao@uniontech.com>
---
 fs/smb/client/smb2pdu.c | 23 +++++++++++------------
 fs/smb/common/smb2pdu.h |  4 ++--
 fs/smb/server/smb2pdu.c |  6 +++---
 fs/smb/server/smb2pdu.h | 12 ------------
 4 files changed, 16 insertions(+), 29 deletions(-)

diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 413b9f6fa609e..aa10318171a15 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -2266,21 +2266,20 @@ SMB2_tdis(const unsigned int xid, struct cifs_tcon *tcon)
 	return rc;
 }
 
-
-static struct create_durable *
+static create_durable_req_t *
 create_durable_buf(void)
 {
-	struct create_durable *buf;
+	create_durable_req_t *buf;
 
-	buf = kzalloc(sizeof(struct create_durable), GFP_KERNEL);
+	buf = kzalloc(sizeof(create_durable_req_t), GFP_KERNEL);
 	if (!buf)
 		return NULL;
 
 	buf->ccontext.DataOffset = cpu_to_le16(offsetof
-					(struct create_durable, Data));
+					(create_durable_req_t, Data));
 	buf->ccontext.DataLength = cpu_to_le32(16);
 	buf->ccontext.NameOffset = cpu_to_le16(offsetof
-				(struct create_durable, Name));
+				(create_durable_req_t, Name));
 	buf->ccontext.NameLength = cpu_to_le16(4);
 	/* SMB2_CREATE_DURABLE_HANDLE_REQUEST is "DHnQ" */
 	buf->Name[0] = 'D';
@@ -2290,20 +2289,20 @@ create_durable_buf(void)
 	return buf;
 }
 
-static struct create_durable *
+static create_durable_req_t *
 create_reconnect_durable_buf(struct cifs_fid *fid)
 {
-	struct create_durable *buf;
+	create_durable_req_t *buf;
 
-	buf = kzalloc(sizeof(struct create_durable), GFP_KERNEL);
+	buf = kzalloc(sizeof(create_durable_req_t), GFP_KERNEL);
 	if (!buf)
 		return NULL;
 
 	buf->ccontext.DataOffset = cpu_to_le16(offsetof
-					(struct create_durable, Data));
+					(create_durable_req_t, Data));
 	buf->ccontext.DataLength = cpu_to_le32(16);
 	buf->ccontext.NameOffset = cpu_to_le16(offsetof
-				(struct create_durable, Name));
+				(create_durable_req_t, Name));
 	buf->ccontext.NameLength = cpu_to_le16(4);
 	buf->Data.Fid.PersistentFileId = fid->persistent_fid;
 	buf->Data.Fid.VolatileFileId = fid->volatile_fid;
@@ -2611,7 +2610,7 @@ add_durable_context(struct kvec *iov, unsigned int *num_iovec,
 		iov[num].iov_base = create_durable_buf();
 	if (iov[num].iov_base == NULL)
 		return -ENOMEM;
-	iov[num].iov_len = sizeof(struct create_durable);
+	iov[num].iov_len = sizeof(create_durable_req_t);
 	*num_iovec = num + 1;
 	return 0;
 }
diff --git a/fs/smb/common/smb2pdu.h b/fs/smb/common/smb2pdu.h
index 46e8df5ad6283..09e0c18f6da8c 100644
--- a/fs/smb/common/smb2pdu.h
+++ b/fs/smb/common/smb2pdu.h
@@ -1263,7 +1263,7 @@ struct create_posix {
 } __packed;
 
 /* See MS-SMB2 2.2.13.2.3 and MS-SMB2 2.2.13.2.4 */
-struct create_durable {
+typedef struct {
 	struct create_context_hdr ccontext;
 	__u8   Name[8];
 	union {
@@ -1273,7 +1273,7 @@ struct create_durable {
 			__u64 VolatileFileId;
 		} Fid;
 	} Data;
-} __packed;
+} __packed create_durable_req_t, create_durable_reconn_t;
 
 /* See MS-SMB2 2.2.13.2.5 */
 struct create_mxac_req {
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index e8e259c2d66dd..871e1589dc55e 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2852,7 +2852,7 @@ static int parse_durable_handle_context(struct ksmbd_work *work,
 		}
 		case DURABLE_RECONN:
 		{
-			struct create_durable_reconn_req *recon;
+			create_durable_reconn_t *recon;
 
 			if (dh_info->type == DURABLE_RECONN_V2 ||
 			    dh_info->type == DURABLE_REQ_V2) {
@@ -2862,12 +2862,12 @@ static int parse_durable_handle_context(struct ksmbd_work *work,
 
 			if (le16_to_cpu(context->DataOffset) +
 				le32_to_cpu(context->DataLength) <
-			    sizeof(struct create_durable_reconn_req)) {
+			    sizeof(create_durable_reconn_t)) {
 				err = -EINVAL;
 				goto out;
 			}
 
-			recon = (struct create_durable_reconn_req *)context;
+			recon = (create_durable_reconn_t *)context;
 			persistent_id = recon->Data.Fid.PersistentFileId;
 			dh_info->fp = ksmbd_lookup_durable_fd(persistent_id);
 			if (!dh_info->fp) {
diff --git a/fs/smb/server/smb2pdu.h b/fs/smb/server/smb2pdu.h
index 4ca443f05cd71..3e7c174a8ba35 100644
--- a/fs/smb/server/smb2pdu.h
+++ b/fs/smb/server/smb2pdu.h
@@ -68,18 +68,6 @@ struct preauth_integrity_info {
 
 #define DURABLE_HANDLE_MAX_TIMEOUT	300000
 
-struct create_durable_reconn_req {
-	struct create_context_hdr ccontext;
-	__u8   Name[8];
-	union {
-		__u8  Reserved[16];
-		struct {
-			__u64 PersistentFileId;
-			__u64 VolatileFileId;
-		} Fid;
-	} Data;
-} __packed;
-
 struct create_alloc_size_req {
 	struct create_context_hdr ccontext;
 	__u8   Name[8];
-- 
2.47.3

