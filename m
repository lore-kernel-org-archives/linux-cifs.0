Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797691282;
	b=aO/cXyXTy04i9EGYGkeknydXSDJUoIOyvQgkc+n76LfRRVw0HgyfDxw59xz9QTBZLdBl
	 VgQqBEIGTvDwgpcKg8XUXVtK897gASOYRn9JMZ2A/HYR+x5WTfO7RgXfpKFfa9WRapeoU
	 jZmpTzabULGyQkTTbtrCKRaCKu2IZagmXIeqPfyR2Zs5nx7XNccswOKmIjJageyyQ2bpl
	 ETu2C6SefMo1CN85p6hMLxuLIb2Q95OVrqfzzfNPq61fnc4m+QXnZXpEZCwXOkiur7Z5g
	 04g9AAOgnocZfP9/SQvHwAhIfhoI+3JWUvRJzmTxptaG8bba081jNcCOQpSdWJt3pFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797691282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=o01b9DexgbAEjRDmnaTvMLD0dY/pdjsUEjIKqaFb3Io=;
	b=UMSXlaWOaO9H/7Hwgzy4rK7DfC+4te3RTSrfB/Ll6n5G0TvV6zj3cQws0GYYSQcgt/Lj
	 IildjxJDXkbLMNsPFlHhYbyYgDirtFGnLcqglTF0YsCx1P0lTNJipDvLpIzbCtqZ84r4U
	 LkxmWA5dbpfOGEeoSl/9RRiMjzZWGAwG7KkhL+Nu37XcfB3pVuBeF3+altsjWolsXf1TD
	 6xkinTlrkwoA0rn+FphD5PBskQTumgT6mrCAC6mLUtIftuQHHmfyd0xF833HCrC5ardHZ
	 oSa6vbOnnNnhRMKnWJUF39ueZzs9E46BCJN42ntRB/HGVGpXHiUXcT/9Ojgz/BlmIDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=flhCS5Jt;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EFA606A332
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 14:41:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EFA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=flhCS5Jt
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce3ecf37de5so2215204a12.1
        for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:41:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797691281; x=1798296081; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=o01b9DexgbAEjRDmnaTvMLD0dY/pdjsUEjIKqaFb3Io=;
        b=flhCS5Jtj/uwGwux2u0hGlqkmiVAUJgLnYScivZ8CLHRv2buDCHzWDzMaLlAL+NRGA
         TwO9RpotkBW1FUOk/iy0AxmSfCOAJNldsa4m5fAdoYS8qPffR5934V2fSFAiaTkbZZxM
         1rfGj8C52I8mFK4CjH3tn37lQjV3pWnxVYgMFtxYISfi3f4+DEj8ZJt6aky+M9CX/o55
         mONhiF8u1GGl7F6QY8P4TVAoLYQY0qIKn8CZWMajyAJzXvDqeGv4cI7ucGGNhIGFc4Mj
         BYlEhv5MHFjCuF5A8a6ZqWwLV9ib4w+F5DpzBpTF+9uqw7qzPBNfYfobTtdCFU5Uaigb
         NcDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797691281; x=1798296081;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o01b9DexgbAEjRDmnaTvMLD0dY/pdjsUEjIKqaFb3Io=;
        b=kFCN2DUgdSp2DYyCoGbpg3nca5ZCVz/EIVurN4qJBwEhoXsMh/2UbfqxadUciawwnD
         Iv1l9lLG3iJF2urgf2OB4u0f4wTQ1F+gb3T2XNebXPhvtneTkwcHXNLojW93q6tKAZR6
         NeI5FwkkPT0OeJqIm/fNSd6f7UoXAeT8xV3fyDO2GaTkt6r1v0E9pKr6zhg6OvppHhly
         PPvVVajEt1f+8qOTgVSr/JvlzR1aRWbHPka0zvF2mV5NTwGCC3tiigGPNn7ghoR2U7n7
         dGq61XDTlZp1b+g9cK39QiZQ2qkl9mfjWshQx9DbUNgt82yTRB2E/JGvtNFcdxgNL30h
         zkyg==
