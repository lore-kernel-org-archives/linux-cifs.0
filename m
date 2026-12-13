Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797196306;
	b=pxNVxiP9cL4me5y1JFTvimMT9GyteySXHv/v+2ggGgnPbLfe2I8PWhAbmxgcPHS8OX4Q
	 s0vDHN8sOYkp5XeMVT19ZLwIzfJ/Xv7Zf2Yy5HVxJgS7Y9G/Ngn8oaA9ZfEm1LbBW37Lq
	 cCXqpihbf2INwjzVbxAicXkRxexZCk/Esivi44TKHm04JpJ935wMubXRIgUgbbMUi4+4p
	 6j2IlBRwZIt9BcEOFPCm+py2Ta07hEZXo8QdBk9P30GHZ6tUcp48kGhy+MWi+Rjj2tdwe
	 7N8GHREFH8uSixqH3soKC/JeCbuO20bqu+0eWKGZZF/L5PAEoGr8FDF/2XUWe12f3GA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797196306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cx5fijdYflxBHz06ON8mNeiCMyi3+Q73z13bq0W6RuY=;
	b=35aBWzuU+h9pPq6VCrIJ+Q9ecqMfQGDjsvs9DcwHlvnzAWAxl01BFECZTS2yvmdpHY+q
	 VBLweFGdMM9HpSjUrEabzZcNFtBBcdmwaPXbHKE5qrMdIsfx88aPKFmIhNPNwVM+WUXHJ
	 xlvI54pMIdlIqyTUTZ5DPSK12OzwMHMy+pc9dcS/KevVPmNJM7b+H+gcOFw6F8QDVdmQg
	 xfzhH09+Z9vW6cIw6WvaEutIhI/OX4B+lXfRpbzDo5iMw2IlqzW0+G6eq0DvtK1I0VOmm
	 Bq2yycnwgDNll0S+mlpVle3OcV/9dwMVGWjncOjn+IZQL4isLzIYhfDUD9mW5EHmBow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwPRD+xQ;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0804B606A32D
	for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 21:11:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0804B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwPRD+xQ
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-5365f9a04c5so36281751cf.1
        for <linux-cifs@vger.kernel.org>; Sun, 13 Dec 2026 13:11:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797196305; x=1797801105; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cx5fijdYflxBHz06ON8mNeiCMyi3+Q73z13bq0W6RuY=;
        b=bwPRD+xQyLlGd2BHdxyzbID+PNFvJgaf+D71/3Zjr42tHkEyB8z5LnMCJ3Alh427S4
         Un+CXj4Yzzla92Turl2SQUTM0TFywzk01HdoGgnYW0G5KQCkAJh6JySxj68qFZfk1mFF
         O2i5U9dURXbqOMGxH2a3UIohH58JcA8b9jtLJIphwcDXcjWVC/fVP9jWwxWX6uCpfqQk
         XOgKuKwrRoOLJAubw4LMq2tSR2+DhCACQmKUrGjCKYtII1P6qez1RFMnbUp1BXMWcUjo
         LwlyJ3hT0wfDSD62gA9E+V4Z/wzJpQdW7EYDPgzURO3A1QBL3gNFzAaU1MJQ9RJi020z
         3+iA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797196305; x=1797801105;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cx5fijdYflxBHz06ON8mNeiCMyi3+Q73z13bq0W6RuY=;
        b=NY2akJ12JSn2sqCmsxzg1wr1L2R6zx/G3b+cbgpPQQcklMorCyzxK7phN1yaz2enaE
         2H9C/b7OTEMD1wMWTZN5zSSV4RhaDAOmZaB2Wrbrt9dhnBDImCc+Wb2ozhwWr4XSy1ga
         9llcGy81OFF3Gp/BfNr/BiPcGeOOm3eNFVQyEH0WvyoYIIeayPPXoAWF3ToFhnpAAEAl
         FWT16dN2tdUZ9g3AKRWhTc1yCsNXcA1Z9ctjJL0MigVhAoIf+Ajn9G6qwjwpjrfP6CS9
         HYUzS37s/26UwiIGvpzcsgHMH1ykWbGFjhaALY7NUX71/2zmlHTNlk+Ur5p/aOeTuYMM
         8wGQ==
