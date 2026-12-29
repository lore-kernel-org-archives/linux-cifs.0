Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573149;
	b=BQEh1+kXkwrSBKQ8MVFZXgZ85CbkvhYom+NaMQZCtpJQjxJz04XxHMdboeg/GZZGGK+u
	 zg6wSS9oFUGYWojRl8cB1BgdWl2fPXl0SG7Ti2c+Es2Bsg/ll4q0blOcBq7I7dVAWqPO6
	 5t+pIAJgzjp2jEnzPxw+R2H/m+qIE3ZILz8dSWhbuMXiIJVM9b0FwtIKa50fzNl7JlR36
	 QWK5OMs+tvw8M/neht6ONRk2TarzAi32cs9qZmucIglPejdVxTLAgpp5tZGJccIlh1XNQ
	 Pc2ip2eZOxXnRpqWbO6JDM+OOE1RiQBY90r8/ErqwJLCspGhRp1CsCRJump5nRBqrOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573149;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4N8MF35iZJvxdJqfmEg4R5eMEojvZc5udBIuUkol9Bo=;
	b=EsEOdgBTS9XukfxMV+t2j6ZqyaFk/9F1p62PMvaKhH7uxcV5sIUB19Q6gSdAiGBIMDtM
	 JXgAKbsnuBIyEsfkbUmU6ZxeQXnk5G5m9xriNfIcHa65x5ajLtqFELsdLYQSti+62t4NY
	 RwixbxbnD4VMV2lg8Fsu7jg/44AdvyEZomNpzutaIPOxBhNTVXB1kjSwvvAFc+fYTtnTf
	 /+A5XZ3+Bkex49ZhZ2cMwRL7s+Bgc/9tHkx11hfIKy02SbLEHzdeGjvQodXe4AeDoAkKk
	 17+4QlW8VTdeGCv17sa/sV12Gd3UwfeNRMUtJgd4I5esnMc5mFn9NdIhQUNePOt7YzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=pass smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b="n/z5wl/a";
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E37606A335
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 19:39:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E37606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=stellman-greene.com header.i=@stellman-greene.com header.a=rsa-sha256 header.s=google header.b=n/z5wl/a
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9248f394562so76378056d6.1
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 11:39:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene.com; s=google; t=1798573148; x=1799177948; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4N8MF35iZJvxdJqfmEg4R5eMEojvZc5udBIuUkol9Bo=;
        b=n/z5wl/at5/1MGk7bI1/udVltdhgiGqBYhaZQUfm8IBVc4z5/4yykNo+rqMThNJvHi
         K4MJQ23DuXguExP48qs/fbiyJ4m9gjJsz4DzxhVQkvEyjydzAsx2xOjP8fI34gmWGeXp
         Wxy+EIt7dN+cr1/pzmO0wyC/55KsXJuVymrPLPEJGqOuZo2fygpN6D/cVe7AMK/D1JLu
         NS4zz3EQBWVb7C9Bn7ZlQhFbmhch52A2VopkrkMZP7Q6tgbKmLGQXRJ60Nz4doac3r/1
         Z9zvF6QTK1bI3k5i8WAExs5NhDqM3X4cCq4ttgJEjXwbmF39HEPrMeZpdDrHYjr9Oods
         vV/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573148; x=1799177948;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4N8MF35iZJvxdJqfmEg4R5eMEojvZc5udBIuUkol9Bo=;
        b=sgfgZR1evHBw7orlyJxooWSLi4tyTqCH0co9kPaqbIPCbvUMWogyZPxvGQ5ugdyQa3
         NO0IDRSxrSvEGllueNg1EDpHTNl7zR5L4+IdbplNT5MMfnfQASxUb0Js0I96LxztD+iu
         /ftU1evwvW4Wsd25dpb+9D5OJ/TMtSHJZ6po4ihZeAv/rqheEbEuRzmppA+8XybiBVDf
         vg2mo+v7Pe9zfvqX5Tv3AdgDzqJHwwcpoi9M42qfpZPuH7I0k8cRPlhY30D9W4Qr7qqF
         6ygnix/SZ8vq17JQsHUHuknqggJaPqigLm9l82VNulGRivyFrTjMAPxfFZ4o0fldFwIE
         p5Rw==
X-Forwarded-Encrypted: i=1; AL+hErEgRbssbNORPUyYST7lECppX3GCKrpLp6Sw34dsPySMydlXCWvhx7OOWcuM5ioT71AOgy9HXVcRf2L7@vger.kernel.org
X-Gm-Message-State: AB4q+uHR00UqBhBbrUDvi+GkJLsf0beyqpmFs4UEcCBEC9BgFPxFedT/
	ncCnqeJvjRHDabuFwzXUeDLz3fYd9Re7rOQtkcgXLr2PNO8hVHUVCvwY3r4sxisppVo=
