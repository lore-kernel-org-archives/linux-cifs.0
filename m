Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599685;
	b=ojvQihJ0YW7CDaodIlHU4Uxd5eI8lmUuyzpnXdiRdHg7Uc7km4xeyy5MPwwryU3xli4c
	 9e9sJj1gTMkMubhaPM3IehH2qG7oaydwXTZcGEiiI0yM/h1gWMaRBxCVpR00/YuxW2QsL
	 Fs4vyADA4YK5GE+k5EXwKpfFYbTJfDirvcPvmJgqef3qhrs2I5V7fheSTP5zXoJocEvUB
	 Y4xKOywfWLTD9gtjdafrRcRRzFuJMKCBzciSpEb5JTFpFiTU/lTA8AEErMJiw5+/Zn70y
	 vmlmamiuMhqeQ+N4229nFzaCpC8HOPdxvaSa+L+xTaj6GngGUHjBKkCifHBq9igJuWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599685;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=fW6ZyrWHSlm9GbzRJlz9SWdeViWwVkKsM5IqY54vR0A=;
	b=0ecBKrUaSli3Hj5S5Evq6QZckfz+yOaoCfA7+xDjYHDZ0n+TBmnk6DywI6OAUK8xlhqa
	 wkWvTZfAKyYE+CRgdwNQdJMhnRyZ1pw/X2cB6MG/i8btgqMP3VN2y5uyyiNhobI0yTqDZ
	 IY3jjCG9zNvcIY/DE6o6AWAOQWhCUaAMLFn6gg6z3gOrxOv+4Cwc1TXR3HGlRe1gGZ8/N
	 hnR6RLXL2KZikiGMnPURZQiiJFl3DAsQOI/xzameIKoPt5Weau/69mZYtRpcrPkQYdJOy
	 TwfCp5qSzVQAdA2GRpGgRF3qH0DMoYNlDMj6iPQNQtKougkBXI6Ajc+5hvbaz+IPx1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=WYdSar07;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l8DqzJqs;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A1C4606A31F
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 23:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A1C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=WYdSar07;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=l8DqzJqs
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 7AB691D001E6
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 18:28:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Sun, 06 Dec 2026 18:28:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796599683; x=
	1796686083; bh=fW6ZyrWHSlm9GbzRJlz9SWdeViWwVkKsM5IqY54vR0A=; b=W
	YdSar07Xag6PEDXI7+57noWU7vYM169GXmlssxw32ynH2h0tUN5KldZV+FzxAK8e
	OMSHS2Tphgf7Pr681in/srVxlfbHxAQvy/+kdoClXQ5hgq61Ak+AQuvpRIP7OF83
	jsqaRJ1RSF3MWfOKh/nDH8R+Yqr7evHXJroTvoEQfOO65AZJgBhLsV2VAtDXCG5v
	90lFdKxoY4qbAzRZii0ew3DKFgmDZtGUqFpTm4+0GwjoqYrIRMGLsdwaK9/t9vfU
	xNTrBYODIqzpbFIoy73xFXL/2gTJ3CIbqlDNXXcgBDGmMrjMs65IbarCDeedXWir
	Ji9kAj1apXr07JjbWfzaA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796599683; x=1796686083; bh=f
	W6ZyrWHSlm9GbzRJlz9SWdeViWwVkKsM5IqY54vR0A=; b=l8DqzJqsnK4vzi4Uc
	RfXtM0Bq5U01RUqQGkFgadG/34hU3vUEVWFK4K432CY1EeGrcPwLHZrHHxPTtAdU
	oPOgXtcWcw4nm/3qsUepDx0r+5wTEKQFZNvnkh6MxnVgNZYfg9VMyJRztHbJj7hP
	lNFcj6FrB2LPi1wNN+rGCehoBOXsIT3rOZ+f0e3yeNQdpilA/p6H9ukh04UnDhBZ
	7b5x/+EvE/Hhg9TzrCADZoxuGDD+WcWIvzmD2y4G+JUtOEXa3KFKu+sJpwr1B+oh
	FOLtYq0gKIL7rzmuVHdalVgtkUzfGNGoM0TlyNuahnzjG4L7NIFDlPrH5iBehdaC
	9V8Ng==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796599683; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:XXl9X5wl7Dvnb2zelNmZEq+hcmB4oJaHOu01ShUuJJ44Qta
	KjdJUb8ND8QxuXlRsEgz/iTADkrcB/sOWbeiJP+LiqBkkKMoRtJJ7/ZmR8+XvZdk
	X9D2deuMCdl0IR/kbfoQ88W+kTJpb6xNRnjh/HGf0Y1AEmrFtBi/W6yO5mXf1NyD
	eiDyNKQozXP2P7V/Q9PB+1WZxldRTxANo7w4Q04aUjY7Ckyu3T/0HO3h8FGDBAXY
	Q3F4bYO1crTDWDHZEpcUCkm4gTeyfEMkA6qykyAN5eIo9wL+yswMtAsvO8rwQJlk
	jaLUwAE5VL5AkiEl4LERc9K/taGKzcquxIlufKw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4UwF+YAE1nUkzjoSi4RWeJ7WB9IiuaXr1szutrCPYlU=:yhknaqgeJl4i30idkVKI9XrjjuQ4n+T3zQKgF9KK3G8=;
