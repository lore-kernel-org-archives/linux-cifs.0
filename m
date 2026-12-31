Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728521;
	b=VxccBthWOrUmGUTGxH/oEMfx+AbP0xvniiUS7R5ituqq1M4JM+WNK+VpKFjfb5DQo5p7
	 NGeu6ocZaPHsHt5WVIq5ekjwP5EsTOe3h9Eg3tRQGAuP+3ywhqoXr7XWR1G3UrVJwdDO/
	 bPHJ804XfS27lAAbnYTedxwQ9OEAJuyzKrmWcmYz+VWER/tIMPSDhkk1M6y1fTlxA+I8d
	 puyWdn78MFUkkkmNnCeOD7PTUFbC5xZbI298ueV7BQnE8Pq7T8cV/TAuATge3tLlY86Nx
	 EoT9Ny71FvM8OqGdoQABIj37v5FP+DAg+XK0I8+ZGwp3hAQc6hzsde1WGNjbhTkwJ2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728521;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Irkq42OIAepKcNC2whCXwaEPmj8qYlDhjqXkAbIlbao=;
	b=qlFQheFYVElVlh+QJtXqXaL9JQTscJTrZ9fJieGEaZyd0+5vIpxSExpJpv6q/1O7a54Y
	 UHbYOSwdf0YQ8dXiLDdap2UVyWWe9T6qGqbpSnD6RnE2IH9QwhYQeR29HCFXaaNOy2tGP
	 APZIZYybabtMrJt30KRVCmfRZ4NcF44DIh/bwJ/TAmhatWQ3QGmdL4Zm3mtNc8Y0VLKkA
	 yrOWQ9VaKupR9LA186jAvd7X01LznnkFPHrmp2k6Q3wP67C/sDfm2hHvqjTCdu7spJCVt
	 eGj9IDmnAbXrCnOH+RKwx6txU6/rriTOyjJMrpSBtowcfeelPGTk5Wi3k1EZs+tWMNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI2q3JMq;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CED19606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 14:48:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CED19606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vI2q3JMq
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so72854375e9.3
        for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 06:48:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728519; x=1799333319; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Irkq42OIAepKcNC2whCXwaEPmj8qYlDhjqXkAbIlbao=;
        b=vI2q3JMq47jByQ1jd50U51MD1gF2s4gnpfYBgXCqPwpq6ksVGbMNEBLrDzbNJHsS2l
         hAqH4oVfpWvLaZsXfHiBpi06w+HbMWnVbLZCqT+JTBDaaY+lw2CixgNdY3Rtd1ZI4iJJ
         H9eTg9dnJicynjcuDkTwFXePiDSnc3okaET31okJINuu7Fs6liSTFkD1SNviXW5ol8Jy
         CUQgKR/fATLNmdw12OfuSTxH3T9W3+TxI2uhhXXCSzEuslTanAb94NmrGXr8h7MRcSdV
         rrHdTRfn4MiT8XQI86HeQfi3OUm+AgICj5x1hQICsmehWheV5vCMwbZ2/Jn6kV3dtDou
         6mnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728519; x=1799333319;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Irkq42OIAepKcNC2whCXwaEPmj8qYlDhjqXkAbIlbao=;
        b=ZKG5AytOrDfYkVjSAG8888/Ka4snZa7hhffdu1PD8lQ17LluFtMwOzzL8asRWHKIA7
         yHCcQyDBPSQBxzGZj5vOG6fNdpizubX0Ye89mgGUdG/HMN65bLdUyzt2yfc2zLGguRwL
         OC4Fml7weTltXI3W6MZBkRNY7orkL49UhgvLZ182YTBKJJ38YZZ9q9PklzwnKfLmga2V
         nXouPxje7/QDAPpQVtc0zx4Qm18FOs9RD9mEwDE6y4qfIKwycrtIGpdnL15QaQsH6O4P
         oy57q/8uZD+vhRsJIW9sR5jB+vp6kopVarwn4i4oQEWUyzaGAdzqsXrYT+WE3KoFz/gv
         rPEw==
