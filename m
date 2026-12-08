Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751977;
	b=4+7gbt/foLbXdzB7N3d5+Mi6wsAAOFUiC7V0BaKM2AROSxqXwohTTOw3p2RzXubaB6DC
	 haeNAt8tG9/Y1BWnq4D/rViE/hJFOGT2m+8qfJY6oYOBMztvMvdPgILlzHf6EIR1Q5kQw
	 jYeW/WxO7jbLDeuOK5TrmRqoigi63fgM9z4X12A4/sEaJO3+DYderF9d/pqyl3QyLQJlI
	 lV3d1X1Bow9ktw6MCFVFHvNTGiFt1xw4tPf6CVWTbXzjVyIFLxBrDKgHuP0O9LeB5McHR
	 wtB47ZeWP9qfqlbjo4Hv/98oSAbU5PeRXUIRbin449c5WQ8Vn6HDyvW8yNVB3mNeS2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751977;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=DN6xcjzMWBBNHggmveT/KnkLLJDkRUqBEcioZN1XikbRiu/MNY5KbqC1qbhQ0LeWL6JG
	 QS1GmF7+D9RLq5PLLSLVB3CG7xEKoQ27lU1vG20AkGpslqlqI3HaCBKe9mAo4Ibcrjzj5
	 dZ2tnMI6ZmM629OWVzVy5ZMlo7CFU7gQi5LftDDipNwVGxKCxLTm32gkBxZtW2gH6UOhK
	 ATFbpws64jGnKYNGM/y8zTSNVbeBEECFk4g7HvbhsK1v62En9qJ7uLttk0I8OxjUniTqc
	 8fCEMZMmPs1NcikHqOyWGtxbw7PZRNgOpz6bY1XaOn1UMyKg9q6x4ad7FQ0w8wleShQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1024606A6B1
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1024606A6B1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K8haDZj9
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a7b8abe209so93117f8f.0
        for <linux-cifs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751975; x=1797356775; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=K8haDZj9PJVEwm/0YYNzGCqjfW9ChAznuDICbmx4lymZWCqQ7j1jAM/K8dCw6eWvuT
         vnmZIAOdBxCjv6s0ELcgTGZvk85r7iFD51SyrCYdDpUua9wxyfRCgUeDkrW9yLaFIVFA
         JQm5B8LwkLpwmSvfGdb2U5E6+L4IVLo4pFDj/STdt2aQxQebL+unmgUO6sP0cCEirGUU
         K3SoonkDhDHw8ImDKnJjDWEtxdqjTBb1tvSIyNTq39OcAciaMrW7qVQUa0SZVHv5NWi4
         0/0f3eNd6mwPu5/cbW3P1NCoiEUTyPwdsP7sz+M7OR0bCihrdA6oXW42KxT5SolNb5ue
         u4Ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751975; x=1797356775;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=Ioe8A+pld5oIsgUChV6fYX5Gz56Ql3kVg9epXLrTKUPn9MIp+SxeONC+WhJrfEjBr3
         Oq8IB6MHXs3N4CQOy6Cqq9eQ2x5R8EiweM3zOsbV0Y4JZpop/GyIoYPnzPF/HPDiXFYT
         9DgInLEflJaMQVUWGLAdK4E2FInSlpgmM+ysGURvLpIEM14gda7m+NmBh0vpX+yAiKyA
         rm2zADocblL53mYMrELDXarqtawyyUnwUZpSkdGUTEL3ePRkegw1GO471ypym6Utxp2W
         LFPCSnxTDRmEVo3STtaxobfeiCCCCdxVotjuf8Ud4BVkpM/pojv9C/TeFy8brYsOGNzw
         YuQQ==
X-Forwarded-Encrypted: i=1; AL+hErFh/VuqAq99QGIFzgDLXfnGJPgmwqMEXsKVU7zoYQz459561yQsnTSxFwfIsvCOYLUDKCYnplJCNEWv@vger.kernel.org
X-Gm-Message-State: AB4q+uFgZWUOX49BE/m76rYHBRscdoLePdWdXG7wnTS6n2K7VDJbBd5z
	d8DFOT062kOeMgkM7muFj5Qzkg7QZ0GTN0HWhGjLnAuu+uNpM8oDw5I1
