Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075236;
	b=JwKD4B2NMrVzSaMV7U08azBBeqJXRByLN7gCjTkgJuLQmG+KLBPsuISeSKIflY08/B4z
	 nGO+n+Qx1PYctD0Yak2OAqtQG83vDwnc6kstwxmAhHcl69NhxQYvfl/nva0WEF5MVQ/RJ
	 6DYZwjRKTrd4TGvB/evkBUNAK8EKP1C+yIxsDzEVRmdsWzmaTkc/CvywHyjKbEk8XFlEG
	 h0l8iigWjz9Ny0/183uuKMThiTItNVUgEmIwzHMZjCnUHWwvsnF7m6C0t9hyahx0tJE5Y
	 zksz3wutnEfgiQN7iqYQih3t0GQLRb0CmnY8GCh/mnzLy7i/xm2dB6fE2JJhQKjSr+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ljahcbdw7Q2Nq9h8UBvTW47tjzl82PrgiyXZPerAWWY=;
	b=toABMzoN0CgSymoX6ZWJ0mBSNEUSwsI9Tz+0xrURWFBYtAsDPJEYJtlejBOsU55gozqi
	 b+3KKeYJAPZJoaoZFqwA6ibBsiBAimY7gVSdM9PRw0zWQ3WJnP0LzjIseKFg5+FC/gRKm
	 HD0Q8iQpCkptoB63UKJHG6B7UQ8yKFIJDfe12leBAiLrBaVmwsEH8PCvQQIvebi8R2w0I
	 0WMy6FMJtl1R+yaMGy2mRI6wjrkGQxKnS+vrqaZkBfgBlqVkLB9VqJ+TyyOajSvID3ldC
	 KvVz3MDmzeSBsbNiBsQWW/Q4AwfY9KRXrw96kej8l8nMRX1+JWZRlOlU6EtB7Srkhxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ah7uTu+y;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B08606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B08606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=Ah7uTu+y
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d01d7e090so1677715eec.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075234; x=1798680034; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ljahcbdw7Q2Nq9h8UBvTW47tjzl82PrgiyXZPerAWWY=;
        b=Ah7uTu+yVTpreZf4gQbghxP7kPcOQdbomLUfU2z7uenJEUHzLStJT35SBf9ioCboKV
         BGKx4ej39BvgHGUzbmm0eF8rAjLQUV2V1zg8YgJ5nxQCWZ1V23cvPv0mT4towfTqSKN9
         ERkaGBrgQc42I6CBaXcrHS2H2ePGYGmwQ6I7UISvnIc8XOKq1pvDaApHjvdb3Er3mM8S
         t6e7H/ac45mVjLEwD+ExsBRUzsJv3lIYqjcytG3y1QQ7XGY+U4WxiWNKk+OaWkJo3d9a
         wE1xmNuqq7uMwahVY4xu1rpAcIi5yzEpsxNyypsNEJkiKd3VOnoAQilK7iNgQnIzmyR4
         G4wA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075234; x=1798680034;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ljahcbdw7Q2Nq9h8UBvTW47tjzl82PrgiyXZPerAWWY=;
        b=uSDFFLKcni9F2hxEzAUNIELKsGZlvzcp3F9MqM0OgIAN9iBPKFxEXNcMaxnAHZljf5
         bD/KYSs/Lk0i7ZC6n74fG1yJ0rMX9wwgs7Y+1wCIP7pZgE2eseO6R7ZOfqaeRbHy77UU
         ECammpZ3dSFn2IYyx+ehaMRvszTSiCjKSdD8sest+uKk39CYh0IYmOmyP/Pe0IuKIPWp
         dbEalTOkvCdN908mLsjTZByAuDEq2w4YIU9pNxE3+mwQK/yHY88czXl/Bqo7QeMG9Xn3
         S5uHYSPp375k2C+1a6MPCiK7zFDVF2z73scxr3P9Av1un93pLaUrTfEy5dv5F4UDmXOv
         C48Q==
