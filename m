Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798013340;
	b=ya5g0oQY6oNVYzdgd1i9jNyDiKqykyEC2x0lXSss9XrlyyOPUv9noSorez8Y3h8CcAVY
	 CtWTvAkWvFyzcvimolHttI0VlEdbHyWP8/GfKGncl3PxxM/CrDWsHMPTOG1RdfFPO29zP
	 QI5orEmfw/UvQQhRL11KoMAtwWYV9c4aH/+uTNId9kS6qQtouGBHuBfJgzSILPOvs3s6w
	 C1D9H0eJT2NGQ4R7cmhcuPhPd2Kkrv6ggSgFJ8roaEPstYWYqnHWI1ooK2oHFebDwZ+Kw
	 v9kXz2ABJhVHvKBADjM7jGI0nrJgl7oiEobvV9GRdlBcmQq7Xf0Yf/lfVIqNxc5LM1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798013340;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:Mime-Version:X-Mailer:Message-ID:
	 Subject:From:To:Cc:Content-Type;
	bh=eVJSu+Cg0mEfz1emrNaMyFrzQIzW9cOdkcUwrQQ0B7U=;
	b=UonNgsv/ErWZrqM7vLNJ6FjFH8W0kU6qj1/5yvpa79oYQ9az/z9CmQ/y2v9qUar1J9xe
	 ebsaQp1qajTVdFsvhdGdgv+z0b8FnKVZ0zDE/yppoLwhWm7D1STTWD65l2/OWTYcAyEsp
	 jtkrMBD1uyNriJIbYXuD7aw0HhL2o6yetfrcNM2/2zm86zIJT/1ErW7hrDFeDeFaGBWXJ
	 8Jq6leM7BzmpYqYvJQ1DEpAgW+QkjwqW7KvcCtWr/MGNN9iAz5hkhhc+cU727ZT7xt7n3
	 4gU3yp1hqVfS67MDQ7ldzSy8rWGXi644q0n4Ww+Ek3gZKzLELer5eB9ri1vSZyazvTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E1KcYF24;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4358A606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:09:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4358A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--zhenwenliang.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=E1KcYF24
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-7364a8b87a1so2067372eaf.3
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 00:09:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798013339; x=1798618139; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eVJSu+Cg0mEfz1emrNaMyFrzQIzW9cOdkcUwrQQ0B7U=;
        b=E1KcYF24ODu6PZmbxzbd5h3WDXYFApskNTWOEbZi/w+8LTZzsqVsscMfF9IjjABb2e
         z3mOgnEjWXCziu0fVC6EknkIiMO2Ke/IJSNGlJajI9zl7hpzgzQmLTSDnNOIW4j4Xnnv
         85FdpBgw/Hv70CoqWexdQ7nM5EuWMmcCpyY1rv44IjG2QdrF0BLcPedA7Y9GhAWaY+xe
         e8xa3LYbmCH1L0jRzBveE3wUbMgMQbSY+8H/HKH/Veo/vSxZbHy1AnF9pUU+5J7Pu++S
         Jr7u1BeLsNv1F2uAlc8RnjE4lkdUbRHWgBFNXXzKKVtBnvzUUrjd6slAiCZHoTW0tadG
         nVwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798013339; x=1798618139;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eVJSu+Cg0mEfz1emrNaMyFrzQIzW9cOdkcUwrQQ0B7U=;
        b=PF5tW9Y7CXKh18u/cyatzf6GcXBgu5/hAkW8cqNk3Av8KqSrQLQzGxXmnTiJpGzaAf
         qE+G8p71utFf0l8GVOtX4ztR9iwluY6IzVm/oFiyjXhrHZj2VXkwMmAEocer5aX4Y9d6
         plIQ3A7j+LI5bSZNRyIlooWMnOVwGCqfkoH62s6/VnJscqb47ZipBQzdy/+UvjlY8lAk
         XlVMjHA1k2tvMbYlj64k/I2NOy599rXnBcF6CUOnhC3NFVylydGVsSRyt51IpKM8XmLv
         8j1Tk6b+3aNukLFbRQkpC1xOMyWXi2RjCJZl4MHXHirRmiTePzcyNmS29B1jXgFo310H
         XntA==