X-Forwarded-Encrypted: i=1; AL+hErG2wM7Y/odzv3UTYijhbh44/c7sXHbbgVpNhXapH40xtk914lpGbaCzEkw/JOp7GgzmrO3r+5SodORF@vger.kernel.org
X-Gm-Message-State: AB4q+uEWs+Oy43nTLuODdCUvOXvF+0k13Dx+VqR9Ynl/SVZ+HE39X/QZ
	sR0t6IYMrYdkS473yUWItCsl6uqKNi28hvQOlc0Ks5K729dwR49XB3Nh
X-Gm-Gg: AZFdTZeH8Fpe0PNd704Ob6R/8+k3orcM4DIaydWUymTQfq1RA4NKoIRB1GZRYcslTdW
	sCzSJQvirKPoEeJRgLB5E8rSK1K2fOGGtjcuaHMZFC7y7HtQSnPK2gm26lE7gogqYElgIJAb9A6
	BXmIU74I9UX+1ahWU3+3PNgPcPJZfpEaCRf3DYJ4GmVJgGa2/HIteS19mOzV0W840mAy9oJzObc
	czm4rsAD5AZIuIi36kjNBqTtvTRJHIx/Ntp+yNJ/cFWvZlutpLlLtZJu5jGaYDMXl3LNLEGKtY5
	O0Mimgr0nnibTvUpF0ch+TrNKrqxYUOToQC1V+KXPpkLQ5xwAIR+IDMZBYWDrLqr3CEqTWomNid
	X1+2R65nJRLnjFOmaO4Kd/Y/7fzGg5mKVT98Mk0V159XS2wo8tdJiJ75QwlUwTbn67IzVF2lWTC
	PJ87Z7i8EGDoWbvWiQTp6pBrGR57XxM/JAtdwsp18DBseZ94ewysUQVXTrNT4hCq1yKhtM65Xya
	oy7CQWXIQKNhaQiTHmZNI//9AG1tofFjql/4GvLqxYxavi/XimGqkhEtF0yijm/Cglrb4Mw+Zlq
	ycANqDA/ycaS3kOxBpz8vzZtgBZzt5FhL5qolxDjnxrxqixLIEagJZKKBTAnB/Nva4aBA3IEQdA
	=
X-Received: by 2002:a05:6a21:3b8e:b0:42a:1036:2f32 with SMTP id adf61e73a8af0-42cd2f5d772mr1859398637.74.1797691280880;
        Sat, 19 Dec 2026 06:41:20 -0800 (PST)
Received: from w2lab-server.comp.nus.edu.sg ([137.132.218.132])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm1654957a12.17.2026.12.19.06.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 06:41:20 -0800 (PST)
From: Zong Cao <zong.carry@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	Zong Cao <zong.carry@gmail.com>
Subject: [PATCH 0/2] smb: client: fix uninitialized records in cifs_push_posix_locks()
Date: Sat, 19 Dec 2026 22:41:14 +0800
Message-ID: <20261219144116.3996871-1-zong.carry@gmail.com>
X-Mailer: git-send-email 2.49.0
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

This series fixes two bugs in cifs_push_posix_locks() that cause
uninitialized struct lock_to_push heap records to be sent to the SMB1
server via CIFSSMBPosixLock(), based on cifs-next (c1a388a3cbab):

  1. Advance the list cursor (el = el->next;) in the fill loop (dropped
     by commit bd61e0a9c852), which otherwise overwrites only the first
     slot and sends count - 1 uninitialized entries on every multi-lock
     push.
  2. Free any unused trailing entries left on locks_to_send if
     flc_posix shrinks between the count and fill loops during a
     concurrent uncached unlock (for example during cifs_relock_file()).

Each patch was assisted by an AI coding assistant in root-cause
analysis and patch drafting, and has been reviewed and verified by the
submitter.  Both fixes were reproduced and tested against an SMB1
server with a wire capture on v7.4-rc5+ (d14d00a5fea1) and
compile-tested on cifs-next (c1a388a3cbab) with KASAN and -Werror.

Zong Cao (2):
  smb: client: advance list cursor in cifs_push_posix_locks()
  smb: client: discard unfilled entries in cifs_push_posix_locks()

 fs/smb/client/file.c | 16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)


base-commit: c1a388a3cbab277bd5751f6782b075611de59fc2
-- 
2.49.0

