Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798414518;
	b=1BgM1VfGDkKRWZ5dj29dIPy3tVSk5Z9Pu2u4xRzW8Y+BxyHDMRiUdHk7z0Nj4omDt7mC
	 GwmR7qR75XHLvyhBAsnRzHC2X05FIZqYiRnj7+Z6NWRzR5aZO88N5RpYAWFEEs77xHcMA
	 qw0+LXcxZb10hB1+42I1uWbIQkgpTe5TA/06kJeo0dFIEUrVVMYzTChPnUUE3lDG3k0tT
	 2B5xgET/eL3eh7nssRorfeYAldu0YsbQNLiejameeU2HiB54MmepIOi9lJ4rC4pKbCucD
	 S+VZO3iBZkGATa2iTVIwiBtJpIFhaI7zVLdmqBJLw/LMfeJI5e6eq1hCw91W2q0ssYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6fhE/1o48ajkiv8EHMeYWFOT5YQavfFEPzZcWGMxuJA=;
	b=nQ6kIlUELwqP6oJZVu2Uz06alew9nW/rcJ2dr+RRageJBN1l8f/3QqxL858H8B8kRK9v
	 O5vSR3sC51D5YzWHyd/8ocTKK/vvzTpHEt19SAUmzG4999sKxQ/ZKmnyQYLQfnFXu/jlv
	 QgJMYN9Q/dPUgOVQM/3s2TahKscARO/B9CFX3o5oEIrqX8Ncn2W2Bs4PDL9S/NkN9pEiv
	 DAtipU432RaCzA0slxdxhR40hfrhG9eTQB+mhkugmRl0pRXohu3x2fb8GPDtJsLrc5I65
	 k7g46JbPTfE/UO5kyhuoA3DhMNeg+O77LmE9KNrzUB/6Gao6e0unSSRWSysM/hEOMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyKejGF7;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9814C606A32A
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 23:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9814C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nyKejGF7
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efcbe2087dso3094690f8f.3
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 15:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798414516; x=1799019316; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fhE/1o48ajkiv8EHMeYWFOT5YQavfFEPzZcWGMxuJA=;
        b=nyKejGF7Njd18k7VQnXtZ6IkbXYnsB8ZyKN03VaWXSMBMgi/rvPuvJbyWQ964/Fm4A
         aXNwt+UkZ0kI+NLnW1ZEGJ+NTPZR/dReSk0y5DQ7deMxyh7rd3Vagx0Z3/5GZaNgZ7CE
         q9K8TX5+kjextIjOq+c4ILEaqifWjldVzDAfvjHzq99nGO69Qt1MqAMNQJ/aCwrK56nU
         rLRCS+Y2Pp1/zpkqzRt0DfAkyyzKRYsN0LG0APO6IqnBp85Sze7/EmAABc+uViwEdS4Y
         zmsbHjrIoLCspdm/0rZ1rCQmvzU79Sppxv+JxLvgVFrgahRfmvLCaKDOkr+WkW/ZBYWh
         d3zw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414516; x=1799019316;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fhE/1o48ajkiv8EHMeYWFOT5YQavfFEPzZcWGMxuJA=;
        b=mcKJnQQv1Ym96m2wNr4Quky1QX3ynzz24Yz5GoL2/GA7xXXUPhr35sMXWA3YiZOCQS
         RrqGIcGUE7cIrPy7TjoiXidr/cI/w4w6QQED941pLGyDvjUJUVb5tYIgjqvP6nznFMGq
         PGIohCDaqLWt/UTKhBeGemXr6Mf+qOUK65MT630mjyYi6CXTviHj9LdIHDeZjZvQwt/Y
         b1ApwQla+JMs/hgPRzpMEjWY/6kDGDSThMVC2wHrqVHlcYkN4qFgkYEBctzYgayWvbG2
         qrUFeaOPLK9k0FfdMjA4dWStydj+6gH1u4rt3fDAkUDBAP4pcm5qBRUQ/HtKoQz70v2z
         unNQ==
X-Forwarded-Encrypted: i=1; AL+hErFsjJadn8t/diTlZBoErkOj8/kBS47TXJ2MZmZbojAzRe3zHNabID6De75zdgJoB4VQ9NHW9PdkN2s+@vger.kernel.org
X-Gm-Message-State: AB4q+uHj6NYqaVBs6STrJTAF1FaT0wPNq0km3jHC3ZFbe73EJFod2cki
	5Tk+ABgTcS5unFTa5rnSYKc4ebx08emBuYWDpD7wM3iAy7shBmjznLvN
