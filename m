Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798100368;
	b=aIde9O+0JPLMY94hfxB8Q16XgeUO+rpWdzIzKsux/g4oWE9Qe2Z7rui+Qbw6CbhRDVcv
	 y5fiUO6TgqKurUXDxsrC2Hs+4atELQFIT1wivVU7ola9EY1fL477ZckCZ8yp5+2BoPXcM
	 icZ4bjLA+inWfDefizrA4dWcXyewfP6qD4uOKkKXQKHWHmyUfLDeFNRu4wX3e+vMQJc9Y
	 atUqUsTr8qxFG1tEOeYnAnKYujoLmCUb8DyFd77Dt//afz629xbO9PqNkXVHspzBhgH1k
	 plBXQAr98LGCowABK0YLWu+ovjCsTPXIEcvJTbw2r9vGD64lDyibvl7SopfSa1K6+2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798100368;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nGl52TeKyQwP+scTmG8eYAgMPF9+V7ty0RM2hJRsdE4=;
	b=nel+JtVDdce/VJDwbzC9djYNRs/cT7vxtwufZhnkVXGEFb+lrxLNqULWGq6YFauGjfao
	 HS4BTPdKq7f2BnMnaKBrdP3UtwjcJHr6hA7eZ2XqnM6VkuIkAYYKyeSugHAEgC0DeWNk4
	 +gFTEcJiSFWmvozhjDlwWWkq9E6RfnzcDT5XY/QeCmXk9RLjR/mrfGyMzahS8qBuyP5xW
	 nFH+6sfOFe+Kqz6pM8Z1HE/HQMKNHbCdX7tGiiUWxW+johmxs1NaIp5pNLHRw5NrrLvXX
	 P4ubW5VVLYf4IVGXl0gmLUlYaY2nZhsl7OOAS2SxBwnBHpMLG+/vdz3TrauCbO/zD/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sdw2tnUK;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EFED606A320
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 08:19:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EFED606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sdw2tnUK
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce23d98e37cso1003840a12.0
        for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 00:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798100367; x=1798705167; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nGl52TeKyQwP+scTmG8eYAgMPF9+V7ty0RM2hJRsdE4=;
        b=sdw2tnUK1feX4E+jdJ9WYOLHjUIfd4JKBF14Y2Jp4UK2bB6ByuSQsdgUNZrhhZOFhI
         9Gn/6bpb2u0uKLQo5I7ZzsY4k7ZmhZ0SDrAscFwV9qGXVEB4Yc0TsaV1K+D6J2xCEhRW
         il40ourbzt86UaoLFSRerDLyXw3ZZLG5t380IQQiqPKcZAZCqpSwNaidNMcQqRq7hRbN
         twOhjwZqhytHx2HF8jrcnCRgbq+CPsOD13LSaU3MpTYV9du3P1gYyGAfB7jJTQTQX8NG
         nePeCh8CBvo9oDkZu/GtyMIlLK0n3+hzyYgkyvpQFuroFHjUmRiLs/ehECsR5FT5MyOJ
         3XSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798100367; x=1798705167;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nGl52TeKyQwP+scTmG8eYAgMPF9+V7ty0RM2hJRsdE4=;
        b=IjhxFVLvpyRWGVIlb56vrUQx0a+5YYFq7TTtYPCwrGuh888mVPX/RvkaKP7y078/we
         gFwLVFnDJvEmawggpN2yIwlByTLwR6Z8N/wmsqBOQMOcAmHAftp9hWC4H4B4IpneKV6L
         903xR54MyNsIWcjJiPla4tMUuLp1p2jyTxlBVCTcISPQY3Xugt/G8pfK31x476nn0fBP
         ecK8ksboEkE0RxEobS5IRxV3Oc+t1mR8K/0krygm7AFS6bK0jo3uERj/KNrfQEzEpGov
         N+1jPF0qeQCFScipW60+IllPqwKU6CKNsper2pIstm2B6+Rf/Iq6va0ZNxA2qs8M2HsD
         Vv3g==
X-Forwarded-Encrypted: i=1; AL+hErEtsQ5RXI7r9xlRojaup3qCUAPv9jm4rq+6RnwuXPvfN7MCGSx/zRtc/e24c5eDVi6Q2ZPRX3oEHei5@vger.kernel.org
X-Gm-Message-State: AB4q+uFcibhwI8nXdvLX94MFx0Z6tuMWtKI2AmgAQyqC1nvXtNNahga/
	j2yJbVs7SzfIxSna1pWVVOp+r4zzt4HgWckeqFrdTjus1eG00j2Bc2mT