X-ME-Sender: <xms:g-8Va_t1EH6G7M8k4pqBCxJ6C8jH6uyPrQr-ibSJs_wRgMlu1FfhrA>
    <xme:g-8Va6fbTlnDXEMw6Uye33br1kv5CQyva3k1XtZZNH71u_1eaHDmJQaj6Cqopiu5O
    WRmzIr5F4NFmkL-EaXg8uynrXWI66mikiilJ6AjYGHlFYHPAJjOklr2>
X-ME-Received: <xmr:g-8Va5YeHlhkjlQKKH4OiRBeyLX2BzqmotAFxoDFAsutvng5y0Wu-1XS1MZoVVsx>
X-ME-Proxy-Cause: dmFkZTFtcM6iOF0PLrpNZrRRAGMqvlNWYY+5hyawAsOKhMRJK+WsIlgiJVRnk/FwoyjlC8
    fqgyyKknTXL5gehxp/YiiYUlGtjeQVrxE6xMyDW2pq0WZOpLZYhB/hsayxR7imD0s1MB+k
    ga0RDChTLEJtubxRYYPmVzAHBm55+mKNJBrVLcXAmLTILxR0lWK7LzUg/a6uEd0tUftkBQ
    t3Eglfvdkvqxc6J8MQB7EqW5KKFfToAowpObrvArD6e8ZUU7dkRoO1qVpUf3AaNxl6EwFF
    WI17iijOtesMJJrJLnEOE4u6B6KglKznXoZ4B9oy8NFo3ImleQGqrgC4NJq8MRqwwoMSf3
    5Sxfdz/ZCHlhz4lGVknOUnixSHNt8BGD4GQHshibKebgvqjNHFieiFS7BEIoHFSmfbH4bG
    tDOOi00PMGBZIURVfXpII3Gd9DHoGbRV3E22gpKB1uQTJUwuwXq8aAFWy1B69Gh7Gf5/DQ
    zB3P4HWLPNAWDQefuDTSI1IysBz4g1CyaLkExAr5t/rR8j+PXMmyKA84MQuHgFsspTysk2
    esfBrwUe0ylZ/69GGAjWiaQ3tVHAEfDQDRhA44c2Kcb4FprLLhebT18Y9q9QBpIvpwY89x
    juIlnp6JhkoN5FDqwyNPZ6wwzHFg06eN5fCinEF4PM2GrOtTTjlI7V551B8g
X-ME-Proxy: <xmx:g-8Va8bHTbt-TkU6BDqz_X6eYnGgeWYK6wgYxUHnGI4vaaXo3o5aZw>
    <xmx:g-8Va-JD5QKyUoOQAhRs3iVoWvAJiFyc1bkxiU3yhNz3q4a4gt8lGg>
    <xmx:g-8Va4vTpvnubbCa-E81X6cAlBHRYrsMDM-MOdXXrgp0G5loWhejmg>
    <xmx:g-8VayXJWEMevzWFn0z3xlErMfruPOa0MdelbkM0zTn4aq8xt3n8_w>
    <xmx:g-8Va0mG9CF94_wxSNjOqafAU9IhMA07_9W7ux5XZotB4G5ayB26xQ5f>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:28:02 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Gael Blivet <gael.blivet@gmail.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/4] ksmbd: do not count a stream deletion mark in NumberOfLinks
Date: Sun,  6 Dec 2026 17:27:48 -0600
Message-ID: <20261206232750.2157914-3-icb@fastmail.org>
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

FileStandardInformation and FileAllInformation report NumberOfLinks as
the link count of the file, minus one when the handle is marked for
deletion. A stream handle counts as marked once it has marked its
stream with FileDispositionInformation. So that handle reports one link
less than every other handle of the file, although deleting a stream
removes no link.

Lower NumberOfLinks only when the file itself is marked for deletion.
DeletePending is reported as before.

