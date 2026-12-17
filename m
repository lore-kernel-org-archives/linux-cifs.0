Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547865;
	b=aPwhEw7hLzn5/HmTyqTIxwiXh/01hk1BrL7jsqDD29mW2PNOruCnh6vPkofzHvs08u+V
	 xnyfguHyPHzDgtLUW9+M2aiemvceyf09eFTC4kloESUVslHMO/LFWUqQkcQjUTKZ9dRaL
	 vBiskxRQ80Pj4DWQi+Iw4kLczHjEpvkib4ghHcmyQyGjIK6BEG9AsTJCfNSk357SPZn6c
	 sxpYP/ssLIrZKl2CESTbcAHxBojvMARV8Aicyr9eMoou2tkQXZ/w8L/+0wJqidRB/R2lw
	 jqdBfLi6XRS5FBIB/zDa9QrFUhNPC0uK7LPc34uQPtBuWo8QCipSHdWuSsCtv3Sv4GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547865;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zq7ORGWhTTkr6NC2wOAj5tqvwNRiNrhWEyAMaQLzNho=;
	b=nfatcFY1iGcxCO5fPCt/IJyYfhzgOkR8OxNUX3FffSOGkOc3VxnWfNg0tiJ/dXhOeK3j
	 RNKeMhnuaU4jSZUKePOOUPkKojvqK9X40BfKGISi7aQaJMdEOFQxtx7ObUR0FgZUtZzbj
	 JsFORTSMnFDBL3EW3s+jVTGqGb02D9Uy+N7va7WrqoMZIiO0XNXSPzyxGWiIHcI4SonBK
	 mXktwhZPmzKdtjPIRzdHc7BFULmo+3Vb5UFLBSyUKfzMPMxQrEZLlr6G7GoMFa6PW+u/s
	 G8khnFz9akks79gio6Z0QqIvP/oZVnlSLaCWvdehpIG65aNpkeMFE4OIhueWemBNWpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="gwXun/44";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A70A9606A31D;
	Thu, 17 Dec 2026 22:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gwXun/44
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 768D11F000D9;
	Thu, 17 Dec 2026 22:51:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547865;
	bh=Zq7ORGWhTTkr6NC2wOAj5tqvwNRiNrhWEyAMaQLzNho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gwXun/44Wyf0AHtV38uKvFVFal1Ipt4/Q8L6JYqiWZhdNcReesQRVOAjrF89cHjab
	 Lw72aeucWDj7pAz9NoEdnKJe0Ku0Nmxq+uxeq1S8ZhdtWBFGqzNHaatb3UhZvpeWDu
	 gB3DLZgoGAdd64cxRX22hbFG/tOoRITWL3FRL5qR+jcrPkQkI8zXfQm1mxz/ZmglkE
	 /ZoWpgK6SxLNvwC6S9i6+TX8AZnycvhHPhn1UOxkz9M/4pzdWBY9F6DpVcber1NO8I
	 7raEYHeuWM8TlTKuY28zlWnK6M/gMM8cQUSQworxzrnt9GjtSeHFFmo+/kJcdiMYr/
	 X6lfBqw79Ygqw==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: David Howells <dhowells@redhat.com>,
	Steve French <sfrench@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Enzo Matsumiya <ematsumiya@suse.de>,
	linux-cifs@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Steve French <stfrench@microsoft.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6.y 1/2] cifs: Scripted clean up fs/smb/client/dfs_cache.h
Date: Thu, 17 Dec 2026 17:51:02 -0500
Message-ID: <20261217225029.1011296-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121643-virus-snowbird-20cf@gregkh>
References: <2026121643-virus-snowbird-20cf@gregkh>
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

From: David Howells <dhowells@redhat.com>

[ Upstream commit fcc9f8cc812db02ab9c9fd41143c66d659dfc40c ]

Remove externs, correct argument names and reformat declarations.

Signed-off-by: David Howells <dhowells@redhat.com>
cc: Steve French <sfrench@samba.org>
cc: Paulo Alcantara <pc@manguebit.org>
cc: Enzo Matsumiya <ematsumiya@suse.de>
cc: linux-cifs@vger.kernel.org
cc: linux-fsdevel@vger.kernel.org
cc: linux-kernel@vger.kernel.org
Acked-by: Enzo Matsumiya <ematsumiya@suse.de>
Signed-off-by: Steve French <stfrench@microsoft.com>
Stable-dep-of: eaf10afc0cb3 ("smb: client: convert DFS prefix from cache charset on reconnect")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/dfs_cache.h | 19 ++++++++++++-------
 1 file changed, 12 insertions(+), 7 deletions(-)

diff --git a/fs/smb/client/dfs_cache.h b/fs/smb/client/dfs_cache.h
index 18a08a2ca93ba..c99dc3546c700 100644
--- a/fs/smb/client/dfs_cache.h
+++ b/fs/smb/client/dfs_cache.h
@@ -37,17 +37,22 @@ int dfs_cache_init(void);
 void dfs_cache_destroy(void);
 extern const struct proc_ops dfscache_proc_ops;
 
-int dfs_cache_find(const unsigned int xid, struct cifs_ses *ses, const struct nls_table *cp,
-		   int remap, const char *path, struct dfs_info3_param *ref,
+int dfs_cache_find(const unsigned int xid, struct cifs_ses *ses,
+		   const struct nls_table *cp, int remap, const char *path,
+		   struct dfs_info3_param *ref,
 		   struct dfs_cache_tgt_list *tgt_list);
 int dfs_cache_noreq_find(const char *path, struct dfs_info3_param *ref,
 			 struct dfs_cache_tgt_list *tgt_list);
-void dfs_cache_noreq_update_tgthint(const char *path, const struct dfs_cache_tgt_iterator *it);
-int dfs_cache_get_tgt_referral(const char *path, const struct dfs_cache_tgt_iterator *it,
+void dfs_cache_noreq_update_tgthint(const char *path,
+				    const struct dfs_cache_tgt_iterator *it);
+int dfs_cache_get_tgt_referral(const char *path,
+			       const struct dfs_cache_tgt_iterator *it,
 			       struct dfs_info3_param *ref);
-int dfs_cache_get_tgt_share(char *path, const struct dfs_cache_tgt_iterator *it, char **share,
-			    char **prefix);
-char *dfs_cache_canonical_path(const char *path, const struct nls_table *cp, int remap);
+int dfs_cache_get_tgt_share(char *path,
+			    const struct dfs_cache_tgt_iterator *it,
+			    char **share, char **prefix);
+char *dfs_cache_canonical_path(const char *path, const struct nls_table *cp,
+			       int remap);
 int dfs_cache_remount_fs(struct cifs_sb_info *cifs_sb);
 void dfs_cache_refresh(struct work_struct *work);
 
-- 
2.53.0

