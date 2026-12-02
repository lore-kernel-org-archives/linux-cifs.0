Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174998;
	b=m9ZyxHx0K25dqlFiQJmclAtXDshd06yvUCxRsNhmjoUrqrmogHQ/bCGiIQmEB1wXgfze
	 BJ8MhAa0bt7zxxx/KQUGZYzTKS+npYOiZoI4WyiXdBUvHjAJq9aUg9jzJxw9/cI4BM/Ke
	 jKgSYAatxPrYzVPGmRtQCFgEZLCEh4r9eUM/dG0La80SQipKyp7dFAebvkj6h6b1cPl2g
	 yI4nu2z3IMnPWOLjhyamwoyYBR+1T55kVA0gPVlvcnnY6DLSIktqHTnWCpHBvptuIw1EJ
	 TX4FtKcqFEAGUSdHXNAnQX5NKgKc0b2uUKGPn5+jodb5oOuGaWvSoC8Hrm5KMNEvC6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174998;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=JoDrXMrkSZEBISeKreTVMpcVC257zvO7jGE9VkEp+GM=;
	b=HWA9sDXEX+ShCj5B5GBFvCWPOPi0vklGAXgbwgR/oAdeTVX1FOhJ/DxdnQkMf0Te5dpF
	 g26gSwD+D5WPXCdx6muwlemNqapw/huOzNeit9XlHHSSNKmteYhLuOoKPmxsx83WFljQ8
	 aX6mN62USnZQ3Nuu9ZHDUWZSEKZzG7bZaFIeiK/TR8yp3paanu6mLjVE4jro7DFGz2/OB
	 aXCGyQQzAz32QGbFe6lsmTeuprAIdqxm/W/lKCiI1WGAotE8FFMzg/1nFTIhZnI1beXVi
	 6jrlkoHaxVtkIiinaB49suYJSjeWaw9FvMkwm2Pa2HfDAt7hzB9LoFQQLDlBW2KPvgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=MSTzjMdm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=eCr0IxYC;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6FE606A31A
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 01:29:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=MSTzjMdm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=eCr0IxYC
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 2C7C7140019A
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 20:29:57 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Tue, 01 Dec 2026 20:29:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1796174997; x=
	1796261397; bh=JoDrXMrkSZEBISeKreTVMpcVC257zvO7jGE9VkEp+GM=; b=M
	STzjMdmmHN8FZLvI3HpEyGoESf9f5hFNIFYlVtEcbStaEfASrlWIsnuk7GkfVGx7
	6sCm2K3yAYkCGZczmNziaFtSg+ME/uPenyvW1tJyIgWGMGPMsjWAwzUYATRIBD5N
	Ar8F7zXkeUKezTtVx0MNOt1cgJ8Hhx5rKzt4++YJK8lgh4vZ1B64a0WFfEtwvvOV
	fO9KPIn+vf33pWvi/pqYy+El8/u4CBhoRNT5oJZONnpyBhnj1Qm8G31Wol5dUpVm
	NGffukViW7E+qlIA2eO/JNFjEKEjGVYcgyUFdBIrDJGi/wck61AbKzlC7gnlDqwB
	W6XCF4N8h10UAtjHkZ94g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1796174997; x=1796261397; bh=J
	oDrXMrkSZEBISeKreTVMpcVC257zvO7jGE9VkEp+GM=; b=eCr0IxYCt1cC3BwC0
	ypcIwyv1eH5A4FhExxNLjpCAfuuopuH2rE6Q8jkg+OzSQVKBF31omSk3bYrT9pHx
	UntD9NHxu5xTJHSAgkJzMQAi82vd44RilEPc2XA5uEYPVpJABsr9Kxc3Y8jeglzM
	dFnAN98GochoJwzofcn9qgzVL8F2LMu+A2OatQ0md/8GF09pIPqQbLZO5lUGSXKi
	Sb5tG+vNFs7Lcg5FjrsaIohWbZO+klPuOBLSz4IYr0LgPgZy9dNrjhesJTa968Fy
	lxac+KGnGqT2+BU+e1rHapsDk8LFnMSaHQoAEubhHwFL2N5yZF0smImb1Xt/qBq+
	bI3lA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796174997; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:jyCj76/L4qVJ+GMUGYrI9kgzWXHG9MqrZ/MGsKbT9QB5KQs
	tpaW1j+ZRYbgmNdcENQsR2oJWOWD5mgCmsZ1WsHfd4CEpaRDBQUVEUF5y4XP/6T3
	BcIyiN24SHtvbLaJTj9huH+ED3YHEpb+qZK4Futtfa+ux03XU/AH0QCqX0lwqSAV
	0jf25aqJUgtE+6tjDij/VZK8+PmXNxQz7jem9idJHNM2/RFqHnBmsAm30GvAVJWE
	VoR0rILK7KcfW9Hui5Uk7cRLfWbw/Ktx0+WDxX6kfPvx/zS3OUoci78fU+iWWskh
	v6hbt2kFMnZwPozx+sqWCmTaFyRMA2uGld9kC9w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:sVxkQMdpy2UhkH9kJaQAdbjKmfyB8nPTgQt9P18KWJ8=:Iy+qGjkuajrJNpCa6kE+8LuqTyxeV9f7zjrdo73PWzQ=;
