Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827210;
	b=zC5CEXLXIlf68HBlvgZ2+FHJLI4gOLYCrPdxPTf+9g3eBD+SX8UrPW9LnFsNPC9D54CZ
	 F5PwdPKjxeNSUvJMqsN8Mt0vzd3Hclbff56bVolHTBTrkvAhm/VqPYoRNXnfOdr/ryjxB
	 ppaaUOsn8vXE4vykGdsknJXrq2dQmyqD1bTLpfXhankfNW1T7CpnvFKTHstwraA91rAHR
	 I+kxuU0j92Pd3fIPDO/CiJP5MBY99PZDvpZrohk3kd3uJN2tM+jXxBAXGVNhjihmxlN+w
	 TEEgG6YOn+mFx1V+L6DGyhVatpjmWlcdN525U9gOPhEPNTcMuQfvq44xFCUuS06Nkuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
	b=Tp+6Em/Eaht9bOa5SWMWaJoMb3yUUzSGWHHnUu5/g/Zd2nGh8ObswLjZFshsk5dtZ6qj
	 psE8oV9Oc54qvUvOp5GX9jr+H5A81+Z1FesYyCWsVCsTaQL5H/AnfnAlTq7mMUjb4GBUu
	 ILkKWvpaAmu6iDGtfZQKpLoewWCnh7juIdUpQGOhpRiywf6oHb/BQafuGv8XxYSKKoA4w
	 fLWy1kmP7j80y66UATgVpjPO4tAQ576kdbogPmGtNjzIdfy9sPJvb14NRhEY3tmJ4lJxK
	 VX16RNoE2heaCvHKWMpMDESR1Oumh2wyeES0SIA1oyda34CENPSww+9qfpXQStp++CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ1DKHaM;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC13360A2631
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 14:40:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC13360A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ1DKHaM
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e47347279so572277f8f.1
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 06:40:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796827208; x=1797432008; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=SJ1DKHaM0MshBWUzzpgwLUikULYCi1J6ogaaHV71FbepBIU+dYR88iDGlDYKRzfxuG
         SyErg3DrA98xwx8WXOFXIYdIaLVmMD6vaHJiFNJHMyFuMTqR2Sjc918jwd1e/Y7nBQ3z
         g2iWcPuCnb7iWbbY83RDmPHwb7DfIM9Am1eMYf4pdYYFFR/Re1S1XoKF7i3ObqMjqTBG
         sPjIqZRIHcEcznPnCJ9J518BG5lIKQmzQiW/1O2w+6md5PbAfMVxdMR3aeQjaGf+twml
         C4b5GhlgPkt51EwJDNkvPWxwdDOqW/egUO0i+YYxMS3oO6pfWzeMZx519zC5MAOzcumk
         SxUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796827208; x=1797432008;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OqL5hHi6hLVGFT6Aacr7KUBhC39/yvl2ReiuHuJJAwE=;
        b=f/Zla2xrWb9nMp9Iw37CazER2290mvt5U2MUG7FJ6tuW1oxbEBf8N1mp0IQBjupheJ
         vZElD/GsPeF+CsQOgFLvhtRK8Vp0x+BNhtZEDOyJy4ah7sPav7s7MCV8GMguxQfoDtSq
         Ef88+Pxt8Wsq44qiqsRumKkTFNix+isQvooqNEjoDZBjeaGlmMlHxqI7rmrkC9jYMHnz
         YYnuYvF7kU/fDvPDfppxQkaazOGLSULF69z0H3qhLYQK+gaCvWurIKCm+ayqo5RoO6X8
         4IVqPGnKBkpORGs08ePnPDO5tHedWBGo11+TMNzCy2sdPCDDHumYlNBDIN58ie8289KL
         +daQ==
X-Forwarded-Encrypted: i=1; AL+hErHwsr3HUsBqJoz4ozSaRt+C6uVFJu/4OBHbySnwIoZvwASxV6SOlFRYzIT1XHheypDujQaU66AJ4g5J@vger.kernel.org
X-Gm-Message-State: AB4q+uF0k6xoWCI43vNtqskkIBklhA0TmsVzHYPR8eL87vw8AhCxLz6X
	4BKC06H7tPiUbuUEBUoX6+Lf34u58yd7tA2bYhqYotHKYpJlI4v7sa3i
