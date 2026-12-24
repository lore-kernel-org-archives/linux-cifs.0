Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094415;
	b=HtnLjlDRT9y18LcwsMwiwyC6r6ZXU7aRuf0R9Oi6THhsuF0R4PBzlJmLJ1OpC0PerOJJ
	 MFvC/oLiP2J08iNrWMaTECuwb76McKqqcbPrYofm1zp63KNATKGq70ecXS+HJjk4G80I2
	 qPT4lHztEzlm2WS09Eg+XW+sKwGRCogCu2mdOxqAmN4MtVy7uyTX0ZjbSIadPHO1XYBkP
	 X6/gHYke0UZuDXdtdyXB5oqSgJ0zrndkzilyL4x45oqC8rSIh7bjv0bLvq0ClUgAYnTcQ
	 4NRxLF8zDjTBql0pvwFfgVIHq6Utf0jWSz0Np5yVseLkKIOw+8BLggPpkUm6gQmyxZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F7AiIZFQotpWarjABdIz9bylpWeURrtyVci6uQwsZCM=;
	b=I8jyVzOOK3lyvahClYnNU22A0FBxx107rQ3qaYtejoOjkh5vJzh5KZPwSjD+QFp5EUK9
	 iMYSiCWGbWbaQprHL/tt7GW6FAPdJCJLiFPx/yCuRiM4fvHORwN0taaILL0Qu7v1rArI+
	 xYRdFUzoaJ+xc8SCPnPDI8ZnNoLGdm8acw4bQzQQQinoGXeA5MKdADjb/z7OLchGEcd4g
	 UqWaTA0pPX3tnPpeqxCMRbQhuEHA17MaqDo7fZHI2AaXU0/vGx9HFFDMkXCollLd4QT7E
	 T0b+obSFRb3tAcs546UUXnCAk3MCLU8A3dlHbbtnc/6RZH5ZBfey4kyAAQNJcQul5qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ja5YGesU;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 674D3606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 06:40:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 674D3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ja5YGesU
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38adaf3b69aso2754245eec.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 22:40:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798094414; x=1798699214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F7AiIZFQotpWarjABdIz9bylpWeURrtyVci6uQwsZCM=;
        b=ja5YGesUZiWjq22DMvBFCoWxck7xAn+dbDN44csOxt9exf+2OUvnsFHp9o3B88KL7f
         rCHGK9bUwHwoGCDwpYHnuHnht8Y5RE/PzNHehkS8qQX2o8undzYBgQaowzAb1w0azOzy
         3XMFhYjuJiiPjDQA1a4R6QbaPLZwTz2K2PheVYA69SwOik53jooaXGxL/pR06iKZlv3H
         QcBzi09prGhRY29lgkqUNP44HVSS8U6n1pxIx87OP48mAP7MDMnyEpFuGm1wcqdphG2w
         aAiyX/i3h+giP1LItSCz+5eCpkZgm1X/GrnVCeO8uyXxLra5EVItfzKohn9jFKR3isP8
         4xkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094414; x=1798699214;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F7AiIZFQotpWarjABdIz9bylpWeURrtyVci6uQwsZCM=;
        b=ApXnS4imgz89YdWUs+eo8NSJgEukp6RqZqeCGcopPejSvxldv7udujgr8W9vNG3WQJ
         8JZfrkTK2PWHIm9S46QpHPHleLW5UBalopWXHBKGDOUCg0MKXB/Q3l/ZgDIjIIasWRXs
         30W6GqNsMeFa9RPWPujcIAs/A6Nj3omx7hnw04fcLf+qkEjkvL54+j2bF7VULaTH174U
         9NZxIx3jLNzDcy6c6vecCOmUhpxZ/6ZJTP5cKyYtR0pyv2rtrqC6+UAomgBVxeusI+ou
         kwNh+5yZjJJjmj7610nQJiEocsamZ0oRPdPzZ6HPtTc9aEQmfSLs2ztQyOpg1N8QBL7Q
         e7Vg==
X-Forwarded-Encrypted: i=1; AL+hErFQX3M71Z846hCHGoXo0p9p5BJuyDoMdV1F2p+P5asQNFk8vNPmMwF+nkTyJH6rfnmXrGhNETxHiY8k@vger.kernel.org
X-Gm-Message-State: AB4q+uGO/cxXzI+CVfIjugWftDA80u/CurlnnuJlRbaiXAaXP8qprDby
	w89GauluWHDz/ZVSSXy5rJDEIZuqf4ncNi+4nUG7mqGbxRgODhe9SYX+f6qDv7VEJtB1rKpEv2K
	aVaP0
