Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782803;
	b=TiswcZ4zSZChu5+Ud/Lr2LvYT9o9YbTp8rMuVRbjdMq0aOFjBEHAo1x/oyDH0CIPqjOo
	 ArQPRxHM8sa2i9K7Iv+os4IInqPFsoGo+MvjFmx/2O4mLyojdiWXT4Hp1l58t0R4IvAl+
	 bWX0zQMTyxyavdHJu7qDGA+/BWpDm2ZWiwMLAz8OOxuEdkx1jeexFWdc6gcCKATH5ZkZq
	 spmiZlPWHjylGnpircdB369cVXUPHzLiVDBQtgCmOH5aoXd3cBcMRMwXWI+N61+0yPCc6
	 pKGqAIuDDblhDQbF2lTOqkTLz4vUAvmeFFK4iVYTaijOcUvVI5iKN4ynnm8oOFnbOoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782803;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=otTdcI5ovvHudN/Btj48BJVuzVdhwbglZbw4Dj75tr0=;
	b=36ChmWoICHF4SEHWJZB0Oc/QnqYd/eO1ubK4LUmysw/HMMzkn6pQgXIfsdKSeaI40jHV
	 1IFJZR6mMbsLYD67DQZ9Hse/1JrAd3VIPgZ7eMqZN+3GFrmgsI+xvobCXCHpV6SMdPH90
	 WaH8OyGe+alWXsl2HVgZ0z/QGvtXuGZwor58076AXYHpilkDwpAQigezVvj5IeszSpImi
	 zVIxK92kZ/ATQmwyLX3h2PP3DPiM1A0MHuPxN+vC85FfTn55Zat72+Egal8HT32C6Xxb2
	 nv4iVJ+/BHPk5Sr1IWtsXpl7nmvGEVtrFw2SBqdow6HGcx5jKR82pykOeSxgFo7mSWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=d4G8fDKy;
	arc=none smtp.remote-ip=95.215.58.173
Received: from mta1.migadu.com (out-173.mta1.migadu.com [95.215.58.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 910E7606A32F
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 16:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 910E7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=d4G8fDKy
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iuujE91CXhhMclYCBGEVec7wGoqNDBERnnm6y2YCuF0=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797782800; v=1; x=1798387600;
 b=d4G8fDKyO3GToMdMaT2iP80HevciS2VQqyKuD0Eq8ifST748qjui9ty4YeBLo0XcscYy+Qus
 82lwZ/sQSkRcLuVQe/+D4WitQKVQelKT85tqeNhBt5A3UMQxJsriLRm3Igl4Okv4XOGauGCpNWP
 r3N7rFw4U6kFFl6muOz6GAgoDhkp20zRSA8m2oET/rGzUZTozjl4jcMXaJiaQu3KbxrCp20P5tm
 QuLh9X9dHC6dnHtokRg75o5YWudM16W2peUC0lAjtcigWhrZZwqloFi2ZIji7nMsi/zGxN/h3Op
 kVbBoj3lWQDa3PRKLgnERc9svTZfq2EMACqWyQAvA9o2w==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 48092b3fd51afaa4;
	Sun, 20 Dec 2026 16:06:38 +0000
X-Mizu-Trace-ID: 48092b3fd51afaa4
X-Migadu-Flow: FLOW_OUT
From: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
To: linkinjeon@kernel.org,
	pc@manguebit.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	metze@samba.org,
	chenxiaosong@chenxiaosong.com
Cc: linux-cifs@vger.kernel.org,
	ChenXiaoSong <chenxiaosong@kylinos.cn>
Subject: [PATCH 1/2] smb/client: keep the tcon alive in cifs_readdir()
Date: Sun, 20 Dec 2026 16:06:24 +0000
Message-ID: <20261220160625.818529-2-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220160625.818529-1-chenxiaosong@chenxiaosong.com>
References: <20261220160625.818529-1-chenxiaosong@chenxiaosong.com>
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

From: ChenXiaoSong <chenxiaosong@kylinos.cn>

The cached fid does not hold a reference to the tcon, but
close_cached_dir() may still need it. Call cifs_put_tlink() after
close_cached_dir().

Fixes: d87c48ce4d89 ("cifs: cache the dirents for entries in a cached directory")
Signed-off-by: ChenXiaoSong <chenxiaosong@kylinos.cn>
---
 fs/smb/client/readdir.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/client/readdir.c b/fs/smb/client/readdir.c
index 5d335f12eb24..91b977131e82 100644
--- a/fs/smb/client/readdir.c
+++ b/fs/smb/client/readdir.c
@@ -1133,7 +1133,6 @@ int cifs_readdir(struct file *file, struct dir_context *ctx)
 	}
 
 	rc = open_cached_dir(xid, tcon, full_path, cifs_sb, false, &cfid);
-	cifs_put_tlink(tlink);
 	if (rc)
 		goto cache_not_found;
 
@@ -1273,6 +1272,7 @@ int cifs_readdir(struct file *file, struct dir_context *ctx)
 rddir2_exit:
 	if (cfid)
 		close_cached_dir(cfid);
+	cifs_put_tlink(tlink);
 	free_dentry_path(page);
 	free_xid(xid);
 	return rc;
-- 
2.56.1

