Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338643;
	b=l5KH7BUgWUTG2cHQw8ViguPpkuP3Ci1IxCnzoBNSnNr1eTW5IMPnmDmR/6L/a54Mj07s
	 YN37JzeU61EmNKd8H9/69G9u2gLYDkW6uyELNvRKw+b5n48oG8FCqybkiWfHPEFqNx2E3
	 YJheVyZJOUzGbil4FnAw3++UIQFfigGm/Oft2TtGQsAlO8hW5TRB3sF0F9n3qs0tTA1l6
	 BJdUqK1INyj4AT5tqxjNoOcOMEFnKKDkgIv1fWfOupAmkU/8tS1OtFPDBhvq/GnsBg02f
	 CdrmUQawKLsiqjDAl2yhHQIh7VdOyFQYUmR5QyUMtPNO/+aGhs0RTzlj1xZGjF0fYLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338643;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EHmSoG3Ih84UoiGHg7qxKbxmSIRJ1uthICzXrfhzgLs=;
	b=GAVahxE58Nq1Ea7Tuv40ywf0fUFAW5asQyZdNL+IqyVgdX3sErqHLXs1p2e/TKGiBMfb
	 yyg/YreeMUsQ2GbtGXJZ6HkzCfKlBh1QarAkl7MtGGhVmTycNu1HsW/vM+4saTm5r5rld
	 fAEAlNwodFAUANF5Gvya+9tBvgGNmmD1w41yReWVY79yLI8i2mN0pCtZZHKg0rtCIUh/W
	 hFHXxzvNHh+6yZctUAmYMVgSQOBHoN67w2oKp7xN/Dt71P7SsFUcnTqHze6KxylbMqhtk
	 gcBikvDUWyq+C9kC2tyKDtW2UpD/lowKnwTRCeWdSit4eqDc6wdkbjz6hWWsA7HKrJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E003606A33F
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E003606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 31f2a9acf88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:caddef93-4586-4a3e-b008-5d269448f1ea,IP:0,U
	RL:0,TC:0,Content:-25,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTIO
	N:release,TS:-25
X-CID-META: VersionHash:7db8b62,CLOUDID:cf14a937c67f37dc399c8ca57a672bc3,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV
	:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 31f2a9acf88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 32185209; Tue, 15 Dec 2026 20:43:57 +0800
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
Subject: [RFC PATCH 17/29] ksmbd: advertise POSIX extension v2
Date: Tue, 15 Dec 2026 20:43:13 +0800
Message-ID: <a4009c75e77032e64fb36aa6957fa4c57b0dcde7.1797337087.git.tanze@kylinos.cn>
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

Now that namespace-qualified EA sets, queries, enumeration, and ACL
xattr exclusions are in place, recognize SMB2_POSIX_TAG_V2 as the
preferred version in decode_posix_ctxt() and return the negotiated tag
in build_posix_ctxt().

Send separate SMB 3.1.1 NEGOTIATE requests on fresh connections.
Offer v1 alone, then v1 and v2 together in either order. Check
the POSIX response context for one 16-byte tag, v1 for the first
request and v2 for both two-tag requests.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 19 ++++++++++++++-----
 1 file changed, 14 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 8ba7359f0688..e9f2fe7efe13 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1674,12 +1674,16 @@ static void build_sign_cap_ctxt(struct smb2_signing_capabilities *pneg_ctxt,
 	pneg_ctxt->SigningAlgorithms[0] = sign_algo;
 }
 
-static void build_posix_ctxt(struct smb2_posix_neg_context *pneg_ctxt)
+static void build_posix_ctxt(struct smb2_posix_neg_context *pneg_ctxt,
+			     u8 version)
 {
+	const char *tag = version == SMB2_POSIX_VERSION_2 ?
+		SMB2_POSIX_TAG_V2 : SMB2_POSIX_TAG_V1;
+
 	pneg_ctxt->ContextType = SMB2_POSIX_EXTENSIONS_AVAILABLE;
 	pneg_ctxt->DataLength = cpu_to_le16(POSIX_CTXT_DATA_LEN);
 	pneg_ctxt->Reserved = 0;
-	memcpy(pneg_ctxt->Name, SMB2_POSIX_TAG_V1, SMB2_POSIX_TAG_LEN);
+	memcpy(pneg_ctxt->Name, tag, SMB2_POSIX_TAG_LEN);
 }
 
 static unsigned int assemble_neg_contexts(struct ksmbd_conn *conn,
@@ -1739,7 +1743,8 @@ static unsigned int assemble_neg_contexts(struct ksmbd_conn *conn,
 		ksmbd_debug(SMB,
 			    "assemble SMB2_POSIX_EXTENSIONS_AVAILABLE context\n");
 		build_posix_ctxt((struct smb2_posix_neg_context *)
-				 (pneg_ctxt + ctxt_size));
+				 (pneg_ctxt + ctxt_size),
+				 conn->posix_ext_version);
 		neg_ctxt_cnt++;
 		ctxt_size += sizeof(struct smb2_posix_neg_context);
 	}
@@ -1988,10 +1993,14 @@ static __le32 decode_posix_ctxt(struct ksmbd_conn *conn,
 	for (i = 0; i < len; i += SMB2_POSIX_TAG_LEN) {
 		const u8 *tag = (const u8 *)pctx + sizeof(*pctx) + i;
 
-		if (!memcmp(tag, SMB2_POSIX_TAG_V1, SMB2_POSIX_TAG_LEN)) {
-			conn->posix_ext_version = SMB2_POSIX_VERSION_1;
+		if (!memcmp(tag, SMB2_POSIX_TAG_V2, SMB2_POSIX_TAG_LEN)) {
+			conn->posix_ext_version = SMB2_POSIX_VERSION_2;
 			break;
 		}
+
+		if (!conn->posix_ext_version &&
+		    !memcmp(tag, SMB2_POSIX_TAG_V1, SMB2_POSIX_TAG_LEN))
+			conn->posix_ext_version = SMB2_POSIX_VERSION_1;
 	}
 
 	if (conn->posix_ext_version)
-- 
2.43.0

