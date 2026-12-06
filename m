Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599681;
	b=JqjJi51H+Qf/6k6TYmMI2VDrx8hWMLswYjaI/nKxrFYOxc7nv6Zs2IruOiFBfKzPusXZ
	 p0BYcBVMEdUeZn/D9qKZEFBgN9h8RS/idAEAqDfs3nC5zLoyNcgP488UCiQX9CYqV9V0r
	 Q7khNVDrTjHxyyHr4nvpPU6fX8pej/O7EdzaFYzeTez62i5PaBiTta2oQgYFyzAvpbOJv
	 zP2CrY5XeSYWZNWvqiJCUK83JKxobUo82X7SitmKvH4XW5yltid/cdxM+Rh4F/G8UeFe0
	 2Fo7CVDKSHcdebhefk2Wz31gMmo78Faayyna5vlkwoUj40MaGfrpNbyIMlJ0fYZ00hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599681;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=hQUK7CWtWZIbkhRDLHZkSfIeE+swcQODAF1hHT1DY78=;
	b=esNhHWx/an3TtG2aMMnEUA+3P1VrggzIvqZtML+QbqjrfJsDkO8YyS51+45ZmY5Jk+IZ
	 VUG0jS+9FjoSYt+2wdI8xGj/xG04LRgZ99aFYRwc1SgEULBo4mxp/uyv03LDHx1oGocbk
	 se+X4LLQw6Qw5OhI1N5UnbptncdTj3FFqKe09YuCvAvvRZX4yqOFbwMm2FophuXSBSd7d
	 HYoCwZTNDMEnf++ldHhrWAzwmvRtUYZPPgwp+Om2FWcjglsA+mrTuefSK0MgN9arpzFOR
	 Jx5YUkgzpJJdbGDgipHmUtehQF6ZLm6o3ykP+gReC1D6iPUdpJDkIJxZjuZYwqHIQkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b="h/0rkhja";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0Rtpwc4I;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF13606A324
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 23:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF13606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=h/0rkhja;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0Rtpwc4I
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id E15DA1D00183
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 18:28:00 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 18:28:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796599680; x=
	1796686080; bh=hQUK7CWtWZIbkhRDLHZkSfIeE+swcQODAF1hHT1DY78=; b=h
	/0rkhjaTsyUEmsWbLQ+8MCR6gimr5aiV/3A8lB1gjCMm9lh51E55KSh3SfrMiIEl
	utBexgcMdvkK55oaiMegkn79HmwYrMu0ZdnhdeTGbytXpN67caHo9VsBOEJhnOe/
	C2SJxaPWOUJiDUyFRnuvCkKn/IQ6n8t3tUwMFWKXpy/soL3hQBVRrWMdAdKZoSEn
	aoelifQf51j6LxJVgLEobKPT4L8eUS+SW98Z/uj6zNijE9tgnzvkXWhuBS3ZgiMA
	Htj0sbtSyggvSq5NZnT3LMqO83D8cbyesoAZ1yB3U8hSsOylZN5DT9p0CBCWFsmD
	i/NRbyZD9WlMiIRhtCFeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796599680; x=1796686080; bh=h
	QUK7CWtWZIbkhRDLHZkSfIeE+swcQODAF1hHT1DY78=; b=0Rtpwc4IRTDA5B4nQ
	TIYQRz1M6gY+xedmJUmUD+cWKgd0BYukF1tjYNNzFL6jQJPINsrmjmax5Dah5hH6
	j+5ZIpxChqb6znPKYz9Qb834kXrFarijAH591nNwU2JBhR7s6nZj8jTiPbrt3MKB
	iOdI14e4f72EEyjHvurbFLBdcGxMfqpfUV38AL3Ze/v4uMnqxYbcG5cMgSMXRSJV
	FVL9kbz3iJ+AgJepqvVW8p7fdGZO2/B6G+Xq/wH5yLaslggS1kUUyQXCdXW35WWT
	it70w3dVWgojgmMpucnts07TOjUnHYHjROGDQImNjFvcwsP2bn8Qp2f5C0ZDVqEF
	raGDQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796599680; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:JMOa3cASQhM5B1j4QV9wTs8h27B2MDktj3gKPyqoluzglr/
	llt7otJQjDSWt+TE8cCUqTF6N9v97FW8bKt/Xj+8bDT4GUTfScSdMUCW3x13/2Lq
	VL0tT5uuysWlqbyC2X5/lO0u/3qwP97Dis3ciQkIhNq4+S/G40yU4WLXP4GWjY2m
	jPiUS+4mpLuWCIyLcYhf/ehobk9Ofr91lwniCdw2l5eFFOR52Zznk0elXsmesBFO
	3L3dGQIfgRPjpx9i6j/MB3wHCZ3uSlWChgqXqN3D9+S8Mak1M4I4wKsXP29Zbg8r
	Ib+v50GXhzqgdEDJQcTB3VKVxBLqPfoWLKFAmDA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uuiPEngrYXvMl6QA1SRNUfarRufHp+MQ1jdLtE0pixo=:OPHQ7Ppk+cQXE9C1265A2fzN34jkXpdpOOdsNAU3PtQ=;
