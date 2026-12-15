Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338627;
	b=sC1gvl04CfrDLf8ZRHkjCcCbc6Ii6kHkItWYTTJqRTxIcKoVNV5bxxUK707OVv+i6G35
	 eXsOL23DHm63VjTgXMwE7hDq01aXm/d5vvBnGuyrwzj+L1JXzubudS8DfY+p5BIm2En2z
	 F9fpteXZgWMP3a7aacB0jBMAs4B5q8MXiUQuIwmNWSPbM4iuQyTrVh9vLAthM1jcabFv0
	 Cg0juW/zwye0eIqlNgsKnRFqcF03As0fkXWqcoZcigkxXRx0FWNIp2y9QJ943AQw7R84+
	 qQYT/ZhKSAqmVUV7rfcTwQkDL5NtVZOasZH8Oeg93lg91ywRPqJ9H7qNzjCmyhUfHYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338627;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Drqso2Hg1ZicF4QCNrHhR4hE0ieCWzl1a5R1d7bpf08=;
	b=Ii7nhIo7vDmy3nQGUEGAlWsmDlJ+wosPoKluWW7S7aUM9k1MbFs5+mFb5h+lcv33SNxJ
	 sPPoIZqEmRpNquOB93gqAdbJHzz3VUacdHBXKxj+3LKS6CUEe0JSC0KpECPKrCcVaeN8o
	 l7hsQcAnnk+YYQ+L5ktzuEI/plp26QVZtiypA/VWc/Q8XPD7DyWpPG1HWKVqof2Iu6geW
	 Z5B9Vw6R6rGMtSwDptDL6dz75YXsI9PhByf5MLXYCFJCvbGtEsmXmboh5wyIKcRULr/9y
	 1D7zh054F+vftJ301kY8zuIUTpBw92yx6MM23x0OGaz0RSML+gLtJvstRe7mTrWSRZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C875B606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 12:43:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C875B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 26a741c0f88511f19a56ed5b684f684d-20261215
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:c09c0396-9639-4ad9-a4db-46b57194ea1f,IP:0,U
	RL:25,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION
	:release,TS:25
X-CID-META: VersionHash:7db8b62,CLOUDID:ccf408119a1f1680bf56ab830c7b0405,BulkI
	D:nil,BulkQuantity:0,SF:81|82|102|865|898,TC:nil,Content:0|15|50|99,EDM:-3
	,IP:nil,URL:11|99|83|1,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0
	,OSA:0,AV:0,LES:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR,TF_CID_SPAM_ULN
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 26a741c0f88511f19a56ed5b684f684d-20261215
X-User: tanze@kylinos.cn
Received: from desktop-od00ebi.localdomain [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <tanze@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 1494979793; Tue, 15 Dec 2026 20:43:38 +0800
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
Subject: [RFC PATCH 01/29] smb: common: define SMB3 POSIX extension version tags
Date: Tue, 15 Dec 2026 20:42:57 +0800
Message-ID: <4b55920dcee8d3194cdd25b40d3459bb4eb38691.1797337087.git.tanze@kylinos.cn>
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

Define the tag length and POSIX version tags in the common protocol
header so ksmbd and the SMB client share the same negotiation and
create definitions. Keep SMB2_CREATE_TAG_POSIX aligned with the
existing 16-byte v1 tag from the SMB3 POSIX 1.0.0 specification, and
add the 16-byte v2 tag proposed in SMB3 POSIX extensions MR !10.

Build both users of the common header with CONFIG_CIFS and
CONFIG_SMB_SERVER enabled.

  $ make -j8 fs/smb/client/ fs/smb/server/

Both directories should build. Check that SMB2_CREATE_TAG_POSIX
still expands to the original 16-byte v1 tag.

Link: https://smb3posix.org/spec/latest/smb3_posix_extensions.html
Link: https://gitlab.com/smb3-posix-extensions/smb3-posix-extensions/-/merge_requests/10
Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/common/smb2pdu.h | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/fs/smb/common/smb2pdu.h b/fs/smb/common/smb2pdu.h
index f9a8862cb3d4..b191b766339b 100644
--- a/fs/smb/common/smb2pdu.h
+++ b/fs/smb/common/smb2pdu.h
@@ -596,12 +596,19 @@ struct smb2_signing_capabilities {
 	/*  Followed by padding to 8 byte boundary (required by some servers) */
 } __packed;
 
-#define POSIX_CTXT_DATA_LEN	16
+#define SMB2_POSIX_TAG_LEN	16
+#define POSIX_CTXT_DATA_LEN	SMB2_POSIX_TAG_LEN
+#define SMB2_POSIX_VERSION_1	1
+#define SMB2_POSIX_VERSION_2	2
+#define SMB2_POSIX_TAG_V1	"\x93\xAD\x25\x50\x9C\xB4\x11\xE7" \
+				"\xB4\x23\x83\xDE\x96\x8B\xCD\x7C"
+#define SMB2_POSIX_TAG_V2	"\x61\x06\x77\xE9\x43\xEA\x4C\x26" \
+				"\xB5\x19\xE9\x75\x78\x2C\x3A\xDC"
 struct smb2_posix_neg_context {
 	__le16	ContextType; /* 0x100 */
 	__le16	DataLength;
 	__le32	Reserved;
-	__u8	Name[16]; /* POSIX ctxt GUID 93AD25509CB411E7B42383DE968BCD7C */
+	__u8	Name[SMB2_POSIX_TAG_LEN];
 } __packed;
 
 struct smb2_negotiate_req {
@@ -1174,7 +1181,7 @@ struct smb2_server_client_notification {
 #define SMB2_CREATE_REQUEST_LEASE		"RqLs"
 #define SMB2_CREATE_DURABLE_HANDLE_REQUEST_V2	"DH2Q"
 #define SMB2_CREATE_DURABLE_HANDLE_RECONNECT_V2	"DH2C"
-#define SMB2_CREATE_TAG_POSIX		"\x93\xAD\x25\x50\x9C\xB4\x11\xE7\xB4\x23\x83\xDE\x96\x8B\xCD\x7C"
+#define SMB2_CREATE_TAG_POSIX		SMB2_POSIX_TAG_V1
 #define SMB2_CREATE_APP_INSTANCE_ID	"\x45\xBC\xA6\x6A\xEF\xA7\xF7\x4A\x90\x08\xFA\x46\x2E\x14\x4D\x74"
 #define SMB2_CREATE_APP_INSTANCE_VERSION "\xB9\x82\xD0\xB7\x3B\x56\x07\x4F\xA0\x7B\x52\x4A\x81\x16\xA0\x10"
 #define SVHDX_OPEN_DEVICE_CONTEXT	"\x9C\xCB\xCF\x9E\x04\xC1\xE6\x43\x98\x0E\x15\x8D\xA1\xF6\xEC\x83"
-- 
2.43.0