X-Forwarded-Encrypted: i=1; AL+hErGbG3RJFTLRahnURjxfQVWoM2QytwH78LHU9mmWPKj9RXg2vb2IQbuONCTKh2idfXHQ4yG/XWxdy9HS@vger.kernel.org
X-Gm-Message-State: APuU4Z8EkBRiRE9nEGPpkOKJufZTkW2Me/NV1lEN371VSK53TDuHYNXV
	jURjmDDDxalp0vY7WPl+6YsFohqBRj9IHkndHDtT8N+E0zydj4V2H8he
X-Gm-Gg: AZFdTZcg68mPNXtanpjgO5wP46FJW2h1ruG+NuRgs4pLdNhTE1tVAeJo9v6DpVoO2kJ
	nm7f00xxY0g+kK7476RHcw1AR/zSXYce8Ksz1JNeiIYKJ65fSny7hTyQhU7nFyIghOuLFV7c9tK
	5huR3C6VL+fy2xxRRVkMEq3nu2bJ8kxyGOth2VFPrbvSZPV2xRQ7/kAuQQR6LY6WS38igZwhk2c
	VUJL8rLsnKyIzrHE1BZdTkmvv07gzqUxD3kZCf8Hp+TyiAoRc2VOFg/+mNI7SQtLk/d3YCc4beW
	kBm7DLN452IG6tZTmU5qdlO78GFSh5MaVx3CX0I9ROX8NgwwZlgYjxYQB5R0LMdv0V7++sqIN/I
	nvnYmdjxhsI1NPh/CDFKVCwckP1sTsZOvlAsmU1IRqeItP/XMV+HhOx18VX9lbDBKp32hHkWsFo
	+OCNFBDS8D8oxBkUJRSPyx4XhJ6DmRAnV1fZj2NhO+wYkZr1tbafC4FQZxn+/0kADZwcIYarf6M
	CAe7jXp7XAC5zf0l0HaBDzZxwcl24sEUoPOmgzUYeWSgXWZXBf5zftobfaEoTl776g9U+uToG2R
	GnPlpbW8lie2fkFNAXs1YRP+3cWGBbY3cBZI
X-Received: by 2002:ac8:5a07:0:b0:55d:c0cc:28a6 with SMTP id d75a77b69052e-55eab5fbfe7mr81707801cf.76.1797196304798;
        Sun, 13 Dec 2026 13:11:44 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id d75a77b69052e-55f2a4e198esm23966781cf.3.2026.12.13.13.11.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 13 Dec 2026 13:11:44 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v2 3/3] smb: client: check read caching and mandatory locks in strict splice_read
Date: Sun, 13 Dec 2026 16:08:26 -0500
Message-ID: <20261213210826.393215f323a91427@gmail.com>
In-Reply-To: <20261213210826.8512c0d642c0a504@gmail.com>
References: <20261213210826.8512c0d642c0a504@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cifs_file_strict_ops and cifs_file_strict_nobrl_ops set .splice_read to
filemap_splice_read(), which skips the uncached fallback and the
mandatory lock check done by cifs_strict_readv(). So splice(2) on a
strict-cache mount without a read lease or oplock returns stale cached
data or stops at a stale file size, and under forcemandatorylock it
ignores byte-range locks held by other owners. Add
cifs_strict_splice_read(), which uses copy_splice_read() when reads are
not cached and otherwise, like cifs_strict_readv(), takes
netfs_start_io_read() and checks cifs_find_lock_conflict() under
CIFS_MOUNT_NOPOSIXBRL before calling filemap_splice_read().

Found, written, and tested with AI assistance.

