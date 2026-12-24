Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075233;
	b=BtrhV49ukogp9MCTkjUc8O1h8BFhik5VEARKfsavHQCzARBDTXEIWe/A4usIXU3zkI6F
	 m1cRry1Rfk+ueEElntqOtvhlEIIDdNfOtbI+N7My5ZR0fJLs5i8XWT5QyfiiiLbMY8WoO
	 JClVgElNZj8WpnPwlL2DQGlwdBDpvBVmQh5XC61icmlWBOvB04PrN2lVVxmPmlFKOPEM2
	 f5q+qXQWqBfdXAyEt3dgBDdnMGpw7HWdTgv/5Nuqvu1x2tZE4vQUhyOcEQIBbki973E7d
	 Re2bWz6cqMA7+ITz3qaaULP67clXc3hwZ5+e5M3IdfhmdoVy4lqxww0qdk3TBh95bfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PQfIXUSBkmLwvtSMUhnbzcxJG6GOlRzDVJIQxi5N6i8=;
	b=IV5qH7jKRbQJ1vv4Qmowwse2s5bl0sTtup7iYfKT9yJ7+Y45hb7qoVs3mAY0MMhxTEkM
	 FQag7V2VUJnzKhMRpwQa2Uy/IH2pUiouleBDWsTu6+x0d1zh/ossIjOh3nNlaHXjhF1jO
	 ZzRkcQT1l0YrAop7l4SZB+lzyqRlc2MGeseYsP/xb8ExffYhpS6YqSU0qN9ls3Sb1KiPc
	 pBwwqqumLOe3/POydt49xTDpYhDIQILPyilMYej/w19q8Am9EganW7i22X9NkqZXfIbVg
	 vdhyd9EYPhK764jZcZeifwgzBbzDg9DsnfMqV9o+rIfiX9HMkGQJchVTLzALnMx9X1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WGyDYrB2;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD0FA606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:20:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD0FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=WGyDYrB2
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38d03109f4cso3964564eec.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:20:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075232; x=1798680032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PQfIXUSBkmLwvtSMUhnbzcxJG6GOlRzDVJIQxi5N6i8=;
        b=WGyDYrB2V7A+cQozR1fmxnDDIrY9YKHqpHKL9IbLPu9s2nHDac/D5eskMboPCjr0RL
         kk3WQda6vyZMJdn5l/tiUmPFC9lj9q13+NMW+mN4L4Mgj8+rW09wDI9wxOaDO1dIW2wT
         EJX1zFkVuvvwTesy6R0tDmBZMdgEs7jCEbpUEX7z9w1S3LgkgkQSnaQQQq+fAD73IflO
         UJW5MHPgH7lcukNkxTiaMUNRuGGEl6BY4K1NRVVqe6dv9r64vOxKo5g4IHH/IEEdMpH6
         4SFVhud84BbA7FTSxTuMgDnfFHerg5dLRQhMISfHXxHs3EwB7jCsaDMjKerFAhwzHGdn
         zCxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075232; x=1798680032;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PQfIXUSBkmLwvtSMUhnbzcxJG6GOlRzDVJIQxi5N6i8=;
        b=VArkmitpHeEZU8RW8f6IbgHVwjdriyNnt6csYg3A8FhlUccNp6HHnjI6RE9HGxXN/9
         38IEMaWorofccNiAItPGj5hR+u1TUu84P5tLFMbTskmKtpUpIKNiAgNTCEBVl7hf1P12
         42b7oGKcst2cWJ/nsUpLBpzQOjI5Ry7VO91rq7wLqsC6VSQAOtq+kHeLtF03tycX88s0
         BYsrJhbKDlaALMb1pUmBJ5yrQ32/sLqXBx/ZqsEOczlqNU9qQMG6WTyYFzrKJ/N/l/HE
         sqkESEEHnNw4Z9qwN1Rz+hSg0sZ2PuERxD4JIHFuc2LngDxsbg+yyjf+FC0la0tYaRKY
         L6Ug==
X-Forwarded-Encrypted: i=1; AL+hErEjdwwfmXomBkJSaZRYNBxwMswXebfQQbQKZFi9NHW0af9NNjHQWoB4sPC1rSvvRAA7NV4IUdgeSn5u@vger.kernel.org
X-Gm-Message-State: AB4q+uGvBK+Q0MM8v7tXr8i16Lc0RrHt8Sv9Y44/MZ0FmKd8GaYmWYu0
	EwN6MmZtkLj4sPc3EE2yk68EU5iG5xUFZFOz1J96yFR5s+Xer9t1EEPB0IM7zes/mZc=
