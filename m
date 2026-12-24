Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798094413;
	b=HcTEHXTGAaiaL05EYxbNusQ9oUPf4xlH7ZFGeBiz8MlKWQRuP+jXTd6JCHRLscH2Dmyk
	 bAhKV8asvvrU+Um0XXndInfaKpqDJDp8AHyg0ifuYPXl912nmMqU7qK+Au2GH8lwMDspT
	 KQjEHu3zpspTx8hbiamsASaNVqqhRc1BEA/aHyhfUFSOv1/0n8J/Pup/3VQGwuW6MwBxI
	 ODEhxZBx30uN0S8duJqFSVF7V4O3WQQoUDvDC4JuTf5RFi4iR2EIgAdk0Ac3ZUJNdgZqB
	 ZuwR3pghclin5x3WJcu5OHUK2k74Adz/chQ79LxL8HnUhscyUF6iOAx752ejlLMhedQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798094413;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tZzpTawFEhOw71gIKnhTIvcyE8+luILhc2qa0iP4cRM=;
	b=WsGZxUrJ53dCpIegFXhAAPI+CWHM8HnXP5NAboUiC2+bHDNBrYHJLFX+Wi9r3k4mGyV3
	 zMpKLBUfFzBAiJbJ4kbjzFRMLiIQW1xa8fWdlMFkTPt+eV5ZcE3EwDAeuvjl2LMkRgajz
	 UgZB19AvhNX9SkyJJ9C0wwPTAM+RYoKWQW3V3uiVhJWP5C1NY8suugjfruiuKRmZauV1Y
	 uPe7m/id2ekLCSaFMOzg0D4ZXTOpToJU4lm0Ojim1RRW054fCqIAr1S2gDorYaNuFNPDz
	 9sI/Lc9ZdLAlzLcXOe/0ARCnCzFuZuZH215YZ7SoAYwijjBR1Ke5sTjd00ECiaYcbvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HUxpLm0j;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEAE8606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 06:40:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEAE8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=HUxpLm0j
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386bd881d39so2413232eec.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 22:40:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798094412; x=1798699212; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tZzpTawFEhOw71gIKnhTIvcyE8+luILhc2qa0iP4cRM=;
        b=HUxpLm0jCWCIulzjIwZCdEcrwwdBclsMy/rKsAxI6DteU6ppixLzsE7xxmoQudC+MR
         KtYM5SqnvjKcfZtNqmBjtsy6rPlKvlfFc+cY8HyIvs1RY1LzFVzKtK18Ru1Lr7hixwCO
         hJvEcJD3+mCG7KYUYmBEkDgkhJHeZT3y8Bxw+oF5MJZ702rSOD7P2yQGWtvPaktypUq1
         IcrEmTEUCW4BcKL1NNEAMtq1otAWfFMbNOlkHrh57tPxQZqh5kvPz24mXji0IZUeWQkO
         3l4x3n9/cXRaqrufibSlGMRGP//PIj/U57DBctJLt5gi6rG5zav0w5+30Oe7gZDt7jqu
         T4tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798094412; x=1798699212;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tZzpTawFEhOw71gIKnhTIvcyE8+luILhc2qa0iP4cRM=;
        b=PJVUK87BFVJSJuXFY4xP+TAb5Ln5Ylexd9qPpG56z2ajeS7aoIUjxuDlzVsFGZJBaF
         nnIrtNPbNVhsflKflD32HLaTzmKb0/saYb0twcK9g3NSbkqCYHW2WMhCc7dLNkauAQAN
         UhwDFjDslwzic4QvovwMIfolttUtZ11iCXBql25Yv3xCTk9vBuFCI9EnzgHWmrQMdrTV
         /8cpwYSLtxSGvC3wITz40o4tWlZ78l9XDjR690mOhHo2YnDQLMJhusMv2oOfZvTSIzp5
         B5BEoj83KdZs0bPddXVWl2jZsc55T0XjocNFzJzvUcm4rm/h/z4P1KmF8+3Iqm8gKf+J
         ITmQ==
X-Forwarded-Encrypted: i=1; AL+hErHqWvrejUEAy4O723+Nfv/Kgmg5zGEDY/XOR7VzGTOG6SpW7g/1J0u0Tt/iAlg+60UkzNIKzlQqMqLN@vger.kernel.org
X-Gm-Message-State: AB4q+uHwh0/O50oLp6SBvR3dwz8r1B+IsnPxVxkijpwcGp5hZKy9PynV
	ELIWfdoXvSVKUP9/dGd+fdTwi5hj0VORBCsxdBala9hWTWAEL8MPa6ZJGIe2KyvWmOs=