X-Forwarded-Encrypted: i=1; AL+hErGVquPdgo3FbTzxJYTe6KSdsrc/8HGPqP3RN4k7HcQVnIvtGuPqXSjOTErKseGUopuYCOZJUVMowm7W@vger.kernel.org
X-Gm-Message-State: AB4q+uF1JXAdI+gHac8n5QOTYRg+TXZKrWJtk1fbSSLVhy51b26NGoKx
	bpYZuOQnq72VkmVko41UoDHjcLb+ar148huinaJfGu/wxHqGsXXiClQ3L+di8XBqVv0=
X-Gm-Gg: AZFdTZcmD5qb/82XgwVa+TD2/kmJ4vgdIBsopEbxsOpoYZad6gxGtZZE+teLfu6Hkki
	F4GF95xQVU+DdRomW04g95cFjvJbeOLQWQ4ornt2Z8QED+1JODVRqi9UOqiOCy0/jNVCS9fAa3O
	eNtp3ASuX/ZavWp1nuoGYG2NRjfrfXlxJAtrciGTswIPCTqtHpD05hQA7WvglYRuQzr7RZgsRJz
	sZUlx6kFC8aznJ9DYYisKQy1mbbL+aiz4noj6DlCaQdonu5YrsdvcAS4jLFhcHIbpKN+jnOr4++
	WV/a62heM21/cH9wmnmwesRcJLY9w8EV9qAYCBq14S5fmoiE1G2P0/6YAxp8fvG+42nHS+nZMZI
	rVIPNNfkvz/Fu/d/+IFj7sGcHhOirH4xIrfFLFJHm0CzDjnuw9EG8rJxVLEfZu/87+HlwMLEGgh
	zhX42g7xWyQnOA2WdEADqA8+Rb36hdF9J4Tl7hJTcAUmZln1/yAy03JO3lZQSpGIC3UyVo1iDpP
	bug2hPSRX+4dYXSCWWBPRHoLHtKLFY/UpAfxX89TP4jbvLBILt1LlZez23dakmoQfhp7trTVe25
	f1QdKQx7/888uMDWPqGxNSfYgOnYPq7vZklwsI34dU6jOGgCYLI43ruYps6eApjD3nMDLtuVc7T
	NadrsTFnthNpolISUwVoHSA==
X-Received: by 2002:a05:7300:a199:b0:38a:4653:4fd6 with SMTP id 5a478bee46e88-38b27addb65mr11195278eec.15.1798075234219;
        Wed, 23 Dec 2026 17:20:34 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d10adacf8sm8304547eec.8.2026.12.23.17.20.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:20:33 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse
Date: Thu, 24 Dec 2026 10:20:20 +0900
Message-ID: <20261224012020.792-3-choam2426@78researchlab.com>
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
FILE_WRITE_DATA in ksmbd_vfs_zero_holes() as soon as SEEK_HOLE finds
a hole before the end of the file, and fail with STATUS_ACCESS_DENIED
otherwise. The check comes before SEEK_DATA, so that data written into
the hole between the two lookups cannot turn the refusal into -EIO,
and the buffer of zeroes is allocated only after it, when the first
hole is filled. Setting the sparse attribute, and clearing it on a
file without holes, still work with any of the three access rights.
Clearing it on a file with holes through an attribute-only open now
fails, while MS-FSA lets it succeed.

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
the zeroes with and without the patch (5 runs each). Mounting the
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
Changes in v3, after Sashiko's review of v2:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285793@kernel.org/

- The hole lookups now use a separate struct file (1/2), so a refused
  request does not move the f_pos of the handle at any point. The
  saved f_pos of v2 that a second SET_SPARSE(0) could restore last is
  gone.
