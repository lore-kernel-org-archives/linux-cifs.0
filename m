Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480783;
	b=uDWnO4l2bSGQ6JViVtYmLbgd4Y9xzdvGAN36kl/OFWuciluY4tQffauQ5wuWGifgpqlM
	 L/wANhcVQuUMjjkxRKMK09ji22lzPyIr/V00Dn1brFINV6OnmCEH+eUyNPrFamkpKBZh+
	 BRI/UfKP0raBkdZZv6eNTxn1AkJIm9BvQnL6XfsowTp5nYlTe8M3Ay82tvOfLH2QLkVRV
	 YAJPtkh3WeFjYYVKFDDW0inFf1yxzecAkFZVfuNrUFDxOOwJmte9sSeeAFZ64JfEI44Fm
	 06rWnzhSmmUaGZRJ79qGIb0RVxoyLLsdkgz3ZBQgww5/Nk5M/XMKwkIAcjELca4HkAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480783;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p4MXL84s0837PBX0W6/7+/qJuIBSFpc9CfCmizhqC5Q=;
	b=uazABYHHct/t2f95KKsRE4Ir3sR65wbbP8JSsJHldwTSpxZsjJwW4JkniINSu4e5DtRo
	 mRshLK+KbXDiWv5p45ujWSg/0cP0zNKUth2sozq7NIo8I0R25tCschMtyDWQUJ8zDkJ5k
	 dfLBd13uW87BXJdVzKQx6vQffW8msHs8bW5xhnuJZoUojU3No8BhEbaKm4Mwd5jPiCCf/
	 prJTljJcSABen59NxVx3KBgvhhvV5WhSwGwPR02xzjTn413xzw6JOCmewuG6KbasedAre
	 n63YURqsy99yVOOdqg5SV2za2pkc2JNdszqKdoAgiO9/vLhlIIOV8vndcj2klDU+HNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYMrvsHW;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908ED606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 17:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZYMrvsHW
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdc46187d0so37988425e9.3
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 09:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798480782; x=1799085582; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p4MXL84s0837PBX0W6/7+/qJuIBSFpc9CfCmizhqC5Q=;
        b=ZYMrvsHWJs5tCdGBoi5diY/A9TyzS/n/TMlQrCHuDZbjNnVMnL5grWQrbiG3eVbimm
         sQgtf5Ul1jQoQ4j3gZ8oHycdXgaOWV9t8euG+jw0FYhsTu2nfECAQviV2AaoRbrRx0j8
         i+upvzITKuWTcYbwmBXtQ3cWYBcGWiIHh3okbXB799yIRS4o8eOQtlv7jHYttmPQWkVO
         lSnjOWjS2dVnA7ng/kuJtTC7uzpxvzhw/4yy9HSXDlNYgp6u4UKmATUk4kbiLlKLziHa
         cVzNGhL3ZiQ2GOb9TsuPyVDS7BbXUdj83yAnoyPuVRpisrCXX56N92bJbOhPaGXOUCNd
         W1Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480782; x=1799085582;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p4MXL84s0837PBX0W6/7+/qJuIBSFpc9CfCmizhqC5Q=;
        b=vfmDO76hjI6SfNUwAuZefgO/FSZYNFL8gxcs8PHPsQb1DnwjNh6HIw2EkxdzbZeUlk
         CaatgaZhvpqf/Y+xiGt++SKfPLsX9KdYPV5NT71nJtk4yjC1aJOzgmOSJEDONLM6zrsA
         NBU7H0f10JSoatiYAWuQEBNLxypYYNlI0qtFhPTI9LqIR/EIsrGJWpi0bmfFpoNpQ+Rp
         pOzJjr+0natRG3yuQPVLJQzdN38bNJ349thL8iL2gZSxzqz3zSfZiYCEPaef4hX8rnVf
         0hwIvWiFET7i1haxM+WhWZAVTNbmJq6lr70Ok4SDgfO9ZiYVnkTQmmHsoI53HzhbZ+ZO
         7cCw==
X-Forwarded-Encrypted: i=1; AL+hErHMVXdLYd/Gsn6/wvrZAoCWVUsSLAF5yj2Ea17d5hPAlPQzNZ+bp4Ttm5U2bsMv20cmy3i0y0e4CKiD@vger.kernel.org
X-Gm-Message-State: AB4q+uFdPXQfGpMWlP4VpW8sN38QVabudyMYyh2epcE7ONzQ6g+A/Qtf
	U69LrAsewEYlrN/kWIU42fMZoff3pcYwWY4VgxPCc0ysYLg8cwgty2dd