X-Gm-Gg: AZFdTZcYjPkna3NNxEUJkRdQhKFBan3YXTRGL4AiQyVt9yjfjtW0kmHA8vqyQaIChgb
	x7oWXTWoHmKkQtRRKns51HSzglzGWXgoB3/s8AhOkLudSwb8CBZeR414MUHIi+HYQR1HGLQNz6G
	VZqXSTdChVmigZBoDgXDAfBNyBMdBR0K1RvXVKmTKa87smr6sSapryMLSDvTjODS0QguKtoHFzT
	QsA4Qv71N+lXH7gOAFekmwjKvA83KLuFpgYLOdRAYoMninq2opdzqwXA+BA+TuWWMuT383KGCSh
	EAhdjxJdllOtL+7mo/EmrFzt6PxfVjPOaD0vKkW0/zYCtzBZlVla5zwo5Uvox2igWgNNYOUB1x8
	V+wBmm+Xcc2uphjEG5g1W/+gbL6gg8/TYzGdrjmMF6JonoPzJuoPCfOTr//oH0a34npacbRgRsX
	pMGPzHTg7EQ+/kpsIspTjUmpWne4/R3rAi76GWvzPFtuqqTn82Voxkpo09yQJHFadW1hEO2cvYV
	mHl9A8FKdgJqcs0G7ovyDA8ssKxOhRgDUDgkv8InvqMU0u/n26USQ4gPIpUt2y23iBL7ZyNWJW0
	iMIjzHBlj1B+p40uLl2Du05lWIRO/bUMkkKX+b2VeXzjjRP+ASGPHCutNviQcDqj8PIBOK/56Kk
	Bc8RD7wt6awwGeE6RoKnxGw==
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr10869098eec.30.1798094414349;
        Wed, 23 Dec 2026 22:40:14 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm48340787eec.10.2026.12.23.22.40.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:40:13 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 1/2] ksmbd: keep the file position of a handle out of f_pos
Date: Thu, 24 Dec 2026 15:39:57 +0900
Message-ID: <20261224063958.52043-2-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224063958.52043-1-choam2426@78researchlab.com>
References: <20261224063958.52043-1-choam2426@78researchlab.com>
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

ksmbd uses f_pos of the struct file of a handle as its
CurrentByteOffset: READ and WRITE leave it after the data they
transfer, FilePositionInformation sets it, and FilePositionInformation
and FileAllInformation report it. But ksmbd also looks up holes with
vfs_llseek() on that struct file, which moves f_pos: in
ksmbd_vfs_zero_holes() when the sparse attribute is cleared, and in
ksmbd_vfs_query_allocated_ranges(). So these requests move the
position the client sees. While the holes are filled,
FilePositionInformation reports the end of the hole being filled, and
afterwards the file size instead of the position set before.

The following change refuses to clear the attribute through an open
without FILE_WRITE_DATA once a hole is found. A position left at that
hole would show its offset through FilePositionInformation to an open
for FILE_WRITE_ATTRIBUTES only, which FSCTL_QUERY_ALLOCATED_RANGES
refuses.

Keep the position in struct ksmbd_file instead, as stream handles
already do with stream.pos, and leave f_pos to the VFS. The lookups
then no longer change the position the client sees, and nothing has
to save and restore f_pos or open the file again. The new field is an
atomic64_t: READ, WRITE and FilePositionInformation update it without
a common lock, as they did f_pos, and a 64-bit value must not tear on
32-bit.

For a directory, FilePositionInformation used to report and set the
f_pos that the directory enumeration also uses. It now reports and
sets the new field and no longer moves the enumeration.

This patch was written and tested with the help of an AI assistant.

Fixes: 25e414db7033 ("ksmbd: report holes in allocated range queries")
Cc: stable@vger.kernel.org # 7.3+
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v4, after Sashiko's review of v3:
https://lore.kernel.org/linux-cifs/sashiko-outbox-286718@kernel.org/

- v3 looked up the holes through a second struct file opened with
  dentry_open(). The review found that the open ran before
  override_creds(), that a read-only open can fail where the handle
  works (write-only handles, SELinux, NFS, FUSE), that it has side
  effects (cache invalidation, lease breaks, fanotify permission
  events) and that each request queued a deferred fput(). This version
  opens nothing and does not touch ksmbd_vfs_zero_holes(): it keeps
  the position in struct ksmbd_file, as the review suggested.
- This also covers FSCTL_QUERY_ALLOCATED_RANGES, which v3 left for a
  separate patch.
- Title changed from "ksmbd: do not move the file position when
  clearing sparse".

v3: https://lore.kernel.org/linux-cifs/20261224012020.792-2-choam2426@78researchlab.com/

Tested in QEMU with KASAN (ext4, raw SMB2 client) on ksmbd-for-next
be8a00e8dd1c, 5 runs per case, comparing the base tree, this patch
alone and the series:

- An open with FILE_WRITE_DATA only at position 4096, 256 MiB hole, a
  FilePositionInformation query every 5 ms while the holes are filled:
  without the patch the queries reported the end of the hole, then the
  file size, and the position stayed at the file size. With the patch
  and with the series, every query reported 4096.
