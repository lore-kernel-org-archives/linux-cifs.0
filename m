Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796181341;
	b=KvNUxyGtZjaD7RVQoejk6hismHp2gRejlOMPB04Jhx1/7zz8YvU/RA5sklr1eFuL0fP/
	 fP3brn2EIy0KRgiaF/i0dS74ic966L9nx2Ek3qgdIcij74tMHZZLosMNHF0i8/iAHuBUN
	 ePhaeiQB/Rr34Vs2n176Jow3o/zxeKUhkSFYD8ChjvBAe37zTUnrED8AjQDZmkN8dskyw
	 f4+k1b8UropvL4kfbZjjmDteMvhrkQ2+P/Zn+ctkSNi46tIkJqzYgsLlkutRGwdY8rwnQ
	 T/PhXaskwA3nFL2OKIt5Pm4JjcAjpICrOXCcMRKq9KKu+3C4bX8vLDFfF33LWAk/o6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796181341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gq85Y3uStggTnQ39fROH3aUm3g38jYmh7DqXLPJi784=;
	b=ZAez3jwayHjgGgyQonlVioym+ziITH3v6ZPAlp8ipJrbUr8/8o75BqYQXeh//Nj3ZPkB
	 E4SMgcNq0Ed55fGsiuhEBnC9OEns8fzgfKVkwRkbiE1wBCar2aUZZMmQ3UAEFA2Wlgi5H
	 dOGHfIrgvNrVpXjUBprKpLYq0ume8MgSGBJF/mYZ1dUiOtiX/gTZmsygEAjK6VEHocbqC
	 4MWCcC9bR4tHAbjo5IFvdRn2577G7gd3JXcoNGC1KeznJ+I8mayVP0RZCwWlL7hXH2HC4
	 jy0jniQjipVOse3EL9j5zgmqrPkOZ4/47kHv5vGcFT40kMNXsuWoP6qIP1f4lKSw4rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9o1T6wX;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5043606A32E
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 03:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5043606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X9o1T6wX
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso1327841f8f.1
        for <linux-cifs@vger.kernel.org>; Tue, 01 Dec 2026 19:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796181339; x=1796786139; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gq85Y3uStggTnQ39fROH3aUm3g38jYmh7DqXLPJi784=;
        b=X9o1T6wXzrmTXyAmq2N2WNWdp3pAXj6wWbfMXSX/DpjywX0k4jCHnqAKemYfqqSh3Y
         x8E1vwscIqVKxwDFSZyixvw7G+0cA0TekWjvXCvdOa0bFu1xURHqkjuU0/n2oC3XcMs5
         wO9PRqN+St55B+9QLKIsXVNfYR738LngA66necC20O4qTn70B5RxQzJUI72vGYbUluqN
         EHdg6EoQog92/z94im107xlkFDFpyto3xmg+AmdEn4m2NjnMADrqLNucjtevEpBENTol
         Up5t4LETQQNkF4zxaRrNyn84y2UGnhaOreB2lfBWrkV/i2+zs3+rg6aeKraiqtWzoXWq
         szkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796181339; x=1796786139;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gq85Y3uStggTnQ39fROH3aUm3g38jYmh7DqXLPJi784=;
        b=1jHf9A7qPCM+GfsiTkbCFOD/pM2oqaDSUriNqE/nvPeSCZTSzlZhbdWnwec+WUyUd7
         IjFHiMf5CYm+YxIFCKERsFztBhxsS2PidLcXHird7GTb+ybGb4BgWC4UVWk5voCf0aam
         +Yt5vcG38cpZh9eUkNh6i6kElmbLLFiruZo8KH1bVR5JcwnEnZh/d7Kop+OYryuk44O0
         L6mPtRmwb9Kgj+0rblVzE5DubSP6n29SI4URBzclT2gKpY0V3y1OftrfQeo/QzldO9YJ
         cf22DPNdZrKocRDQyzs4Lort2gD+qxr8brkok7mk41rRzROgyt6bjHQv0Z9V/Vr4PUhq
         rx/A==
X-Forwarded-Encrypted: i=1; AL+hErFv+IP6Ed81M5gI0VrDRxVnpriSZvX8/56vGCK1Ep3UxrnwSWxmM1NULCcTsSz4n5Nqlx+++pEwzcNy@vger.kernel.org
X-Gm-Message-State: APuU4Z9BROZ+zvUG3oDITPAg/9IhlOdz6bL8ABgMhFloQlaZffhWvJuY
	fp0fGJJodhyMtMR68Q2NU8pJ5iWeDQPzpu+3p2gUkoywiPPgEiC8fF8u
