Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795992965;
	b=clKBRethE8n3wBuPAbhpxx6W+2mhX3Hf+o9jIJuBM+0hYNZous3oB3A4QSVxqTdHvju1
	 65V2d6ci3tA6lw6Jm1++W9/61g1i+fQmRSklPkOPf841UAIRL7+wbFFBgDiAmCbeSZGcF
	 xmv9tHTJNG6tP5hevDndj5IqosMDzlrK1K27gUw0PcExYVNd/amefXjIF8avtQDLQpxQ9
	 lIySeOpkbw7LiowmrMSKLX0IYfsAbTnlVvWxIFLKtoxdzvS93sNcbj5Zm7EH+QfkG9si0
	 HQSbAfQ7jQPHTInfk8ceqLujvq+MYRKYr4IINiVD7ZEyc7eFPkDrGsk3pyamESvBLfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795992965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Jr284oHc+OijNZNLTaZDdmjgjMViuGmsOepxNb8k+3A=;
	b=o3UuiVXP1iQ8aqpURERqTGRvS02yfhmQzBRoZPp0kKz7lelcZlPWN+ukoLddP1/vXVKU
	 LxtnavIP4YK71VHKu8ZrF/VVYPodoZhHejw2WZvsR1tVuffmEcfoJomSVow0+NrSXH25/
	 keqmhWfI3VrHDUQPgj/s4jePCZ7lXV5d+olEa60A2iU9h4mnqkzJUZAb0+jgip5FMCPRu
	 hD5EW7ZtFhVoA2ONwtHqaviOw7zz8jk8tpNGCnYJMtPma2OIMYlRXFZvN1bVzdTiLaQyx
	 7Nc+MlW+7qPmFC0xkaERrzwLOaCgRA3sc5/EFBKAuqRx9jVffdoeOQ+olUDpbfkZZZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=keJjPnr9;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83A9B606A31C
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 22:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83A9B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=keJjPnr9
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a2f4ca0dcfso5637007f8f.1
        for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 14:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795992964; x=1796597764; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jr284oHc+OijNZNLTaZDdmjgjMViuGmsOepxNb8k+3A=;
        b=keJjPnr9PIPY6j/yL9q2hdRhgiFrBk4+duFnEAMvF/9t1U8vtwtuPFpPQ+AlHSqepV
         M6aUa0mSLi/6CPS039RlsrfId9itI5UIgZww4azyNr2g3ZeSWxAtSV+WGQq3uE65rXUJ
         /7ebemzW/9djt2vKozvgsPc+Si3+fbJ5i3tUubRDmhds73rEAYl8/gBnN07brlDZqeS5
         dp0JUkkc1K8NsqqJM0R129jeWsDFQAvkWmE1JowCLjybunScznGo6+W/oCSP4yGIWlWJ
         Ssspioe6GnpMXhFuDo7QjELJJaF6DFEaxzo+FQuthiiYgKiFgA0MXzACX89BpZFqMSue
         H8xA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795992964; x=1796597764;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jr284oHc+OijNZNLTaZDdmjgjMViuGmsOepxNb8k+3A=;
        b=FWOy11yyM1VSBuw1XS1fQDQwXDI6Pm6opIQ/SJ2kEY8Pc0hLqkdI8kSJyOKMyguuSj
         XeXh0nvvLaZ68dbWA5ZhL2SGFrshgePtS5eCxiwaU3WCi1XZcIeBAKMV7p8iVcNR+W+k
         EQyxQGZiyblZ+umeNsh+6xTa/Et7CLdHmhalCujyTBwTaLlav7gVy+F4JpXhy9Chswbl
         7GoUEh74rovF0ozAT7cuLbhvP4d1jBhZApi2tCZBP2b+HddMIfYT4Y1r2u6Q54dhGXrr
         Gg8YeINz3y81Z2FOa1pxRjnhSuBcK+PLWebRCJhgo6uik7Ik1JzTsCa+G0zav+tpspY9
         0J5A==
