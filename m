Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059418;
	b=kB0nw+/UGVnRXu8rwhknhxgB0+YIuMd1jVL65pxnbO5EpdfzNcPDLs9U7YqtoplEqB+1
	 4fJlE0dxWz8mGK6pL0Ua1PJf/x1NIoyVypE3om6E9n9cE3gZgxTpQGJifbgTkraPcNEmc
	 O6i5nw50oFOngC2zVKiK1D8RKmHZWW/b1q17ITNDf3+kG3nSnewXCNOwERbClsH7nD32Q
	 8tbDz0AD1Fp8oZSY3FGQfHKbZAdrQUD9w4WRYkccTMm5Ah53pYQcH7y/+O8ovB/TCuThU
	 4y1gri2F7x9/X8fOtwbkSB6AnVpi6hUi3x/5/YBDgispGFltNvHdcobLVqXjtxvBK1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059418;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Rspamd-Queue-Id:
	 X-Spam-Level:X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:
	 X-Spamd-Result:X-Spam-Score;
	bh=/GCMyI1FjWFqr133oDyMJnvXcmDeJ4xslbwRRmnOLL0=;
	b=a8mW4Ti5FPhulyfv/scfta3UAtdMTk7ain0WJUnRvvl7Mblk42IpPxol/uD9piciWsvf
	 /0uPopqNsgWzmyFPkHCRcfUr0GHnMWpPCytMdfDZ4iY/jtmOIU9L1HZJMQbYLX91LhWb1
	 4hSlqhMbbg8rbyvDvw6eIIooE7t7lW4yk/JhDapXM3iFGQlPWW7R0BmhCHWnzbTmLqQ1M
	 HjBqvBBC0kExkJpXAX+f2WT02Po1paTGazIhuykmF8idt7lTxNYTPbma9MpoGWtk2Yx94
	 YVb96r4Oy4NDaPOgp4xaI2UB8fvKLb5GF9sTbtMnA/dToGWvJRVmxH/hXxnjZcZM7XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QLDSc9hw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EvrnSKEh;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QLDSc9hw;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EvrnSKEh;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D73606A33D
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 17:23:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D73606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QLDSc9hw;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EvrnSKEh;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=QLDSc9hw;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=EvrnSKEh
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 9ED771F82C;
	Mon, 30 Nov 2026 17:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796059415; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/GCMyI1FjWFqr133oDyMJnvXcmDeJ4xslbwRRmnOLL0=;
	b=QLDSc9hwxMMgPNti3Oppj7pEAXp0Fe7ed+n3uGQYKN65VM0ZSu8QA4uzU1dsVj+vQvSy7o
	m2X+Q7J/GpQSWBV+9vmjdt8ZBV+FRw01gJpb4UF5PUBIhVehs81kcc+FoPxu2v7pN5SkAP
	AerrYsg9CJhcUg/hPJs4ZTLJuRE7a0g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796059415;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/GCMyI1FjWFqr133oDyMJnvXcmDeJ4xslbwRRmnOLL0=;
	b=EvrnSKEhaZKiEE2IWz+ebAuhCSih3dXMgVZAXTD4RkwAqA/ppr7lFmgRA/o/egg/ekjGZT
	5hvWxyYgKBfGBNBw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=QLDSc9hw;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=EvrnSKEh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1796059415; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/GCMyI1FjWFqr133oDyMJnvXcmDeJ4xslbwRRmnOLL0=;
	b=QLDSc9hwxMMgPNti3Oppj7pEAXp0Fe7ed+n3uGQYKN65VM0ZSu8QA4uzU1dsVj+vQvSy7o
	m2X+Q7J/GpQSWBV+9vmjdt8ZBV+FRw01gJpb4UF5PUBIhVehs81kcc+FoPxu2v7pN5SkAP
	AerrYsg9CJhcUg/hPJs4ZTLJuRE7a0g=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1796059415;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=/GCMyI1FjWFqr133oDyMJnvXcmDeJ4xslbwRRmnOLL0=;
	b=EvrnSKEhaZKiEE2IWz+ebAuhCSih3dXMgVZAXTD4RkwAqA/ppr7lFmgRA/o/egg/ekjGZT
	5hvWxyYgKBfGBNBw==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 08BEB13326;
	Mon, 30 Nov 2026 17:23:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Qc9aIhaxDWvCSAAAD6G6ig
	(envelope-from <ematsumiya@suse.de>); Mon, 30 Nov 2026 17:23:34 +0000