X-Gm-Gg: AZFdTZeQWKqSiLEjawZCGY6jdhCcsIQpPmQuAM0COwg6ZjeCXFRst7TXa56gD2dCrHm
	yWO9um363hr5Ww6xeD/tjBFI8Avy9kpDqx/VzuofMaH5YzkYFg3jMqB6ixFv2s1+fRLgABjsP1E
	WROu+J0iDjTkiFfGzA2OZvH+ghsmf7rTc0Ikj2gw1LbZ+xST+2oD86GBoPgb8rvtRuFF/5KNVxq
	CxSW+wFdpLm4+MuzU+hGblbAEI/m7w5EkdT/IlaaY10AVxupWyNqNvDoqze+/m08mzKSipx/k2l
	ckKS+pXp6X3QBZGJ8zJd7xiHNfA3YyS+Ar2hI3Rz/x85y4L6PlON5WH7H+AykmBVQBG0zJYUJlB
	isxWQRwoWuOvcgqob8Mrx1bK/2FuOT1e7GVBdxqMIh/ly2ibymEX6qNgIgSEoPs3Xk6FeKP7WHO
	k/DxTJ0MzyT/U41qWlmfl/R0eFycXCuIlD4iVxPzbr6US8AT2NL/dFWFyzRQpt03EQVijBsl11t
	gXBJPvFxZucWTC/9cmCd+85HkiHhY5tI/iYCs6r18IOvq6siVi+2LZvi41NlROchIX+JZEAnowr
	3Kqh5Hx5k5tDx9XsjicLCQ+uwVi2lknYwD5lLm4EtSD0/hH5r2+B8XGXHhhf8aPOqExZRCU+Kku
	+/PFCdqwN09+v+viO4GLNZw==
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr10519868eec.27.1798075231929;
        Wed, 23 Dec 2026 17:20:31 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm8304547eec.8.2026.12.23.17.20.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:20:31 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 1/2] ksmbd: do not move the file position when clearing sparse
Date: Thu, 24 Dec 2026 10:20:19 +0900
Message-ID: <20261224012020.792-2-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261224012020.792-1-choam2426@78researchlab.com>
References: <20261224012020.792-1-choam2426@78researchlab.com>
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

ksmbd_vfs_zero_holes() looks up the holes of the file with vfs_llseek()
on the struct file of the handle, and vfs_llseek() moves f_pos. ksmbd
uses f_pos as the CurrentByteOffset of the handle: READ and WRITE leave
it after the data they transfer, FilePositionInformation sets it, and
FilePositionInformation and FileAllInformation report it. So clearing
the sparse attribute moves the position the client sees: while the
holes are filled, FilePositionInformation reports the end of the hole
being filled, and afterwards the file size instead of the position set
before.

The following change refuses the request for an open without
FILE_WRITE_DATA once a hole is found. A position left at that hole
would show its offset through FilePositionInformation to an open for
FILE_WRITE_ATTRIBUTES only, which FSCTL_QUERY_ALLOCATED_RANGES
refuses.

Look up the holes through a separate struct file, opened read-only
with dentry_open() and the credentials of the handle, so that the
f_pos of the handle does not change at any point. Saving f_pos and
restoring it afterwards is not enough: ksmbd runs requests on one
handle in parallel without locking f_pos, so another request can read
or save the intermediate position, and the restore can undo a position
update made in the meantime. The zeroes are still written through the
handle. A handle that cannot seek still fails with -ESPIPE, now before
the open.

This patch was written and tested with the help of an AI assistant.

Fixes: 25e414db7033 ("ksmbd: report holes in allocated range queries")
Cc: stable@vger.kernel.org # 7.3+
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v3, after Sashiko's review of v2:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285777@kernel.org/

- v2 saved f_pos before the lookups and restored it afterwards,
  without a lock. A FilePositionInformation query on the same handle
  could read the hole offset in between, a second SET_SPARSE(0) could
  save that offset and restore it last, and the restore undid READs
  that completed while the holes were filled. This version does not
  read or write the f_pos of the handle at all, so it also adds no
  unlocked access to it. The unlocked f_pos updates of READ, WRITE and
  FilePositionInformation are older and not changed here.
- Title changed from "ksmbd: keep the file position when clearing
  sparse".

v2: https://lore.kernel.org/linux-cifs/20261223080136.18925-2-choam2426@78researchlab.com/

Tested in QEMU with KASAN (ext4, raw SMB2 client) on mainline
204d9a62039b, 5 runs per case, comparing 204d9a62039b alone, with v1,
with v2, with this patch only and with this series. The 16 MiB hole
starts at 65536 and ends at 16842752; the file size is 16908288.