X-Gm-Gg: AZFdTZf6HO97cwuK9WqjlAIKWuR3dqHG5ZJHAGGf5QO3vkpB/lmaEBTi/cspMC6dz0j
	k5ufNrV9nxiwOLqi3QXvD4cPagDMHyRDtWCjCtVesHp46869fQyb8mAJ7/sY1my0O7ucYhE2DyU
	j4iI6unFz/f+65hOWSpc8g//1NBgOG70aA5/B6yyLtkRRJfkz7GSvN5+nkeQvJBKTc4NYukfzVd
	2KzWmBp3tN1eblyhyRxo4kUy0l0Lfbukqjvpw46KcJ0RZc0jvQIk1wAIhV2nqzTXNT9OmZwuDBE
	iQwkoyiGlk7u31UoJU9deZpfJxvn364YxQLeV92MLdU+G/suwt0xc2hUHkwM4QBYjiGtD8GLupo
	x1c7046cZVs7yK01Ip2BZWIYl100E28eC27LkY/adhcQ4VfHU9PP/xjh3gHsqxZ93W5Y/8A6/iO
	eZ7K8wnB7An6Hm9oPBKt7jc2N6wzPBWW3wEtUCDJ1PmyTwk5FQTEXos1JtPRjGZB2CfU+C6RZAS
	fd4cNUEhWnEnQpZ0gq0F92o3rIP90IZfiPKY2PeuBVK9sVvG82oBy/0ImgKUX34EkWIxcx0RpXP
	LAQIw1/I/7blh7rkX9QyzFIlD/lMGgc87RpbnQ==
X-Received: by 2002:a05:6000:4b1e:b0:48a:f59f:8b70 with SMTP id ffacd0b85a97d-4abb4c7acf9mr71423755f8f.46.1796181339315;
        Tue, 01 Dec 2026 19:15:39 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab65cb4341sm73334766f8f.4.2026.12.01.19.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:15:38 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: Eric Curtin <eric.curtin@docker.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [RFC PATCH v2 01/22] smb: client: Use PAGE_SIZE_MIN in the lock element build checks
Date: Wed,  2 Dec 2026 03:15:04 +0000
Message-ID: <20261202031533.1665444-2-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261202031533.1665444-1-ericcurtin17@gmail.com>
References: <20261202031533.1665444-1-ericcurtin17@gmail.com>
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

From: Eric Curtin <eric.curtin@docker.com>

With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
constant, so it cannot be used in BUILD_BUG_ON().

Compare the size of the LOCKING_ANDX_RANGE and smb2_lock_element lock
buffers against PAGE_SIZE_MIN in cifs_push_mandatory_locks(),
cifs_unlock_range(), smb2_unlock_range() and
smb2_push_mandatory_locks(), so that the checks hold for every supported
page size. The run-time clamps that use PAGE_SIZE are unchanged.

No functional change for compile-time page sizes.

Signed-off-by: Eric Curtin <eric.curtin@docker.com>
---
 fs/smb/client/file.c     | 4 ++--
 fs/smb/client/smb2file.c | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index d272320436b3..dd572b3c2a65 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -2417,7 +2417,7 @@ cifs_push_mandatory_locks(struct cifsFileInfo *cfile)
 	}
 
 	BUILD_BUG_ON(sizeof(struct smb_hdr) + sizeof(LOCKING_ANDX_RANGE) >
-		     PAGE_SIZE);
+		     PAGE_SIZE_MIN);
 	max_buf = min_t(unsigned int, max_buf - sizeof(struct smb_hdr),
 			PAGE_SIZE);
 	max_num = (max_buf - sizeof(struct smb_hdr)) /
@@ -2793,7 +2793,7 @@ cifs_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 		return -EINVAL;
 
 	BUILD_BUG_ON(sizeof(struct smb_hdr) + sizeof(LOCKING_ANDX_RANGE) >
-		     PAGE_SIZE);
+		     PAGE_SIZE_MIN);
 	max_buf = min_t(unsigned int, max_buf - sizeof(struct smb_hdr),
 			PAGE_SIZE);
 	max_num = (max_buf - sizeof(struct smb_hdr)) /
diff --git a/fs/smb/client/smb2file.c b/fs/smb/client/smb2file.c
index 764cfd894ad0..7640e35d44d1 100644
--- a/fs/smb/client/smb2file.c
+++ b/fs/smb/client/smb2file.c
@@ -314,7 +314,7 @@ smb2_unlock_range(struct cifsFileInfo *cfile, struct file_lock *flock,
 	if (max_buf < sizeof(struct smb2_lock_element))
 		return -EINVAL;
 
-	BUILD_BUG_ON(sizeof(struct smb2_lock_element) > PAGE_SIZE);
+	BUILD_BUG_ON(sizeof(struct smb2_lock_element) > PAGE_SIZE_MIN);
 	max_buf = min_t(unsigned int, max_buf, PAGE_SIZE);
 	max_num = max_buf / sizeof(struct smb2_lock_element);
 	buf = kzalloc_objs(struct smb2_lock_element, max_num);
@@ -457,7 +457,7 @@ smb2_push_mandatory_locks(struct cifsFileInfo *cfile)
 		return -EINVAL;
 	}
 
-	BUILD_BUG_ON(sizeof(struct smb2_lock_element) > PAGE_SIZE);
+	BUILD_BUG_ON(sizeof(struct smb2_lock_element) > PAGE_SIZE_MIN);
 	max_buf = min_t(unsigned int, max_buf, PAGE_SIZE);
 	max_num = max_buf / sizeof(struct smb2_lock_element);
 	buf = kzalloc_objs(struct smb2_lock_element, max_num);
