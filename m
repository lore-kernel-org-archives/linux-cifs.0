Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797756174;
	b=Ptjfr+zViB4nQg3buW1eaA2o7a/Gey1Vzf7gsVHZaJAQJGvHTQrAzSDZDq4KiZofBReE
	 WDWxNCvIqrYeyswOR1Zv8lnt8cNNgkFPEYlCNenOZCK0taP/WTH8pDq2HGr/Lyb/sL1Cf
	 Q9LxRNfyhjnq/DibZCTInVY99kho6s3zSR0W3PN+PFoTsNy4hCzqK/gqjbpkSo0pqx+qe
	 QYHOW20+BU9CkuUi5PGyFs0gJ8RWyIeIRJx5ijN01oFTJk9g9je6Ehf2CdspsxuN+Ci/f
	 icJgDgB6WUyDKNSgNEKQLnUEOLv9p+gPYK+bBVyiojjD6a1V7xmaBX3qQrj2uC5Kgew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797756174;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=otTdcI5ovvHudN/Btj48BJVuzVdhwbglZbw4Dj75tr0=;
	b=vq3zhuqrMVHnx859jMFm08MiXsWgzE29MaGhDzRmSbZMZV8nHMssfiqBf5VnG33DwAMv
	 xgLRDp0wZ9NlJ9uwbZB6ssFNTrbOOQPVkcEK26MmCo02BOa3a71yb3vkC401XPNr3+m8U
	 eHpbg+dh7zhmPxALxOhocP4EpqcYVokolk4XjXf6Rpyy2FjNZP1RH1Dk0aJLh1VhM2y/2
	 NQRxL1CKj7Ax2YCPWBNtjwsC5y/wZypf+9qGum814BVCVYoyhJ5SzJMz3yj0xMPk+i/6c
	 d+MvEROQlU5cjhUWKhmBH5IO2xLNAtrUn3QuLtV2UqT/xPwiI+oXoPJXlRcertYZY2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chenxiaosong.com;
	spf=pass smtp.mailfrom=chenxiaosong.com;
	dkim=pass header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=LehfB9Z9;
	arc=none smtp.remote-ip=95.215.58.116
Received: from mta1.migadu.com (out-116.mta1.migadu.com [95.215.58.116])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49457606A31A
	for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 08:42:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49457606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chenxiaosong.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chenxiaosong.com header.i=@chenxiaosong.com header.a=rsa-sha256 header.s=key1 header.b=LehfB9Z9
X-Envelope-To: linux-cifs@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=iuujE91CXhhMclYCBGEVec7wGoqNDBERnnm6y2YCuF0=;
 c=simple/simple; d=chenxiaosong.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797756171; v=1; x=1798360971;
 b=LehfB9Z9ZP6vCY9h12YPKmEz1vRVlSWpxByChOibQvEwMuL5uardabI385oX8FKbgUsuc1uZ
 hQYj+WSxUdzRdoVu6AArKZZuqkIGeTQm6HqLb14wcXJeXgOmO+fNa1CGr7CMSWnvfWcbLaaoZDr
 NCh5IUIWDbzYQG5EJ6dOQsfIr0LprQ7BkimT7uQG4zex8S0ZAZm4DfYW/wYRy3d8eNrlW3uSD5p
 3Lz7I8At0KTZn9uOFF6bZHsLR3P1JYhFthnhSzgDFxhgMz7V9OIY3VzKyZGWUVoR4liHW0UNRXg
 QeXOYHjqW+H7jjPS3C58wz5/iWKjBeOyk4GK+XraUZUCA==
X-Envelope-To: linux-cifs@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 8c3fc9823b87917e;
	Sun, 20 Dec 2026 08:42:50 +0000
X-Mizu-Trace-ID: 8c3fc9823b87917e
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
Subject: [RFC PATCH v2 1/2] smb/client: keep the tcon alive in cifs_readdir()
Date: Sun, 20 Dec 2026 08:42:40 +0000
Message-ID: <20261220084241.817091-2-chenxiaosong@chenxiaosong.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261220084241.817091-1-chenxiaosong@chenxiaosong.com>
References: <20261220084241.817091-1-chenxiaosong@chenxiaosong.com>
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