X-Forwarded-Encrypted: i=1; AL+hErGRX8FOdgeTHnr1VcK2mieDmxKMsAqq1oCBCba2xUx6uVgwqfGNps49ZmOs71PiKatqS6OS+EfJCYsr@vger.kernel.org
X-Gm-Message-State: APuU4Z/y0HssEV3An5e10PtZaWdwItJOtV2b9d/Atctuxx4a4UJj/3rs
	+g9ykpcbqr8quwi4tbKrKl01JVdoZ59eMEDkxBxnvuNu7lYLOQlqprARvXfVOd+1
X-Gm-Gg: AZFdTZcTpyRXAOiT84Z8XJIsb59ogiS/Vi++Xul02CQVQcExt8Je3CFEl+7TAQTDrKx
	5cALRN4zLSPnhOSe1f5fhk5P8QzqfgNpk79MeGfI/68H02rveQ0FiB6k4cas4JPxpTr1p/3Ch2D
	C0ldrbtcCuzE9eXTMPQD4nrfCeoEyJj8qMdvXVgJUGVTZO7fNJmEGH+VbhbEXYyIDesRDrwlw05
	bNyLTWjxz8tT3t9x+K6/aHwiZHpSiWgkno56dHQgx5iYeARvXwBismfJMkbKlFxmp82XYWkfrqj
	ono4vais7nPVfwR0Ahi8WITZM6vZkiDd9tETMo5/j3FT442I/SHy9+oDio6vibmim2E2S/9mhCF
	UhOO7xtOpCacvT2GmHJ8KkY+mxelWIERb5jdCptcfPlcVB7hXQPXkDuMKpLSAJewQbJHEWmkTl6
	kaT7u9YrsautV6MU1yhINs/fwjMcYvzWaQE2UXn8VeWteQCd4ucKZbiYsKHarJD37kvLOrZoj5c
	glIMW5QpxqXwVwpojMWTfd4xvkbXSmkeyiF0dflxkI6cs6jz7ssZHuB3bxGhI7TyG5wF3kL1N1V
	ozZfi2gztaj1FWmiKxj0lsrA
X-Received: by 2002:a05:6000:29ce:b0:4a7:1fca:e52d with SMTP id ffacd0b85a97d-4abb0e46a88mr43018513f8f.9.1795992963828;
        Sun, 29 Nov 2026 14:56:03 -0800 (PST)
Received: from infinity ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b110c50sm59751404f8f.37.2026.11.29.14.56.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:56:03 -0800 (PST)
From: koraynilay <koray.fra@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	koraynilay <koray.fra@gmail.com>
Subject: [PATCH] ksmbd: initialize to 0 file_kattr fa in __ksmbd_vfs_set_compression()
Date: Sun, 29 Nov 2026 23:55:53 +0100
Message-ID: <20261129225553.652160-1-koray.fra@gmail.com>
X-Mailer: git-send-email 2.56.0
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

Initialize struct file_kattr fa to 0 in __ksmbd_vfs_set_compression() to
avoid possible stack garbage leaking into the vfs fileattr functions and
helpers.

Signed-off-by: koraynilay <koray.fra@gmail.com>
---
Small fix to avoid future problems, found while making v4 of [1].

Thanks,
koraynilay

[1]: https://lore.kernel.org/all/DN7CO169EDVY.1EYSF07L5VNGK@gmail.com/T/#t

 fs/smb/server/vfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 5b0722fe7788..77145e1b6f4d 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -2475,7 +2475,7 @@ static int __ksmbd_vfs_set_compression(struct ksmbd_work *work,
 				       bool check_access)
 {
 	const struct cred *saved_cred = NULL;
-	struct file_kattr fa;
+	struct file_kattr fa = {};
 	struct dentry *dentry = fp->filp->f_path.dentry;
 	const struct mnt_idmap *idmap = file_mnt_idmap(fp->filp);
 	u32 flags;

base-commit: 2f4a906351a0fc7fd2e69cd47856bf30ca9b8233
-- 
2.56.0

