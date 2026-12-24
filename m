Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094417;
	b=H0Jf+dHRGJWVe5zBcpMYcUtr3y8nCXrcSI2N+XEg6/gqfBuesbQejLOlm7mCqkrNE+xZ
	 5PPyPodx0vhR9kVbZ+E4wGvrejLEH7BM0z0FZVEbyfkTlO4uoJILc4aI0HopQzN1/2uAJ
	 vrWjPh9baRSB9GXCl/TfA2QbF08qMQ5sPrK1CWLQhNPEMUBGBKxYIxUVLN5fLvqHfhQVU
	 Y2xGB1n9JogWEX+36YxasZ0xPxamyEfN418D0j2x4d+wjUVKyWeteBtQrsHUUM931tbi3
	 Uq2l+JGp1eDuTsNBArLrZfTKnYcAJR4gpUkQ6hzecwMNX9nIBLaGJN3GrTBh3dbBxZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094417;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KyIqxxui1DL797rCZxptGaVsmoW6QoPEiPeP5gjK5iU=;
	b=zjpbXbMqrdEpkVxmXSjs+mEHhEb3kQvU5nvMB6XOVbDXhSJJ/lLQJjwYSh+7H6tmp6xt
	 wwWInvF9U6a0acf/zRJCYQtK71V8fTmH/yjLCzkzzWMUVp0xIqJwU4OjFx13cye8QDxWN
	 RH+vbyf2mW4pJa8E7mhnGC6shaLGtY2YbxYevTqnw03dXOEXVjVtS092+NpUYj56+BNik
	 JgVj2NGskHwFDH9OX26j8tACF1cAvJy0R9YdypErCoYx5p3Afe+2/MVKvR8uSLPgDf9Vc
	 US733/iagpgRmo4LCaxt9Gh21oZl0EcxC2Qm7cimFCiWenpDoE13p4I/D/ZboxLkQ4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cWpMly+y;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86624606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 06:40:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86624606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=cWpMly+y
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38aa42d64daso4239932eec.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 22:40:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798094417; x=1798699217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KyIqxxui1DL797rCZxptGaVsmoW6QoPEiPeP5gjK5iU=;
        b=cWpMly+y55EQ+W881ak+cW56h9mExGI+osADRIW6ua/eeEUl8wCuYNx8ljvNk22BPW
         +7Z03fsSqBdnOsmN1ySJFXMJg/2VWQpzHZbQjmw/xE0oLDFrZ0pahYix/ObXefNl+O5b
         x26XbIayJ5sP3ho6BiA04wacjKsG5bCETrXHWTgCT7jhO6k2rjsAkJMrCqF6L39rEd+2
         lw5B8UzZds+vSPeAG/EtDjj0vsPktdezpNyG5t2+peivcUsCRZdSmeEKt7cFQuvfpiXF
         La/w7WhctvlifbX97qnDbdLhT7fjNnLT16cp/O2DEwrcZJKgdrtNM3do7gBhvJQrYi4H
         zpvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094417; x=1798699217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KyIqxxui1DL797rCZxptGaVsmoW6QoPEiPeP5gjK5iU=;
        b=Y2/Q+9raDy96yn5Oj3pEpqOv6nw4acK2MMSTVVVqPPpaGBBsqSfEU423bOo3B27e0H
         4xMNluqsf6qia9SgrUkOj1yBYgFdn+OdrRuS2BaDlk41+CpcDXAEArOS+MTGzpcmVj3p
         QgUqX+A4nXJaKsDJGZm4kF3+rUSxq1zh+9NC8iNBV/HXBHptHuIHrMYq6OtDVqj+FXLe
         N7uL+BoyL96UYJuxCIO2QksFKQCxJ3pluxqzUERnB+O1Ozt2sa6GuRVoBZ2Z0G9seMh1
         nyTXwiyQ8PYvyICQnxVycwad7zn6BR6wCMZ8vyEI+yqS8RiOEha3lw41h0srUZZqHDo+
         BT4A==
X-Forwarded-Encrypted: i=1; AL+hErGFHSniQYIPWEtBxSbrYWkshJJETbu2XcxMmSOwuwn6PTnJ9lu++8mXn3nPDRedZzO1z3H+yauJ/U/S@vger.kernel.org
X-Gm-Message-State: AB4q+uFlfAgnxV37e2178VINaPC1Cl2F7Ed3Qf6B0lgquUGxnUe7CLUE
	uRyfpbOP4J/JoT29lHmlEKRjipSAkCR4mzX4yQVpReo4NLU2ajfxtZuQjSZQoMJbutM=