From: Enzo Matsumiya <ematsumiya@suse.de>
To: linux-cifs@vger.kernel.org
Cc: pc@manguebit.org,
	linkinjeon@kernel.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	Enzo Matsumiya <ematsumiya@suse.de>,
	Michael Brunner <michael.brunner@noel.gv.at>
Subject: [PATCH v2] smb: client: fix -EACCES when creating read-only file without O_EXCL
Date: Mon, 30 Nov 2026 14:23:27 -0300
Message-ID: <20261130172327.1515288-1-ematsumiya@suse.de>
X-Mailer: git-send-email 2.55.0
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
X-Rspamd-Queue-Id: 9ED771F82C
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	FREEMAIL_CC(0.00)[manguebit.org,kernel.org,gmail.com,microsoft.com,talpey.com,suse.de,noel.gv.at];
	DKIM_TRACE(0.00)[suse.de:+];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim,suse.de:email,imap1.dmz-prg2.suse.org:rdns,imap1.dmz-prg2.suse.org:helo];
	RCPT_COUNT_SEVEN(0.00)[9];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from,2a07:de40:b281:106:10:150:64:167:received];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Score: -12.01

Non-root users get -EACCES when trying to create a read-only file,
without O_EXCL set.  An empty file still gets created on the server.

Fix this by setting FMODE_CREATED based on server CreateAction response,
not on open flags.

Reproducer:
  # mount.cifs -o ...,uid=1000 //srv/share /mnt

As UID=1000:
  $ (umask 0222; echo test > /mnt/file.txt)
  -bash: /mnt/file.txt: Permission denied
  $ ls -l /mnt
  total 0
  -r-xr-xr-x 1 enzo root 0 Nov 26 13:18 file.txt

Fixes: f1e3268126a3 ("cifs: set FILE_CREATED")
Tested-by: Michael Brunner <michael.brunner@noel.gv.at>
Signed-off-by: Enzo Matsumiya <ematsumiya@suse.de>
---
v1 -> v2:
- remove wrong check (sashiko review)

 fs/smb/client/dir.c     | 37 ++++++++++++++++++++++++-------------
 fs/smb/client/smb2pdu.c |  8 ++++++++
 2 files changed, 32 insertions(+), 13 deletions(-)

diff --git a/fs/smb/client/dir.c b/fs/smb/client/dir.c
index 2f6d769a9c83..eff4575f2bb3 100644
--- a/fs/smb/client/dir.c
+++ b/fs/smb/client/dir.c
@@ -199,7 +199,7 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 			    struct tcon_link *tlink, unsigned int oflags,
 			    umode_t mode, __u32 *oplock, struct cifs_fid *fid,
 			    struct cifs_open_info_data *buf,
