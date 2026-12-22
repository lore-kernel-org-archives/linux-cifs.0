Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797905983;
	b=FHTtC7BvkJnsXB5NDi+ZuWDwIA98kIQEXIY72Azkq/EPB+/UpEfWPVcJ817DdeKABjge
	 2PXUP/6xZRxBFfSgI7cLdB26iOGcY4wOElmX2uyRkCXK1WvTSLp2S5mGNeelGcIMUEJGo
	 iFzs2t1zNXPOME4oMYEVp6ZaIn9P5Y7XQVXciIv+psk1k8qXLZvY4cfGWLdjOfu3o4EYG
	 Etiw36LfUh575ZtLC9C09JwoR45zKOpgkuEs/OGAyhRQMQY7TjadufDCE0cjC5EnUi1vq
	 4NAgVB1CH09oAaEjwMiywd8WJqlsNvAxcvKjVkLwN1NxO8dqk/W8OQlTnStld9t82ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797905983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DKSdf/UVfdsrITDA17fPiIHJKeqlZ5b7sYtuBRpfjoQ=;
	b=nR99knN8ROvbSL8XFXbMkDSA1OKjRou3ehRJEJikD0PE59UI7qJcU9OZnOmpT6NVwcmu
	 MKbV/FeNJS7T1kGnfCSWxsMNUBaCazWrbMA0LZ3lBmNWAFGqKfoHAJd9Cj5nPOdocnQge
	 NgkFuaaRn3LuHyKmRKOhqHCRGCyx0QU/a2IdCPxZUbawcL3xhtYiRrEzgWR8ZibLBG2g2
	 kdsCHqyGvshdofduQ1oheytyf2jCqgtNXfr1lvCIlc8vpJY6hD7UJb0ztesQVc6ZQVRRW
	 WOelPYhjMZ5nQP67DmXyN0EfKGqvMS2ts6RxaYuf8q+ArO7H2yP4CU3oO1UVdVYWswA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCvQKS7e;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 537F9606A333
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 02:19:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 537F9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oCvQKS7e
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b9b4c43f12so117108a91.1
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 18:19:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797905983; x=1798510783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DKSdf/UVfdsrITDA17fPiIHJKeqlZ5b7sYtuBRpfjoQ=;
        b=oCvQKS7eHtZLgmYR1RMu5JCDr8ozO/gAphzbUMhSNu2FnP4+EZjsvf1itlgD01Vl1Z
         hjrM4AleWnnNAKBGkjtISGOPodrtssrahIZL2HnlnXwfDsR6NQg7O+WBP1rJ4bweYlvO
         SZa4+6Kf1Xz1ff8rypzGy1OUz09LW6a2pEu6xFQHfc8F3r98dbmw+aabvb6eBYPlXueu
         xDFQdu5sNtDibY6/WZnHbcKh/hOEetu4FnrjMcMSg3u88JeIsLHYUFlaqVMMiyM5FAs7
         wrXwo3eLZwEn6VwHFJc2MmPHQCcVViMzIYoseV2602QJg85tsf1zQ75Y5/AtMJ8F6C4c
         EgAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797905983; x=1798510783;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DKSdf/UVfdsrITDA17fPiIHJKeqlZ5b7sYtuBRpfjoQ=;
        b=smd0cHQcZN2JzdnEZXxyZRXFyYr+CEx46tzRaa6DIKe2gdbwq40UHqb+aaq49//pLX
         X5PoZiWeAF17SawuaeV2r3bcl58JwKOn3y8yhhdmos6475Z5y2lrowpqT8shRpg0gRSU
         lujr4WeqgeRndLtuwsEByVrbUh0Yum/RoT46JGXOiFZYG6rDfiMWSjGzjcsS4TZNn8r4
         Sp3+5H4ef/tKLut3jxmnKIFgSkfaHIThqMmVZ4ojnwE7xVGJHPcijKzlRiKfrX7n1Eaq
         JLbdx4Jf3s0cZB38LzdosQHPB3sZvyCC6gkq0oWe0tEB/48zwT6F62i2mdD3ucdLXzFN
         pNLg==