X-Gm-Message-State: AB4q+uFReFV52W6UrqEsfH6oB5GUxMgrdtSBMA//1e7zxWKj6umyyPC0
	sT8j6OfIvhM/nbvbvbu+w4fJMOQERKX9+EXpxCbaq8VcqAXNwx+2RO4OBXageifh6s1LaHhg2o9
	q8EByGpZjgMEedJ7CN8Si6prTw1OJpFPDt9ZtbmiaL9PIai1WnamyZH0M2IWgRjyIj9yQuithQj
	l7/C3GNa8i9mWPY8fhxBQ1//2jvuVA5I01gMERxigpxNQol93T9cSwsV82+fiAE1c5qZTaevNXS
	A==
X-Received: from jacop13-n1.prod.google.com ([2002:a05:6638:e84d:10b0:624:cd91:616e])
 (user=zhenwenliang job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6808:5395:b0:53c:7298:3591 with SMTP id 5614622812f47-589a04966fcmr4064786b6e.1.1798013338803;
 Wed, 23 Dec 2026 00:08:58 -0800 (PST)
Date: Wed, 23 Dec 2026 08:08:57 +0000
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261223080857.345660-1-zhenwenliang@google.com>
Subject: [PATCH] smb: client: only reuse our own handles in cifs_get_readable_path()
From: Zhenwen Liang <zhenwenliang@google.com>
To: linux-cifs@vger.kernel.org, samba-technical@lists.samba.org
Cc: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>, 
	Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, 
	Tom Talpey <tom@talpey.com>, Bharath SM <bharathsm@microsoft.com>
Content-Type: text/plain; charset="UTF-8"

cifs_get_readable_path() walks tcon->openFileList, which holds the open
files of every superblock using the tcon, matches by path, drops the
lock and only then takes a reference with find_readable_file(). A stat
on one mount can thus pick a file of another mount of the same share,
use a cinode that may already be freed, and keep a reference that the
other mount's cifs_kill_sb() does not wait for.

Skip files of other superblocks, and take the reference before
dropping tcon->open_file_lock.

Reproduced on next-20261217 with two mounts of a loopback samba share
(same user, different actimeo): unmounting one while stat runs on the
other left busy inodes on 97 of 8442 unmounts, and once oopsed in
_cifsFileInfo_put(); with this patch, none in 12443 unmounts.

This problem was found with AI-assisted search for siblings of recent
fixes; I have reviewed the analysis and the patch.

Fixes: 496902dc173d ("cifs: add a helper to find an existing readable handle to a file")
Cc: stable@vger.kernel.org
Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
---
cifs_get_writable_path() has the same walk for callers without an
inode (smb2_create_reparse_inode() in this tree); not exercised by the
reproducer, so not changed here.

 fs/smb/client/cifsproto.h |  4 ++--
 fs/smb/client/file.c      | 18 ++++++++++++++----
 fs/smb/client/link.c      |  2 +-
 fs/smb/client/smb2inode.c |  6 +++---
 4 files changed, 20 insertions(+), 10 deletions(-)

diff --git a/fs/smb/client/cifsproto.h b/fs/smb/client/cifsproto.h
index df5837a..b05c308 100644
--- a/fs/smb/client/cifsproto.h
+++ b/fs/smb/client/cifsproto.h
@@ -153,8 +153,8 @@ int cifs_get_writable_path(struct cifs_tcon *tcon, const char *name,
 struct cifsFileInfo *__find_readable_file(struct cifsInodeInfo *cifs_inode,
 					  unsigned int find_flags,
 					  unsigned int open_flags);
-int cifs_get_readable_path(struct cifs_tcon *tcon, const char *name,
-			   struct cifsFileInfo **ret_file);
+int cifs_get_readable_path(struct cifs_tcon *tcon, struct cifs_sb_info *cifs_sb,
+			   const char *name, struct cifsFileInfo **ret_file);
 int cifs_get_hardlink_path(struct cifs_tcon *tcon, struct inode *inode,
 			   struct file *file);
 int decode_negTokenInit(unsigned char *security_blob, int length,
diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 50c6d51..5fd0e47 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3445,8 +3445,8 @@ int cifs_get_writable_path(struct cifs_tcon *tcon, const char *name,
 }
 
 int
-cifs_get_readable_path(struct cifs_tcon *tcon, const char *name,
-		       struct cifsFileInfo **ret_file)
+cifs_get_readable_path(struct cifs_tcon *tcon, struct cifs_sb_info *cifs_sb,
+		       const char *name, struct cifsFileInfo **ret_file)
 {
 	struct cifsFileInfo *cfile;
 	void *page = alloc_dentry_path();
@@ -3456,7 +3456,17 @@ cifs_get_readable_path(struct cifs_tcon *tcon, const char *name,
 	spin_lock(&tcon->open_file_lock);
 	list_for_each_entry(cfile, &tcon->openFileList, tlist) {
 		struct cifsInodeInfo *cinode;
-		const char *full_path = build_path_from_dentry(cfile->dentry, page);
+		const char *full_path;
+
+		/*
+		 * tcon->openFileList is shared by all superblocks using this
+		 * tcon. Only use our own handles: cifs_kill_sb() of another
+		 * superblock does not wait for a reference taken here.
+		 */
+		if (CIFS_SB(cfile->dentry) != cifs_sb)
+			continue;
+
+		full_path = build_path_from_dentry(cfile->dentry, page);
 		if (IS_ERR(full_path)) {
 			spin_unlock(&tcon->open_file_lock);
 			free_dentry_path(page);
@@ -3466,9 +3476,9 @@ cifs_get_readable_path(struct cifs_tcon *tcon, const char *name,
 			continue;
 
 		cinode = CIFS_I(d_inode(cfile->dentry));
+		*ret_file = find_readable_file(cinode, FIND_ANY);
 		spin_unlock(&tcon->open_file_lock);
 		free_dentry_path(page);
-		*ret_file = find_readable_file(cinode, FIND_ANY);
 		return *ret_file ? 0 : -ENOENT;
 	}
 
diff --git a/fs/smb/client/link.c b/fs/smb/client/link.c
index e865aee..22d8209 100644
--- a/fs/smb/client/link.c
+++ b/fs/smb/client/link.c
@@ -335,7 +335,7 @@ int smb2_query_mf_symlink(const unsigned int xid,
 	u32 dlen;
 	int rc;
 
-	cifs_get_readable_path(tcon, full_path, &cfile);
+	cifs_get_readable_path(tcon, cifs_sb, full_path, &cfile);
 	*pbytes_read	= 0;
 again:
 	flags		= 0;
diff --git a/fs/smb/client/smb2inode.c b/fs/smb/client/smb2inode.c
index cc29ff0..4784680 100644
--- a/fs/smb/client/smb2inode.c
+++ b/fs/smb/client/smb2inode.c
@@ -919,7 +919,7 @@ int smb2_query_path_info(const unsigned int xid,
 	in_iov[1] = in_iov[0];
 	in_iov[2] = in_iov[0];
 
-	cifs_get_readable_path(tcon, full_path, &cfile);
+	cifs_get_readable_path(tcon, cifs_sb, full_path, &cfile);
 	oparms = CIFS_OPARMS(cifs_sb, tcon, full_path, FILE_READ_ATTRIBUTES,
 			     FILE_OPEN, create_options, ACL_NO_MODE);
 	rc = smb2_compound_op(xid, tcon, cifs_sb, full_path,
@@ -998,7 +998,7 @@ int smb2_query_path_info(const unsigned int xid,
 				     FILE_READ_EA | SYNCHRONIZE,
 				     FILE_OPEN, create_options |
 				     OPEN_REPARSE_POINT, ACL_NO_MODE);
-		cifs_get_readable_path(tcon, full_path, &cfile);
+		cifs_get_readable_path(tcon, cifs_sb, full_path, &cfile);
 		free_rsp_iov(out_iov, out_buftype, ARRAY_SIZE(out_iov));
 		rc = smb2_compound_op(xid, tcon, cifs_sb, full_path,
 				      &oparms, in_iov, cmds, num_cmds,
@@ -1480,7 +1480,7 @@ int smb2_query_reparse_point(const unsigned int xid,
 
 	cifs_dbg(FYI, "%s: path: %s\n", __func__, full_path);
 
-	cifs_get_readable_path(tcon, full_path, &cfile);
+	cifs_get_readable_path(tcon, cifs_sb, full_path, &cfile);
 	oparms = CIFS_OPARMS(cifs_sb, tcon, full_path,
 			     FILE_READ_ATTRIBUTES | FILE_READ_EA | SYNCHRONIZE,
 			     FILE_OPEN, OPEN_REPARSE_POINT, ACL_NO_MODE);
-- 
2.98.0.rc2.307.g244b56dba8-goog