X-ME-Sender: <xms:f-8VaxHPjmL7gnSQL5tv-HcpMrfJlkqGrYbXOCVr1HUqqQVRrvTKNg>
    <xme:f-8VawWObFtz9-yKFUmSEZTjYuuPAS00VVjwrlm1-FF1q5H_XhUcdA0O3-fa92S4n
    yJIzakVI0N5-J6T2R8cDRKqHWtIq-MtG_khkQtS1CJc-so9v8f_sqU>
X-ME-Received: <xmr:f-8Va5yEq9_dZkutLMi5Nc4dJKZIgGme_3ZRQtGVSUws8Bkic14L028hZRoozHj3>
X-ME-Proxy-Cause: dmFkZTGgIQEUTurfEIagBDO0d7KSq1EScd300Fm5wuVh5KNqeF7mc1mT2TcMJYVgbUfKf7
    cW6DSKyMixwhDTc2/hHYffX/UT5G4A4a/w10RonAKNxr5i6UBQCy7Ub3ezz4GeXKjkLMj7
    xtYhE1ormIQWWVW/J1XGW9zBcWwf4rPkyZGyixtjDvkNzj/z3LEnwLHnjI3MrJWZqO8DWr
    zif9BhhnjR+t/4rT4vZZboln8XmzJVZefT7gN9Qc9Uro2ju1JCv6hWAu+KZrS487SmJhpV
    bKlCU8nHIiXIsXA4i0jMFZA6f2tCGbu1v/uXwmeeow+6TG7hWUbHYssAe09Coe5qjfo6ZN
    jbuzgj/zQWs/r4eanUZad3VyoeFY2dp5HURIzzt+N8wOYoWpVMHSjZwk4WVca6FueQPnz9
    ohb5gab2U76m5Hsq6aNGjIVjKjJqnCuheDRsSTTIu/s6xjQJvZWFMdl7vC0i7S+9m0OvPJ
    Gnodv8U6GWHVVPCypWKAGTnRMygS2qQvmYQNcv762GRgFQzq0T+t3XieKJIj88xWFEpBoc
    SulhpZPRTeNvDjLJfkkQdLapOLAqWPpqe6dWPFapfjZuLRDRVNrPivu6Fo5Lo0gJtOE2ay
    /XMqSDb5mcA85Z5Hdg9IOReEOUTtXc6K2c3n3wJxuY2f9ik6f2PT3AKsHQlw
X-ME-Proxy: <xmx:f-8Va1Scs70Hf69yOKga4a-9ubjazAnVj3Isu7svn5oC19a5_B2KdQ>
    <xmx:f-8Va1hYIJwlofRGbNcj4vZKTsDwM3AiXoC8ga2853n4ZC2ANZ-GXQ>
    <xmx:f-8Va8mN-HzDAe7zW-I95_AnosazCpOiZ3MmSGqKbBBp_22GzTEj5w>
    <xmx:f-8Va4vJoA_lZEQcOCc2xXFiDLU4jSEZMTzm1jS5nOAAgBaP2J1y7Q>
    <xmx:gO8Va7JpiZ_W298UYXa8KUIa1ChoJNjTPl_yCPedEhlE6jGsVDm4bsae>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:27:59 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Gael Blivet <gael.blivet@gmail.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/4] ksmbd: check the rename share access without a handle reference
Date: Sun,  6 Dec 2026 17:27:47 -0600
Message-ID: <20261206232750.2157914-2-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206232750.2157914-1-icb@fastmail.org>
References: <20261206232750.2157914-1-icb@fastmail.org>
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

A rename can deadlock when the client closes a handle of the parent
directory at the same time.

ksmbd_vfs_rename() locks the parent directory and then looks up an open
handle of it, to check the share access of that handle. The lookup
takes a reference, and the rename drops the reference while the
directory is still locked. If the client closed the handle in between,
that reference is the last one, and dropping it closes the handle.