X-Forwarded-Encrypted: i=1; AL+hErG+4GwwLveorlDjePIb2Ueu92RBwrbDwb2rQfMhXlUa974y9eQG/zoC3EpcNvUvvXs2J1eUghCbwi9g@vger.kernel.org
X-Gm-Message-State: AB4q+uHePfj/cmlSFCaAQY1wqodJRe0HafUbX67MxI617lQezdrWgSg9
	5oA+SSTRBQIEhxeztBU3C3ShYHjbP6CmgLOTeWIqqu9HoJsKdTHFQe5l
X-Gm-Gg: AZFdTZfObOpihELSUYEsl/aKAQIfrr/gRV5sIf1j18AF9yu7YuTWjtM8P/QbNt/MNy5
	9mYUfWdZgGWUAPiv0GTBQcckWl6gywqyrU+weDXMnI0X2PZdkvQSHjjIBsLvHvtC66EeO0yMHvj
	clhNwnhoEq+InfEE/AcljElEqtNhkmKPeEphtzZ9AnTJijWBMp9F+YEtD8TrRZM9PjqJcJHydKb
	Gq9UUhCIF5SRdpSrMA2pUOuMiKBVwQryV8eq1JEN1vpJzBXudZ8fRah+ShuNhWxVXz+VWqF3jho
	VoAvxB+DeuYty+SJBMGyDmC3JYd67E5uwRLrSbBroeQ39/w9sJSP0LBrFpRHCvNTs0zvPBJGKVQ
	Rvr9bDQSXY9/aS3++EIMoXEuunFmNS3wc+k+Uxdj9kM63qQQz/GsVRforVI+cB6Q06wdPDoklMb
	Ess7zKrkSX24yNaatmNs3ia7Li+w4cYnvPKxbjA7r6fmNlqxpS3SBjByZWZCBhkxp3Mjdhc8SLt
	hNFDbJE8nKdfVeRUdKjsySAM8AVUZlbhqHiK+blogXJ4jRNkO2goZnGJbnCimSjSO11Mz1O9nar
	QgyQdmkokd4ZqV6JU/pfB3n71/nCOoXsD7hVART/P1LgEJ7sFZEFgFgfy0O3cFSZ6pn05EQqnY5
	Rd+c4BXQU81GqR3htV20zEbvgVYxU/Xk11ppCh2dRzOYQs/xm21zz2dGOXd6mE1//uchX9mf/re
	1HciRKY3lHuD/rmft2IDE=
X-Received: by 2002:a05:600c:37c7:b0:4bd:9fe0:fa2f with SMTP id 5b1f17b1804b1-4bdcf8dc9b0mr481906395e9.30.1798728519121;
        Thu, 31 Dec 2026 06:48:39 -0800 (PST)
Received: from blackwall.tailbdbaf1.ts.net (185-73-105-58.static.wolfnet.cz. [185.73.105.58])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm66897452f8f.54.2026.12.31.06.48.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:48:38 -0800 (PST)
From: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH v2 2/3] smb: client: clear setuid and setgid on FICLONE
Date: Thu, 31 Dec 2026 14:43:49 +0000
Message-ID: <20261231144350.1122267-3-lesnichenko.study@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
References: <20261231144350.1122267-1-lesnichenko.study@gmail.com>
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

cifs_remap_file_range() changes the content of the target file, but doesn't
call file_modified(). So where the setuid and setgid bits are stored on the
server, as with modefromsid, they survive a clone, while write(),
truncate(), fallocate() and copy_file_range() clear them. generic/673 fails
with modefromsid.

