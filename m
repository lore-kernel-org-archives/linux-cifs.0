Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396051;
	b=e4cixaRr0P8pyKR3YMYoOchn7EP9xNO3SqPHY9QkFqcCacTaYTlYzx04O9dirGMpL5yI
	 XKxYeb6Ik/TKIQcdjQ/uT5j1ql/GWvpQUeLPA2x7rrG0NnCQreFNxEW+na7ce0ngJ2XVj
	 zQPQH4k1M1E0JLKslIOogO6AkEFQ3RgLW0dRVkUvYLUf+e3MG5RTfcK6fHaKkd9T8DrZ/
	 JeuFZNxrnteqWIuox8yFK47UBV+ZOk3KQJEZ+e14reQbLxeIQUV0mhZozeBnLVFGCMiYU
	 VDLscbUYyIJ7iGnZkqlwBfz+aSxPNwPACUi96TIPChS2PSScWbpySLLpI53mBp3a+dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396051;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YHhlMOh9MzWDhP8f1OjFQX7eSOeem9JXWtRYu0IC9+4=;
	b=HKm3mWcanMBJSu6WwDGdnXx/KNHvQkSDHk3V4XZZn2lcp9b4tOu/pfNQNmxwrlBV/ruT
	 KJey5quFZbGE21HfGITYnwuAUclTNVgZaMm9eEIjD6BaSl9eRlAFIscAuep1pCN+ksPyX
	 RtHrf8tRI2MgOIgLDqLW77AiezYyUVF8s7/y9/XSVE8v6zP36lH7eEHFtgfhWZG0WxU+J
	 H8nKtkoNy6hk4zVV5KVfjxbkF5cE12GypCTM93wVWvzdtMlOKR5/PviU9rhPhdBUYCO7l
	 Bs19CyxQIdw7OSwEAUOytsPWtpgAtlzyAH8nUvLYzmZzAM0vN++dW6qXNAWYb9NiQsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O0qaLcVL;
	arc=none smtp.remote-ip=91.218.175.146
Received: from mta0.migadu.com (out-146.mta0.migadu.com [91.218.175.146])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5EA606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5EA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=O0qaLcVL
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=1UgWw1PEvicKQ7mdd6SU1iSu53yzfn21orXfURQUAtM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396048; v=1; x=1798000848;
 b=O0qaLcVLe1rmjnfFbQaS1MO4wBAudF5tNc1a9Z3BxRmeZBcqdwxwYG8f6JK9rDIW3Osyrc5h
 GkKB/R4G6Rd2PbR9gqSNc/8NU2xixBq4GVd1LosCN1MOMEkjcK1V92JVbnfSvXYhgfvYYYbIdtn
 TDOyVciRJnI/2VOB8GRaSvtQ=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 3317a5027cb7a6e3;
	Wed, 16 Dec 2026 04:40:48 +0000
X-Mizu-Trace-ID: 3317a5027cb7a6e3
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
Subject: [RFC PATCH RESEND 01/29] smb: common: define SMB3 POSIX extension version tags
Date: Wed, 16 Dec 2026 04:40:06 +0000
Message-ID: <4b55920dcee8d3194cdd25b40d3459bb4eb38691.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044006.VPVQLxpsST65r7VJlvhaIw2EBxgopvfRtiy2MboG_CI@z>

From: Ze Tan <tanze@kylinos.cn>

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

