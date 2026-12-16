Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797395396;
	b=fpr36RbJZXfGymry2/mgjUCw7Ew6Js2HHGVwYJspuRHF6HLUMXfWCDzocTaI8ApM8rMj
	 /CBuJn6P11YdbmbzxdvxpCWTAo4pQjrnykiks5EA73n+2bnibsVyxieOuzzS80hFgi0Oj
	 0ppHyA5hHh7/LNBFKfaQ1fORcgKOebEQENG36T5pRTgH1SGEB2oyxChgHCe4Fq4GSsuGy
	 s/lhEnvT4jEUnGRx7/5OsiTuEqChnd7vb2aXNeDFSXsU31HpBOeApdcklRrcRAGLaWuJc
	 7Tmrng5ELgTBo8/Urx/edwRrbCf5tFmwOk2KUQXXGgC4PQ605EYoZF0ll9cBXutPUeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797395396;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KONHTFpCmT4HkrtMySHZbEEfbfP+7dUevyaBf0C412Q=;
	b=bilhDxbgCCEmTwUaVuU+YfbWZuROVDaKg8U1pFBML9BzkF9x8bbRnhMUVfPjIy18YCoa
	 pSsuT8QRI/PSnr9yRZl8U4ToHQPqHhkisx0uVRNvpJccozJdLFZqMw+jPjQ+G1s/JTBaj
	 a7T7f/Aa5+N3RQnGSVUTtcmn8CgBBqKmVHMj4boa+hLcohJ5uh1OgXNKm11/RAbx7RYc9
	 QLUil7B/x2jrq7iq2D60L35IyAM3dLc97qpdWI9gnwY0eL51ZZcYUOuuAp+fveEXTtL5J
	 DjL7vG9ZNL3SR/ojdDogYNzkhqeJ0K+xPJyEFAbVzH1zMnH2TCFVNMYAHf3LtSmiqLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=N3d3IfY5;
	arc=none smtp.remote-ip=95.215.58.168
Received: from mta1.migadu.com (out-168.mta1.migadu.com [95.215.58.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B16F2606A326
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B16F2606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=N3d3IfY5
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=bsQYs3IaW1umcczIfBaaqtXbgbHMjdIUu7AYG96IxW4=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797395394; v=1; x=1798000194;
 b=N3d3IfY5+l1g4oq6FSsqfi79Ktz3HVmmiAXjQ4Kvpa/juGZNPhtPzYNWSWyMYq4a7Q2mbuRh
 7rkP99MxdOZQlwR+Bkn7ZdKYzDeJdqJFfZPSXFRc7r8oxOUrOzknCLAiBZRwjLDezXgqEzZkNwJ
 PXzVsjmhAwnregvyw+GbVQC00NQAWgohxSkH0mUL1rkN3nySe2FBTimuCA2OBonkAqUPhLmSrbN
 LhRNTsNElvYECgadsEoFsbMmmdcsf31Uh7KYXxVW9aHlHp/M1YNsK2YUMbIVSkQqu7l08ijET1B
 WcakD609Quid5gwuR6Q08m8aEGpHRj8iU1ykIKbhV/rgA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id f6a70906c66425e5;
	Wed, 16 Dec 2026 04:29:54 +0000
X-Mizu-Trace-ID: f6a70906c66425e5
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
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
Subject: [RFC PATCH 03/29] ksmbd: extract SMB EA response name handling
Date: Wed, 16 Dec 2026 04:28:50 +0000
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
Message-ID: <20261216042850.A08clzIAEj52Sp1Qja3ckTrHnoEt1HSjd48__MJuDrI@z>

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