Fixes: 4e260a8fd740 ("cifs: Implement splice_read to pass down ITER_BVEC not ITER_PIPE")
Cc: stable@vger.kernel.org
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
 fs/smb/client/cifsfs.c |  4 ++--
 fs/smb/client/cifsfs.h |  3 +++
 fs/smb/client/file.c   | 36 ++++++++++++++++++++++++++++++++++++
 3 files changed, 41 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index 9faba158f8..4ac0080a08 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -1830,7 +1830,7 @@ const struct file_operations cifs_file_strict_ops = {
 	.fsync = cifs_strict_fsync,
 	.flush = cifs_flush,
 	.mmap_prepare = cifs_file_strict_mmap_prepare,
-	.splice_read = filemap_splice_read,
+	.splice_read = cifs_strict_splice_read,
 	.splice_write = iter_file_splice_write,
 	.llseek = cifs_llseek,
 	.unlocked_ioctl	= cifs_ioctl,
@@ -1886,7 +1886,7 @@ const struct file_operations cifs_file_strict_nobrl_ops = {
 	.fsync = cifs_strict_fsync,
 	.flush = cifs_flush,
 	.mmap_prepare = cifs_file_strict_mmap_prepare,
-	.splice_read = filemap_splice_read,
+	.splice_read = cifs_strict_splice_read,
 	.splice_write = iter_file_splice_write,
 	.llseek = cifs_llseek,
 	.unlocked_ioctl	= cifs_ioctl,
diff --git a/fs/smb/client/cifsfs.h b/fs/smb/client/cifsfs.h
index e54d3798eb..27d65e9d6b 100644
--- a/fs/smb/client/cifsfs.h
+++ b/fs/smb/client/cifsfs.h
@@ -108,6 +108,9 @@ int cifs_close(struct inode *inode, struct file *file);
 int cifs_closedir(struct inode *inode, struct file *file);
 ssize_t cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to);
 ssize_t cifs_strict_writev(struct kiocb *iocb, struct iov_iter *from);
+ssize_t cifs_strict_splice_read(struct file *in, loff_t *ppos,
+				struct pipe_inode_info *pipe, size_t len,
+				unsigned int flags);
 ssize_t cifs_file_write_iter(struct kiocb *iocb, struct iov_iter *from);
 ssize_t cifs_direct_write_iter(struct kiocb *iocb, struct iov_iter *from);
 ssize_t cifs_loose_read_iter(struct kiocb *iocb, struct iov_iter *iter);
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index ecec1a7a3b..68aa92a0f2 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3862,6 +3862,42 @@ cifs_strict_readv(struct kiocb *iocb, struct iov_iter *to)
 	return rc;
 }
 
+ssize_t
+cifs_strict_splice_read(struct file *in, loff_t *ppos,
+			struct pipe_inode_info *pipe, size_t len,
+			unsigned int flags)
+{
+	struct inode *inode = file_inode(in);
+	struct cifsInodeInfo *cinode = CIFS_I(inode);
+	struct cifs_sb_info *cifs_sb = CIFS_SB(inode);
+	ssize_t rc;
+
+	if (!CIFS_CACHE_READ(cinode))
+		return copy_splice_read(in, ppos, pipe, len, flags);
+
+	rc = netfs_start_io_read(inode);
+	if (rc < 0)
+		return rc;
+
+	if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL) {
+		struct cifsFileInfo *cfile = in->private_data;
+		struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
+
+		down_read(&cinode->lock_sem);
+		if (cifs_find_lock_conflict(cfile, *ppos, len,
+					    tcon->ses->server->vals->shared_lock_type,
+					    0, NULL, NULL, CIFS_READ_OP))
+			rc = -EACCES;
+		else
+			rc = filemap_splice_read(in, ppos, pipe, len, flags);
+		up_read(&cinode->lock_sem);
+	} else {
+		rc = filemap_splice_read(in, ppos, pipe, len, flags);
+	}
+	netfs_end_io_read(inode);
+	return rc;
+}
+
 static vm_fault_t cifs_page_mkwrite(struct vm_fault *vmf)
 {
 	return netfs_page_mkwrite(vmf, NULL);
-- 
2.53.0