X-Gm-Gg: AZFdTZf8XJxhWoJ6rl9DDn04hk9lnv6+YnfRfxid0XpIZrsyI19K3t6ZzfOaZLSKPiB
	I6Fka3fFkYN0WQ2QgR4ufnYWDDpDgu1+Fanoq+r2VGvvsPntNyyEAhhAVF9Qhww2fIGSp98m9GE
	eK+d1GRBHYbJWq9v3Hni8tYG8pfyzwWQuHFNOAFW10/brmNdmmVPYlsSol80bEpRjnLXodD5q3W
	cDTAsF4k/2fe6CDkcRLtQzHepjfySIBQe68oOp9c6K8fqZCbNfFYPQuxZYy2Me5MtfZpb8J5riM
	5Fs95VUvO+X5hQdS0Lun94zM8QZfAYGhwLIsZCf39T+GHdL0SH5eHfnlMm+H2TPDzR6yzJZSny3
	1AZupt5grsuDIulyV68A9egXtYuA0U+aD9ePHTtMHWmUqJVTq3K/AmP8Ykl9FLYg3XMj3dljafg
	WSIFuj/8FueiaVlrTw2RxvPDn40HBjgDIquHaAhS5kZoJ8KxUOELYKLIpj0TJCnT1LMbax4HgSR
	pKiAFhoWoHSQPyH/8hFasggl6eCmuGWt+wT05bW6tCMOi6g9Mom/KGAKQSE7XHMZ6tDHsiQtzDV
	jDJAXJD39Hui71VYVVqXPn7j
X-Received: by 2002:a5d:4691:0:b0:4a7:557:fcc with SMTP id ffacd0b85a97d-4e049ac0207mr4887820f8f.53.1796827207557;
        Wed, 09 Dec 2026 06:40:07 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm6256065f8f.20.2026.12.09.06.40.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:40:07 -0800 (PST)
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
Subject: [PATCH v8 03/12] fs: switch fileattr_set_prepare() to xflags and refactor projid check
Date: Wed,  9 Dec 2026 15:39:42 +0100
Message-ID: <20261209143951.211723-4-koray.fra@gmail.com>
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

In preparation for the addition of masks to the fileattr API, switch
fileattr_set_prepare() checks from using FS_*_FL flags to FS_XFLAG_*
xflags and refactor project ID value check to be cleaner.

Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- reorder before fileattr_set_preserve() patch;
- restore fscrypt_prepare_setflags() flags usage and add TODO comment;
- move xflags_to_flags() addition to the VFS masks patch.

 fs/file_attr.c | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index cc1621d3b710..a9a9b1c0f1de 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -185,16 +185,18 @@ static int fileattr_set_prepare(struct inode *inode,
 			      const struct file_kattr *old_ma,
 			      struct file_kattr *fa)
 {
+	u32 changed = (fa->fsx_xflags ^ old_ma->fsx_xflags) & FSX_FSXATTR_MASK;
 	int err;
 
 	/*
 	 * The IMMUTABLE and APPEND_ONLY flags can only be changed by
 	 * the relevant capability.
 	 */
-	if ((fa->flags ^ old_ma->flags) & (FS_APPEND_FL | FS_IMMUTABLE_FL) &&
+	if (changed & (FS_XFLAG_APPEND | FS_XFLAG_IMMUTABLE) &&
 	    !capable(CAP_LINUX_IMMUTABLE))
 		return -EPERM;
 
+	/* TODO: change this function and its signature to xflags */
 	err = fscrypt_prepare_setflags(inode, old_ma->flags, fa->flags);
 	if (err)
 		return err;
@@ -204,21 +206,20 @@ static int fileattr_set_prepare(struct inode *inode,
 	 * namespace. Enforce that restriction only if we are trying to change
 	 * the quota ID state. Everything else is allowed in user namespaces.
 	 */
-	if (current_user_ns() != &init_user_ns) {
-		if (old_ma->fsx_projid != fa->fsx_projid)
+	if (old_ma->fsx_projid != fa->fsx_projid) {
+		/* Caller is not allowed to change the project ID. */
+		if (current_user_ns() != &init_user_ns)
 			return -EINVAL;
-		if ((old_ma->fsx_xflags ^ fa->fsx_xflags) &
-				FS_XFLAG_PROJINHERIT)
-			return -EINVAL;
-	} else {
 		/*
 		 * Caller is allowed to change the project ID. If it is being
 		 * changed, make sure that the new value is valid.
 		 */
-		if (old_ma->fsx_projid != fa->fsx_projid &&
-		    !projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
+		if (!projid_valid(make_kprojid(&init_user_ns, fa->fsx_projid)))
 			return -EINVAL;
 	}
+	if ((changed & FS_XFLAG_PROJINHERIT) &&
+	    current_user_ns() != &init_user_ns)
+		return -EINVAL;
 
 	/* Check extent size hints. */
 	if ((fa->fsx_xflags & FS_XFLAG_EXTSIZE) && !S_ISREG(inode->i_mode))
-- 
2.56.1.dirty

