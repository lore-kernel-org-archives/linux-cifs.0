Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796751984;
	b=yZAavxU7N6WgULVojqi0j9cZ7qPHmFSBhnEUS8WvNrfdS/lYfw7d5uiJVAUjKGTxonnS
	 GqsnQc5NCiLYaRfJPgxkT2JFvdQlJTOEhcxL9Lp+fRXMLRVcgtFk9YwU4URxGAv+qcuhZ
	 PefATInWpIhT2ut9WXXDw2EtoXM18+itPYvdVU3CcCLAWJSJOrP81Jr5Xw3iw9UDcuSET
	 Fof6c7+qLzdZFFBY9wxrVw9LFeZ3bFLyrHYH5vhir7785+sMzBwURr3aaO/vvr4Tf/fXS
	 k2ZQvKt0WAhYVX1M9fxEI8rm1heWOTJ/1XBAU1kCknB3lqOEVx1KYoHzbe53RHiciTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
	b=T7mffq9LnoHRDB4xI3CnRSMJI1UXX65RAhilxyLkw+c47gy8FwJPs5+6qzRtz1wdKPGG
	 D1SV9vFR3yJwft75tI0j5YrSkMnbSxX7T5Fi54tn9ymsJTt/9lQLu9wnHKytfknymGOsG
	 GP6CFkNzPGhDWLxqXxYmGQIeSFmgmu0F8oQi9MsKMXig1uv3jBTUSj0NVQS43Tnxyd5ms
	 QBBD1EVikWQLvjve93KbN2yzTGnF7PO0A8DN0c9guhdRNK4ynnPwKwjja8eYuvCpZTxgd
	 //6kDDAx5JV+7xjZD9Fb1DZqcsiprDvumxXLUBo0KiHGMBshSZC4UhSrz9eTB631Snw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0aWS5oA;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA89460A5BE8
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 17:46:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA89460A5BE8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0aWS5oA
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a207b02a2cso40976315e9.1
        for <linux-cifs@vger.kernel.org>; Tue, 08 Dec 2026 09:46:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796751982; x=1797356782; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=P0aWS5oAEGi47C7Q/Hpn0AxyhToFdULHC1+eE4c4vV0GOmAKmbdHBHmiUr9H866Tep
         ZC4c8NLuSNES1HtXSQjx1EZM3Oh7W9dUNs6pgx0LPTig5D4McNvNbBjOtnGL7PaJvFj6
         kfvgKxK1MQ5lKhG93ay0O8XVH/a3NKXgzlhoco0cQ14jLh0uiJYHtTtScPOPVQJeBSm8
         Np219OFlyBRwn4kTanIRPRx9/tqq+3YSysm4LROEGzzFmdKhVmn093u6PiGUzb1bkieH
         hNzsKemgMJ5ZfVSouOZI90LRE3rpQqePiYH0crf/CvWwlbIp/c4JUsa6IfHgeBAkuXcy
         oIHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796751982; x=1797356782;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nCKTBSThQuVrb/C5T2oQVYuBhK022pBOYBPHjxcf250=;
        b=qU9mEbJcFX0uXqdfSAZz7SvcohdypZtw2ca66Itcu0HURF7Z5i1otr/pynXGfhn6PQ
         K4GENUEF8T9HwDOsW873If8xxGYxJdd6/844c1Kbcn+amJYnzboYmsSinzFytcoyBRVz
         /JuE2I2btQDcLUIm/Gw1hCwk1xW2aCobaWQ3tEfMatYjGqEZfO37Bhb9lWxtqvCXCiOR
         c6vwhRM/QR5RIZu3bJL2Q0etCUWH0Y14CAVjFjtPeKFGneJ0UJiKAcVLU/bU8mVSpa1T
         IbqIIL/JYkx4g43/Ux6Z1oSEcT740wGevMxL9tnQ50Ha4gFNESFhME9a7sCZ7HoEf1bZ
         AOiw==
X-Forwarded-Encrypted: i=1; AL+hErEa1L44av0F52UMMGAg8iMGuqR1SHmiYB/ixMVsEsixa7qjhI8qe8HH9SS/U8BkRt+KSbI4Lz+I88OS@vger.kernel.org
X-Gm-Message-State: APuU4Z/muAsp4yiPBzatlKOMjXDr7bgZLYMGBI3UBZ3sx2MVatTXwd8e
	izd4/TzN6oQC/ISVl6LhUbp6TfuE3Y4HZ1yApqk4FCZUhJzlqe0L9J7Q
