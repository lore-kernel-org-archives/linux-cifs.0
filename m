Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934844;
	b=yAMgkIOZfS/QAo5OIQYHhI/Ai+d/mPae57CQmSaxZVynzbACYffV1r00+D+Ti5xhsud+
	 NlMWR4ggNcCW1CgUCCek2OCbcyHDWW/q9A11HoyWTc8lUFy+Oj2/CG0o0r8bMJ+4Pxb+9
	 L7F+wiWP9k7IeULu2w2zsIYGf6apVyhWfL5TiSvbJzSgpCDEcx98emHwBcL76MEnA3Wii
	 oBDWW2Rwh0pAzw18K+AdLk3RYhGXmNoMRzCh+UyTHSRIPLSMSIUjotewaUedbLrAjvjiu
	 x+RQJYDJEeUKYlMmSgrHF5Qek7ZIsiKCqquhNfMZZ/ZxVfsTRP0atmpkjgJCIvx/ksA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934844;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JDDTgtGtrKa/XWcy3bjz6zHZJeYg8+bgmf34ddW5Vp4=;
	b=OqNk0w7i7nHYHVHeNjI+Yq3TdZPsXtXZeUQSyMtrbDflaPnmXr8dF41gUNYNmul5JQd3
	 ROCzklKAjtuNtm6LfEX3hmHC1Ud58iuLeo+ZYcdToXdUTgnGcRPzX4hQCmgVKf3KqmxKa
	 1IBaUn/Uk1cYsWD+XE3Eqqy7FK/WpCxbOAbWHkZQfXBxQc2YUxYYlmTU3ny1VjTXucRbG
	 sYSjUIHczi9dSFwiIejGW4UJ8HzRxLPHWXXFSVndoDQsmTeHuoCkr/gHGeViWshatQiO3
	 XSUeCQJe/UctTMIwo22FJZOyEkLmUKbwKjPJLqXiSHQGjt3tjpPuFRj43lv8QNhFhZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODkK6KNI;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0E2606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 10:20:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C0E2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ODkK6KNI
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bdb7bf1054so4583385e9.1
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:20:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934843; x=1798539643; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JDDTgtGtrKa/XWcy3bjz6zHZJeYg8+bgmf34ddW5Vp4=;
        b=ODkK6KNIwDmp7on2ZxvEGDNcwNhKIMqtba/xoQmAeInXoXG9FS17JksItNlbnerbe0
         Zjh46MlgsvT1+UFPAARUabnL/k/e142+IZdhefgAQJk+1z+xqH8HoIg/XNUd5JkAY0WB
         O8vXjoEebFjJlGzqw60crjJjd4Qmtmu4OFuNvepngn2qwf/soQRhZzTCXI/KGFgwKYQJ
         wWbpTreN17xt8DrfHW2V9r1ZnPxCY4vT+U2/hY97LirssAajFbjJqgCRAlfPlnqZuhnb
         pSEuzsxea116PfnTuXBkuKWjYeWp/XdhCTIQYu5YrSKSPFI54PnW+8KGxQ6IeUBME+So
         g7EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934843; x=1798539643;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JDDTgtGtrKa/XWcy3bjz6zHZJeYg8+bgmf34ddW5Vp4=;
        b=haDkvoPm9wS2uYblt5pgVHSrjKlEDOrRG85Gvmnb2yXF9t3cEW/eUiMR+4G26yZiRE
         lGLTjA9vCZACXhxjs1KrdtWIwbrnXce2Oqu9Rimr2pnw3BkSA9wXK41scV6yW5MSuxZS
         NkRWtogZB3lzO5LLGKR0Ye78HQuaAAcODWZkKqf0fQgdQxcv49zlTDdzUbo81J63+4zm
         /9hHSq7IoFTN0nqoQJGHvCx55KquHAj/aDVrqaxmym52vk2Co3tfjDDM8Xp3NP4D212c
         njNczMSQEH0lm5FmHkvyaYWL1cEluhQ8gRhBE8UWebNLgWDEGHfY9KtQ3GYBxJ1XuD7p
         d+nw==