X-ME-Sender: <xms:lHQPa60Fy8bA7boxsjRYncwai5Y3LVFB7NrmK24QgbtnHlFhIR0JuQ>
    <xme:lHQPa3H278GENkXVSF7UCGrKJrvh2YDjg1IfREqB4kPkGhVFLN854CeBfQlrPXZvN
    yQfjXuTpsdxhI4orMHtfV8h6Op_sMquG_wD7p40zkMuDlpLSjzNL6og>
X-ME-Received: <xmr:lHQPa5gCAIGZhtys3fEBUJnsFSnkZbI39ggYukjXJ_PgA6Ra5LsIURXuQ72g7Z2x>
X-ME-Proxy-Cause: dmFkZTFwkZs3bSlZ7RKltHGH7Zm2vqjwQocy+/1Z9/jwsyQsRsqwvaa1z0I00ZW1mepE/i
    DMVz42oPAf0FY6RDt0D0B4gOP4G787xiO4XCyIdcEB3bNO0S6yLJFlfjaSw9TgjeY2LA2s
    wiNJvFH4Tzn7W7c3jhfxJS6krKdBa1C9251fTP6gwP77bxNDpZ0HJj99wtV+x/2lE9TDox
    P4yk+4suPBojgNcibowGTcDWH5w+VNw+wUE5/dzhcyFb9Z+UNH5mar8d7tPDGeEM5Y5Cfk
    aKF5fjRJWsuTIkc7v1Ru59ri9Pu1n1aaocshlPi3oTDivP9RPfmiOyAP3qNjuwnM4xi1UB
    hcfdS3H5p7XzVwgf7MWs9f0AJ7b8Dbw7GVGJxqZpQekjdSxmtK7DvDsfMxuPcYzcO6ToFC
    onJqV0V5yEU/iP/D1iwXzFMp2E75U9TgV3P996ZgO3lLxr+uoZyarf+H3P6HRBP7jQTWb9
    UY719Vfdy8OCXozVWAAiEFjMrFqWCAHmPUBf1q1H3gsk9dCyv3/AGCs1UEa5PopYn8bxHj
    IN74Ijy2qPhjfVUNQxZ7syUG6Az1q2axkRoiLEmiYyCMlcaliUZMk9DJHzxfZz8rmgsdgq
    GGM5p1gDYp1eqqWSMK9JTi8rzjc5G6AuAVnovs4P4oU0tcdCricNdigQ4/kw
X-ME-Proxy: <xmx:lHQPa6CoLQRptBwpHQ0lcHTbcAh4Y1hxQmmJ16CCDWUezjTkMH8yPw>
    <xmx:lHQPa7TcM4OUw5YLSVg8ztAsnqkz0-4gBC9gv4knsSSLlr7cTiFG2w>
    <xmx:lHQPa_WQAjbCe9_rdzna_0ilArztjQwTmZvw5gonXv5bzFFsy69vIg>
    <xmx:lHQPa0erTextLwJsZOLCwi62mt2332MC6qPGHziAbVq8P9Asx8jHNw>
    <xmx:lXQPa65EEmG1ZkHLxsXJtu26gJs3wgkG1sJvLLXJ7PyKTE0i9SX67-Wi>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 20:29:56 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gael.blivet@gmail.com,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v2 2/2] ksmbd: delete only the stream whose handle has delete-on-close
Date: Tue,  1 Dec 2026 19:29:41 -0600
Message-ID: <20261202012941.2332340-3-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202012941.2332340-1-icb@fastmail.org>
References: <20261202012941.2332340-1-icb@fastmail.org>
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

