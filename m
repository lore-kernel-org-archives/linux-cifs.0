Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797987964;
	b=qE1wd2sRpy5i6NUjfsWJ6Q8O94bD1G/5VN1JJe2I3761MJOQs2q7tEsq2JL0eGEwJnEA
	 jDiqkn4ba9FF7J9Cnjt5BmGbbQFQocDRvHL95o80KT8aqsMwRt6qn3B+805fLqV85ELWT
	 EpP6fOu1T30Kc4sgtgyzeGUOaUiWUPiuNshdrfqgKvR0p/kmpRV0EjTPZjvA6e2g0Pyrk
	 NeX7rV1F1/1OQCNH1OMKKrJFkR2BzoOGgtyWxh1e8d6xJPviZUidyJVfzbenMMkgEcLZl
	 EAbjKIfa3Wx9wLfmieufhfROaMlO5MwrdSmrI1N9SGLRXfLogWcs0PZjc/XlNFvqeqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797987964;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iQkUudK1FuCiK3Ek3dglOaNMI8YzSLgJHQTOOr8xdOc=;
	b=CxNU0HeQyt9PdAHj5Zj+4GYrCdXyPdMZ62puI8ZEyUEHXZpwvCQ6KJgMWCiertsk9TjA
	 fWaUUatesfx7A+18fcK0ay5ns3gDTSmC6Yh0vyjslyDo9Xbjp6yz4fs4IyRMdeyZdVjNd
	 DmS9d/TAsylu0lEkPRVTEc+/gd0XFNHUOiApaCqEJ+bqSJsKYl5M9QBK6aV+m13e0ZZrD
	 cFbdawgYqTv07YoYc4SxEZ8WmWUeUfmmTkyKPQTkIqyHDCn9/Blw+9ExYeocgri609Vid
	 O7H5x83qAVHHXsQoXYyMq82p/skTKuuon2DlVAIcmT+9mIcSdCpJw/pzDYSH8OHcu8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YJxtTTpJ;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C0F606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C0F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=YJxtTTpJ
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38adbe81e8dso1655816eec.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:06:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1797987963; x=1798592763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iQkUudK1FuCiK3Ek3dglOaNMI8YzSLgJHQTOOr8xdOc=;
        b=YJxtTTpJDIh3VDf0lodrbl2Kzway1drGdyE7lIn9vWYcJkCb9WpsYSoPXwhD7aruen
         Osph7ENVJMYVxZNsBJL76r1M2n6DNB/DUO9kVYckKiEVmU5nBLFwizfagc3CLKBp8GLa
         7uceEt4i2kQ2Z7JH4GlH62/6h4BU9gnKMxEcla88WYlh2HuKjegghg/ZWtMAf7yplcy7
         xU2eaumEjrWku15N/eBCMJNI+eISZoMmx0n/petXJRIlRd/2YLknk7End5tvST55ZR4Y
         L3qnqUZvCJva2j9vWql0+kpPrxobSMRw/NVu/+ab55aXVUQomF1Ql+ev2VTwehqsQK8o
         v8bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797987963; x=1798592763;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iQkUudK1FuCiK3Ek3dglOaNMI8YzSLgJHQTOOr8xdOc=;
        b=YgLvRX915l3oK5tuWv4mtX1anOdaqoyfqJChVOmjSvvwgW4v3HEyDSLV/8DZXWyhU0
         JlaYPxFeRymeYhobBp7qUQQM7QUkqsnhOcA7Xj8aCGESCBYvsoFEb02A8Xj15ePmtuF5
         ebrN7qh9XJseScNbVd/N5aOcAi9EER7XxPB2cV54A3C4630EToN3qi2ZxdeljA0lZKTu
         wrLb4Ztze8VegWHYqP3p/hLqWfXvgKUmyuCP6TDF1kerDcKphOVpaqsiYZj9uujn8t8R
         QiFyRhPydZIgXHIpuxsFvlyjAkALny4RLbBSCXmf6OADegDDQAVGGaQGjBhvTs34dOR+
         pvTw==
