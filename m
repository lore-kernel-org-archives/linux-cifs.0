Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572383;
	b=zEjJar+X2wOGfUgMQ0YnwmKFVBFu3osiDPwCZsd6et6NXCVAfjO4lQkZiLm5xgswe73G
	 nPkVwfgxfGOhK90odEEDaZUDT2Qi3Le4q5lfoBiKo7jKepe0F1E3QgJMzlOSJ9DNlhy5Q
	 FU6hHNBp6otSwQMws5e/30tcBOkatvKh3McCk357E8BUrGWt5vGQg8CX5mulYHXac/Ds1
	 KBdwGCk20SsySjzzpq3qdamkubLza48Xtgk1a/gtN0MOqwGjTny5iLw+ACZtr0qm9wwn4
	 95uwolpCx3iFgQ6LqkG/pFBIhYXYrl9DntpGMZOpVSznWTt17gbbObG/Oc+4q3Ko9eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q2syUk27bw0Iqh2zByKANcvWmaWuWOA+76JnxQmab24=;
	b=Uoj4ClXwweSGlit+e3p40JVCov7JjqPp2j41Mqk1JEpY8wFHkXJj2RMIdXYuiUlTaDa0
	 Wp/ogaUSjtr8L8UQEEYk3FusIcg9EWftafmoY06bU0I/EVNpwJpwhGbBHMXv84GJsMCa0
	 lNZugnayqFBkjI15y5YTSUzqg6xNQSGL/9V3b7iPJJetELE+RDxW1pP7SUxbhZ4W77pa3
	 z7fKXDDfYbtQH/qutiSySUFVwRt0KnTmYnVRplodIgt1juczCh44arrMwSipvDgpMFGr0
	 NqzGzsTrRcdwGEjzax293WRvnflVz1+5p6LiFbAOuEmcNt4JQi4x/B/LnVmluSIiUcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Fgb38Mc;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86636606A31F
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 15:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86636606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0Fgb38Mc
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-15901d262aeso43679c88.1
        for <linux-cifs@vger.kernel.org>; Sun, 06 Dec 2026 07:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572382; x=1797177182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q2syUk27bw0Iqh2zByKANcvWmaWuWOA+76JnxQmab24=;
        b=0Fgb38Mc8UtkJmOBWrb8LcISdL88pDTADr0OiR11bPWk5LP35q++8LX8exR+AJH+aO
         C2k0rGM61okJ2BkfcW+785drBtUligcZXwmKLlpgJDxlauDo6M5Cx9jrmye6bI60DZ8O
         gzK8qlL9xbzNminxgwCpm3EqqUBOJAT+XrsC6EshiCSABUSjtDHXwuP7NONlMMXmWBOB
         jn4LLEmze39YzyETKisO0SLt4P7yjDxX5Sp4+o9y5SSobOiWpNJb+KHOr6v5mvf6YKxJ
         0a5NT65/xzTrI3rwOrpN2UNFxZUkB5UziHMl2W3Gpnnugdtgj87XESAMY3J4JMgy15Cz
         Yc4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572382; x=1797177182;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q2syUk27bw0Iqh2zByKANcvWmaWuWOA+76JnxQmab24=;
        b=MpWd/eyc+yvP4us72BzM2RIqtvGJdmGcIwWNYi/dLKrNuzhke+0s3V/PC3hE9/wDak
         WA0MIyFw5Lu9FRreF6CSczuKk/A2H9S5k1wWFAQRMgFkc0qDqnsE8OC1qEYumu9CNkvF
         Gz6TEMZz8pQ4/NIv5M9YoIjg2KwxiEmSuM/b9qQq28zcSjLrNC1Cz7xEVZ/9Aqgze2/Z
         iu7OlHUft4e5dlJ68m2QmBVXRBojBG/OlBY4MXBql5FXquHGzQdDJ6PvybkymUZGiTz/
         tKR6GEdmTffQbktHma4QSCBCP3gLWvX2L7MBIww+njz7/LICi8AAbcaUlN2lZM8guQde
         pfxw==