A delete-on-close open of a named stream sets a flag on the inode
instead of on the handle. The next stream handle of the file to close
takes the flag and deletes its own stream. So when another stream
handle of the file closes first, that other stream is deleted, and the
stream that was opened with delete-on-close is kept.

The stream is removed with the credentials of the closing handle. A
user who cannot write the file can open one stream with delete-on-close
and make another user's handle delete a different stream on close.

A stream that is marked for deletion, by delete-on-close or by
FileDispositionInformation, is also removed as soon as the handle that
marked it closes, while other handles of the stream are still open. A
READ on such a handle then fails with STATUS_FILE_CLOSED.

Keep the deletion mark on the stream object that all handles of the
stream share, as MS-FSA does. Remove the stream when its last handle
closes, with the credentials of the handle that marked it last.

Deleting a stream never removes the file, so delete-on-close of a
stream no longer makes a new delete-on-close open close the
disconnected durable handles of the file.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
 fs/smb/server/smb2pdu.c   |  30 ++++++--
 fs/smb/server/vfs_cache.c | 157 ++++++++++++++++++++++++--------------
 fs/smb/server/vfs_cache.h |  22 +++++-
 3 files changed, 140 insertions(+), 69 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 681036019537..3dc16476c399 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -4571,7 +4571,7 @@ int smb2_open(struct ksmbd_work *work)
 	char *stream_name = NULL;
 	bool file_present = false, created = false, already_permitted = false;
 	bool app_instance_id_checked = false, app_instance_closed;
-	bool stream_created = false, overwrite = false;
+	bool stream_created = false, overwrite = false, stream_locked = false;
 	int share_ret, need_truncate = 0;
 	u64 time, alloc_size = 0;
 	umode_t posix_mode = 0;
@@ -5374,6 +5374,14 @@ int smb2_open(struct ksmbd_work *work)
 		char *xattr_name = NULL;
 		ssize_t xattr_size = 0;
 