X-Forwarded-Encrypted: i=1; AL+hErEym3+kYdyG3p778typdTjo+2her6AqPHu23EIHiuS3e9HObmdK0G2F1YlwMl/LclMa/qLjvnXYXchK@vger.kernel.org
X-Gm-Message-State: AB4q+uHyFVQI/akKMUBNPrTjhPg9RAzVuuv2cOG4nhe/kUI3pApa4MLq
	Cnq6j4nbiwORb232HUJURSw4hjHSZdWc+tt3D6NtyLEhZAchmkVUguHz
X-Gm-Gg: AZFdTZdOmf21aLMkSeQIo2ps+UUdRDJ3SgQD51ZTcdOXfBkThfq06ezAfbleG8x5+Q/
	P+yGV2D5/wamatMiu6AK/sG9pHXGoKD7OaG+mttcZMhl6yceK8QiIcTCA6UOmOYknIQDVHn990e
	92Lh4/m2pRQeYI0OKyjB332JHPC6+89cZmlqYjJO9DhF47IRxIilGqD98DcoJfTk2fo2kvZTBbY
	VC7rq9B/gwVhKmw7qOqyBwC4KHo8h4I/qInXAl93KeGdeistSCxS3/cLHlRbZoTERJp2CLXJwHq
	5JE2i68MONNe5yvqI0ZsZjAjjDt1iFItoqminVyQoyxJbpoT0Cwi2FjAEztkAmqPuHJe/8Q1fmJ
	XgAfA4r4VA5oaoNMDaioPCaw9qgTdAKXl5SNHhWbpDi4p07NCmOrGuDw+paHEIB0f8phCOrEfHC
	XwTdvE+H+GYjCJO6woj6OtHQai7WVcSJ1O8r0iJ0GeinR0f051TtYo5Q2zip17areEhiDZu4say
	VjxiJ9lv19vOpmW15SktlkhJ5f34eajk3tzvPoyYrTTl8uPjU1t0O9GtMIV7hPXuDbNtWC+CDQS
	lcmuTnDfRFMzKFiPpi9/va6YenkEaYfaHudGvbwLG+lEZyqp0OfU/NDzsJ/cZZsG3GXCAqUp+ti
	m8SVo
X-Received: by 2002:a05:600c:3acf:b0:4bd:8956:753a with SMTP id 5b1f17b1804b1-4bdcf8b091emr30516345e9.24.1797934842255;
        Tue, 22 Dec 2026 02:20:42 -0800 (PST)
Received: from DESKTOP-PFSHGSH ([5.175.156.110])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb4d445bdsm251407375e9.4.2026.12.22.02.20.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:20:41 -0800 (PST)
From: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hasan Flayyih Abdullah <fleyah33x@gmail.com>
Subject: [PATCH] ksmbd: check veto files when creating a hard link
Date: Tue, 22 Dec 2026 13:20:27 +0300
Message-ID: <20261222102030.2001-1-fleyah33x@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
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

smb2_open() and smb2_rename() refuse a name that matches the share's
"veto files" list, but smb2_create_link() does not check the new name.

On a share with "veto files" set, a client with write access can
therefore create a hard link with a vetoed name, or replace an existing
vetoed file where the file system permissions allow it. The returned
error can also tell the client whether a vetoed file exists.

Refuse a vetoed link name with -ENOENT, as smb2_rename() does.

Found, and the fix and this changelog written, with an AI coding
assistant (Claude). Tested in QEMU over SMB3 with and without the patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hasan Flayyih Abdullah <fleyah33x@gmail.com>
---
Tested on mainline 07aa4b02beee and on ksmbd-for-next 4f1fc2af62f5: with
the patch, a link to a vetoed name is refused, with and without
ReplaceIfExists, and a link to another name still works. I have a
reproducer and can send it to the maintainers off-list.

 fs/smb/server/smb2pdu.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index a5601d1..6841097 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -8799,6 +8799,13 @@ static int smb2_create_link(struct ksmbd_work *work,
 	}
 
 	ksmbd_debug(SMB, "link name is %s\n", link_name);
+	if (ksmbd_share_veto_filename(share, link_name)) {
+		rc = -ENOENT;
+		ksmbd_debug(SMB, "Can't create link with vetoed name: %s\n",
+			    link_name);
+		goto out;
+	}
+
 	target_name = file_path(filp, pathname, PATH_MAX);
 	if (IS_ERR(target_name)) {
 		rc = -EINVAL;