-			    struct inode **inode, bool *opened)
+			    struct inode **inode, int *opened)
 {
 	int rc = -ENOENT;
 	int create_options = CREATE_NOT_DIR;
@@ -216,7 +216,7 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 	__le32 lease_flags = 0;
 
 	*inode = NULL;
-	*opened = false;
+	*opened = 0;
 	*oplock = 0;
 	if (tcon->ses->server->oplocks)
 		*oplock = REQ_OPLOCK;
@@ -233,7 +233,10 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 				     oflags, oplock, &fid->netfid, xid);
 		switch (rc) {
 		case 0:
-			*opened = true;
+			*opened = FILE_OPEN;
+			if (*oplock & CIFS_CREATE_ACTION)
+				*opened = FILE_CREATE;
+
 			if (newinode == NULL) {
 				/* query inode info */
 				goto cifs_create_get_file_info;
@@ -384,7 +387,12 @@ static int __cifs_do_create(struct inode *dir, struct dentry *direntry,
 		}
 		return rc;
 	}
-	*opened = true;
+
+	*opened = FILE_OPEN;
+	if (oparms.disposition == FILE_CREATE ||
+	    (*oplock & CIFS_CREATE_ACTION)) /* SMB1 */
+		*opened = FILE_CREATE;
+
 	if (rdwr_for_fscache == 2)
 		cifs_invalidate_cache(dir, FSCACHE_INVAL_DIO_WRITE);
 
@@ -487,7 +495,7 @@ static int cifs_do_create(struct inode *dir, struct dentry *direntry,
 			  unsigned int oflags, umode_t mode,
 			  __u32 *oplock, struct cifs_fid *fid,
 			  struct cifs_open_info_data *buf,
-			  struct inode **inode, bool *opened)
+			  struct inode **inode, int *opened)
 {
 	void *page = alloc_dentry_path();
 	const char *full_path;
@@ -496,7 +504,7 @@ static int cifs_do_create(struct inode *dir, struct dentry *direntry,
 	full_path = build_path_from_dentry(direntry, page);
 	if (IS_ERR(full_path)) {
 		rc = PTR_ERR(full_path);
-		*opened = false;
+		*opened = 0;
 	} else {
 		rc = __cifs_do_create(dir, direntry, full_path, xid,
 				      tlink, oflags, mode, oplock,
@@ -529,10 +537,9 @@ int cifs_atomic_open(struct inode *dir, struct dentry *direntry,
 	struct dentry *alias;
 	struct inode *inode;
 	unsigned int xid;
-	__u32 oplock;
 	bool is_regular;
-	bool opened;
-	int rc;
+	int opened, rc;
+	u32 oplock;
 
 	if (unlikely(cifs_forced_shutdown(cifs_sb)))
 		return smb_EIO(smb_eio_trace_forced_shutdown);
@@ -612,8 +619,12 @@ int cifs_atomic_open(struct inode *dir, struct dentry *direntry,
 		d_instantiate(direntry, inode);
 	}
 
-	if (is_regular && opened &&
-	    (oflags & (O_CREAT | O_EXCL)) == (O_CREAT | O_EXCL))
+	/*
+	 * @oflags is only meaningful before cifs_do_create().  At this point,
+	 * only the server response can tell us whether the file was opened or
+	 * created.
+	 */
+	if (is_regular && opened == FILE_CREATE)
 		file->f_mode |= FMODE_CREATED;
 
 	if (!is_regular || !opened) {
@@ -683,7 +694,7 @@ int cifs_create(const struct mnt_idmap *idmap, struct inode *dir,
 	struct inode *inode;
 	struct cifs_fid fid;
 	__u32 oplock;
-	bool opened;
+	int opened;
 	struct cifs_open_info_data buf = {};
 
 	cifs_dbg(FYI, "cifs_create parent inode = 0x%p name is: %pd and dentry = 0x%p\n",
@@ -1102,8 +1113,8 @@ int cifs_tmpfile(const struct mnt_idmap *idmap, struct inode *dir,
 	struct inode *inode;
 	unsigned int xid;
 	__u32 oplock;
-	bool opened;
 	int namelen;
+	int opened;
 	int rc;
 
 	if (unlikely(cifs_forced_shutdown(cifs_sb)))
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index 7b7d25364e20..e2f77e0bdeee 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -3373,6 +3373,7 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 	struct kvec iov[SMB2_CREATE_IOV_SIZE];
 	struct kvec rsp_iov = {NULL, 0};
 	int resp_buftype = CIFS_NO_BUFFER;
+	int disp = oparms->disposition;
 	int rc = 0;
 	int flags = 0;
 	int retries = 0, cur_sleep = 0;
@@ -3392,6 +3393,7 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 	flags = 0;
 	server = cifs_pick_channel(ses);
 	/* reissue the same create: a durable reconnect clears ->reconnect */
+	oparms->disposition = disp;
 	oparms->reconnect = reconnect;
 	/* with no_replay the caller owns oparms->replay */
 	if (!oparms->no_replay)
@@ -3455,6 +3457,12 @@ SMB2_open(const unsigned int xid, struct cifs_open_parms *oparms, __le16 *path,
 	oparms->fid->persistent_fid = rsp->PersistentFileId;
 	oparms->fid->volatile_fid = rsp->VolatileFileId;
 	oparms->fid->access = oparms->desired_access;
+	/*
+	 * Reuse oparms->disposition to let callers know whether the file was
+	 * opened or created.
+	 * Currently, this is only checked post-open by cifs_atomic_open().
+	 */
+	oparms->disposition = le32_to_cpu(rsp->CreateAction);
 #ifdef CONFIG_CIFS_DEBUG2
 	oparms->fid->mid = le64_to_cpu(rsp->hdr.MessageId);
 #endif /* CIFS_DEBUG2 */
-- 
2.55.0