X-Gm-Gg: AZFdTZf2sbvyj4PLGebP8vX+lliKb37gBYAiR1jJegHUtmjOaoh7rRQcPG0s1ewtkxJ
	sUDiy6EMYhQ/fVXIH3usSj8HK/xhBz3TYu3eFycJzwYTkWIkwS9k6KR+rwejQ1RbxTHEu2Vy5Ux
	JlXarMUnwMcz+WgAcznnEvBt0VgqmGgmy/JA2U0yojhF/EikYhHNTLCtcTdsqrPqc7YsZ2LkYrW
	OuutcXrz1+jr0DQEfIcWbUNegSPtGNUqKruez2dYQ9GJa5C11XSbOfviuJHIXD8FYNKsjnLA7kr
	KYfRYOFFvh6FgItUvpEyClIr665Fs58BVKITOP8sL4b8rdXs8lm1rU/kOJRgoxKPwyLib8on0Sr
	uu9rD9rWPvYVvew3nzr1orAbasotWK41FHLGF5qF+7TvRd/bJxapSX8nKSoYSxiRUzfU4aRyV4j
	ValVxqFpiyYontluy5j0ACX2uNPHGpXe7Hted+SFrAj4/gdZeqO6FhYKVlZyas23peWnf3VL+zl
	8ge1Z2VrI8QSWVYuzcf3p+d+H6f4qRYg1LG9ddH0H/ekS9nJTgwS8dVsP3aMT8qSiewfNNiqObb
	K3/jUZpciOD1iC48ZyahjP5PcTHoe1tCXV631oeE/D19d5xScZnuTBbsbuFL2cb73oqJEvMsXob
	vtW0+ePs41p4LJKl0cAfoSpwbyPDBSBh/OfSwZry3cUKwxtPTIDagBQx37TvnPunI6VI/+l5y1w
	==
X-Received: by 2002:a05:600c:4ed3:b0:4bd:b775:74eb with SMTP id 5b1f17b1804b1-4bdcf8b89fdmr344935325e9.29.1798480781827;
        Mon, 28 Dec 2026 09:59:41 -0800 (PST)
Received: from blackwall.tailbdbaf1.ts.net (185-73-105-58.static.wolfnet.cz. [185.73.105.58])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm494122595e9.2.2026.12.28.09.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:59:41 -0800 (PST)
From: Vladislav Lesnichenko <lesnichenko.study@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Subject: [PATCH 0/3] smb: client: fix ways around the permission check of chmod()
Date: Mon, 28 Dec 2026 17:59:05 +0000
Message-ID: <20261228175908.462730-1-lesnichenko.study@gmail.com>
X-Mailer: git-send-email 2.56.1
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

On a mount with modefromsid the client stores the mode of a file in its
DACL, with the setuid and setgid bits, and trusts it when it reads it back.
Without uid= and without a mapping for the owner, all files belong to the
user who mounted, normally root. chmod() by an ordinary user is refused
there, but not every other way to change the mode is:

 - setxattr() of the security descriptor has no permission check (patch 1)
 - FICLONE doesn't clear the bits, unlike write() and copy_file_range()
   (patch 2)
 - the bits are sent to the server when a file is created (patch 3)

So a user who can create files on such a mount can get a setuid file that
belongs to somebody else, normally root, and run it with those privileges.
A mount done by root is not nosuid by default. Each patch can be applied
without the others.

Patch 1 matters for other mounts as well, if the account of the mount may
change the DACL: with cifsacl or modefromsid a user could get access to
files of others, and with default options change the DACL on the server.

The setuid part was seen on a79543c10b20 with Windows Server 2025 and with
ksmbd (acl_xattr set for the share) as the server. With Windows only patch
1 matters for it, as FICLONE isn't supported on the shares that I tested.
The Samba shares that I tested didn't return the mode ACE, so only the
other effects of patch 1 were seen there.

"ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection" in
ksmbd-for-next doesn't change this. It keeps the ACCESS_DENIED mode ACEs
that modefromsid uses.

xfstests on ksmbd with reflink: generic/673 (reflink clears setuid) fails
with modefromsid without this series and passes with it. Of the tests that
I selected, mostly for clones, 86 run with modefromsid, 21 with cifsacl, 26
with default options and 9 with posix. No other result changed in a way
that repeats.

I will send the reproducers to the maintainers privately.

Vladislav Lesnichenko (3):
  smb: client: require ownership to set security descriptor xattrs
  smb: client: clear setuid and setgid on FICLONE
  smb: client: drop setuid and setgid when creating files

 fs/smb/client/xattr.c  |   15 +++++++++++++++
 fs/smb/client/cifsfs.c |   17 ++++++++++++++---
 fs/smb/client/dir.c    |    9 +++++++++
 3 files changed, 38 insertions(+), 3 deletions(-)

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
