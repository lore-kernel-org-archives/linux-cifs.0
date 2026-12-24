Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798080308;
	b=0YRvSqyRLEtm5LCsuc7WyKUY+DRgYqM3DWpQ6UZ9uuhYvRmciQBVIY/Gfx3IZZcx7JHR
	 iVH0PY9grxwOUCMmKZv5aND19/4vZx1XluAtadujvQQDcDxTzqPujKtAZF0EqEUQEFt++
	 5XZCP/K4UnBqh3+O2glDezWtXLK3wHe64reoqRGSmxd8AmkHGtN74C6ULyFJyg3yu/3nP
	 kC9JaBstfdAlZ5gIBIVdaTpcSyf4qx1K0pVCGuylOENV0LlJVru8AXVKoHu6msAEL2KNi
	 NlvtswMvkFtP0cllzKCKQu/qOFkp6b49tWKeQ/MiJ1lU1umTRyAhldpmxqdnSgaW95A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798080308;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2PQ8tfHjs10Uue/sM9EpMrGVVm/OFx6fU5CrSuoTMA0=;
	b=PBVx4LYx74NMVKQtjGMrGoX+gvY+jiFMJcEtstoWvnKc04Jzvqu4sx56W6w/GVPNs4bs
	 /I+7hz8lRqWlUpHGORDuzx2HpDLkWacjNLMBbGqTYXIRAm9+Rcr0yaa4XQHi7pq/O5WvP
	 r6jWyzcKyd8qfzNMjzuFfR8EtM8SiL04Rf1ZhjwvNDlDFJ7nvHXYlGciGwq/F6WdIEqet
	 LDpJdRNi6A5HEMTtoxlYzWJpap7iDbeDaxAz55ZT8v6VZf9NFs00vw4QSxRX8xpDRXuyf
	 yVcVlyI9Wp1Cv1tYqCTotLBWQk5mYJTcqGmiQieRfrgLUbnPGCJLDm6NC/dKLC6zRkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDw+g697;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F362606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:45:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F362606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mDw+g697
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1102820a12.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 18:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798080307; x=1798685107; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2PQ8tfHjs10Uue/sM9EpMrGVVm/OFx6fU5CrSuoTMA0=;
        b=mDw+g697qJB2jYfUthkBy91NSAcYF4G0bQNUFNgtRMASJPCJHkSRc3fhpno4mV6Lnb
         r8UK0FkBEADsAN+mf7VQpa4VvRrt2J0mWAGoBK/nqStYyHptpzjjTfceeiauNqoH4Gbk
         MlJp3lSz+G9lqBo8ulll5MltQX3fRZshATPqMUJoh875uUB4LbYJjbypdHxI/hNP7bZI
         SFZdZvQkULJgkt4mAUVe5ycXNsyDmMCYz4yU8pngWDCWKF80y5nhV67lFM07fLASnzAZ
         qsV6rMv9KfKNv4vSqbO6uk7884WJMIsoIK7e7c+ceUBT37OHAPy3UnKT1u6sEyvMg3EX
         NXHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798080307; x=1798685107;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2PQ8tfHjs10Uue/sM9EpMrGVVm/OFx6fU5CrSuoTMA0=;
        b=UyCPfOg2Xl99VmRAhGHbcrV2uvBZiDWi1fBQjY9i8HN5D9Cp3zUI6BQS3uhTcUxTan
         KclIkP8UT0OLMRYjXUynZboxKufSNaUA5uVVD0XqwIIxfaClXeDKj+BSZczDdZgimr5e
         /35zrnnuoQ7FeRZ/QxV8/LpM9AHXATrmwt3CGMBSUPgV5SqletSPZPa8NXx2QAuwgjCN
         R7afd4q/taRY5p318EhsXQSyZzzFcukYtc6y05TrNfLb43w6uFCRf7Upn+iNHKJZh/JI
         NUOhippNMPbGp4Cc2Dh962hL1gMya3qN1CpOAPODkWK7LmvmpwzrwJPJO4RoGGTOTPef
         TfQQ==