X-Gm-Gg: AZFdTZcoTmdyVVreFaCLaRoEio0Ojm7ZwS/jM34AgjtVWo+8XZxQe5hUHIhxUMn7cJD
	YAqWO3bdx/5V0gUblcydhpXsHD8oIejjznu08kgZu7BWo3Q3spd0QoQizMmqaolChlo7gEqjKP6
	RvgRvo5ssUh9sspUOk6KqigvoC6/mkFxv1dfcYjzXtlwui3QVyLzFJChv5tcbFlAeu855gnP0Dn
	fmkMTZDvnKQMstDuqf1O75EHKKoTFRXJ9V/ATlOPSYy4YOq/GJwaI5OgoxXYkaLQXV0Pi0a5ZXV
	8fgwdYH7nLXARLgB4n6niLqnU3bYYEGygxqYw51VGY9FAFyJ5yx3zI30UGQxAg9/yqxL39f8ey+
	ronU/L+dtbCn320X3QTxE2+cw6NNVzFe2be9QCSzjYafw5EKVGQ+9OzUEto0Bc2x4xNAcTAIDH8
	g+0zIHuBcrdJaGKC6Pte7TG0d83ZJ7nBwozEU4/aIr/jj3WQWO2xZlYkqDYFhiG88lyk4HZ4ZtB
	oYp36wLCtFInk4P7aGX+UibRCyTLxGVgV+VMaMWe2RP1y2T6HmC3okWU4kd+om0g02G3lkP8QKC
	xZrtdxqIjK99cHtfylkndvHx+E2IyJe3tYyK32Rduzq2BVYD1x2Kd5eXIzZRWx6zxfvT6QG2EqF
	nIDqVgWFbMtYn8juMlqDT7LxHpsNkTeS9lRnMN6yl4Rp0
X-Received: by 2002:ad4:5ce7:0:b0:924:9012:d238 with SMTP id 6a1803df08f44-9249fd940a1mr490369166d6.45.1798573148350;
        Tue, 29 Dec 2026 11:39:08 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:293d:1bd9:c315:80d9])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92479c8e698sm255246186d6.39.2026.12.29.11.39.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 29 Dec 2026 11:39:08 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Steve French <stfrench@microsoft.com>,
	=?UTF-8?q?Pali=20Roh=C3=A1r?= <pali@kernel.org>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] smb: client: Use local fid when parsing OPEN_QUERY contexts
Date: Tue, 29 Dec 2026 14:39:06 -0500
Message-ID: <20261229193906.71459-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

smb2_query_path_info() retries a denied query with SMB2_OP_OPEN_QUERY
and leaves oparms->fid NULL. smb2_compound_op() passes its epoch and
lease_key to smb2_parse_contexts(), so an unrequested lease context in
the server's CREATE response makes stat() oops.
Pass the local fid's fields instead.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex), and this changelog with
OpenAI GPT-6 (Codex) and Claude Sonnet 5.6; I reviewed both of them.

Fixes: b07687edee99 ("cifs: Improve SMB2+ stat() to work also without FILE_READ_ATTRIBUTES")
Cc: stable@vger.kernel.org
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on mainline a79543c10b20 (arm64 QEMU, KASAN, SMB2.0, modified
server): stat() oopsed without the fix and completed with it.

A reproducer is available on request.

 fs/smb/client/smb2inode.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smb2inode.c b/fs/smb/client/smb2inode.c
index cc29ff042c56..16b92735e91d 100644
--- a/fs/smb/client/smb2inode.c
+++ b/fs/smb/client/smb2inode.c
@@ -593,8 +593,8 @@ static int smb2_compound_op(const unsigned int xid, struct cifs_tcon *tcon,
 		idata->fi.Directory = !!(le32_to_cpu(create_rsp->FileAttributes) & ATTR_DIRECTORY);
 
 		/* smb2_parse_contexts() fills idata->fi.IndexNumber */
-		rc = smb2_parse_contexts(server, &rsp_iov[0], &oparms->fid->epoch,
-					 oparms->fid->lease_key, &oplock, &idata->fi, NULL);
+		rc = smb2_parse_contexts(server, &rsp_iov[0], &fid.epoch,
+					 fid.lease_key, &oplock, &idata->fi, NULL);
 		if (rc) {
 			cifs_dbg(VFS, "rc: %d parsing context of compound op\n", rc);
 			tmp_rc = rc;

base-commit: 19a5241d15ae20c422520e241d77c6bf4ce1f675
-- 
2.53.0

