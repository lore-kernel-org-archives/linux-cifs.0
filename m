Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396058;
	b=LLjBsh+KpQ3ikEZFNExu7V+rnp5uNVJyRP0tTVKwnBX3Wv8XON546DpyyD7tyC2LSIGq
	 1zabYvo1D/YB2rbqUzB5BRnLt3qzwjqg4bBsDcPW0o2jj+1KhDQqcXsyBeXNahJvDCIct
	 2vZfdZ6FdzXLFkTaaA/cOHTEvOM7I4F6L0jVAhGkIY1T+b9sOgT0wyA+lb4SKEEv+D5y2
	 z7lONfifQ4I/smc11AHkntG7lkuWCwVbbP9sMkaQ3lXW3kdFQYJjVcHn2d9qfceHngmwg
	 k+R4FN4Dr/bBnF9T/3pRxvtPqW3xupFy2JqrFhosF7meNnl+IpALVDNC/ggdl6fQLYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396058;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KONHTFpCmT4HkrtMySHZbEEfbfP+7dUevyaBf0C412Q=;
	b=DdpidZbxMkaMYYw8S/TVGuFT2AgxcF82swT69ESvjee6FA4W17E+mM49DeAuEhoxm1L9
	 nzvLOV2lQtmyCJYYqqJt/e+l5s0ldIc3vAS4yNgNkqZGb8tm2S51z3V7vjknAutFO8gr8
	 WkuICJdCtc9NF5i3JlTxRA5iZWtr708f1hmEI5raACQXaVDgB99P/1gmaKkjm+dQTscZY
	 MSAmhEHBm7DXnLY6//yk/MzG8yWSXzh7qg0lncIPl4nOMPZHpKLzQSCYlGbbXn/lr6h9X
	 Z9+pnYYRlfkBwQJe63k1kDqkJFd/Ue4jDoY08WFc1Oty5zjO5rIo8yiQU6Ebma3mipw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wNA2kkdR;
	arc=none smtp.remote-ip=95.215.58.2
Received: from mta1.migadu.com (out-2.mta1.migadu.com [95.215.58.2])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03679606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:40:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03679606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wNA2kkdR
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bsQYs3IaW1umcczIfBaaqtXbgbHMjdIUu7AYG96IxW4=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396056; v=1; x=1798000856;
 b=wNA2kkdRRtigpsznfXwNjLNwGyyqPj7OX+7sKDz46FkgCytQWOu1RbOadOfomZP/QvZhCUrf
 fO7VMMERiAj4J0aLeuSsXPumaJD+HuQbnGaqNd0ECiuPxahqi8FoCzqJ51zw4TUziIH78Ty6G1g
 ZEqsgRRTkZKqcoLMOx3OaOIM=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 6b62524f7cae9e02;
	Wed, 16 Dec 2026 04:40:55 +0000
X-Mizu-Trace-ID: 6b62524f7cae9e02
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
Subject: [RFC PATCH RESEND 03/29] ksmbd: extract SMB EA response name handling
Date: Wed, 16 Dec 2026 04:40:08 +0000
Message-ID: <811fcf2e6ec7b9a9d4c91c19ae70b0f67dfe196f.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044008.s-OayZuWgTgPdNVIede8iwa44qnbE7fmsBZRzWNiN0Q@z>

From: Ze Tan <tanze@kylinos.cn>

smb2_get_ea() exposes only backing xattrs in the user namespace and
removes the "user." prefix from their SMB EA names. Move that filtering
and name conversion into ksmbd_map_xattr_to_ea_name(), reusing the
already-computed xattr name length so response construction is
independent of namespace policy.

In a writable directory on a non-POSIX SMB3 mount, run

  $ touch ea-test
  $ setfattr -n user.review -v hello ea-test
  $ getfattr -d ea-test

Expect user.review exactly once. In a FileFullEaInformation reply
the wire name should be review, without the user. prefix.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 46 ++++++++++++++++++++++-------------------
 1 file changed, 25 insertions(+), 21 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 97b9a4883d45..96399b5db071 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3721,6 +3721,22 @@ static int ksmbd_map_ea_name_to_xattr(const char *ea_name,
 	return XATTR_USER_PREFIX_LEN + ea_name_len;
 }
 
+static int ksmbd_map_xattr_to_ea_name(const char *name, size_t name_len,
+				      const char **ea_name,
+				      size_t *ea_name_len)
+{
+	if (strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN))
+		return 0;
+
+	*ea_name = name + XATTR_USER_PREFIX_LEN;
+	*ea_name_len = name_len - XATTR_USER_PREFIX_LEN;
+
+	if (smb2_is_private_ea(*ea_name, *ea_name_len))
+		return 0;
+
+	return 1;
+}
+
 /**
  * smb2_set_ea() - handler for setting extended attributes using set
  *		info command
@@ -7436,32 +7452,25 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 	idx = 0;
 
 	while (idx < xattr_list_len) {
+		const char *ea_name;
+		size_t visible_name_len;
+
 		name = xattr_list + idx;
 		name_len = strlen(name);
 
 		ksmbd_debug(SMB, "%s, len %d\n", name, name_len);
 		idx += name_len + 1;
 
-		/*
-		 * CIFS does not support EA other than user.* namespace,
-		 * still keep the framework generic, to list other attrs
-		 * in future.
-		 */
-		if (strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN))
+		if (!ksmbd_map_xattr_to_ea_name(name, name_len, &ea_name,
+						&visible_name_len))
 			continue;
 
-		if (req->InputBufferLength &&
-		    strncmp(&name[XATTR_USER_PREFIX_LEN], ea_req->name,
-			    ea_req->EaNameLength))
-			continue;
+		name_len = visible_name_len;
 
-		if (smb2_is_private_ea(&name[XATTR_USER_PREFIX_LEN],
-				       name_len - XATTR_USER_PREFIX_LEN))
+		if (req->InputBufferLength &&
+		    strncmp(ea_name, ea_req->name, ea_req->EaNameLength))
 			continue;
 
-		if (!strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN))
-			name_len -= XATTR_USER_PREFIX_LEN;
-
 		ptr = eainfo->name + name_len + 1;
 		buf_free_len -= (offsetof(struct smb2_ea_info, name) +
 				name_len + 1);
@@ -7486,12 +7495,7 @@ static int smb2_get_ea(struct ksmbd_work *work, struct ksmbd_file *fp,
 		ptr += value_len;
 		eainfo->Flags = 0;
 		eainfo->EaNameLength = name_len;
-
-		if (!strncmp(name, XATTR_USER_PREFIX, XATTR_USER_PREFIX_LEN))
-			memcpy(eainfo->name, &name[XATTR_USER_PREFIX_LEN],
-			       name_len);
-		else
-			memcpy(eainfo->name, name, name_len);
+		memcpy(eainfo->name, ea_name, name_len);
 
 		eainfo->name[name_len] = '\0';
 		eainfo->EaValueLength = cpu_to_le16(value_len);
-- 
2.43.0

