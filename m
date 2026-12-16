Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.239
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797394941;
	b=Qyg1V5MRgM4QvUNPlWSlk9Q24H2fdTrFhfUXqVlVABlwhFsB2Wl4QpGmRjw86gRAgvlL
	 V0nuYim1v6EM3xtjR7cB8sVEHZtfWgcx8vBxNVe3z0lpvBMl/QrWDqtDr0qYudPoels71
	 QGh7JK77F+KNZeBaDm9/UlWAzh9ll4fMwoDnL1BXtXAhY/RDkeqDEiiGcl1pLtbepytmM
	 qcGYZGe3jKMVXRxxl6PBOvkqhOgx6GYm5tZa1xJYIAbiva6B4ya0nUB2NtxWdfVrHCLI2
	 TXUoFB72lBy7VyiYRWteJXe2UFUf5FMrYCp5PeeHcLc0Lvxna4DWjH7GXI9HHGC5wag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797394941;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MpMC6VHujBjtyqzmxPXlbIPv4aDhXr6dbpJjxxm53+E=;
	b=4ZCqL1GbzLmAUqAgm/j4jhY37QclzIVGZq/Dv+Ua+wcwvNazu8/OhjPPrjjduC1jUwLc
	 34ALGEbjXUT1ATvEOWcmTPokOQ2G8WiPbBaq1Wju1vc2qVMKP6sqIuOYjKJUW/mNuIerK
	 CMUiiyRy3j2os5LdTZqAMsa0S06s5E/+qyw5As7GgrSdvszp2oZvB9+RKkBrk9tonQgJG
	 aiRfDLKRx7wwIhrm8v0/rEAkkW4TDg7QC5OpvJXJ7q4CoQPGC35SxPu8URpUpKgG9MdQl
	 eT3dtIfnPkPXWPjZeG0k2h5thL4XvEJldtrzvOToqiN0qdkjZ4pfr06sVFGXpuH1WIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=DPIkPR73;
	arc=none smtp.remote-ip=91.218.175.239
Received: from mta0.migadu.com (out-239.mta0.migadu.com [91.218.175.239])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE9A8606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 04:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE9A8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=DPIkPR73
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=LdtREma31ze1Z6xH6Tso8vs+nOhv+fxWYVL9a9Yo53o=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797394938; v=1; x=1797999738;
 b=DPIkPR739B3mroncJqHOovKPhlEn2H2An52UB2aIjWOQH6Ecgk90qdNW80gxHsaptkamQ1kJ
 7Y97gH7Se5l3CeUHqITddCbx2nChcZfdbkJNeC1Mwh8qClCtqLkzbpF5srFpemsc/l1qKjAFzJM
 nsayOXTxLzTt2VbcnhZkNmUGdEvwZfmhqdKm3Xf2mDqzNp6c6wFPxq4mY4u/nGYzP5yrcB650TE
 CDddq2GvcWlxoGZS5wONWRCZdVsvbV2X/ZUH376SBbuNTK8AgaM4V34BWgzM9J09MFEyiO/5BE/
 VY7xTLQRMCyUb6GnXiAYi6FKg7X9+imfyCRECOuqq9ktA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a0528c4e28c81a70;
	Wed, 16 Dec 2026 04:22:18 +0000
X-Mizu-Trace-ID: a0528c4e28c81a70
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	senozhatsky@chromium.org,
	slow@samba.org
Cc: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	chenxiaosong@chenxiaosong.com,
	Ze Tan <tanze@kylinos.cn>
Subject: [RFC PATCH 23/29] smb: client: reuse inode leases when listing EAs
Date: Wed, 16 Dec 2026 04:21:51 +0000
Message-ID: <9dfefc856130e88a8cd52a4f42b21a532c68539f.1797337087.git.tanze@kylinos.cn>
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

From: Ze Tan <tanze@kylinos.cn>

Pass the directory entry's inode to the EA query so the temporary
open can use the existing lease key during listxattr as well.

With the full series and leases enabled on a POSIX share, run

  $ touch ea-test
  $ setfattr -n user.review -v hello ea-test
  $ exec 3<>ea-test
  $ getfattr -m - ea-test
  $ exec 3>&-

Expect user.review. If the first open obtained a lease, verify
that the temporary EA open uses the same lease key in the trace.

Signed-off-by: Ze Tan <tanze@kylinos.cn>
---
 fs/smb/client/xattr.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/xattr.c b/fs/smb/client/xattr.c
index 48d1b58a50f6..77028cca11de 100644
--- a/fs/smb/client/xattr.c
+++ b/fs/smb/client/xattr.c
@@ -423,7 +423,8 @@ ssize_t cifs_listxattr(struct dentry *direntry, char *data, size_t buf_size)
 
 	if (pTcon->ses->server->ops->query_all_EAs)
 		rc = pTcon->ses->server->ops->query_all_EAs(xid, pTcon,
-				full_path, NULL, data, buf_size, cifs_sb, NULL);
+				full_path, NULL, data, buf_size, cifs_sb,
+						      d_inode(direntry));
 list_ea_exit:
 	free_dentry_path(page);
 	free_xid(xid);
-- 
2.43.0