X-Gm-Gg: AZFdTZci56EIzNkOhJuwxkijtNlqX9w9jxxePe9ODd+j06ElGBI33qxDAfFmGkjowGI
	0c1qeWjQN6Li6aIuD82iTPca3+L7ASUdQY6Z4O/VN4zrpVmR8P5WGI2YIdQ0O8WHO7TBUyv9l6O
	unCeH9MJMaAtrK++x/VpTOduOKWTDc0EIzqo8eIZMRMj/ZCDXGDRLnFs4AEab7yWdBwW5nImPxg
	OZ5KKA6AJlb0S2QceccHneTFc/w9wHp6Ciergys57m9dLLVbqc4dHIDRlccHnld80YICKgu6E+F
	tCeTSdVY62IeT/tU1xxzyGxvxB29/3h5QZ90GzQvpkv/5f2Tpll1lQMxAk4FPnfW3HoEl/GERGC
	/hv9X7kTbUHzIwRnCB70HSfLDGH6j12nU7AQ/LPprnYnEeqEEomhIjL/KCXH0tAzRAItEVeYiVF
	YyiMzWmuQibQiQZaE+QmwbtTxQ3k1BEdCXhvX1+Al4cmoG0CQ2/8GYwDQ0J5jmAV41WR82moit1
	9new2yJr4VLconsnO9ocnptFB+PrzUiAcg+JeUpDTuMQRJ5U/Srvds8sY99KVJ9JczDJJd9oj9C
	Lm+etOMRnqCiJyEQxq3vIQ50iZO70pcKHCeD73L9NtnbU0ax/9zt7QXnTHc/07pqkgH3ka7FH84
	YV3oz9L2svYTgdcDB90KKQw==
X-Received: by 2002:a05:7300:8196:b0:38a:5525:9f9b with SMTP id 5a478bee46e88-38b278cf02cmr11189686eec.20.1798094411985;
        Wed, 23 Dec 2026 22:40:11 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337c55sm48340787eec.10.2026.12.23.22.40.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:40:11 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Hungyu Lin <dennylin0707@gmail.com>,
	Yonghun Shin <choam2426@78researchlab.com>
Subject: [PATCH v4 0/2] ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse
Date: Thu, 24 Dec 2026 15:39:56 +0900
Message-ID: <20261224063958.52043-1-choam2426@78researchlab.com>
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
zeroes, also through a handle without FILE_WRITE_DATA. 2/2 adds an
access check for that. 1/2 keeps the file position that clients see
in struct ksmbd_file, so that looking up the holes does not move it
and a refused request cannot leave it at a hole.

Changes in v4:
- 1/2 no longer opens a second struct file to look up the holes. The
  review of v3 1/2 found five problems with that open: it ran before
  override_creds() (High), a read-only open can fail for a write-only
  handle or on remote file systems, reopening has side effects on NFS
  and FUSE, it raises fanotify permission events, and every request
  queued a deferred fput(). None of them applies any more, since v4
  opens nothing. Instead, as Sashiko suggested for v2 and v3, ksmbd
  keeps the position of a handle in struct ksmbd_file and leaves f_pos
  to the VFS. This also covers FSCTL_QUERY_ALLOCATED_RANGES.
- 2/2 is unchanged apart from the context; the review found no issues.
- Rebased on ksmbd-for-next be8a00e8dd1c and tested there.

v3: https://lore.kernel.org/linux-cifs/20261224012020.792-1-choam2426@78researchlab.com/
Reviews of v3:
https://lore.kernel.org/linux-cifs/sashiko-outbox-286718@kernel.org/
https://lore.kernel.org/linux-cifs/sashiko-outbox-286719@kernel.org/

The tests are listed below the --- line of each patch.

Yonghun Shin (2):
  ksmbd: keep the file position of a handle out of f_pos
  ksmbd: require FILE_WRITE_DATA to fill holes when clearing sparse

 fs/smb/server/smb2pdu.c   |  8 +++++---
 fs/smb/server/vfs.c       | 28 +++++++++++++++++++++-------
 fs/smb/server/vfs_cache.h |  5 +++++
 3 files changed, 31 insertions(+), 10 deletions(-)


base-commit: be8a00e8dd1c0891210bb01d1b2f2ae626e52571
-- 
2.47.3