X-Forwarded-Encrypted: i=1; AL+hErHyCXnetjkttoALAtZ8HVXZPHfSdrvi9eEnRsdVsEoswBQ4tpQ15+QVoorhGZTULCPw4DqD4mxjB+qf@vger.kernel.org
X-Gm-Message-State: AB4q+uHksSw4tRv/oKBPC368RuQDIY2VBe9f+FqUAfvHH+JiVSQFW4BX
	pqD/a077PAP8y+E8RZDVsVhnwV+LDwyypj1BiIPS2J+NcWmkvX3kcl0Qk2EQ+0KWnu8=
X-Gm-Gg: AZFdTZcK24by3n4AXsrKeyhLpo+7+58ii9r+W9IKEOcrxOiK3Ed01qkfWynQqpE62CU
	lzOeXUl0AkekDZLXgRsKb55FtjYwDgJV07Btg1miNehUzqnn0N9uiA3ENT/VOwsf8lfKEsIHgxU
	Z29KyIDX7CEpwDJShq6v/wXXK1gtQN3raYgHwzOvxmdjunTllD4KHYLZHOyDK8eCFM+9234yMA7
	4hW10gCkx6Cp0RUs8HC0hPr60fYAHk+I8q8hf/72uiJYFZtdz2TaHB4NWthDLMx8G43ONCbjOkd
	UcKB+LBX/Hb3VmlGjGxUGbqidwasya0+xHPKBp28oBLHtI1I0qUJQhlAnu8zubvyBbhD0QtNXNG
	n2EpsfCg5z8eY9NssMogjFgT8d9WIgj8QTiQIKMjYvBn/KvcdQVVImtmZlM5SIUAQ5JwT68ZHCE
	u3h/NCxb6TQJOTP1gdyWZ5tZDlhzb06I4UwE6TBW7u3xM0ebFuKA9JjBu22BJLEI1ofvOF20A9E
	+QqRn131XAR13yKTYUqg5vqk8Ly2cl0140zf5regNsO1rUdPmZq3Sr36ShCpPv2w2xBZmzWxBbX
	umRoxcITQxdHl3gp2vlp4W51ea5cXvwC3WP7N4snQT3A7JpPOiOQnrVIcHuBaZqhOettS/azFzC
	r9vW+NucfB1idrW9s/H9k+g==
X-Received: by 2002:a05:7300:2d06:b0:389:cc60:a569 with SMTP id 5a478bee46e88-38b180cdf07mr5664422eec.3.1797987963076;
        Tue, 22 Dec 2026 17:06:03 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38acc1ebbedsm15818250eec.2.2026.12.22.17.06.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 17:06:02 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH] ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse
Date: Wed, 23 Dec 2026 10:04:36 +0900
Message-ID: <20261223010436.484-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

FSCTL_SET_SPARSE accepts a handle with FILE_WRITE_DATA,
FILE_APPEND_DATA or FILE_WRITE_ATTRIBUTES access. Since commit
25e414db7033 ("ksmbd: report holes in allocated range queries"),
clearing the sparse attribute fills each hole of the file by writing
zeroes with kernel_write(). A handle without FILE_WRITE_DATA access
can therefore write file data, or write it in the wrong place:

 - On a share with "vfs objects = acl_xattr", a user whose DACL grants
   FILE_WRITE_ATTRIBUTES but not FILE_WRITE_DATA gets the holes
   written, although the DACL denies the user's opens for
   FILE_WRITE_DATA.
 - An open for attributes only is not checked against the share
   access of other opens, so the holes are written while another open
   denies FILE_SHARE_WRITE.
 - The holes are looked up before they are written. Data that another
   open writes into a hole in the meantime is overwritten with zeroes,
   although its WRITE succeeded.
 - A POSIX open that asks for FILE_APPEND_DATA but not FILE_WRITE_DATA
   uses O_APPEND, so the zeroes are appended at the end of the file
   instead of filling the hole.

MS-FSA lets FILE_WRITE_ATTRIBUTES clear the attribute; there the
object store allocates the holes without changing data. ksmbd fills
the holes with data writes, which FSCTL_SET_ZERO_DATA and
FSCTL_FILE_LEVEL_TRIM already reserve for FILE_WRITE_DATA. Check for
FILE_WRITE_DATA in ksmbd_vfs_zero_holes() before the first hole is
written and fail with STATUS_ACCESS_DENIED otherwise. Setting the
sparse attribute, and clearing it on a file without holes, still work
with any of the three access rights. Clearing it on a file with holes
through an attribute-only open now fails, while MS-FSA lets it
succeed.