X-Gm-Gg: AZFdTZc9TSFUQzjXwi7ep+ZiqX8zpTugOUV5KhRjTGiTKVOPOc9/I1T2sW8PT6bDjID
	juXWExr1St6vc0d7B+FXG1PaX85aFz+MEXDD98kVdTC7ID82eCJhayBUlj7Il/ZblV5aJdb7RjM
	XDuDbWEC9/AIotI27TzkWtybmLPHfE3Olmshco5xQ9t2hf0QeaZUrC9zf7FjORPkbk+2qoxcXQe
	cRxsBChaSQyAeJ78GvDLGbdk8z/p61vFOBzYpLoR7Vbb4iymG4JxQ53SauJlmQpkf+LnzpOfPO+
	K3HOYfnk2UUHn4D9lgbDzQ1d+4i2htwJWQyI/8M+U/TqkF4ezw7cyffV+XSh1i7JInJxkNNNE6u
	IjffZP3j5TttLHZViYujTUEymhd/odYCtEOFs9jBYvdSJxZM5tMWNtaNJT7zOhfbllNuqmbFey2
	NGrwG4RJKrMbNdy+ze8/1GAfx1gc+2FnDTBQFBC7129LIAmKiLLqeJSZGbBel+O6cc1/N7GdPWG
	WqrjObSKC3TEBylBOLW0h6AnLgLAl3YGL7lWijZ6RlJ3ucMvd9DLYoswonW+Brn0MQFE2jnRJoL
	2ZtgpvzY4jtODiyy9jmOsYcu
X-Received: by 2002:a05:600c:4f0c:b0:4bb:7007:4a5a with SMTP id 5b1f17b1804b1-4bc0ed341bfmr1314385e9.23.1796751982101;
        Tue, 08 Dec 2026 09:46:22 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c80c54sm462977f8f.46.2026.12.08.09.46.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:46:21 -0800 (PST)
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
Subject: [PATCH v7 08/12] fs: let filesystems report fileattr masks on get only
Date: Tue,  8 Dec 2026 18:45:53 +0100
Message-ID: <20261208174557.468649-9-koray.fra@gmail.com>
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

Add transitional get_only_masks selector in file_kattr for filesystems
that want to advertise their masks on GET but don't want to receive
masked requests on SET.

No user exists currently, but it will be needed for ocfs2 (see the
thread in Link:).
Because it's part of the VFS masks architecture, add it now.

Link: https://lore.kernel.org/DN8I9NR5BOCA.2HY15ESL5G31P@gmail.com
Reviewed-by: Amir Goldstein <amir73il@gmail.com>
Signed-off-by: koraynilay <koray.fra@gmail.com>
---
v6 changes:
- move overlayfs handling to the VFS masks patch and drop ",overlayfs"
  from title;
- reword commit message to reference future user ocfs2 with link;
- clarify get_only_masks explanation.

 fs/file_attr.c           | 2 +-
 include/linux/fileattr.h | 4 ++++
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/file_attr.c b/fs/file_attr.c
index 1f335dec37c5..1ae4cf0bdea8 100644
--- a/fs/file_attr.c
+++ b/fs/file_attr.c
@@ -405,7 +405,7 @@ static int fileattr_set_from_masks(struct file_kattr *fa,
 static int fileattr_set_convert(struct file_kattr *fa,
 				const struct file_kattr *old_ma)
 {
-	bool fs_has_masks = old_ma->has_masks;
+	bool fs_has_masks = old_ma->has_masks && !old_ma->get_only_masks;
 
 	/* Pass a masked request as-is if the filesystem supports masks. */
 	if (fa->has_masks && fs_has_masks)
diff --git a/include/linux/fileattr.h b/include/linux/fileattr.h
index 8dcabbb294fa..724a71287b74 100644
--- a/include/linux/fileattr.h
+++ b/include/linux/fileattr.h
@@ -89,6 +89,10 @@ struct file_kattr {
 	bool	has_masks:1;	/* struct has valid masks (get/set) */
 	bool	use_masks:1;	/* in-kernel callers need to set this to use
 				   masks (set) */
+	bool	get_only_masks:1;/* Transitional: filesystem doesn't support
+				    masked requests on set, but supports
+				    reporting its rw and/or ro masks on get so
+				    callers can use them if they want to */
 };
 
 int copy_fsxattr_to_user(const struct file_kattr *fa, struct fsxattr __user *ufa);
-- 
2.56.1.dirty