- Bursts of SET_SPARSE(0) and position queries on one attribute-only
  open at 4096 for 20 s, also for an acl_xattr user whose DACL grants
  attribute rights only. With the series every SET_SPARSE(0) found
  the hole and was refused, and none of about 580000 queries per case
  reported anything but 4096 (none of about 118000 with a test-only
  msleep(2) right after SEEK_HOLE). With this patch alone the first
  request of each run filled the hole, so only the queries of the
  first burst overlapped the lookups; they reported 4096. Without the
  patch that first request moved the position to the file size.
- FSCTL_QUERY_ALLOCATED_RANGES at position 4096: without the patch the
  position became the file size, with the patch it stayed 4096.
- READ and WRITE (also a POSIX FILE_APPEND_DATA open writing at the
  end), setting a valid and an invalid position, FileAllInformation, a
  stream handle, and a durable handle reconnected from a new
  connection showed the same positions with and without the patch.
- A directory handle: without the patch FilePositionInformation
  reported the readdir offsets of ext4 (9223372036854775807 at the
  end), and setting it to 0 restarted the enumeration. With the patch
  it reports 0 or the value set, and setting it to 0 did not restart
  the enumeration.
- A cifs mount (write, read back, fallocate -p, truncate, rename, ls,
  rm) worked the same. No KASAN report or warning.

FSCTL_QUERY_ALLOCATED_RANGES on a sparse file has moved the position
since ksmbd was added; the Fixes tag names the commit that made the
SET_SPARSE path and dense files do it, and older trees are not marked.
On a directory handle that request still moves the enumeration, as
before; this patch does not change that.

Cc stable because 2/2 depends on this patch. Both apply to v7.3.10
with git am (not built or tested there).

 fs/smb/server/smb2pdu.c   | 8 +++++---
 fs/smb/server/vfs.c       | 4 ++--
 fs/smb/server/vfs_cache.h | 5 +++++
 3 files changed, 12 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 54c955c40185..0888639227ee 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -7718,7 +7718,8 @@ static int get_file_all_info(struct ksmbd_work *work,
 	file_info->EASize = 0;
 	file_info->AccessFlags = fp->daccess;
 	if (ksmbd_stream_fd(fp) == false)
-		file_info->CurrentByteOffset = cpu_to_le64(fp->filp->f_pos);
+		file_info->CurrentByteOffset =
+			cpu_to_le64(atomic64_read(&fp->pos));
 	else
 		file_info->CurrentByteOffset = cpu_to_le64(fp->stream.pos);
 	file_info->Mode = fp->coption;
@@ -8070,7 +8071,8 @@ static void get_file_position_info(struct smb2_query_info_rsp *rsp,
 
 	file_info = (struct smb2_file_pos_info *)rsp->Buffer;
 	if (ksmbd_stream_fd(fp) == false)
-		file_info->CurrentByteOffset = cpu_to_le64(fp->filp->f_pos);
+		file_info->CurrentByteOffset =
+			cpu_to_le64(atomic64_read(&fp->pos));
 	else
 		file_info->CurrentByteOffset = cpu_to_le64(fp->stream.pos);
 
@@ -9581,7 +9583,7 @@ static int set_file_position_info(struct ksmbd_file *fp,
 	}
 
 	if (ksmbd_stream_fd(fp) == false)
-		fp->filp->f_pos = current_byte_offset;
+		atomic64_set(&fp->pos, current_byte_offset);
 	else {
 		if (current_byte_offset > XATTR_SIZE_MAX)
 			current_byte_offset = XATTR_SIZE_MAX;
diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3be2..8e092d6f8c75 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -396,7 +396,7 @@ int ksmbd_vfs_read(struct ksmbd_work *work, struct ksmbd_file *fp, size_t count,
 		return nbytes;
 	}
 
-	filp->f_pos = *pos;
+	atomic64_set(&fp->pos, *pos);
 	ksmbd_counter_add(KSMBD_COUNTER_READ_BYTES, (s64)nbytes);
 	return nbytes;
 }
@@ -592,7 +592,7 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct ksmbd_file *fp,
 		goto out;
 	}
 
-	filp->f_pos = *pos;
+	atomic64_set(&fp->pos, *pos);
 	*written = err;
 	err = 0;
 	if (sync) {
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index 3abe70de2ce6..8566fadad012 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -140,6 +140,11 @@ struct ksmbd_file {
 	char				app_instance_id[16];
 
 	struct stream			stream;
+	/*
+	 * CurrentByteOffset of a handle that is not a stream. It is kept
+	 * apart from filp->f_pos, which vfs_llseek() moves.
+	 */
+	atomic64_t			pos;
 	struct list_head		node;
 	struct list_head		blocked_works;
 	struct list_head		lock_list;
-- 
2.47.3