- The check is still made right after SEEK_HOLE. The review notes
  that an open with neither FILE_READ_DATA nor FILE_WRITE_DATA learns
  from STATUS_ACCESS_DENIED or STATUS_SUCCESS whether a sparse file
  has a hole before its end. That is right. ksmbd answers
  FileStandardInformation for any open, so such an open already sees
  AllocationSize and EndOfFile (135168 and 16908288 for the test
  file), which often shows a hole, but not always: a 4 KiB hole in a
  128 KiB file gave 131072 for both, and blocks allocated past EOF
  hide a hole as well. So the result of the request does tell such an
  open something new in those cases. Checking before the lookup would
  close that, but would also refuse to clear the attribute of a file
  without holes, which MS-FSA allows with FILE_WRITE_ATTRIBUTES
  alone. I kept the check where it is; I can move it to the start if
  you prefer that.
- The review also says the writeback runs before the refusal. It
  does: file_write_and_wait() comes first for every SET_SPARSE(0) on a
  sparse file, as before this series. FileStandardInformation runs the
  same file_write_and_wait() for any open (get_file_allocation_stat()),
  so this gives such an open nothing new.
- With the -EIO race test of v2 (60 s, four attribute-only opens
  while another open keeps turning the start of the hole into data and
  back), all 336619 requests got STATUS_ACCESS_DENIED.

v2: https://lore.kernel.org/linux-cifs/20261223080136.18925-3-choam2426@78researchlab.com/

The changes in v2 are listed there.
v1: https://lore.kernel.org/linux-cifs/20261223010436.484-1-choam2426@78researchlab.com/

Tests (5 runs per case, 204d9a62039b alone, with v1, with v2 and with
this series; the cases of v1, with the results reported for v1):
attribute-only open with another open denying FILE_SHARE_WRITE, with
and without a concurrent WRITE into the hole; the same on an acl_xattr
share for a user whose DACL grants attribute rights only; POSIX
FILE_APPEND_DATA and MAXIMUM_ALLOWED | FILE_APPEND_DATA opens; a
FILE_WRITE_DATA open with and without a concurrent WRITE; an
attribute-only open on a file without holes; no FSCTL. A cifs mount
(write, read back, fallocate -p, truncate, rename, ls, rm) worked on
all four kernels. No KASAN report or warning.

Hungyu's notes are in his v2 (the FILE_WRITE_ATTRIBUTES path) and
since his v3 (the append path); that patch refuses the former for
append-only files only and leaves the latter. It does not mention the
DACL, share-mode and race effects above. His v2:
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

The series is against ksmbd-for-next (14be9d75aaad) and applies to
mainline 204d9a62039b, where it was tested, and to v7.3.10 (not built
or tested there).

The reproducer went to Namjae separately with v1, not to the list.

 fs/smb/server/vfs.c | 26 +++++++++++++++++++-------
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 3d5936686292..06637531d2c9 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1127,7 +1127,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	struct file *seek_filp;
 	const struct cred *saved_cred;
 	loff_t size, pos = 0;
-	char *zero_buf;
+	char *zero_buf = NULL;
 	int err;
 
 	err = file_write_and_wait(f);
@@ -1155,12 +1155,6 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	 * reports as holes. Write zeroes into each hole so that clearing the
 	 * sparse attribute leaves the file fully allocated.
 	 */
-	zero_buf = kvzalloc(SZ_64K, GFP_KERNEL);
-	if (!zero_buf) {
-		fput(seek_filp);
-		return -ENOMEM;
-	}
-
 	saved_cred = override_creds(f->f_cred);
 	while (pos < size) {
 		loff_t data, hole;
@@ -1173,6 +1167,16 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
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
 		data = vfs_llseek(seek_filp, hole, SEEK_DATA);
 		if (data == -ENXIO) {
 			data = size;
@@ -1186,6 +1190,14 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 			goto out;
 		}
 
+		if (!zero_buf) {
+			zero_buf = kvzalloc(SZ_64K, GFP_KERNEL);
+			if (!zero_buf) {
+				err = -ENOMEM;
+				goto out;
+			}
+		}
+
 		pos = hole;
 		while (pos < data) {
 			ssize_t written;
-- 
2.47.3