Commit bf3c90ee1efe ("cifs: copy_file_range needs to strip setuid bits and
update timestamps") added the call to the copy path only.

Call it before the invalidate lock is taken. Clearing the bits can make the
server break our own lease, and before the client acknowledges the break
cifs_oplock_break() may have to zap the mapping, which takes that lock in
filemap_invalidate_inode(). It also has to come before dirty folios are
discarded, as it can fail. The inode lock is still held, as notify_change()
needs it, so a concurrent write to the target can delay the acknowledgment,
as it can for write(), fallocate() and chmod().

Don't call it if the share can't clone, so that a FICLONE that fails with
EOPNOTSUPP keeps the mode and the times of the target. A clone that the
server refuses for another reason still clears the bits, as a failed
write() does. And a clone now fails if the bits have to be cleared and the
server refuses that. From file_modified() on, mark the attributes stale on
every error path, not only if the clone itself fails.

Fixes: 04b38d601239 ("vfs: pull btrfs clone API to vfs layer")
Cc: stable@vger.kernel.org # needs adjustments for <= 7.2
Signed-off-by: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
---
v2: only if the share can clone; attributes marked stale on every error
path from file_modified() on.

I can send backports for the stable trees.

cifs_file_copychunk_range() calls file_modified() with the invalidate lock
held, so it can wait for its own lease break in the same way. That needs a
separate fix.

 fs/smb/client/cifsfs.c |   33 +++++++++++++++++++++++++++------
 1 file changed, 27 insertions(+), 6 deletions(-)

diff --git a/fs/smb/client/cifsfs.c b/fs/smb/client/cifsfs.c
index d1c12eab3df0..b2f074d63d9d 100644
--- a/fs/smb/client/cifsfs.c
+++ b/fs/smb/client/cifsfs.c
@@ -1495,6 +1495,7 @@ static loff_t cifs_remap_file_range(struct file *src_file, loff_t off,
 	unsigned long long i_size, new_size;
 	unsigned long long destend, fstart, fend;
 	unsigned int xid;
+	bool can_clone;
 	int rc;
 
 	if (remap_flags & REMAP_FILE_DEDUP)
@@ -1521,22 +1522,40 @@ static loff_t cifs_remap_file_range(struct file *src_file, loff_t off,
 	 * server could even support copy of range where source = target
 	 */
 	lock_two_nondirectories(target_inode, src_inode);
-	filemap_invalidate_lock(target_inode->i_mapping);
 
 	if (len == 0) {
 		loff_t src_size = i_size_read(src_inode);
 
 		if (off > src_size) {
 			rc = -EINVAL;
-			goto unlock;
+			goto unlock_inodes;
 		}
 		len = src_size - off;
 		if (!len) {
 			rc = 0;
-			goto unlock;
+			goto unlock_inodes;
+		}
+	}
+
+	/*
+	 * Clear setuid and setgid, unless the server can't clone anyway. Not
+	 * under the invalidate lock: this can make the server break our own
+	 * lease, and cifs_oplock_break() takes that lock to zap the mapping.
+	 * And before dirty folios are discarded, as it can fail.
+	 */
+	can_clone = target_tcon->ses->server->ops->duplicate_extents &&
+		    (le32_to_cpu(target_tcon->fsAttrInfo.Attributes) &
+		     FILE_SUPPORTS_BLOCK_REFCOUNTING);
+	if (can_clone) {
+		rc = file_modified(dst_file);
+		if (rc) {
+			target_cifsi->time = 0;
+			goto unlock_inodes;
 		}
 	}
 
+	filemap_invalidate_lock(target_inode->i_mapping);
+
 	cifs_dbg(FYI, "clone range\n");
 
 	/* Flush the source buffer */
@@ -1591,8 +1610,9 @@ static loff_t cifs_remap_file_range(struct file *src_file, loff_t off,
 
 	rc = -EOPNOTSUPP;
 	if (target_tcon->ses->server->ops->duplicate_extents) {
-		rc = target_tcon->ses->server->ops->duplicate_extents(xid,
-			smb_file_src, smb_file_target, off, len, destoff);
+		if (can_clone)
+			rc = target_tcon->ses->server->ops->duplicate_extents(xid,
+				smb_file_src, smb_file_target, off, len, destoff);
 		if (rc == -EOPNOTSUPP) {
 			/*
 			 * copy_file_range syscall man page indicates EINVAL
@@ -1616,6 +1636,7 @@ static loff_t cifs_remap_file_range(struct file *src_file, loff_t off,
 		}
 	}
 
+unlock:
 	/*
 	 * On success, duplicate_extents already updated the target inode attrs
 	 * or marked them stale if the refresh failed.  On failure, mark attrs
@@ -1623,8 +1644,8 @@ static loff_t cifs_remap_file_range(struct file *src_file, loff_t off,
 	 */
 	if (rc)
 		CIFS_I(target_inode)->time = 0;
-unlock:
 	filemap_invalidate_unlock(target_inode->i_mapping);
+unlock_inodes:
 	/* although unlocking in the reverse order from locking is not
 	   strictly necessary here it is a little cleaner to be consistent */
 	unlock_two_nondirectories(src_inode, target_inode);