Fixes: 445b2244b699 ("ksmbd: route stream FileDispositionInformation through stream delete flag")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
v3: New patch.

 fs/smb/server/smb2pdu.c   | 12 ++++++++----
 fs/smb/server/vfs_cache.c | 26 ++++++++++++++++++++------
 fs/smb/server/vfs_cache.h |  2 ++
 3 files changed, 30 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 7363fe350e4c..73d65b98e389 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -7467,6 +7467,7 @@ static int get_file_standard_info(struct smb2_query_info_rsp *rsp,
 {
 	struct smb2_file_standard_info *sinfo;
 	unsigned int delete_pending;
+	bool file_pending;
 	struct kstat stat;
 	int ret;
 
@@ -7475,7 +7476,8 @@ static int get_file_standard_info(struct smb2_query_info_rsp *rsp,
 		return ret;
 
 	sinfo = (struct smb2_file_standard_info *)rsp->Buffer;
-	delete_pending = ksmbd_inode_pending_delete(fp);
+	file_pending = ksmbd_inode_file_pending_delete(fp);
+	delete_pending = file_pending || ksmbd_fd_stream_pending_delete(fp);
 
 	if (ksmbd_stream_fd(fp) == false) {
 		sinfo->AllocationSize = cpu_to_le64(fp->allocation_size);
@@ -7486,7 +7488,7 @@ static int get_file_standard_info(struct smb2_query_info_rsp *rsp,
 		sinfo->AllocationSize = cpu_to_le64((u64)seof);
 		sinfo->EndOfFile = cpu_to_le64((u64)seof);
 	}
-	sinfo->NumberOfLinks = cpu_to_le32(get_nlink(&stat) - delete_pending);
+	sinfo->NumberOfLinks = cpu_to_le32(get_nlink(&stat) - file_pending);
 	sinfo->DeletePending = delete_pending;
 	sinfo->Directory = S_ISDIR(stat.mode) ? 1 : 0;
 	rsp->OutputBufferLength =
@@ -7514,6 +7516,7 @@ static int get_file_all_info(struct ksmbd_work *work,
 	struct ksmbd_conn *conn = work->conn;
 	struct smb2_file_all_info *file_info;
 	unsigned int delete_pending;
+	bool file_pending;
 	struct kstat stat;
 	int conv_len;
 	char *filename;
@@ -7546,7 +7549,8 @@ static int get_file_all_info(struct ksmbd_work *work,
 	}
 
 	ksmbd_debug(SMB, "filename = %s\n", filename);
-	delete_pending = ksmbd_inode_pending_delete(fp);
+	file_pending = ksmbd_inode_file_pending_delete(fp);
+	delete_pending = file_pending || ksmbd_fd_stream_pending_delete(fp);
 	file_info = (struct smb2_file_all_info *)rsp->Buffer;
 
 	file_info->CreationTime = cpu_to_le64(fp->create_time);
@@ -7567,7 +7571,7 @@ static int get_file_all_info(struct ksmbd_work *work,
 		file_info->EndOfFile = cpu_to_le64((u64)seof);
 	}
 	file_info->NumberOfLinks =
-			cpu_to_le32(get_nlink(&stat) - delete_pending);
+			cpu_to_le32(get_nlink(&stat) - file_pending);
 	file_info->DeletePending = delete_pending;
 	file_info->Directory = S_ISDIR(stat.mode) ? 1 : 0;
 	file_info->Pad2 = 0;
diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 216a924a44f9..6d237a304195 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -397,24 +397,38 @@ int ksmbd_query_inode_status(struct dentry *dentry)
 	return ret;
 }
 
-bool ksmbd_inode_pending_delete(struct ksmbd_file *fp)
+/* Whether the file itself is marked for deletion, not only a stream of it */
+bool ksmbd_inode_file_pending_delete(struct ksmbd_file *fp)
 {
 	struct ksmbd_inode *ci = fp->f_ci;
-	int ret;
+	bool ret;
 
 	down_read(&ci->m_lock);
-	ret = (ci->m_flags & S_DEL_PENDING);
+	ret = ci->m_flags & S_DEL_PENDING;
 	up_read(&ci->m_lock);
-	if (ret || !ksmbd_stream_fd(fp))
-		return ret;
+	return ret;
+}
+
+/* Whether fp is a stream handle that marked its stream for deletion */
+bool ksmbd_fd_stream_pending_delete(struct ksmbd_file *fp)
+{
+	bool ret;
+
+	if (!ksmbd_stream_fd(fp))
+		return false;
 
 	spin_lock(&fp->f_lock);
 	ret = fp->stream_del_pending;
 	spin_unlock(&fp->f_lock);
-
 	return ret;
 }
 
+bool ksmbd_inode_pending_delete(struct ksmbd_file *fp)
+{
+	return ksmbd_inode_file_pending_delete(fp) ||
+	       ksmbd_fd_stream_pending_delete(fp);
+}
+
 void ksmbd_set_inode_pending_delete(struct ksmbd_file *fp)
 {
 	struct ksmbd_inode *ci = fp->f_ci;
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index bc5b4ff101f1..54b5b65ee9e5 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -268,6 +268,8 @@ enum KSMBD_INODE_STATUS {
 };
 
 int ksmbd_query_inode_status(struct dentry *dentry);
+bool ksmbd_inode_file_pending_delete(struct ksmbd_file *fp);
+bool ksmbd_fd_stream_pending_delete(struct ksmbd_file *fp);
 bool ksmbd_inode_pending_delete(struct ksmbd_file *fp);
 void ksmbd_set_inode_pending_delete(struct ksmbd_file *fp);
 void ksmbd_clear_inode_pending_delete(struct ksmbd_file *fp);
-- 
2.47.3