+		/*
+		 * Hold m_stream_sem from the lookup of the stream until fp has
+		 * passed the delete-pending check below. The final close of a
+		 * stream handle takes it for writing, so this open sees either
+		 * the stream with its deletion mark or no stream at all.
+		 */
+		down_read(&fp->f_ci->m_stream_sem);
+		stream_locked = true;
 		rc = smb2_set_stream_name_xattr(&path,
 						fp,
 						stream_name,
@@ -5422,10 +5430,14 @@ int smb2_open(struct ksmbd_work *work)
 	up_write(&fp->f_ci->m_lock);
 
 	/* Check delete pending among previous fp before oplock break */
-	if (ksmbd_inode_pending_delete(fp)) {
+	if (ksmbd_fd_is_delete_pending(fp)) {
 		rc = -EBUSY;
 		goto err_out;
 	}
+	if (stream_locked) {
+		up_read(&fp->f_ci->m_stream_sem);
+		stream_locked = false;
+	}
 
 	if (!stream_name && daccess & FILE_DELETE_LE &&
 	    ksmbd_has_stream_without_delete_share(fp)) {
@@ -5874,6 +5886,8 @@ int smb2_open(struct ksmbd_work *work)
 	ksmbd_revert_fsids(work);
 
 err_out2:
+	if (stream_locked)
+		up_read(&fp->f_ci->m_stream_sem);
 	if (!rc) {
 		if (!dh_info.replay) {
 			smb2_complete_request_open(work);
@@ -7446,7 +7460,7 @@ static int get_file_standard_info(struct smb2_query_info_rsp *rsp,
 		return ret;
 
 	sinfo = (struct smb2_file_standard_info *)rsp->Buffer;
-	delete_pending = ksmbd_inode_pending_delete(fp);
+	delete_pending = ksmbd_fd_is_delete_pending(fp);
 
 	if (ksmbd_stream_fd(fp) == false) {
 		sinfo->AllocationSize = cpu_to_le64(fp->allocation_size);
@@ -7457,7 +7471,9 @@ static int get_file_standard_info(struct smb2_query_info_rsp *rsp,
 		sinfo->AllocationSize = cpu_to_le64((u64)seof);
 		sinfo->EndOfFile = cpu_to_le64((u64)seof);
 	}
-	sinfo->NumberOfLinks = cpu_to_le32(get_nlink(&stat) - delete_pending);
+	/* For a stream handle, only its own delete pending lowers the count */
+	sinfo->NumberOfLinks = cpu_to_le32(get_nlink(&stat) -
+					   ksmbd_inode_pending_delete(fp));
 	sinfo->DeletePending = delete_pending;
 	sinfo->Directory = S_ISDIR(stat.mode) ? 1 : 0;
 	rsp->OutputBufferLength =
@@ -7517,7 +7533,7 @@ static int get_file_all_info(struct ksmbd_work *work,
 	}
 
 	ksmbd_debug(SMB, "filename = %s\n", filename);
-	delete_pending = ksmbd_inode_pending_delete(fp);
+	delete_pending = ksmbd_fd_is_delete_pending(fp);
 	file_info = (struct smb2_file_all_info *)rsp->Buffer;
 
 	file_info->CreationTime = cpu_to_le64(fp->create_time);
@@ -7537,8 +7553,10 @@ static int get_file_all_info(struct ksmbd_work *work,
 		file_info->AllocationSize = cpu_to_le64((u64)seof);
 		file_info->EndOfFile = cpu_to_le64((u64)seof);
 	}
+	/* For a stream handle, only its own delete pending lowers the count */
 	file_info->NumberOfLinks =
-			cpu_to_le32(get_nlink(&stat) - delete_pending);
+			cpu_to_le32(get_nlink(&stat) -
+				    ksmbd_inode_pending_delete(fp));
 	file_info->DeletePending = delete_pending;
 	file_info->Directory = S_ISDIR(stat.mode) ? 1 : 0;
 	file_info->Pad2 = 0;
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 4456d34190cb..b35722f0e9ff 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -31,7 +31,6 @@
 
 #define S_DEL_PENDING			1
 #define S_DEL_ON_CLS			2
-#define S_DEL_ON_CLS_STREAM		8
 
 static unsigned int inode_hash_mask __read_mostly;
 static unsigned int inode_hash_shift __read_mostly;
@@ -444,6 +443,28 @@ int ksmbd_stream_get(struct ksmbd_file *fp, char *name, ssize_t size)
 	return 0;
 }
 
+/* Called with m_lock held for writing. */
+static void ksmbd_stream_set_deleted(struct ksmbd_file *fp, bool deleted)
+{
+	struct stream *st = fp->stream;
+
+	if (st->del_cred) {
+		put_cred(st->del_cred);
+		path_put(&st->del_path);
+		st->del_cred = NULL;
+	}
+	st->deleted = deleted;
+	/*
+	 * The deletion runs with the rights and through the mount of the
+	 * handle that asked for it.
+	 */
+	if (deleted) {
+		st->del_cred = get_cred(fp->filp->f_cred);
+		st->del_path = fp->filp->f_path;
+		path_get(&st->del_path);
+	}
+}
+
 /* Drop the reference of fp on its stream object. */
 static void ksmbd_stream_put(struct ksmbd_file *fp)
 {
@@ -451,14 +472,36 @@ static void ksmbd_stream_put(struct ksmbd_file *fp)
 	struct stream *st = fp->stream;
 	bool last;
 
+	down_write(&ci->m_stream_sem);
 	down_write(&ci->m_lock);
+	/* Closing a delete-on-close handle marks the stream deleted. */
+	if (fp->stream_del_on_close)
+		ksmbd_stream_set_deleted(fp, true);
 	last = refcount_dec_and_test(&st->refs);
 	if (last)
 		list_del(&st->entry);
 	up_write(&ci->m_lock);
 	fp->stream = NULL;
 
+	/* The last reference removes a marked stream. */
+	if (last && st->deleted) {
+		const struct cred *saved_cred;
+		int err;
+
+		saved_cred = override_creds(st->del_cred);
+		err = ksmbd_vfs_remove_xattr(mnt_idmap(st->del_path.mnt),
+					     &st->del_path, st->name, true);
+		revert_creds(saved_cred);
+		if (err)
+			pr_err("remove xattr failed : %s\n", st->name);
+	}
+	up_write(&ci->m_stream_sem);
+
 	if (last) {
+		if (st->del_cred) {
+			put_cred(st->del_cred);
+			path_put(&st->del_path);
+		}
 		kfree(st->name);
 		kfree(st);
 	}
@@ -482,6 +525,21 @@ bool ksmbd_inode_pending_delete(struct ksmbd_file *fp)
 	return ret;
 }
 
+/* The file, or for a stream handle the stream, is marked for deletion. */
+bool ksmbd_fd_is_delete_pending(struct ksmbd_file *fp)
+{
+	struct ksmbd_inode *ci = fp->f_ci;
+	bool ret;
+
+	down_read(&ci->m_lock);
+	ret = ci->m_flags & S_DEL_PENDING;
+	if (!ret && ksmbd_stream_fd(fp))
+		ret = fp->stream->deleted;
+	up_read(&ci->m_lock);
+
+	return ret;
+}
+
 void ksmbd_set_inode_pending_delete(struct ksmbd_file *fp)
 {
 	struct ksmbd_inode *ci = fp->f_ci;
@@ -537,11 +595,18 @@ void ksmbd_fd_set_delete_on_close(struct ksmbd_file *fp,
 {
 	struct ksmbd_inode *ci = fp->f_ci;
 
+	if (ksmbd_stream_fd(fp)) {
+		/*
+		 * Set only by the initial CREATE and read only at final close.
+		 * The opener holds a reference, so the read cannot race with
+		 * this write.
+		 */
+		fp->stream_del_on_close = true;
+		return;
+	}
+
 	down_write(&ci->m_lock);
-	if (ksmbd_stream_fd(fp))
-		ci->m_flags |= S_DEL_ON_CLS_STREAM;
-	else
-		ci->m_flags |= S_DEL_ON_CLS;
+	ci->m_flags |= S_DEL_ON_CLS;
 	up_write(&ci->m_lock);
 }
 
@@ -551,32 +616,42 @@ void ksmbd_fd_set_delete_on_close(struct ksmbd_file *fp,
  * deleting a single alternate data stream (e.g. AFP_AfpInfo) deletes
  * the entire file's data along with it.
  *
- * This is tracked on fp itself (stream_del_pending), not the shared
- * ksmbd_inode: the inode-wide S_DEL_ON_CLS_STREAM flag used by
- * ksmbd_fd_set_delete_on_close() can't record *which* stream should be
- * deleted, so if a different stream handle on the same file closed
- * first, it would delete the wrong stream.
+ * The mark is kept on the stream object, see struct stream.
  */
 void ksmbd_fd_set_delete_pending(struct ksmbd_file *fp)
 {
-	if (ksmbd_stream_fd(fp)) {
-		spin_lock(&fp->f_lock);
-		fp->stream_del_pending = true;
-		spin_unlock(&fp->f_lock);
-	} else {
+	struct ksmbd_inode *ci = fp->f_ci;
+
+	if (!ksmbd_stream_fd(fp)) {
 		ksmbd_set_inode_pending_delete(fp);
+		return;
 	}
+
+	spin_lock(&fp->f_lock);
+	fp->stream_del_pending = true;
+	spin_unlock(&fp->f_lock);
+
+	down_write(&ci->m_lock);
+	ksmbd_stream_set_deleted(fp, true);
+	up_write(&ci->m_lock);
 }
 
 void ksmbd_fd_clear_delete_pending(struct ksmbd_file *fp)
 {
-	if (ksmbd_stream_fd(fp)) {
-		spin_lock(&fp->f_lock);
-		fp->stream_del_pending = false;
-		spin_unlock(&fp->f_lock);
-	} else {
+	struct ksmbd_inode *ci = fp->f_ci;
+
+	if (!ksmbd_stream_fd(fp)) {
 		ksmbd_clear_inode_pending_delete(fp);
+		return;
 	}
+
+	spin_lock(&fp->f_lock);
+	fp->stream_del_pending = false;
+	spin_unlock(&fp->f_lock);
+
+	down_write(&ci->m_lock);
+	ksmbd_stream_set_deleted(fp, false);
+	up_write(&ci->m_lock);
 }
 
 static void ksmbd_inode_hash(struct ksmbd_inode *ci)
@@ -605,6 +680,7 @@ static int ksmbd_inode_init(struct ksmbd_inode *ci, struct ksmbd_file *fp)
 	INIT_LIST_HEAD(&ci->m_op_list);
 	INIT_LIST_HEAD(&ci->m_streams);
 	init_rwsem(&ci->m_lock);
+	init_rwsem(&ci->m_stream_sem);
 	ci->m_de = fp->filp->f_path.dentry;
 	return 0;
 }
@@ -687,49 +763,12 @@ void ksmbd_release_inode_hash(void)
 static void __ksmbd_inode_close(struct ksmbd_file *fp)
 {
 	struct ksmbd_inode *ci = fp->f_ci;
-	int err;
 	struct file *filp;
 
 	filp = fp->filp;
 
-	if (ksmbd_stream_fd(fp)) {
-		bool remove_stream_xattr = false;
-
-		down_write(&ci->m_lock);
-		if (ci->m_flags & S_DEL_ON_CLS_STREAM) {
-			ci->m_flags &= ~S_DEL_ON_CLS_STREAM;
-			remove_stream_xattr = true;
-		}
-		up_write(&ci->m_lock);
-
-		/*
-		 * Per-handle delete-pending from ksmbd_fd_set_delete_pending()
-		 * (FileDispositionInformation on this stream) -- separate from
-		 * the inode-wide flag above, which only ever meant "some
-		 * stream on this file" with no way to say which one.
-		 */
-		spin_lock(&fp->f_lock);
-		if (fp->stream_del_pending) {
-			fp->stream_del_pending = false;
-			remove_stream_xattr = true;
-		}
-		spin_unlock(&fp->f_lock);
-
-		if (remove_stream_xattr) {
-			const struct cred *saved_cred;
-
-			saved_cred = override_creds(filp->f_cred);
-			err = ksmbd_vfs_remove_xattr(file_mnt_idmap(filp),
-						     &filp->f_path,
-						     fp->stream->name,
-						     true);
-			revert_creds(saved_cred);
-			if (err)
-				pr_err("remove xattr failed : %s\n",
-				       fp->stream->name);
-		}
+	if (ksmbd_stream_fd(fp))
 		ksmbd_stream_put(fp);
-	}
 
 	down_write(&ci->m_lock);
 	/* Promote S_DEL_ON_CLS to S_DEL_PENDING when close */
@@ -1073,7 +1112,7 @@ bool ksmbd_close_disconnected_durable_delete_on_close(struct dentry *dentry)
 		return false;
 
 	down_write(&ci->m_lock);
-	if (ci->m_flags & (S_DEL_ON_CLS | S_DEL_ON_CLS_STREAM | S_DEL_PENDING)) {
+	if (ci->m_flags & (S_DEL_ON_CLS | S_DEL_PENDING)) {
 		list_for_each_entry_safe(fp, tmp, &ci->m_fp_list, node) {
 			if (fp->conn || !fp->is_durable ||
 			    fp->f_state != FP_INITED)
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index 592edf89b043..149bda130e43 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -74,6 +74,16 @@ struct stream {
 	/* The xattr name of the stream, and its length with the NUL */
 	char			*name;
 	ssize_t			size;
+	/*
+	 * The deletion mark (MS-FSA Stream.IsDeleted). Setting or clearing it
+	 * through one handle holds for all of them, no new open of the stream
+	 * is allowed while it is set, and the stream is removed when its last
+	 * handle closes.
+	 */
+	bool			deleted;
+	/* Credentials and path of the handle that marked the stream last */
+	const struct cred	*del_cred;
+	struct path		del_path;
 };
 
 struct ksmbd_inode {
@@ -89,6 +99,8 @@ struct ksmbd_inode {
 	struct list_head		m_op_list;
 	/* Named streams with open handles, struct stream */
 	struct list_head		m_streams;
+	/* Orders stream opens against stream removal, see smb2_open() */
+	struct rw_semaphore		m_stream_sem;
 	struct oplock_info		*m_opinfo;
 	__le32				m_fattr;
 };
@@ -158,12 +170,13 @@ struct ksmbd_file {
 	struct list_head		blocked_works;
 	struct list_head		lock_list;
 	/*
-	 * Per-handle FileDispositionInformation delete-pending state for a
-	 * stream handle -- separate from ksmbd_inode's inode-wide m_flags,
-	 * which have no way to record which stream on a multi-stream file
-	 * was actually marked for deletion. See ksmbd_fd_set_delete_pending().
+	 * FileDispositionInformation set through this stream handle. The
+	 * deletion follows the mark on the stream object. This flag is only
+	 * read through ksmbd_inode_pending_delete(), for a durable reconnect
+	 * and for the link count in query info.
 	 */
 	bool				stream_del_pending;
+	bool				stream_del_on_close;
 
 	unsigned int			durable_timeout;
 	unsigned int			durable_scavenger_timeout;
@@ -283,6 +296,7 @@ enum KSMBD_INODE_STATUS {
 
 int ksmbd_query_inode_status(struct dentry *dentry);
 bool ksmbd_inode_pending_delete(struct ksmbd_file *fp);
+bool ksmbd_fd_is_delete_pending(struct ksmbd_file *fp);
 void ksmbd_set_inode_pending_delete(struct ksmbd_file *fp);
 void ksmbd_clear_inode_pending_delete(struct ksmbd_file *fp);
 void ksmbd_fd_set_delete_on_close(struct ksmbd_file *fp,
-- 
2.47.3