X-Gm-Gg: AZFdTZcu+3lOvObsozhM9+hmf3JICuvJhHSk5iSVNTg8pJHwR+YV9qtnoUXije/ap/q
	2JirrVhosGSCWwD7ap7HartEuOzdujPr83OEzzrHDvtlppF9SP9SDrYtB8YOnHvz796oAAyJ+VF
	S76oVKXLYB6Dt2Tqi7lEwP0YK5reKUJDdzEybMWPa+8yPKnai6VlktCccN7sPsRn42Nc2g6HUiE
	VHev+bM5F3GyDxA+Ft4QzCbsRA68QKp2yQrK2lHQOUpbqYLqlneQQa3J6OwrzSNJhr+wCiIIsk2
	4spp+1JmIjjgDPFDKx3vPA3RaVOYf5w76lxnPM7pjjOMH8U3fnjsMQhA4eBtSPD5oYD4mmmx5FB
	1kdyCx2bofmpQ2TzYPysUCzrXESWjdvEgJA1upkWB6bVkRV8tae5EwLXIbMYMHn+89YsZqiohFs
	Z4ncRFyRGCjnV04CxA7PuY30DshmeddxjNQwliX96y3mHZTLkYnBlK1vuql6nb20A33ACbuIEVu
	xzcbkIl5d/qcJC7pu55nVM8rkLz+2VW15skNMoVB6bCl2ildBRTScqjcsBuRAOrbh3fVKIzh3CI
	Kdi9sCmpEAhBBPn56wRm195LxPDelH4p7FeNxZ54/grlB7fjCehjjWQaLjG/+blT2ashqQLZU8L
	l0iD3EcCno7tOELBHNBmh8A==
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id 5a478bee46e88-38d19f9e351mr2921190eec.23.1798094416673;
        Wed, 23 Dec 2026 22:40:16 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm48340787eec.10.2026.12.23.22.40.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:40:16 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 2/2] ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse
Date: Thu, 24 Dec 2026 15:39:58 +0900
Message-ID: <20261224063958.52043-3-choam2426@78researchlab.com>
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
Changes in v4: none in this patch apart from the context. Sashiko
found no issues in v3 of it:
https://lore.kernel.org/linux-cifs/sashiko-outbox-286719@kernel.org/

v3: https://lore.kernel.org/linux-cifs/20261224012020.792-3-choam2426@78researchlab.com/
The changes in v2 and v3 and the answers to the earlier reviews are
listed there.

Tested in QEMU with KASAN on ksmbd-for-next be8a00e8dd1c, 5 runs per
case, with and without the series, with the cases of v1 to v3 (the
results above). With the -EIO race test of v2 (60 s, four
attribute-only opens while another open keeps turning the start of
the hole into data and back): without the series, the attribute-only
opens filled the hole and 10 requests failed with -EIO
(STATUS_INVALID_PARAMETER); with the series, all 258315 requests got
STATUS_ACCESS_DENIED.

The series is against ksmbd-for-next (be8a00e8dd1c), where it was
tested, and applies to v7.3.10 (not built or tested there).

The reproducer went to Namjae separately with v1, not to the list.

 fs/smb/server/vfs.c | 24 +++++++++++++++++++-----
 1 file changed, 19 insertions(+), 5 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 8e092d6f8c75..f630c459a1d1 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -1126,7 +1126,7 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	struct file *f = fp->filp;
 	const struct cred *saved_cred;
 	loff_t size, pos = 0;
-	char *zero_buf;
+	char *zero_buf = NULL;
 	int err;
 
 	err = file_write_and_wait(f);
@@ -1142,10 +1142,6 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
 	 * reports as holes. Write zeroes into each hole so that clearing the
 	 * sparse attribute leaves the file fully allocated.
 	 */
-	zero_buf = kvzalloc(SZ_64K, GFP_KERNEL);
-	if (!zero_buf)
-		return -ENOMEM;
-
 	saved_cred = override_creds(f->f_cred);
 	while (pos < size) {
 		loff_t data, hole;
@@ -1158,6 +1154,16 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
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
 		data = vfs_llseek(f, hole, SEEK_DATA);
 		if (data == -ENXIO) {
 			data = size;
@@ -1171,6 +1177,14 @@ int ksmbd_vfs_zero_holes(struct ksmbd_file *fp)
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

