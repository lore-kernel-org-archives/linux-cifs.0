Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547586;
	b=WN567rdQi1Ds4DYct7iu+rxgWSPa0Z5gmqB5ngNDqyO2updB4eGPAJI0ZWEbVu13MTAO
	 1dM52YKoBDNIGrS2RIS4Yr7JfowQe1Q7e1K7qoJ3QM0k6PMyn6GY3rEkt5erhVunCGboH
	 FSL7UnQNV5kVdDhskYcR6m9ROIqoF9IaMjiAOiNZeqcMjIbCRd5KWfoqFZ+Hlu2qF9iFJ
	 TBDs1Qs8gE6LYgU7RJc7Lf44kveDTHM/CdjkTLlb+4pVvOHbsQgMsq1phHE8FTfuWGXNf
	 YOa9SDDVGtdaEeOjCpUxXgnRTWlzCSTRvoDSy8wevDkMJvM9IUNanU/LZShxWPn12FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547586;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zq7ORGWhTTkr6NC2wOAj5tqvwNRiNrhWEyAMaQLzNho=;
	b=J069LTqtbiX173tvP1DtmPLEFIhMzxH3SBsbeVV1gHv4WPkXn6u3b0iZUNDJtlbtoWIA
	 110p8Gielmd6HUeaFqnhwMYyT18eVXwAs7sfDRHU+3eeWXhNkGCqgYFaySwUWmUQLDskD
	 JHrOpthhgN87PIDC6xdQIJMJt2nlY7gqInEEa/KxpHAJKi2bxK+yGeiGJ/3+5CoIzicJ7
	 ILjo4kjw7X28iCrfz9MI7SqJSC2zrvFaRj29CSyVyrcf+mq9Zm+mvTEcVa6OYmelA3KGx
	 YZkPWkKEKV5q6lVgL4mady1aryuIEiiJQ6nxe1RS9yRpkycsNOJswT9Qn6enhuo+EYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MShWpnzl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 248E9606A331;
	Thu, 17 Dec 2026 22:46:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MShWpnzl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A2B6C1F000D9;
	Thu, 17 Dec 2026 22:46:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547585;
	bh=Zq7ORGWhTTkr6NC2wOAj5tqvwNRiNrhWEyAMaQLzNho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MShWpnzlWdTx3UrLiTjW9hH8mG0YgrkLi/J3VIT3+1GSz55mzfoqG5I72KxL3E+wa
	 HkEluJj4fE5+gUcDz1/J5O5/+Cx/d80gkL2VuySmSVKEdNG25LiTnuhXu53yuxEPiu
	 NsKHVn68TJvYzUSdBtwl0SX8MHdgIffQN6cXirRO3R6E7bh7oyvRTyu7D8/joMI1gz
	 x4REiegQOACNh/pPbjRCvveB010niLc6WVx3iSEQaiEifnipkLX8ZRH1wrL6wRNwnD
	 YSEwUmzOqS2Cu2s72GzhksBUKynK8bACoqvkuAl9YEMMjEJqNGWyR13kvLjqQ+gT9Z
	 ILKugSFZpHt0A==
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
Subject: [PATCH 6.12.y 1/2] cifs: Scripted clean up fs/smb/client/dfs_cache.h
Date: Thu, 17 Dec 2026 17:46:22 -0500
Message-ID: <20261217224548.1008818-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121643-bleach-matcher-af8d@gregkh>
References: <2026121643-bleach-matcher-af8d@gregkh>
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

