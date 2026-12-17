Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797547317;
	b=0+iHoAGiU5ZFraEwA0U1hTy44I+DLIlHzRh6h8MIA3LtoBduf5GKmTW9y6ic5VPt+7M0
	 zLKwjmnqhtJ/bb36cJdwtE65EWyNUIVlDcQqnJKjCbDY5mbN9zVM6vsdXNA8Ct0KYVgF4
	 uuAICzzEh45aB/Hu6y9a8pX8/DG7RfC1enjgabAEIiXlmz0y0SJpFH6hLV7jQcdp/Xxl6
	 Vw4RGUMxDkCehI9wKB2BrmpczL06SCPXRQnCBcaXwbz1zAqz9kxlFnaLlgp1uptXT4DK4
	 Vy34Kxu531H08qwTrJrh2Au3PTInFc57DyzXTTxceEFApkmq9d+4S+sglYroEp0LQlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797547317;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Zq7ORGWhTTkr6NC2wOAj5tqvwNRiNrhWEyAMaQLzNho=;
	b=OxKf5RI5MXFQIF7c3C3OKnfuWifERxLKxUXXWw/D8ospUfCRkrcb54ywAT2OZnEoGmgp
	 OavuJC/NFpQTg9MLxqVyQMC8PGwmGHpSbJG5Hqsf2ecCVd4dNEn6NRs4IH8JdOojgeosF
	 pZNchLkuiRVw+Ekomyx7NUuQHlFp2ffzn2rug3HG4eNXkuPHw1qKfSdvumEL9Pbbg+6CO
	 QCHLRrZ9u3P0iEsjpCKLo+15aTAXCSIMVItOBq6iczeUJ/DGY54PASxgbOdbvOS4tXTgD
	 UivY6IcmNwt4wD79LAjKjbvv4Z296joobyFr/gRUgjnbwIw6Rgz3NB6mysPgNqZ8jlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVlf87ih;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEBCE606A31D;
	Thu, 17 Dec 2026 22:41:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVlf87ih
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52FED1F000D9;
	Thu, 17 Dec 2026 22:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797547317;
	bh=Zq7ORGWhTTkr6NC2wOAj5tqvwNRiNrhWEyAMaQLzNho=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eVlf87ihUrI8qvGq6PXFfaOWGsrEIFfDO/B0Uu8Fly3lAi0EPuiBfKNbPAV53YBk/
	 JuniVRH+hdWhpgXhu/HJVAHwOYY8akTgRuVAum/c5rTM6xIX+0ISxP7yyaOWmlOoLU
	 kbJZbdSJsADdaFGw877TTYFRNCaXPNNqBwtd4xVQbM2W2rdNiJclmsXweVOLT4hinO
	 Gl9Iy4T+MI8fIzSvJv0wNQ0bn7tYuuRnF7h5jV4SikedMf8NIGcH2PDZdqW9xh+PUU
	 pNHVTd3CkadRLAqa2Zd/QudrPR5YOGofckFLtUBTLvFr9ct+h+9NZk8XbHCRgz9VcY
	 yqdDHHxiT0MNw==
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
Subject: [PATCH 6.18.y 1/2] cifs: Scripted clean up fs/smb/client/dfs_cache.h
Date: Thu, 17 Dec 2026 17:41:54 -0500
Message-ID: <20261217224119.1006641-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121642-chest-sheet-b044@gregkh>
References: <2026121642-chest-sheet-b044@gregkh>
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

