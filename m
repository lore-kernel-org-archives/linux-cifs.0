Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338635;
	b=Ma0U3lbVAjozFRr6PUejdIgMiuf030gSadRZyOAZEi9oG4vB/0t5i9PchBQ4SuFNYwI7
	 yZMOIka30DSyX4c8wfaX1kCTaybERLMmEQ8xlTA4cv564PdF6iEQRKmrI7M8wwKfaySFc
	 ydKJCur5SVazWJm59m3gWjMzLuwbPLha+GeyGdxLldQ93icuxzfeeaz4fNqqnOOVYINUU
	 O5mZgLVYu0LPFv/dZpKELwAOa6gHHa7kv2t/2M49Id9oU7aNkIH4HCh30V5ndPzAahNc8
	 /Wi6nL1akAngI9wMi/kvFpqSVXkV12AVyvdIttwqmTLXfho+S/yReNLwIJduHsXNuwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338635;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fU3vbyevOeIAw2U40/UdroUVSrzZoVQ3/jtdymXN4ns=;
	b=opxZh8CuycQ4JQsXNMFFjOXgs72a00tLFL7Dbyvav6zJlM5CM5F6+slmP9oNrZ6tuBkI
	 32GXb83GjsgvPvUQkJAud2Ye/CYN0IJn79a1fVV2vi0m6auolDk3HNIZpGqPxtzVq9e/Q
	 0ibG3xIJAaNU7xNiVQH+AZcNiOBByA9/0olSweIqqTjpa6fx/Msry4UZl4+FsB4NK/2k0
	 8fxVwFq7jnKFhvFpGIDhzUjgmU4tQDj6eMOpee6iifpsBJCqVQ8K1WlolLGCphhKSi40l
	 sCaGDfCoxj09R2n/R7BesyslORkS6UuUt5GkF+2+Z2QsMJwFUjQqk/oSJdGg7l3l6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 722BA606A326
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 722BA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 2bbc2cd4f88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:da95111f-bda7-43fd-9576-a80540419647,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:7a3c30c1dd61de2e8d603707552dc526,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 2bbc2cd4f88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 246161333; Tue, 15 Dec 2026 20:43:47 +0800
From: Ze Tan <tanze@kylinos.cn>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ralph Boehme <slow@samba.org>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 08/29] ksmbd: validate SMB2 EA list entry boundaries
Date: Tue, 15 Dec 2026 20:43:04 +0800
Message-ID: <9b6ab0ac081eff07cca07e2a2115d2d6c43ecca9.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797337087.git.tanze@kylinos.cn>
References: <cover.1797337087.git.tanze@kylinos.cn>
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

Check the fixed header before reading entry fields. Reject invalid next
offsets before using them to advance the existing EA loop.

Send SET_INFO FileFullEaInformation on a handle with FILE_WRITE_EA.
Use a 16-byte first record (name foo, value test) followed by a
second valid record.
NextEntryOffset 16 should succeed. Repeat with offsets 12 and 17
and expect STATUS_INVALID_PARAMETER in both cases.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 36 +++++++++++++++++++-----------------
 1 file changed, 19 insertions(+), 17 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0931a6cc9cb8..7bcf1640d9c3 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3785,17 +3785,30 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
 	char *attr_name = NULL, *value;
 	int rc = 0, attr_name_len;
-	unsigned int next = 0;
-
-	if (buf_len < sizeof(struct smb2_ea_info) + eabuf->EaNameLength + 1 +
-			le16_to_cpu(eabuf->EaValueLength))
-		return -EINVAL;
+	unsigned int next;
 
 	attr_name = kmalloc(XATTR_NAME_MAX + 1, KSMBD_DEFAULT_GFP);
 	if (!attr_name)
 		return -ENOMEM;
 
 	do {
+		unsigned int entry_len;
+
+		if (buf_len < sizeof(*eabuf)) {
+			rc = -EINVAL;
+			break;
+		}
+
+		entry_len = sizeof(*eabuf) + eabuf->EaNameLength + 1 +
+			    le16_to_cpu(eabuf->EaValueLength);
+		next = le32_to_cpu(eabuf->NextEntryOffset);
+		if (entry_len > buf_len ||
+		    (next && (!IS_ALIGNED(next, 4) ||
+			      next < entry_len || next > buf_len - sizeof(*eabuf)))) {
+			rc = -EINVAL;
+			break;
+		}
+
 		if (!eabuf->EaNameLength)
 			goto next;
 
@@ -3856,21 +3869,10 @@ static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 		}
 
 next:
-		next = le32_to_cpu(eabuf->NextEntryOffset);
-		if (next == 0 || buf_len < next)
+		if (!next)
 			break;
 		buf_len -= next;
 		eabuf = (struct smb2_ea_info *)((char *)eabuf + next);
-		if (buf_len < sizeof(struct smb2_ea_info)) {
-			rc = -EINVAL;
-			break;
-		}
-
-		if (buf_len < sizeof(struct smb2_ea_info) + eabuf->EaNameLength + 1 +
-				le16_to_cpu(eabuf->EaValueLength)) {
-			rc = -EINVAL;
-			break;
-		}
 	} while (next != 0);
 
 	kfree(attr_name);
-- 
2.43.0

