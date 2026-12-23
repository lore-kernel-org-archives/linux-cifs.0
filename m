Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798012913;
	b=PEIP8GHUHLQ9UKh13WXeLS8sDGdMf3pd4X8VBn8ZtOrilNkupBCklRUEmgDMt1ZC2eGJ
	 f8aV9M6Hbpzn8NQeDpOUY+Xu8kBFpOu3BSse3efVC3rZumvFcvgdNkCnwYCEXZfZT09UP
	 7o3FxW/c06DVF/D4+tPFs6xkkJdXmKEUGKKnrvRO8hvFIWFl1v0l0Vm4OrQzUPYraeJue
	 9Lg7J4Crmu/wORdq+Ed8dLqJtDI+i4U1p2x5Krr94MC58exGKORYwg0oLG/TZiUth3KMr
	 J3tHnnYYo93yz0AbZqgYyJW5t0aNWmyYHoOAS7TuaMQIfjFiMs/PGVrC0mnLdwIMa5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798012913;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E1uFv35gz7BahxtLVxEV/fB4/Rf3KfNON4PYKp79VQo=;
	b=JoQFnSnRGZbmDeuhlhhB52wYMXF5eJtq9A34yLWcACf3W101Fquow9VsN9J3S+YBfr50
	 64CbSEN6Rjciq4iHz99IU8Az7H79Sqbxgf8pkAA76LzxaCjoRltovBLo58k0IWe3mXw1R
	 WCrbHtauUmrDee4C2Jgj7rCakv3M8Z19bGw+t3axZc94roPg0whzBCTi9ANEtbZu2lyKQ
	 RMyW/5uw59VexPn9K5SzaCiSjkLhrbkemvT7JUi+A5bzeznRSyqP3sQluLJlAjCu1aC1y
	 4ajx12Hq07tkQaT0R/UNMt/4NyaXDglnFHap1kMvs7I6G38pX+5NVzgcNckJRk6OfLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="k/XjOYDj";
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBCF606A31A
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 08:01:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCBCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=k/XjOYDj
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1c00498b978so1052043c88.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 00:01:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798012912; x=1798617712; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E1uFv35gz7BahxtLVxEV/fB4/Rf3KfNON4PYKp79VQo=;
        b=k/XjOYDjv2e4Haa0fqfHrhX61jOOowQx4B7tDqKv/xESr4PrnuOG5aUWw3UVxIl1lR
         R4a5U/GAf7YU6HiznTNBxgu6fsqNNOBcPBZajyUUQZolyEwbmQo2Mmqbrpl2U9/g8kQH
         ZeokdCB4EYor0gsbKCWqA0Y3Oy5ZDFHByUJatMEFllVdeMTq7qHPqB7fbBYmLVRYpAbK
         eVHZLFeROkEONDUr2GfGVtORzA2Q5ZuZw8NtNmymVhYQw32gErYQ80ChQiT14HUNUx3s
         /60XyHea245MhA+dSjhu62OImRhY3/qulxu+QOSzpNJNWIq+js3odrU+KgLVGD0qOFpU
         KvJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798012912; x=1798617712;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E1uFv35gz7BahxtLVxEV/fB4/Rf3KfNON4PYKp79VQo=;
        b=rU7mQ3Vhe6ZFi0vq71x4s6SgjOfpTFMABTfgytr4y3g2ZYofp/nPbBhzJ1iKXRmAXn
         jzP1lNxbVD/YI2iFQRpml9zFohsLfoOeyJA0PsW8tTCe3Mq9WS+wn/35JTMf5A6Jcwfp
         ocF7VA2YODIqhJrip/NfUcjhICcFU633XTDtE/Juu5AsWp+9oyuTobJADbAqwfN0L1+v
         PHg0g3rsDMQIbYyjtZJ1yhIUqCkaH57w37n3VHmtxwZfUneWdkxg7h6N67ynGqM6S/K7
         KkVQnN2Csdol0Ea9FXb+oHFNwjQy3tvQ7ymohEOQgxaTFykGlpyqehibH/bsUDUZW2LY
         q+fQ==