X-Gm-Gg: AZFdTZf86D9XsqVLh3qBho/ELpVbgmrLRDVDjZ0QWDAJFoTKCclvWMs3/y4lq6HoNN3
	D27lkAdc88pyL0Z8rzGfYeaihwLby8BIlrfkRrJh1uQ+d2GWD9ES/FwQAB9vCnu9vBiDo0UQeCO
	XzYg2BHxtq+ZkocrTfGu8mjtG2zymBFFlQpXTJT3C8oNblup4gQIyNSXvU1ouy+FcYZI1CTNeR+
	1aR0OpKA2X3G27g3EvcSadg5HftHLdCTjeKswKuGR84MjbNzMxQjfsvvn5di+VWnciCVfBJkymf
	WIk6YRDQk5/d8hyo41YHVfmJYUcIgDnSmeORH3+oBMakjEMWPv48kj8nFY8Z07lbfdjkMRTwGy1
	XrGjzJq3ii82xVyPBH4qCpcgEsG9a7F4BZMwSAgYzXocJXYr8acqjfuZW08IiC1NG/J1OBuJA1C
	2f2JcdsognBcIhhPLpT4pa80L257Wa8bRDGL2uEz9pZ+tRH1zicnOuPiYISvUlqNv19bWlNA2Rn
	5EiWX5bkMd2Oaq/rffzOaZQgSbSRpxRcF8lgmIdw6Zinp2ad9vhssl6xBJhN76tewqpqy02N1bC
	FsVzR+YlXHckb+5XzmxaKBPu8hZB+L+hOVNduW5PfNGnGaEGWNWJzP9OWH17KA07cMyqY++dwew
	qqvsVuqah0SMC
X-Received: by 2002:a05:6a21:32a0:b0:42f:cdd0:a000 with SMTP id adf61e73a8af0-430dc83fc61mr8476977637.19.1798100367389;
        Thu, 24 Dec 2026 00:19:27 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d153851sm13538139a12.19.2026.12.24.00.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 00:19:26 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Guido Torresani <guidotorresani@gmail.com>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] smb: client: fix ESTALE for open files that are reparse points
Date: Thu, 24 Dec 2026 13:49:19 +0530
Message-ID: <20261224081919.360041-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Many applications can't open files from a Dropbox folder on a Windows
share, because seeking to the end fails:

  $ python3 -c 'import os; print(os.lseek(os.open("file.pdf", 0), 0, 2))'
  OSError: [Errno 116] Stale file handle

lseek() revalidates the open file with cifs_get_file_info(), which
doesn't query the reparse tag and leaves it 0. That stands for an SMB1
symlink, so the file type no longer matches the inode. mmap() fails the
same way with cache=loose or cache=none.

Use IO_REPARSE_TAG_INTERNAL instead, so that a regular file stays one.
Also keep the tag that is stored in the inode, otherwise the next
readdir drops the dentry of the open file.

Fixes: 5f71ebc41294 ("smb: client: parse reparse point flag in create response")
Reported-by: Guido Torresani <guidotorresani@gmail.com>
Closes: https://lore.kernel.org/all/CAMGM_r5qOOpcLemZwNqeeGaHAsSdDeTx+mr7EM69ACifnRaDJQ@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    I don't have a Windows server, so I tested in a VM against ksmbd,
    changed to report some files as reparse points with a cloud tag. The
    calls above fail without the patch and work with it, on SMB 2.1, 3.0
    and 3.1.1 with cache=strict, loose and none. They also work on the
    parent of 5f71ebc41294 and fail on that commit. Files, symlinks and
    special files on a Samba share behave as before.
    
    Guido, could you check that this fixes your Dropbox folder?
    
    An LLM was used to help with this patch.

 fs/smb/client/inode.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/smb/client/inode.c b/fs/smb/client/inode.c
index 2027f951d025..bca968f3de65 100644
--- a/fs/smb/client/inode.c
+++ b/fs/smb/client/inode.c
@@ -1020,6 +1020,9 @@ cifs_get_file_info(struct file *filp)
 		if (data.symlink_target) {
 			data.reparse_point = true;
 			data.reparse.tag = IO_REPARSE_TAG_SYMLINK;
+		} else {
+			/* Unknown tag, 0 would mean SMB1 symlink */
+			data.reparse.tag = IO_REPARSE_TAG_INTERNAL;
 		}
 		path = build_path_from_dentry(dentry, page);
 		if (IS_ERR(path)) {
@@ -1052,6 +1055,7 @@ cifs_get_file_info(struct file *filp)
 	 * revalidation.
 	 */
 	fattr.cf_uniqueid = CIFS_I(inode)->uniqueid;
+	fattr.cf_cifstag = CIFS_I(inode)->reparse_tag;
 	fattr.cf_flags |= CIFS_FATTR_NEED_REVAL;
 	/* if filetype is different, return error */
 	rc = cifs_fattr_to_inode(inode, &fattr, false);

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