X-Forwarded-Encrypted: i=1; AL+hErGK6aNr2xObQXuVmGC/MJ5EH1zQFyXlz5o6Pe3jtEoO7tViwoaluHMuKRYTDfsWJ15uzlMPZTLQ0q2H@vger.kernel.org
X-Gm-Message-State: AB4q+uHO/qLZhGHESAJdAlEoZ9JzgTJQKkswH0I+LNc3m8VP0XPjX6Qa
	8WzmN+m4bdEHY1H7MTdPG2MIpBamtuu3KgV1BYT9d3aMmgIN1rpSaBNk63ZPHRR0
X-Gm-Gg: AZFdTZetL8cor/AkJ0P8B9pBhDR/X4lQTiY15SE4A+Dy7lvE2H3avgQ0H7n+v7l75Pd
	h62XDjXN4bQhxmR0HizRvh1L3m8isdpBMEs5UhQAIq8zc3J8/fdqte4Vwu+gHDPVHYZW+01YGkV
	7oD71LlAiAZCs4bEzNp2M9f7wFllXttjW/M5vHutO1e6zlJkWOjfqXbYZfPOuKifN9AEH+jbjWz
	MItOrw/Xmpa88rBaLv1Lod8FrGuQ1q0Q+UKscGDm6nSQeYhfO5VYssfa9QSr+VE9HbXARO3C3K4
	vF9wKVwRzSkXujPr2RmPsHgZk6cPULaS1piyg/UqqWrxPF2yDT5AYhqgMHjgsN3Ivd3AF6H6O1G
	NsEg5F3gNOfSAh06S9I1LNEQonJxbEHO2UlPeH8BKitmrZgNvVRW68/uNz/SXOmGglj/XOfhrf8
	n5RabYpaPwhqTFOXzACeGAys7bmEo61A8BPEp+4IPcPREn38KJzddyMVxATglHII4ObsRL4j9nD
	kM+gdZQ44/NOElldYRP6PlTgeEEcvkDSvoEjiWL225eCGokxZveXAoD4cbbRKxziZI8TG221Jip
	Diocy5enLoCKE9ukKmUKVzFxz7mcwX98b564cAg7ynIiRilAqiIhVvmdv6HyHfZPcJEOH7eEwxZ
	5mW8kjC276UlQw7o1/HjIfS/b4OtMkU3fkOsTnu3qP4nPFeRkbfLmJow=
X-Received: by 2002:a17:90b:2b4f:b0:3bb:719a:c088 with SMTP id 98e67ed59e1d1-3bbbb7d4b43mr5269384a91.40.1798080306899;
        Wed, 23 Dec 2026 18:45:06 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc08e62bd5sm1220296a91.9.2026.12.23.18.45.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:45:06 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v15 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 11:44:56 +0900
Message-ID: <20261224024457.515-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221051409.1009-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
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

v15:
 - Apply owner/group via notify_change() first, then return -ENOENT
   so smb2_open() runs smb_inherit_dacl() and creates security.NTACL.
   This preserves both client-supplied ownership and parent DACL
   inheritance when stripping empties the DACL (Sashiko).
 - The same logic covers CREATE SDs whose DACL was originally absent
   (DACL_PRESENT clear): previously set_info_sec() removed POSIX ACL
   xattrs unconditionally in that case; now it skips removal and
   returns -ENOENT for inheritance, which is the correct behavior.

v13-v14:
 - Incremental fixes for the -ENOENT vs skip trade-off.

v12:
 - Added early -ENOENT return before ksmbd_vfs_remove_acl_xattrs()
   when stripping empties the DACL (Namjae, Sashiko).

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7.

v9:
 - Replaced posix_open parameter with strip_nfs_mode (Namjae).

v8:
 - Reverted to original ACE-matching criteria.

v3-v7:
 - Iterative fixes for parse_dacl() and set_info_sec().

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 74 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 69 insertions(+), 15 deletions(-)

--
2.53.0
