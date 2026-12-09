Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827211;
	b=xsu5s6EKxk4LwicO3cTKwda15AJ7e/ybXBBIy+FK/P7+NZUjvmH8uhu/5Bi44cTniAQz
	 lPitkl5Y4arBU8ej5jRK0YW0MOD1rFepxJxVhD0mlxV3X6xYQGNC54Ep1hKgwShX+oOtK
	 Y5F+JvJxzuxgGIEiIHwR/qmSHcjFHRaBG1IIAYE1bBYV+TMbAhXq/2hyJLfJQgbwevx66
	 gdK+RbG6jSQ7Kl+ttWsSpt1v/ZyOdMz0vcLbAnjzW6n6PQEhDK31A2lMDa5wU6OrLCJux
	 j/LObZShsNmKDYMwvy95xX6G+IDeql1F6BsTBARZhpCoKS1RFnLn4h7xxfYu8kujXYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827211;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
	b=mz/Zhn5uMMWYYj0wNXTHVJBhryt4zCLODG8vIdmRvSnoPk17X3NTyhrMmOeh6Pw4QpZd
	 nJTWmYbVZvEDlALBQossxDJ3fUPo2MJchsoS4z6gBPAu5LYcvSxFHAFkKyPWZPenBHsTZ
	 b7qf5HEXTQLybbHFTdfeyufu1C55YUPrWGktNlaPhZSUf9Zv+51coFyoOii9SQqkHYqNw
	 1nbA2Cn1SSUyJcDBkEwtb7rtRR3B1qkjUYb31s+2QT0FOxmQ7xJuytTGNnPKEQ6pR3LTL
	 O0QAlJBprnLUCLMr4O9N8tkiXwLLP5xZPkYSLRGW8KCaGoTBRphxWWb9RlOApUKaUAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVkUKHxK;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C5160A380B
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C5160A380B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dVkUKHxK
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so844577f8f.1
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827209; x=1797432009; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=dVkUKHxKaLwjQLIaxAzLiGXvTZxXwCumsgEKi9+iyI5a8nSncwBvFOHe6SR04Rsam5
         jiGBR/kqSwNfa5Zd6IqzjAgUYPrzwLZG1be0uyU0fOk3sgxA9D51RzZuu4vOAyLqOMzl
         GaW5iPZLrOVEq52hcprjyLgqFfsuRTq2kgyR4wKkyONf7s5krZ6ioGBqKH0ofSM3Hu4f
         yhar/uaa6JOgXN0pRwUeK7zU3Z8Kc8Q/RJpIdO82fd0Mvw71BuIdAJ7+Ymtq3Bn6UQfz
         O55SOvcT1vw9jQfUkfqjyCsT+ImAhHJ61+jbGLHgHauixJFjOHOkq5muXRHKwB8ghf0J
         odkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827209; x=1797432009;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GLeMZIEDfwG4y1ZpRYkp3N1CgE6VdB2stsb/JaCoCwM=;
        b=dXuDUiPb4Iy18gjDNK80Z+8Z+Q8VJstBp9xoYO0EgxKXh+sXz5FSFl4E2dr7mwbHv2
         8XB8TFrl7+6FjmbkTz39wF88jgaAg6klZ/weXXxtxLikAd1JJaf772L2gjcsMCpY5xK/
         S8fiPXTV8IZ0qCxqoG6Anj+sHAXNDpR/BV14HzxpODGgIpAl52vP3Mnh107xwpamwBCP
         fyxbGSdyzU9c6QXStGS82WyOhw1grDtDlvzCdMkIIqrWago4gYpux7SJwhLuikuhoWQ/
         nCdftS1WOm8qe8zATVeeFf1KP3Bkbssxq5MwxROeByNlgDceIgtyAlf6ti6X47pF636n
         AHng==
X-Forwarded-Encrypted: i=1; AL+hErFMlWE8HsYcIcDL9j5NIZnpvuZVcgGSbp06UYqdnTLEhowGFYpCyFKmRvLqndqNJnPQbgrVUArnutDD@vger.kernel.org
X-Gm-Message-State: AB4q+uHZdTYbt7z2wOhD/vZqt1C8cXciDaEXaX2MGcmVqm8B2hRvXIl0
	MHP0k9Vvr6mFKabN3iu1HUXJiGU0MVevryLP+FwQUrIVShfVIq0XgEHd
X-Gm-Gg: AZFdTZf/N/khQCrpjSXg259lp+oONU8Y61hf4yHitv5LUaos9KdpW5x4KGHqwUteyuM
	37704KMQSmCN8F8w/mSMSQvmCmECUPFQmwG9X120IQsrQ5lnwlt0VaR0kYxMn3Lnk5Aug0piuTC
	eMvYh0TsYbmhcM31MwhIdb6K6jzwplfu941qKA4pxUlwKDY236NOgt3Nzs+QMhhJmtqa8nYvUmh
	KwA7zMGfLQxmF91572k79AqmX+2TuVAfT0MyKD9Hg+LalJrr310jZqMxPqsnEu+re2Z0Q20lTyN
	7qdiXJNzNyKdtN9FlY6zi4wF0l669fqvQ8XJkbC1a0GkvWwiC8ecC5GhINpqS8zeE86dHizASWd
	RtR7P2Wkj1rYGHDpitVFyF5pU7MNqGvb20S207TP0xG2pqy9MCk+8HJKGTJnOiXOqS+bZugL38i
	OAAOPYKAiTERFyGVKS3FHF+WGY0v36EkgFdR1IOuiEnoDmZnSPpr2uArw8XzXKI6lzapE/lU6MN
	6LvRF6zW7KxdZpZ/XCkpV6SZ4+C2xNu3VPiOBfcvTUIGIlknorKLxC+B3NC4jaL2JMDV6pWncpR
	N5xwc7ec8DpDAcfjhf9OoQIS
X-Received: by 2002:a5d:5d0f:0:b0:48f:db47:6ebf with SMTP id ffacd0b85a97d-4e04940beb8mr5213310f8f.38.1796827209213;
        Wed, 09 Dec 2026 06:40:09 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:08 -0800 (PST)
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
Subject: [PATCH v8 04/12] fs: factor out fileattr_set_preserve()
Date: Wed,  9 Dec 2026 15:39:43 +0100
Message-ID: <20261209143951.211723-5-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.1.dirty
In-Reply-To: <20261209143951.211723-1-koray.fra@gmail.com>
References: <20261209143951.211723-1-koray.fra@gmail.com>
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