X-Forwarded-Encrypted: i=1; AL+hErHsMlK5udT3dQXvC8Sj7rJ3SEySd2S98mvSSkZp2sniOGgMYzLqUQ1TnkKdijftYH200vc9MR2zCQVg@vger.kernel.org
X-Gm-Message-State: AB4q+uFLYiHgYhJdIglD6wCudfb/ffVAYRtdgFkUmcjWlynAoGNp6Z60
	kX6bGERrJpANrn55T3uBFE1DPCMRf6eQ0ZZBRSMzbeHzZUEQXz1pkdi9Nz9oKH+QdD8=
X-Gm-Gg: AZFdTZd2Xw331WOYv6V2KX2wTurTi40vwGRpArDJUGgY+8/Jy3dTm5WJu3VlhAZvDbS
	UOPbYhaB8adXxdIjAZia+qNdnAcjOAJPtXwsrOv/4iDIVus26t3S2nH7xc9cQYQg+F/Mz1pTgGh
	FSBnOxozwRMSab68SwmIvtXwlh2mV+B/1ybppcRdjZsVkYWpBWXpGWNPa5SrQqPKbnqEniM+mzd
	vPdu9vQY0Sb2lLAdpdm9ERie8Cj9PJgj2B5deMILlkwElxiryqeWbGPpiAlEI4VBlS8sKIhPZR4
	AjITTjwY72Ifw+gZqHbNXn3b4m7kvY7yT6Z4A1nCVLeeh/AHmwqLpyWvVEhkoh6sW+j+YNSNqW6
	JeRvCU7M9eMhoWLmFKdmO6pc+T3i/uFcjDZ1SW2iO4Y5VFujplfGORl3c5il/sUtDTXZzljCjuH
	6PvmpVOfN0QxZFcagiBndF9JesXcWln0QJJvDubI+L8ckjeaOqBLlNXDOC2xpTfn6ogcZ4WvfEe
	xPaaxsQA+bP7CXVnF5cjryW9ovwUFl9VHfY9nX4oviDejqLd+lp/J2Vf1Y9JsEEJiie4ivgL0KZ
	MDjQ2pPemGpWQi/895nHQtTau90ZxQ+5phnQ7+mcuQSAAos1WFYpijAKWaHf7u0Myun/uiNPQsu
	4Mu8g5/02ZOiVWfCqf/pmDQ==
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id a92af1059eb24-1c9b9c97489mr4364211c88.5.1798012911717;
        Wed, 23 Dec 2026 00:01:51 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm38210115c88.9.2026.12.23.00.01.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 00:01:51 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v2 0/2] ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse
Date: Wed, 23 Dec 2026 17:01:34 +0900
Message-ID: <20261223080136.18925-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

Clearing the sparse attribute fills the holes of the file by writing
zeroes, also through a handle without FILE_WRITE_DATA. v1 added an
access check for that. Sashiko's review of v1 found that a refused
request still moved the file position, so that FilePositionInformation
showed where the first hole ends, and that the check came after an
allocation and a second lookup whose failures could hide
STATUS_ACCESS_DENIED.

Changes in v2:
- New 1/2: clearing the sparse attribute no longer moves the file
  position (before, it also moved it when the request succeeded, to
  the end of the file).
- 2/2: the check now comes right after SEEK_HOLE finds a hole, and the
  buffer of zeroes is allocated after it.

v1: https://lore.kernel.org/linux-cifs/20261223010436.484-1-choam2426@78researchlab.com/
Review: https://lore.kernel.org/linux-cifs/sashiko-outbox-285232@kernel.org/

The tests are listed below the --- line of each patch.

Yonghun Shin (2):
  ksmbd: keep the file position when clearing sparse
  ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse

 fs/smb/server/vfs.c | 30 ++++++++++++++++++++++++------
 1 file changed, 24 insertions(+), 6 deletions(-)


base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