- Attribute-only open, position set to 4096, then bursts of 30
  requests sent without waiting on that handle (SET_SPARSE(0) and
  FilePositionInformation queries) for 20 s, the same for an
  acl_xattr user whose DACL grants attribute rights only: with v2 and
  with the series, all of about 700000 queries per case reported 4096
  and the position was 4096 after every burst. For an attribute-only
  open, which v2 refuses right after SEEK_HOLE, I did not hit the
  window on v2 as is. With v1, every query reported 16842752.
- The same with a test-only msleep(2) right after SEEK_HOLE: with v2,
  106596 of 118440 queries reported 65536, and the position stayed at
  65536 after 252 of 5922 bursts (for the acl_xattr user: 106038 of
  117820, and 227 of 5891). With the series, none of about 120000 per
  case.
- Open with FILE_WRITE_DATA only (FSCTL_QUERY_ALLOCATED_RANGES refuses
  it), position 4096, 256 MiB hole, a query every 5 ms while the holes
  are filled: 204d9a62039b alone, v1 and v2 reported the end of the
  hole and then the file size; this patch and the series only 4096.
  For v2 as is, this is the exposure the review describes.
- READs every 20 ms on the same handle while the holes are filled:
  with v2 the position afterwards was the one before (0); with this
  patch and the series, where the last READ ended (5 of 5). Alone and
  with v1 it was where the last READ ended in 4 of 5 runs and the
  file size once.
- Position after the request, as for v2: a FILE_WRITE_DATA open at
  4096 and an attribute-only open at 4096 on a file without holes
  keep 4096, and a refused attribute-only open keeps 0.

The separate open is visible to fsnotify: with inotify on the file,
each request adds one IN_OPEN and one IN_CLOSE_NOWRITE event.

ksmbd_vfs_query_allocated_ranges() also moves f_pos with vfs_llseek().
It needs FILE_READ_DATA and is left for a separate patch, which could
use the same approach.

Cc stable because 2/2 depends on this patch. Both apply to v7.3.10
with git am (not built or tested there).

 fs/smb/server/vfs.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3be2..3d5936686292 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1124,6 +1124,7 @@ int ksmbd_vfs_zero_data(struct ksmbd_work *work, struct ksmbd_file *fp,
 int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 {
 	struct file *f = fp->filp;
+	struct file *seek_filp;
 	const struct cred *saved_cred;
 	loff_t size, pos = 0;
 	char *zero_buf;
@@ -1137,20 +1138,34 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	if (!size)
 		return 0;
 
+	/*
+	 * vfs_llseek() moves f_pos, which is the CurrentByteOffset that
+	 * clients query and set, so look up the holes through a file of
+	 * our own. Without FMODE_LSEEK, vfs_llseek() would fail anyway.
+	 */
+	if (!(f->f_mode & FMODE_LSEEK))
+		return -ESPIPE;
+	seek_filp = dentry_open(&f->f_path, O_RDONLY | O_LARGEFILE,
+				f->f_cred);
+	if (IS_ERR(seek_filp))
+		return PTR_ERR(seek_filp);
+
 	/*
 	 * FALLOC_FL_ZERO_RANGE may leave unwritten extents, which SEEK_DATA
 	 * reports as holes. Write zeroes into each hole so that clearing the
 	 * sparse attribute leaves the file fully allocated.
 	 */
 	zero_buf = kvzalloc(SZ_64K, GFP_KERNEL);
-	if (!zero_buf)
+	if (!zero_buf) {
+		fput(seek_filp);
 		return -ENOMEM;
+	}
 
 	saved_cred = override_creds(f->f_cred);
 	while (pos < size) {
 		loff_t data, hole;
 
-		hole = vfs_llseek(f, pos, SEEK_HOLE);
+		hole = vfs_llseek(seek_filp, pos, SEEK_HOLE);
 		if (hole == -ENXIO || hole >= size)
 			break;
 		if (hole < 0) {
@@ -1158,7 +1173,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 			goto out;
 		}
 
-		data = vfs_llseek(f, hole, SEEK_DATA);
+		data = vfs_llseek(seek_filp, hole, SEEK_DATA);
 		if (data == -ENXIO) {
 			data = size;
 		} else if (data < 0) {
@@ -1190,6 +1205,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	err = file_write_and_wait(f);
 out:
 	revert_creds(saved_cred);
+	fput(seek_filp);
 	kvfree(zero_buf);
 	return err;
 }
-- 
2.47.3