X-Gm-Gg: AZFdTZcYmwGRivTEXLcAP9DaJPIDweLdTD5VwRUYcpE7y3bFLy99piM3sxfxKBaOx0V
	2m5CaenF0gU2YXlmfK6LUUsA2S0+4hZmiprV4PrKMn5UldGZC85w3phbSYCXc+qn39cCDPQpntn
	MM6Z7IttY8p5RHkdFzMdIYpxGDsURfEUEVbjhS6H8sNzcKZVUGK++7d4RC1ylG7UssFE3zjBybY
	YgDnH3ZU+wRgiMuzaKbgtydo+DnCXZ1iHWsOQSMw/qTsn4U0PeO3BloI/QbzLKJUssvu8RahkNK
	KBWlU56VQWBas+ZGSEZXUnI10GYvsaMy3VT/zdk3/NXqkuxx2rplUeNO5mrH6KBQIOI0fEBK0vr
	ZsIKj9ULPN3s7eKpev/JsE1HULedxA9gCmItsxJGJlkYLq6riKmpD5FbwkEJ64tm9iWFcaMHhmN
	fq/SDFq0qhu22gEYMl7QyU4QWdN3ZhmBPfNEuzDpGY92x1lmUvI0NUfPsaC8zfcWG+8SZ6gI3Of
	ufR1QXh428/dB6i+bAzvYGP24ATTzvor1WR/vgsj16UCW9ZzhyEQAN6Wf5iuelRqzJr2lPeGnbA
	mUSQnSuFA/83j+vxlnD6x8yA08GtvfKNgPqzZEAinLDjcMaeCX1e3NQMaoTA4ZMOuSM/a06ND1m
	HWA8iRfBicUYmIrfupo3QetnZ7ghS3HtZzQHNDtYro7FAlDyOj2eyx5q+855+ovcr9SgXiQ==
X-Received: by 2002:a05:6000:40cc:b0:4f1:5595:51b6 with SMTP id ffacd0b85a97d-4f15595538amr14373834f8f.31.1798414515965;
        Sun, 27 Dec 2026 15:35:15 -0800 (PST)
Received: from localhost.localdomain (athedsl-4449791.home.otenet.gr. [79.129.213.239])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef02241455sm55309625f8f.23.2026.12.27.15.35.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 15:35:15 -0800 (PST)
From: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
To: pc@manguebit.org,
	linkinjeon@kernel.org
Cc: ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] smb: client: do not reuse another user's handle for a read-only open
Date: Mon, 28 Dec 2026 01:34:52 +0200
Message-ID: <20261227233452.85810-1-mike.michalo@gmail.com>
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

cifs_open() first looks for an open handle of the inode that it can
reuse. For a writable open it passes FIND_FSUID_ONLY, so that on a
multiuser mount only a handle of the same user is taken. For a read-only
open it does not, and any user's handle matches. Before the commit below,
the lookup started from the open files of the caller's own tcon.

On a multiuser mount the server checks access when a file is opened,
with the credentials of the user who opens it. Reusing a handle skips
that check. While one user has a file open, or its close is still
deferred, another user can open it for reading and read it through the
first user's handle, even if the server denies them access.

Pass FIND_FSUID_ONLY for read-only opens too. __find_readable_file()
ignores the flag on mounts that are not multiuser, so nothing changes
there.

Fixes: 40e75e42f49c ("smb: client: fix open handle lookup in cifs_open()")
Cc: stable@vger.kernel.org
Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
---
v2: correct the Fixes tag (reported by the Sashiko review), no code change

 fs/smb/client/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 15183235154..0b23395d625 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -1615,6 +1615,7 @@ int cifs_open(struct inode *inode, struct file *file)
 					      file->f_flags, &cfile);
 	} else {
 		cfile = __find_readable_file(CIFS_I(inode),
+					     FIND_FSUID_ONLY |
 					     FIND_NO_PENDING_DELETE |
 					     FIND_OPEN_FLAGS,
 					     file->f_flags);

base-commit: a7d0bbf322f05eff5c875cec15387adad2821fcd
-- 
2.43.0

