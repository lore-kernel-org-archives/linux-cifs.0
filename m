Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984693;
	b=y0I6AlbkooZK+5BvoU25NUQlvYCDcxtjmVbID7Gf/a3KE3HRgbhBRJT97j0Ex1kFHXkE
	 XI8JUan74Jvh5D89upgW/yex+jslfDVrDdODJ2sjoJcnAIrJ9DEoZdbnlxBmdlM4g8trq
	 i8xqmsQ7zpJxgPz/zl41Wv72Zzp5CtXrkHauVZVvkOscBKWAXMzZhEd0AByfnFGl6rerv
	 fKYsazXUfuzUoyrg1AqFOLO0pk4M7kW/+PnuCT8UZMc+h497TrROnLZ8YGgPvmIoGBotD
	 qDdrRe1Z2btEX9nmnfmVxnLdZjFKuEW3T9On3SqdJsVQ3MgkTE3f0Zk5HM31eyx/Jdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984693;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kIk9JWmeF1Trgh+litxEFcxruBiq04tnuu+rRnZCrjI=;
	b=aFYWZcDXgW50dw79rkWdf6O3os8xQu2MVflBirRmansQSUeY353BuuWu1Chhi86Ayqhx
	 xEzGEc8fDqplpdfTOYkgbrZ2bMuxjFro0pqt51E/gXjpcJLAZNn9eL32TyU8HzdHXqS+o
	 8gna7hiR4pDAmeOesESlSvdIvNDmG42dws4gKNEjrEfsdpAf2YvRLbbG0zvvQm5KHNRRs
	 HNWQtr4KLjXLF/KTNWQN5ZO4uBPje7gg1+uXWHugfKeCktiASckR58+DOeYGjYoYqnzhU
	 8Xyksgr9LHuG6H9kMvIS/RfD27O08bIB58WyseGLD/paL4eUf1KXNONq1Oasjy+5X1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YedoC4OS;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78862606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 00:11:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78862606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YedoC4OS
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-386bd881d39so2600607eec.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 16:11:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797984693; x=1798589493; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kIk9JWmeF1Trgh+litxEFcxruBiq04tnuu+rRnZCrjI=;
        b=YedoC4OSQki8azdJ+KHbdgIk8/+9N/fJrVA+Xau7BUsKDcO1g8JrFt5EKuM4lNEg+8
         MHa8YxrZ4NVml/SxLePjWAiSCMKfis3cseaPAAO+eeWAyRBWecjyDjRwy4rjt0qTPVdA
         XjaYh4neFszySvq+QqIbsL7mdxYcafxfT88uRLZBvnwwbSWztrGOBYBP3vMu9I/iDvYU
         DKYDbYFX/UH8ZocgDzV1Kb5kdP68oalAOuFk/II9wDuwEMsF2nJckzIgHMVcUDZAN7LY
         Z52wW7yIOY/4QGGbcmS94ZUr83BA+6+KISAUEHApeTG7D4g5V8j8yAD+V/FRGCAZPwD8
         6KsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797984693; x=1798589493;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kIk9JWmeF1Trgh+litxEFcxruBiq04tnuu+rRnZCrjI=;
        b=2bFCKwYgJLv2L9NpTSWhoQkImdXe36u2oP8IwHwnnGDJXuAnD5MOY5DqAWQcZ2n91r
         dLSw/UX4liBXJu/+5gp6odsoIRtfkBHluHjGqlWxY9ShQwiuyU/6SEJvq+OAHWNRoToc
         ktMqWfQrVK5JmimPxEYkZR93KoBsOPxoIQpGcYXTg2tnU5BlPzFPN6CQ8/v+a+3pVZPj
         LUMuo6JjooHdGy0VUlJq/QMfu40tefpK9o02mOIKQKNHxvKwRAT4r26x+6QV2gYOjWp4
         hfQ4f0tfwFn9s38sQSNHyqVG6a4rGIVQtvaa2WoMLVAgjBxFErH659JJ31BWjTjFYGAi
         uRXQ==
X-Forwarded-Encrypted: i=1; AL+hErGmUYftbEN+kP1H/b27EZ4PLrrNvcpJcP+WvfkAG+46zH6uK+zEJWIyUW6Po18sBU1kOfi1y6Kd2ohs@vger.kernel.org
X-Gm-Message-State: AB4q+uG8FVoXsAA789U6uZsY2Z0MGLwwEglImaMBnbvNBFJpDdcuqlCS
	PGyBU/hhY8/nFyGNNWR57R5NtAFIiTW0rrgqJDNOAwfrGI7JEELCZ6ao
X-Gm-Gg: AZFdTZczW6dTf3bAP6iYYtW+N7V5vuQEb8suh2+WnXpmkJjUTU89rwbcTs4uDYgtVgu
	cJcZydjj/b7hSNBeR2PNiEj8G9CogGBmgMoEJ2zjsPgWnC2WmUzNlAsnBSlPLiZV8AS6AVismEJ
	VSW6t68pbesYBY5VlI8GOQywggWm5ZwH2OMp032ys/y41gkWn69TjDyK2obaJU0x8q4MuqO7FAi
	LCUejnm0upqL8tQDa6utRgrAmvu67csv6ZX9oMByuTzV8FJfTnF/N+8IQj5QRFHdxUQzQjiD7ar
	lJ7J1hw7NfdOnMKbuKSp0SrZLeyoQ+1AZueKYtHkiwP8RQyLYgWL2p+ar5Y48ECcfG5wwfOqCAO
	WcNlzyOWHc7bJlJoMSn/QrzZorRc80Z1OrVCAjijzv8fgtFmQaQRRrhMY33i+f8D74ded+7Ncs5
	QrJL/eH82QMZ49u57e34SLCtONqxxYOI3rRqSgMTY97DCqd7OxR3ijzM9wbse+dfmx/GEbTkC9a
	45nPCJZ9rUjSXp4M4V2WCsfusKp+WcQbzU/b2c7yqvozAuhKkH7nHrX5g31ExCbZPGDaTwk+1Za
	o9nGXGGMgorAxv3FaybAzbjR0g1gVrrzIh9fi+R7BkYbVbxhTrzQF0eb8xuZHice7jTENAy092Y
	=
