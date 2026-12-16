Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.28
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396078;
	b=BPnGPvwXV11p5/iJhln8RJJivHYRWgR1Ii8ez3Wlwrne6oAZ+Qb/D54hOz8ckjKaLbkp
	 Ni03I7f/08HSBGIWNn4r1LsMX1etQ6xNvF2MBTtLAh9JEg9HBoqowwn4xLiBcgL4nWO9R
	 9dqRhTwzemUiDH7Sco9xpn9QKEAivm/GNfjSbP6wjqcvcV20lUJZ9hL5ORfQB3xtC1Y0O
	 eyS/aWq2RniZiNGF0o5+JAug0LW1dI55cnNUmn8Nd6vjQ37MURn0YS+J+omxtHT/jOFLE
	 11Ul84V4SXROhC2Vf7BDJz994bnRfNqgOxNsY8ZKio0oX7Ye1RoaRvJP6xyc2Q+EJWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396078;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tRCok5FuqS7DCFpM/0xtHSX0+/DC8SZZO1VSv+3mHos=;
	b=uWSgF/2FlnDc5LDP0UD+eBEpAC/AOG0DmZKkFBnIUG4ilpi2a0Q1tLdFS+bkRl5X9lo4
	 1wGAFto9BVgYGlxMk6HpkcUSGaP3csBm199H5FrRqUEj4ltYkSdi4P7d/Gx0eVUeF5lHN
	 e9hVnS6eHrUR8CUxh6pN824crXM1UCxCF1g9rHgzm+SHZpOZwzLNh0CosngP8HN8svzxV
	 5ibfzwk59P/SolABcU1/ncryhNDEv77dRssY5ZishtgXjibRtqbMMNlxyUgEJwwqd1UaY
	 UJ9cTwbLDYGfDZnDkZefR7tY0xWtQTN8o0OvUiN4WY7axXDpmXqvjhOmjSXXSCtnUDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X4xgRdwo;
	arc=none smtp.remote-ip=95.215.58.28
Received: from mta1.migadu.com (out-28.mta1.migadu.com [95.215.58.28])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0657A606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0657A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=X4xgRdwo
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=Ucq7DLH9OOk/2DkR5ACdOhBy5Mkro9YLVx4spVKVUXc=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396075; v=1; x=1798000875;
 b=X4xgRdwoVJiMVSvrQ1lqdUUTXD7XdrcP36xA+liZGAOKy1zqvo/oAWWMH2hNJyTr6un4nLGN
 N6keea62iU72aS8SAxjrCCYeXvjcjrCdz4yWa4jQBW7HsyUMGkoCwkDW/MjYebQUXcQ6ONVRQqu
 mGe/+0hD6dsEeg26P4VXK35Y=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 620a04ca01ec2f94;
	Wed, 16 Dec 2026 04:41:15 +0000
X-Mizu-Trace-ID: 620a04ca01ec2f94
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
Subject: [RFC PATCH RESEND 09/29] ksmbd: restrict credentials for EA mutations
Date: Wed, 16 Dec 2026 04:40:14 +0000
Message-ID: <04860d05abf7506af2d313f2293e5d7e0007e555.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044014.p25oFbe_LIPP4OuJVW0zcu-zxiOjm0IL3x314m7ddL4@z>

From: Ze Tan <tanze@kylinos.cn>

Apply the mapped SMB user credentials without effective capabilities
when a non-root user changes an EA. Scope the credentials to this
operation so internal metadata updates use their existing permissions.

With the full series, mount a POSIX v2 share as a non-root SMB
user. Run as local root in a directory writable by that account.

  $ touch ea-test
  $ setfattr -n user.review -v ok ea-test
  $ setfattr -n trusted.review -v deny ea-test

Expect the user EA to succeed and the trusted EA to be denied.
Verify on the server with getfattr -m - -d ea-test.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smb2pdu.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7bcf1640d9c3..25700a1fd8d9 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3769,6 +3769,28 @@ static int ksmbd_map_xattr_to_ea_name(const char *name, size_t name_len,
 	return 1;
 }
 
+static const struct cred *ksmbd_ea_override_creds(void)
+{
+	struct cred *cred;
+
+	if (uid_eq(current_fsuid(), GLOBAL_ROOT_UID))
+		return NULL;
+
+	cred = prepare_creds();
+	if (!cred)
+		return ERR_PTR(-ENOMEM);
+	cred->cap_effective = CAP_EMPTY_SET;
+	return override_creds(cred);
+}
+
+static void ksmbd_ea_revert_creds(const struct cred *saved)
+{
+	if (!IS_ERR_OR_NULL(saved))
+		put_cred(revert_creds(saved));
+}
+
+DEFINE_FREE(ksmbd_ea_creds, const struct cred *, ksmbd_ea_revert_creds(_T));
+
 /**
  * smb2_set_ea() - handler for setting extended attributes using set
  *		info command
@@ -3782,11 +3804,16 @@ static int ksmbd_map_xattr_to_ea_name(const char *name, size_t name_len,
 static int smb2_set_ea(struct smb2_ea_info *eabuf, unsigned int buf_len,
 		       const struct path *path, bool get_write)
 {
+	const struct cred *saved __free(ksmbd_ea_creds) = NULL;
 	const struct mnt_idmap *idmap = mnt_idmap(path->mnt);
 	char *attr_name = NULL, *value;
 	int rc = 0, attr_name_len;
 	unsigned int next;
 
+	saved = ksmbd_ea_override_creds();
+	if (IS_ERR(saved))
+		return PTR_ERR(saved);
+
 	attr_name = kmalloc(XATTR_NAME_MAX + 1, KSMBD_DEFAULT_GFP);
 	if (!attr_name)
 		return -ENOMEM;
-- 
2.43.0

