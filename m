Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.63
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396113;
	b=Dtn+jMyUhB6sPC4MQmmBMpEjLU5wI8Nv2mJapZ9IITEVpo91hDm0MDWC5P/cTjybfcJW
	 T3dRNZpDxDU8t7OQnk4JZ7YEnyClzGTLvk8BWGCVKXhk5rBW8LbGiP4gnm9bthHKjKbzZ
	 Cfgwj1J/J22QCb4kiXnks62PgHhA5uCl4TtDi9H4H1uwHbUW6uV7yXZbnPGpFp+X3KEtL
	 MGx5gO9en07X65BYt1opjeTy4ie0ByoRtkZ7uHTKI+DAhgz8SlGiaoKGjT7eFAd3szaxc
	 ItRBGxY2o+bAWyig98UzHoK7PY3eCT6enmLjTnOuujbayFbEcVSVrU7PLDDWFy1lCJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396113;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Em5EG0btWmLSUtJAoVKanrargjdYklC9Cl4UZ+QZAaw=;
	b=dd9UM0Oat2365RAqVv11XpEHZGIXtXMQyaANzJqwc4J2MvTXpm2cLRD1mqgzVEyl/CIW
	 /tgUDYf5CNLhj9tcqvhXbtXK6kOknT+fPMP64CuHwrqmJkEo59yE97GCfn58FFaLGicRP
	 I+w1SGZMWOqLuP4pyNHFA6axaSk5mFTF9Ji7Umr1h+B/+sFCDy4ocjfc2gGTTxj/xfTZI
	 UojWFhTYMZiW6+eT6x7eb8X2WNlrBkS9fVTYQ+RS6nTPqPFT8M4Wdw8cQJamtFm9xBXCL
	 yXo/yR+WMtjK9J/3tWzjnwR1aYfZsYLxRvzziGqI2juVtQKudpCM91FYRiP3U+F4L8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xh9pxg4x;
	arc=none smtp.remote-ip=95.215.58.63
Received: from mta1.migadu.com (out-63.mta1.migadu.com [95.215.58.63])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64ED3606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:41:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64ED3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Xh9pxg4x
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=g6D9M5tlASsVULXEJ/BpYbJNa9i+8Y5yPzVRALWEEuo=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797396110; v=1; x=1798000910;
 b=Xh9pxg4x9VcbyuvO9mdsUyz9h41lTsR0R+P735fJvytw9oUGomLDjl0I5nS6ZK4at7Tkzn68
 ifenmUYTNP9KCYj7S7DTwvDHRvJFWhVGdM25bdoTXHvSBANAQySXJvHs1Ni83fNosmBhSOOwE+m
 ybZ0YLyhHhDTERfvj31uJLlw=
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 0c48887059afa23f;
	Wed, 16 Dec 2026 04:41:49 +0000
X-Mizu-Trace-ID: 0c48887059afa23f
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
Subject: [RFC PATCH RESEND 19/29] ksmbd: support Unix well-known SIDs in sid_to_id()
Date: Wed, 16 Dec 2026 04:40:24 +0000
Message-ID: <3ae9ba240827ab47b52ede282847b9a63bdd9bcf.1797337087.git.tanze@kylinos.cn>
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
Message-ID: <20261216044024.WVrVf69Skpp4lbCrH5bxviMX7tued89unqkTUxSTGgM@z>

From: Ze Tan <tanze@kylinos.cn>

Commit fbe0bb2b75eb ("ksmbd: validate SID namespace before mapping IDs")
restricted sid_to_id() owner lookups to server_conf.domain_sid and group
lookups to S-1-22-2-<gid>. This rejects MS NFS/Apple well-known Unix SIDs
sent by clients using idsfromsid (S-1-5-88-1-<uid>, S-1-5-88-2-<gid>) as
well as S-1-22-1-<uid> emitted by ksmbd itself, silently dropping
ownership updates.

Add sid_has_prefix() to accept server_conf.domain_sid, S-1-22-1-<uid>,
and S-1-5-88-1-<uid> for owner SIDs, and S-1-22-2-<gid> and
S-1-5-88-2-<gid> for group SIDs while preserving strict prefix and
subauthority count validation.

With the full series, use a root SMB account on a share mounted
with vers=3.1.1,posix,idsfromsid. Run as local root.

  $ touch ea-test
  $ chown 1001:1002 ea-test

Run stat -c '%u:%g' ea-test on the server and expect 1001:1002.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/server/smbacl.c | 29 ++++++++++++++++++++---------
 1 file changed, 20 insertions(+), 9 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 58a72e72b265..2d06cafbc878 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -250,11 +250,17 @@ void id_to_sid(unsigned int cid, uint sidtype, struct smb_sid *ssid)
 	ssid->num_subauth++;
 }
 
+static bool sid_has_prefix(const struct smb_sid *psid,
+			   const struct smb_sid *prefix)
+{
+	return psid->num_subauth == prefix->num_subauth + 1 &&
+	       !compare_sids(psid, prefix);
+}
+
 static int sid_to_id(const struct mnt_idmap *idmap,
 		     const struct smb_sid *psid, uint sidtype,
 		     struct smb_fattr *fattr)
 {
-	const struct smb_sid *sid_prefix;
 	int rc = -EINVAL;
 
 	/*
@@ -276,10 +282,13 @@ static int sid_to_id(const struct mnt_idmap *idmap,
 		kuid_t uid;
 		uid_t id;
 
-		/* Only the server domain RID has a local uid representation. */
-		sid_prefix = &server_conf.domain_sid;
-		if (psid->num_subauth != sid_prefix->num_subauth + 1 ||
-		    compare_sids(psid, sid_prefix))
+		/*
+		 * Local uids are represented by the server domain RID,
+		 * S-1-22-1-<uid>, or MS NFS/Apple style S-1-5-88-1-<uid>.
+		 */
+		if (!sid_has_prefix(psid, &server_conf.domain_sid) &&
+		    !sid_has_prefix(psid, &sid_unix_users) &&
+		    !sid_has_prefix(psid, &sid_unix_NFS_users))
 			return -EINVAL;
 
 		id = le32_to_cpu(psid->sub_auth[psid->num_subauth - 1]);
@@ -293,10 +302,12 @@ static int sid_to_id(const struct mnt_idmap *idmap,
 		kgid_t gid;
 		gid_t id;
 
-		/* Local gids are represented by S-1-22-2-<gid>. */
-		sid_prefix = &sid_unix_groups;
-		if (psid->num_subauth != sid_prefix->num_subauth + 1 ||
-		    compare_sids(psid, sid_prefix))
+		/*
+		 * Local gids are represented by S-1-22-2-<gid> or
+		 * MS NFS/Apple style S-1-5-88-2-<gid>.
+		 */
+		if (!sid_has_prefix(psid, &sid_unix_groups) &&
+		    !sid_has_prefix(psid, &sid_unix_NFS_groups))
 			return -EINVAL;
 
 		id = le32_to_cpu(psid->sub_auth[psid->num_subauth - 1]);
-- 
2.43.0