X-Received: by 2002:a05:7300:df02:b0:38a:b414:e20a with SMTP id 5a478bee46e88-38b278d04fbmr4884189eec.22.1797984692425;
        Tue, 22 Dec 2026 16:11:32 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.220.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d075e9350sm2608911eec.23.2026.12.22.16.11.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:11:32 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH] smb: client: do not create a reparse point with a cached handle
Date: Wed, 23 Dec 2026 08:11:28 +0800
Message-ID: <20261223001128.1210834-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

smb2_create_reparse_inode() calls cifs_get_writable_path() with a NULL
inode to look up an open handle by path string, and then passes that
handle to smb2_compound_op(), which skips the CREATE and runs
FSCTL_SET_REPARSE_POINT and QUERY_INFO (or POSIX_QUERY_INFO) on the
cached handle instead.

Because the compound is a FILE_CREATE, reusing a cached handle is always
wrong:

- If a file was unlinked on this client while still open, its dentry is
  unhashed but retains its name and the handle stays on tcon->openFileList.
  Creating a symlink or special file at the same path matches the deleted
  file's handle and sends FSCTL_SET_REPARSE_POINT to the unlinked file
  instead of creating a new object.

- If the cached handle belongs to a live file at that path, FILE_CREATE
  must fail rather than turning the existing file into a reparse point.

Pass NULL for cfile to smb2_compound_op() so smb2_create_reparse_inode()
always issues the FILE_CREATE.  For the normal case where the target
path does not yet exist, this adds no extra round trip.

The stale-handle reuse was observed with a diagnostic check on
v7.4-rc5+ (d14d00a5fea1) against ksmbd with SMB 3.1.1 POSIX extensions,
after unlinking an open file and creating a symlink at the same path.
ksmbd does not support setting reparse points, so there the symlink()
failed as unsupported and the effect on a server that does support
them was not observed.  This fix was compile-tested on cifs-next
(c1a388a3cbab) with KASAN and W=1 -Werror but not runtime-tested.

Fixes: 102466f303ff ("smb: client: allow creating special files via reparse points")
Cc: stable@vger.kernel.org
Signed-off-by: Zong Cao <zong.carry@gmail.com>
---
 fs/smb/client/smb2inode.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/fs/smb/client/smb2inode.c b/fs/smb/client/smb2inode.c
index cc29ff042..0631f90f2 100644
--- a/fs/smb/client/smb2inode.c
+++ b/fs/smb/client/smb2inode.c
@@ -1394,7 +1394,6 @@ struct inode *smb2_create_reparse_inode(struct cifs_open_info_data *data,
 {
 	struct cifs_open_parms oparms;
 	struct cifs_sb_info *cifs_sb = CIFS_SB(sb);
-	struct cifsFileInfo *cfile;
 	struct inode *new = NULL;
 	int out_buftype[4] = {};
 	struct kvec out_iov[4] = {};
@@ -1426,20 +1425,24 @@ struct inode *smb2_create_reparse_inode(struct cifs_open_info_data *data,
 	in_iov[1].iov_base = data;
 	in_iov[1].iov_len = sizeof(*data);
 
+	/*
+	 * The compound uses FILE_CREATE, so always issue a fresh CREATE rather
+	 * than reusing a cached handle matched by path string.  A cached handle
+	 * either refers to an existing file (where FILE_CREATE must fail) or to
+	 * an open-unlinked file whose unhashed dentry still holds the old name.
+	 */
 	if (tcon->posix_extensions) {
 		cmds[1] = SMB2_OP_POSIX_QUERY_INFO;
-		cifs_get_writable_path(tcon, full_path, NULL, FIND_ANY, &cfile);
 		rc = smb2_compound_op(xid, tcon, cifs_sb, full_path, &oparms,
-				      in_iov, cmds, 2, cfile, out_iov, out_buftype, NULL);
+				      in_iov, cmds, 2, NULL, out_iov, out_buftype, NULL);
 		if (!rc) {
 			rc = smb311_posix_get_inode_info(&new, full_path,
 							 data, sb, xid);
 		}
 	} else {
 		cmds[1] = SMB2_OP_QUERY_INFO;
-		cifs_get_writable_path(tcon, full_path, NULL, FIND_ANY, &cfile);
 		rc = smb2_compound_op(xid, tcon, cifs_sb, full_path, &oparms,
-				      in_iov, cmds, 2, cfile, out_iov, out_buftype, NULL);
+				      in_iov, cmds, 2, NULL, out_iov, out_buftype, NULL);
 		if (!rc) {
 			rc = cifs_get_inode_info(&new, full_path,
 						 data, sb, xid, NULL);

base-commit: c1a388a3cbab277bd5751f6782b075611de59fc2
-- 
2.49.0