X-Forwarded-Encrypted: i=1; AL+hErFLGTviF0PAlXXE9bCA+dq8ElRS4rRJWSpwtIwvCi510KGd7e9omlipn3UWDP0c5pm3KtZJj7Tu61A4@vger.kernel.org
X-Gm-Message-State: APuU4Z+v1TsQy3HuawNpFHGDNIEfTvQIPbcNvt/gdzZjaKFw9Gf+W6Hh
	P28FJ2hrVnnCfQhx49/dZdP5BNiORHEYiJRLxdAK2kKwboP5TuAw6GvL
X-Gm-Gg: AZFdTZfIPvfkhpCA3z6CmVPYoOJDOfBpY/743JCwINd+gPfoqObVGWFjK3A3YWfcZHi
	sPVgjF432PA+MKJ3yq6iMrWhYFZ8Kd1N/286ciJ96E0CoW9xzu69tyqyVMybnu0UcgP8UHyslpr
	ocvBSzsrkFN1876bHow8SGCWj6zbHP4PyYDYqFMbc5BwLaeuSpyd2tsnq/WEt4iopVU9lHdqtmF
	1CZ4kGM4oNtbfdwqWhHCvajlkCjj9apHY2PWFAsXJ+n6Z6dPp7iZiBzyUCo+51mqNspixCvmDkP
	0a+1bqjGZ4ivS1UkMAXACH9MA8e7062T5Cy5EgnwV2TeQpedtNJXIeL+DwISynQUSz+wXV1B54U
	nH3eNID+WUoiyrBgrB0V0KBoQ1TOeVLeXa4EXYZY+E/CSFTIhM6bSZcplLG3q3DZRkZ7AJR2v9f
	zEcuztEP467Vm9zXbx8Q2w7SNHNAGpsCXiCiXfiKTlIHJhudCsIoRm9dCao4tv9Xcn3Es4Vc0AR
	jQN13vkIEj8MeqF1Qtd1wfktV6KUpLXeZxD2NiY0zByU5l7JFS+YX5Wb/zgXH4AETk9A2FgbG7O
	YIJnBh83YQznSWyx5jBl877HDHD2mnuPAa9seivVssQOP68JDS47VrG7ZmlXH6wu35mDBncdxcP
	vlRPaP9kBM5gsIDYttU/ikevCB/bGJehYWSEu126R
X-Received: by 2002:a05:7022:286:10b0:1b2:42db:8a5d with SMTP id a92af1059eb24-1b5d70c728amr6643217c88.3.1796572382234;
        Sun, 06 Dec 2026 07:53:02 -0800 (PST)
Received: from localhost.localdomain ([76.33.234.50])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm26652715c88.2.2026.12.06.07.53.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 07:53:01 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	hyc.lee@gmail.com,
	lsahlber@redhat.com,
	icb@fastmail.org,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v4 0/2] ksmbd: refuse to overwrite append-only files
Date: Sun,  6 Dec 2026 15:52:52 +0000
Message-ID: <20261206155254.47001-1-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Patch 2 is the append-only fix that was posted as a single patch up to
v3. Patch 1 is new.

Patch 1 fixes a MAXIMUM_ALLOWED open that gets FILE_EXECUTE for a file
the user may execute but not read. The handle is opened O_RDONLY without
a permission check and a READ on it returns the data. It was found while
looking at the case reported for v3 of patch 2. The two patches do not
depend on each other.

Changes in v4:
- New patch 1.
- Patch 2 drops FILE_EXECUTE together with the write rights of a
  MAXIMUM_ALLOWED open that has no read access. The details are in the
  patch.

v3: https://lore.kernel.org/linux-cifs/20261204211104.93304-1-dennylin0707@gmail.com/

Hungyu Lin (2):
  ksmbd: require read permission for FILE_EXECUTE in maximal access
  ksmbd: refuse to open an append-only file for writing without O_APPEND

 fs/smb/server/smb2pdu.c | 28 ++++++++++++++++++++++++++++
 fs/smb/server/vfs.c     |  3 ++-
 2 files changed, 30 insertions(+), 1 deletion(-)

-- 
2.43.0