The check looks at the access granted to the handle, so two cases
remain. A POSIX open for MAXIMUM_ALLOWED | FILE_APPEND_DATA is granted
FILE_WRITE_DATA when the user may write the file, but still uses
O_APPEND, so clearing the attribute through it still appends the
zeroes. This patch does not change that. And an open with
FILE_WRITE_DATA can still overwrite data that another open writes
into a hole while the holes are filled. Both are left for a separate
change.

Hungyu Lin's append-only patch already notes in its changelog that a
FILE_WRITE_ATTRIBUTES handle reaches kernel_write() through
FSCTL_SET_SPARSE, and that FSCTL_SET_SPARSE appends zeroes through a
POSIX open that asks for FILE_APPEND_DATA together with other write
rights.

Tested in QEMU with KASAN, ksmbd on ext4 and a raw SMB2 client from
the host. Without the patch, clearing the sparse attribute through an
open with only FILE_WRITE_ATTRIBUTES (or a POSIX open for
FILE_APPEND_DATA only) wrote the file in 5 of 5 runs for each case.
With the patch it fails with STATUS_ACCESS_DENIED and the file is not
changed, while an open with FILE_WRITE_DATA still fills the holes and
an attribute-only open can still clear the attribute of a file without
holes. A POSIX open for MAXIMUM_ALLOWED | FILE_APPEND_DATA appended
the zeroes with and without the patch (one run each). Mounting the
share with cifs and reading, writing, punching holes and listing work
as before.

The problem was analysed, and this patch written and tested, with the
help of an AI assistant.

Fixes: 25e414db7033 ("ksmbd: report holes in allocated range queries")
Link: https://lore.kernel.org/linux-cifs/20261207224833.16631-1-dennylin0707@gmail.com/
Cc: stable@vger.kernel.org # 7.3+
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Hungyu's notes are in v2 (the FILE_WRITE_ATTRIBUTES path) and since
v3 (the append path); that patch refuses the former for append-only
files only and leaves the latter. It does not mention the DACL,
share-mode and race effects above. v2:
https://lore.kernel.org/linux-cifs/20261121182313.43201-1-dennylin0707@gmail.com/

From the code, GENERIC_WRITE or GENERIC_ALL together with
FILE_APPEND_DATA is in the same position as
MAXIMUM_ALLOWED | FILE_APPEND_DATA (not tested). If you prefer, the
check could also refuse a POSIX O_APPEND handle (fp->posix_append in
ksmbd-for-next); I have not tested that.

Related: cc57232cae23 added the access check to FSCTL_SET_SPARSE,
3c707d4b3f92 added FILE_APPEND_DATA to it, and 3320ba068198 made
FSCTL_SET_ZERO_DATA require FILE_WRITE_DATA.

Allocating the holes with vfs_fallocate() instead of writing zeroes
would match MS-FSA and also close the race that remains for
FILE_WRITE_DATA opens. 25e414db7033 writes zeroes because SEEK_DATA
reports unwritten extents as holes (see the comment in
ksmbd_vfs_zero_holes()), so this patch does not change that.

The patch is against ksmbd-for-next (14be9d75aaad). It was tested on
mainline (db76e4b3b62c).

The reproducer and the test details go to Namjae separately, not to
the list.

 fs/smb/server/vfs.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 47681d3f3..e69bb48e7 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1171,6 +1171,16 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 			goto out;
 		}
 
+		/*
+		 * Filling a hole writes file data. FSCTL_SET_SPARSE also takes
+		 * a handle that may only write attributes or append, so check
+		 * for FILE_WRITE_DATA here as for the other data writes.
+		 */
+		if (!(fp->daccess & FILE_WRITE_DATA_LE)) {
+			err = -EACCES;
+			goto out;
+		}
+
 		pos = hole;
 		while (pos < data) {
 			ssize_t written;

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