X-Gm-Gg: AZFdTZfXh3YN35YzOlkOHYZkWtvTKGgfg8nfWsF0qGXkU8CNwfka7jw1TxCYG3mdXT/
	w/S4BTCrdGFlDkOAVmpe2GYSDQez0TdMm1V5rX08x43b31VVF2HS9CKuie2mNuOlI15vGTZD/2W
	aDH8nvrzb/h3zJJ0zz9/jmFCzJSdObVm8JVmEHZOYxIc66hRaz+ISV+vF/hnk0W54fG45oMCBCz
	9nB1MO+OxPH+zzCFvEweR2IF+weT9sh4B8ikmOcCjzd0g8HQH0UR2ya/U3YbiMmSefCXTX5buad
	LVaW+AUx7GoCqbCye/Y+UCOyR9xoPtjfZs78oXDZa3FHbyACRYdIigDlHJAjeqHLfBKjkPLD2d+
	+/dGlaEJ5/0CvJl2ciTwFnV+vqfssjc4hu7k3jSZV8Ts9mcvpmf87LFHd54ek8PEKLtJ2hxrM/M
	WAQLL8ruVGOIwdJ6KM17H8DV/X5r+ZGXbX81P81LgyM9DAhZuyWlHXV8tbvQTQspt6cnzWkRYBP
	wuPX6kvBsArcMl9a2mIFCRWTmpoha7cLIZbL85MIJFVKazH60AkEq+SxRMpknj0LO6cqB/yD8U3
	2HE/jHOcyKhGjU+ZRahDNmc/
X-Received: by 2002:a5d:5f41:0:b0:4a7:1fca:e52d with SMTP id ffacd0b85a97d-4e04879836fmr128017f8f.9.1796751975059;
        Tue, 08 Dec 2026 09:46:15 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:14 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Christian Brauner <brauner@kernel.org>,
	Amir Goldstein <amir73il@gmail.com>,
	Miklos Szeredi <miklos@szeredi.hu>
Cc: Eric Biggers <ebiggers@kernel.org>,
	"Theodore Y . Ts'o" <tytso@mit.edu>,
	Jaegeuk Kim <jaegeuk@kernel.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Jan Kara <jack@suse.cz>,
	Alexander Aring <alex.aring@gmail.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	Lauri Gates <lauri.gates@gmail.com>,
	Christoph Hellwig <hch@infradead.org>,
	Dave Chinner <dgc@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-xfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	ntfs@lists.linux.dev,
	linux-nfs@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-unionfs@vger.kernel.org,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH v7 04/12] fs: factor out fileattr_set_preserve()
Date: Tue,  8 Dec 2026 18:45:49 +0100
Message-ID: <20261208174557.468649-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261208174557.468649-1-koray.fra@gmail.com>
References: <20261208174557.468649-1-koray.fra@gmail.com>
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

Move old flags preservation from vfs_fileattr_set() to a dedicated
helper in preparation for the addition of masks to the fileattr API.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move size macros move to the UAPI masks patch and update subject;
- add explanatory comment above fileattr_set_preserve().

 fs/file_attr.c | 31 ++++++++++++++++++++++---------
 1 file changed, 22 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index a9a9b1c0f1de..f814aed6668b 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -175,6 +175,27 @@ static int copy_fsxattr_from_user(struct file_kattr *fa,
 	return 0;
 }
 
+/*
+ * Preserve flag bits/xflags values already present on the inode that can't be
+ * set by each ioctl, thus they wouldn't be preserved during each ioctl's RMW
+ * cycle.
+ */
+static void fileattr_set_preserve(struct file_kattr *fa,
+				  const struct file_kattr *old_ma)
+{
+	if (fa->flags_valid) {
+		/* FS_IOC_SETFLAGS */
+		fa->fsx_xflags |= old_ma->fsx_xflags & ~FSX_COMMON;
+		fa->fsx_extsize = old_ma->fsx_extsize;
+		fa->fsx_nextents = old_ma->fsx_nextents;
+		fa->fsx_projid = old_ma->fsx_projid;
+		fa->fsx_cowextsize = old_ma->fsx_cowextsize;
+	} else {
+		/* FS_IOC_FSSETXATTR or file_setattr */
+		fa->flags |= old_ma->flags & ~FS_COMMON_FL;
+	}
+}
+
 /*
  * Generic function to check FS_IOC_FSSETXATTR/FS_IOC_SETFLAGS values and reject
  * any invalid configurations.
@@ -290,15 +311,7 @@ int vfs_fileattr_set(const struct mnt_idmap *idmap, struct dentry *dentry,
 		goto out;
 
 	/* initialize missing bits from old_ma */
-	if (fa->flags_valid) {
-		fa->fsx_xflags |= old_ma.fsx_xflags & ~FSX_COMMON;
-		fa->fsx_extsize = old_ma.fsx_extsize;
-		fa->fsx_nextents = old_ma.fsx_nextents;
-		fa->fsx_projid = old_ma.fsx_projid;
-		fa->fsx_cowextsize = old_ma.fsx_cowextsize;
-	} else {
-		fa->flags |= old_ma.flags & ~FS_COMMON_FL;
-	}
+	fileattr_set_preserve(fa, &old_ma);
 
 	err = fileattr_set_prepare(inode, &old_ma, fa);
 	if (err)
-- 
2.56.1.dirty