That close can need the lock that the rename holds. Closing a
delete-on-close handle of the directory removes the directory, and
closing a handle of a stream of the directory can remove the stream.
The rename then never finishes, and the directory stays locked. The
close also takes write access to the mount. That can wait for a freeze
of the file system, and the freeze waits for the rename.

The check only reads the access and the share mode of the handle. Read
them under the lock of the handle list, without a reference. The check
can then never be the last user of a handle. It looks at the same
handle as before, and at none if that handle is being closed.

Fixes: 74d7970febf7 ("ksmbd: fix racy issue from using ->d_parent and ->d_name")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
v3: New patch.

 fs/smb/server/smb2pdu.c   |  2 +-
 fs/smb/server/vfs.c       | 21 ++++-------------
 fs/smb/server/vfs.h       |  3 +--
 fs/smb/server/vfs_cache.c | 47 +++++++++++++++++++++++----------------
 fs/smb/server/vfs_cache.h |  2 +-
 5 files changed, 35 insertions(+), 40 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a7bf61a6fd6a..7363fe350e4c 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -9028,7 +9028,7 @@ static int smb2_rename(struct ksmbd_work *work,
 	if (!file_info->ReplaceIfExists)
 		flags = RENAME_NOREPLACE;
 
-	rc = ksmbd_vfs_check_rename_share(work, &fp->filp->f_path);
+	rc = ksmbd_vfs_check_rename_share(&fp->filp->f_path);
 	if (rc)
 		goto out;
 
diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index dd0b4ee549a6..776c711f04b7 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -741,30 +741,17 @@ int ksmbd_vfs_link(struct ksmbd_work *work, const char *oldname,
 	return err;
 }
 
-int ksmbd_vfs_check_rename_share(struct ksmbd_work *work,
-				 const struct path *old_path)
+int ksmbd_vfs_check_rename_share(const struct path *old_path)
 {
-	struct ksmbd_file *parent_fp;
 	struct dentry *parent;
 	int err = 0;
 
 	parent = dget_parent(old_path->dentry);
-	if (!d_inode(parent)) {
-		dput(parent);
-		return 0;
-	}
-	parent_fp = ksmbd_lookup_fd_inode(parent);
-	dput(parent);
-	if (!parent_fp)
-		return 0;
-
-	if ((parent_fp->daccess & FILE_DELETE_LE) ||
-	    (!parent_fp->attrib_only &&
-	     !(parent_fp->saccess & FILE_SHARE_DELETE_LE))) {
+	if (d_inode(parent) && ksmbd_dir_blocks_rename(parent)) {
 		ksmbd_debug(VFS, "parent dir blocks delete sharing\n");
 		err = -ESHARE;
 	}
-	ksmbd_fd_put(work, parent_fp);
+	dput(parent);
 	return err;
 }
 
@@ -853,7 +840,7 @@ int ksmbd_vfs_rename(struct ksmbd_work *work, struct ksmbd_file *old_fp,
 		goto out3;
 	}
 
-	err = ksmbd_vfs_check_rename_share(work, old_path);
+	err = ksmbd_vfs_check_rename_share(old_path);
 	if (err)
 		goto out3;
 
diff --git a/fs/smb/server/vfs.h b/fs/smb/server/vfs.h
index a6a42e979022..7d522aa65786 100644
--- a/fs/smb/server/vfs.h
+++ b/fs/smb/server/vfs.h
@@ -91,8 +91,7 @@ int ksmbd_vfs_link(struct ksmbd_work *work,
 int ksmbd_vfs_getattr(const struct path *path, struct kstat *stat);
 int ksmbd_vfs_rename(struct ksmbd_work *work, struct ksmbd_file *old_fp,
 			 char *newname, int flags);
-int ksmbd_vfs_check_rename_share(struct ksmbd_work *work,
-				 const struct path *old_path);
+int ksmbd_vfs_check_rename_share(const struct path *old_path);
 int ksmbd_vfs_truncate(struct ksmbd_work *work,
 		       struct ksmbd_file *fp, loff_t size);
 struct srv_copychunk;
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 373a619530f9..216a924a44f9 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -693,8 +693,8 @@ static void __ksmbd_remove_durable_fd(struct ksmbd_file *fp)
 	idr_remove(global_ft.idr, fp->persistent_id);
 	/*
 	 * Clear persistent_id so a later __ksmbd_close_fd() that runs from a
-	 * delayed putter (e.g. when a concurrent ksmbd_lookup_fd_inode()
-	 * walker held the final reference) does not re-issue idr_remove() on
+	 * delayed putter (e.g. when another holder of a reference dropped
+	 * the final one) does not re-issue idr_remove() on
 	 * an id that idr_alloc_cyclic() may have already handed out to a new
 	 * durable handle.
 	 */
@@ -1464,30 +1464,39 @@ struct ksmbd_file *ksmbd_lookup_fd_cguid(char *cguid)
 	return fp;
 }
 
-struct ksmbd_file *ksmbd_lookup_fd_inode(struct dentry *dentry)
+/*
+ * Returns whether an open handle of the directory @dir blocks the rename of
+ * an entry in it, because the handle has DELETE access or does not share
+ * delete. Only the first handle of @dir on the list is checked, and none if
+ * that handle is being closed. No reference to the handle is taken, so the
+ * check cannot close it and can run under the locks of the rename.
+ */
+bool ksmbd_dir_blocks_rename(struct dentry *dir)
 {
 	struct ksmbd_file	*lfp;
 	struct ksmbd_inode	*ci;
-	struct inode		*inode = d_inode(dentry);
+	struct inode		*inode = d_inode(dir);
+	bool			ret = false;
 
 	read_lock(&inode_hash_lock);
-	ci = __ksmbd_inode_lookup(dentry);
+	ci = __ksmbd_inode_lookup(dir);
 	read_unlock(&inode_hash_lock);
 	if (!ci)
-		return NULL;
+		return false;
 
 	down_read(&ci->m_lock);
 	list_for_each_entry(lfp, &ci->m_fp_list, node) {
-		if (inode == file_inode(lfp->filp)) {
-			lfp = ksmbd_fp_get(lfp);
-			up_read(&ci->m_lock);
-			ksmbd_inode_put(ci);
-			return lfp;
-		}
+		if (inode != file_inode(lfp->filp))
+			continue;
+		if (lfp->f_state == FP_INITED && atomic_read(&lfp->refcount))
+			ret = (lfp->daccess & FILE_DELETE_LE) ||
+			      (!lfp->attrib_only &&
+			       !(lfp->saccess & FILE_SHARE_DELETE_LE));
+		break;
 	}
 	up_read(&ci->m_lock);
 	ksmbd_inode_put(ci);
-	return NULL;
+	return ret;
 }
 
 bool ksmbd_has_other_nonposix_open(struct dentry *dentry)
@@ -1924,9 +1933,9 @@ static void ksmbd_scavenger_dispose_dh(struct ksmbd_file *fp)
 
 	/*
 	 * Drop both the durable lifetime reference and the transient reference
-	 * taken by the scavenger under global_ft.lock.  If a concurrent
-	 * ksmbd_lookup_fd_inode() (or any other m_fp_list walker) snatched fp
-	 * before the unlink above, that holder owns the final close via
+	 * taken by the scavenger under global_ft.lock.  If another holder
+	 * took a reference to fp before the unlink above, that holder owns
+	 * the final close via
 	 * ksmbd_fd_put() -> __ksmbd_close_fd().  Otherwise the scavenger is
 	 * the last putter and finalises fp here.
 	 */
@@ -2003,9 +2012,9 @@ static int ksmbd_durable_scavenger(void *dummy)
 					__ksmbd_remove_durable_fd(fp);
 					/*
 					 * Take a transient reference so fp
-					 * cannot be freed by an in-flight
-					 * ksmbd_lookup_fd_inode() that found
-					 * it through f_ci->m_fp_list while we
+					 * cannot be freed by another holder
+					 * that found it through
+					 * f_ci->m_fp_list while we
 					 * drop global_ft.lock and reach the
 					 * m_fp_list unlink in
 					 * ksmbd_scavenger_dispose_dh().
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index 7498167c6734..bc5b4ff101f1 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -234,7 +234,7 @@ ksmbd_lookup_fd_app_instance_id_next(char *app_instance_id, int *cursor);
 int ksmbd_close_fd_app_instance_id(struct ksmbd_work *work,
 				 struct ksmbd_file *fp, bool *closed);
 struct ksmbd_file *ksmbd_lookup_fd_cguid(char *cguid);
-struct ksmbd_file *ksmbd_lookup_fd_inode(struct dentry *dentry);
+bool ksmbd_dir_blocks_rename(struct dentry *dir);
 bool ksmbd_has_other_nonposix_open(struct dentry *dentry);
 bool ksmbd_has_nonposix_open_child(struct ksmbd_file *old_fp);
 unsigned int ksmbd_open_durable_fd(struct ksmbd_file *fp);
-- 
2.47.3