X-Forwarded-Encrypted: i=1; AL+hErF3+rRb9FYf8/c/lHKrLM8CZlPHLpetOF0kxt8l83+eDnXxjPbx5Ga0hiohntNqSy2bthCehHt6EV8o@vger.kernel.org
X-Gm-Message-State: AB4q+uEgpocxXoewbAmTzqbmrc17/9gPv/QS8qoY6tT5clPLJThXpSyD
	2hoRFNyeXjWst/a8WcQTW71UUwZ8ZS9M4+88qllY6jwONjL+aozTZKrT
X-Gm-Gg: AZFdTZcVvHpUx9mzf8i9wGDfZbg/TOAe5WY55txUaSOH1ncEGggUosTQVR7kKz6ZHCJ
	rYnRb9pHHrZbvhJAAiWbr1aR0yYbXHihgOp3zFrje7hb5XQvg/2FxrQsZb3sWQy/17o/DNJsXGr
	hHFf5irccMl3XR3EWgBFT1YPWieAIJ+S1T4GEn3o2o4lHTy3LYx5o84ZzGhzjftQJSYNq0pYH7x
	qzZ1LFRAEWOdej7ReShULC2Rr73I3PtuKrnSbK5CdlIiQ10MylZiRDhN15pWH8kiUhPqunmsBXz
	RSMsRsTEA/LBWe08YgchpWig93aiPS5qyJvLPXftz2zUwO90VXkXiIEu+e3E2b42z517aG/y4a8
	8jStM0xug4TJYSMUf/s3KnWT5Zf8o45AbgvtIv8muVHZv4smzQ3O/WdINuzCeKGXteNqRbfQw7E
	SQav09B2kT3AssPfbnAfQXl3N3zQwIdaF/v0tE9EVfac+UMNvMA1FMzo6Z1HFkXfxyYJhWTa714
	PMX9TNHO0I0j8mO+NeciyH4FAB2SkTaZRDhLTwtzU3FuSR+JebCg4Jj+YkgW3G8KjWyxXlgh1IV
	2vjJiVBBYOUbrNH+j8KOzQ0NuHqnJdSfaWlHDhsBKfjoWl3EBeIUmayqSgevNl5jNhzmTXeFH1w
	XDN5GrQtopiHmWSY4xnXd9v5zl7PZMJgrYyy7OXhfAH+WnNq3OnnWl6xLjABIYKqhJSqFsmLMUP
	a1
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr365046a91.44.1797905982500;
        Mon, 21 Dec 2026 18:19:42 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm2173930a91.4.2026.12.21.18.19.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 18:19:42 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v3 2/2] ksmbd: mask SUID/SGID bits instead of rejecting non-POSIX SD updates
Date: Tue, 22 Dec 2026 11:19:26 +0900
Message-ID: <20261222021926.503-3-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222021926.503-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
 <20261222021926.503-1-sid753855@gmail.com>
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

When a non-POSIX create request carries an SD_BUFFER with NFS mode
ACEs, set_info_sec() returns -EOPNOTSUPP because cf_posix_mode is
set but posix_open is false. Since smb2_creat() already created the
inode before smb2_create_sd_buffer() runs, this leaves an orphaned
file with default permissions and no DACL xattr on disk.

Instead of rejecting the request, clear cf_posix_mode and mask the
mode to 0777 (stripping SUID/SGID/sticky), which allows the create
to complete normally while still preventing privilege escalation
through the special bits.

Cc: stable@vger.kernel.org
Fixes: cb19d0ef4513 ("ksmbd: apply POSIX mode ACEs in security updates")
Signed-off-by: Hyeonwoo So <sid753855@gmail.com>
---
 fs/smb/server/smbacl.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/smbacl.c b/fs/smb/server/smbacl.c
index 25a7e3c5e66..3e0a2f99ef4 100644
--- a/fs/smb/server/smbacl.c
+++ b/fs/smb/server/smbacl.c
@@ -1486,8 +1486,8 @@ int set_info_sec(struct ksmbd_conn *conn, struct ksmbd_tree_connect *tcon,
 		fattr.cf_mode = inode->i_mode;
 	}
 	if (fattr.cf_posix_mode && !posix_open) {
-		rc = -EOPNOTSUPP;
-		goto out;
+		fattr.cf_posix_mode = false;
+		fattr.cf_mode &= 0777;
 	}
 
 	/*
-- 
2.53.0

