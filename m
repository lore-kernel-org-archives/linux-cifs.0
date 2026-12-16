Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.58
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396106;
	b=hO9XzjfVDk7TxexC2zhFSFWD8EfaH+wvKR4XWHLGvDNWUaYaecCAb4ctQ7FHTFV97g0W
	 A/3DUnQg3jwOYRGojJj0QerNZGwvxQMf6v6lHKaEaoL6QYid+ZPOE97tVaVqVc3kB1HoV
	 oKQFiqnH0FVGp6Y/igGD1p7TNbAazo4RCR+4tNwqSaeLE/mdSKiqGa7/A5IvyUF6dFpij
	 TyihuKD+QzmFyOnGK4WnUODQeyjp/TSpfrlZ6feV8YBYrxPpUOLb90hBnOvO/NExqeP7L
	 t7E3FkNuQ1LGlhOHNE05q8fGhC0qf2egWlG8ITZPPlPlASIJEuv3YDh2IAW+9UTzxgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396106;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AZvtLoOvWrzQm75PkFSU0+pyddpJABLquBnLak6QG4I=;
	b=4ptZNxo2YERO/GWrpTEXx/SaPFnFRM6Gv/HGuuMGWB4zos/TTo6363uX+ljjRQkI2LEe
	 yey4jhBvB8xcx3Q2JFcSVwPnntppy1ADoPO64qnTEr4siDTMIc1fLRp1MyG9WhMTnuywL
	 MDULlkwj3mbc2v9zDtlRR0lSeDF6Pt1ImRw1Z4hTg6Itue1qEj8GVx2+EndBqJ9PjAVWn
	 GhXkglDpCFXNdTPhsHC9u9cO8myF6IlSFcMr0cPE/AaSa/HAGm0z9czlRuFUDwMb0FV/4
	 s8vDfro6GncYtgoxRrQ038VJefeEjSwk6L9Cr2kIHw0KtcRrvbOBac2TFKJMTJs4xZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b="MSn/eoUb";
	arc=none smtp.remote-ip=95.215.58.58
Received: from mta1.migadu.com (out-58.mta1.migadu.com [95.215.58.58])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83055606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83055606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=MSn/eoUb
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=YmXhrCswo5ulkv60Ix4+U0Uqxo0mHF/rzMU4q7UwWmA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396103; v=1; x=1798000903;
 b=MSn/eoUbVUn7Iuj+mBxPCB60pHlth0wb0RcCtsRIeA87HqGTeOqcniy+pHEJZvD+eNu8H07h
 mm/SYk8W/93D3eqb22ORANpO4CkDmRQ2BJ97Y4FheWEDN7tULXBYjYZ0z4yENlHamEeEpu+ZAMi
 Hyi2bWSBe8W5gZG6tVqRQTlc=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id d77e0403f32886a1;
	Wed, 16 Dec 2026 04:41:43 +0000
X-Mizu-Trace-ID: d77e0403f32886a1
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chen.xiaosong@linux.dev>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	metze@samba.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	tanze@kylinos.cn,
	chenxiaosong@chenxiaosong.com
Subject: [RFC PATCH RESEND 17/29] ksmbd: advertise POSIX extension v2
Date: Wed, 16 Dec 2026 04:40:22 +0000
Message-ID: <a4009c75e77032e64fb36aa6957fa4c57b0dcde7.1797337087.git.tanze@kylinos.cn>
X-Mailer: git-send-email 2.55.0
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
Message-ID: <20261216044022.F8BcjlmDKEBWRlw-62Phqsf1xpH2cDdM0pZE9qc3kvE@z>

From: Ze Tan <tanze@kylinos.cn>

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

