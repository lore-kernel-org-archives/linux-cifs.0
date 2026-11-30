Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062326;
	b=W/O7KM0Sj74v4rPw86O4h0YZ+Ao77TqZNFd8EbgiST8P3O4Z/EYTVkvN6LMeRImUQWKu
	 2bptP6zZZFgrcpoU+pIk0Q8gjse7iD4eeghl+2Z3CulvMMmwZ3Mf/g5udoW7dTAdKYMvl
	 dojqpM6E46OQCW41MZjCUz6oAt7vnMHihTqMl6EaBU60u6Z7CudtrlkiUp8kwe28jgSAo
	 0kvoiIl2k7CY6MJytig9sYwcPKTT7WM2blVE8V4xQVddTJ+g+mAkC0auNgCvM4VK8cSEN
	 6udOkh/p57LFZTTvYimPekk76V0v29Hyb4WmFepW7UXDqFfeba4oojI5ZKvw1EU6pCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+kZnpiTRQU8fEyaLz6XotHSaOpd8z5OQKShvTySDt+c=;
	b=oAnuFN4TTFh/OkB90qOpD6bII/Qsm3ePiupu/UXZ1zDqsv4LOg8wqnkjigmfwq6z7GAH
	 kNuiQ5qR8HqyVwysp6kK9g6R3GDf4ipK/Mq3aGpHCodn+dU4FrTvpsmiNM8mex5XTjXZP
	 6C1ehgEEdNPzAHdbvXEL76uhdkOFo6+04cdJ8yng6+f6B4QTU24OO+5OIk4LBZ4ROb3h4
	 z6NuQ3O/zfWpCK3+np+N87GV9B6WYXGLTq7VNqFS3JlBu6EQW9NfUcOpnMysJHa0TmgUH
	 zi5OnZEIU4RzVw+KFNasMRp+z/G7QTK8famFRc12j9TlNYwcgjI5Fpv0y3OT9WWlPaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="AxLikw3/";
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B8F606A339
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 18:12:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78B8F606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AxLikw3/
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b413997581so7481060a91.2
        for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 10:12:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796062326; x=1796667126; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+kZnpiTRQU8fEyaLz6XotHSaOpd8z5OQKShvTySDt+c=;
        b=AxLikw3/pTLQv/cIKi2ZTtOE2gPgp+tgit9HXLkqD+Or20O1M9R1vvbuUT+GyXjBm5
         W959conRuhdXoI3BX6qDTAhzrtWEdYZoBmPE3zbJWnaidFnRKmK70EcU/8aJS96RChcB
         y4mP+a7Ck52JD0GKlUd/1n536eTltJPpBgp7N2WCuiPojMv/kscD6t+xW0yHe0yswOi7
         vGVY3EHmX4BgjL0GnAaH04cam5M3oyKaFFnsGp0Ksxk4/1sl+lYRynlrpIoyk0uxzGB1
         yZW+oy94oIUwy7F6YaV9eyxr/EGovljMilF0QYfy8iyhTv3tkMAAtuS9PLbY3OXBcVWA
         wOhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062326; x=1796667126;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+kZnpiTRQU8fEyaLz6XotHSaOpd8z5OQKShvTySDt+c=;
        b=JZaF2FdZDS2qIix9aSBzml1sXWqbNMfU0FwVCSXHbmthFv9lmTmw62/DBUCQ061pHe
         ZuU3pQr6NZiBz0uRcK0+jP7C/jKfxXxAv9rdR7VJgkTwaYyq5yOewuYajQWVOgg12R/E
         U0mRnx/9KJskfq2G1Dmu12wcpouJpqrVNS0NeguC74VqlvVFdnNPaApknbC/bL8P8CZt
         yHtXD9WkBhQeqlzFDfXzmoI4Q806TCN2GXH9En7uzdNbTGi/oI9wke0sEhTUzsUrPafu
         AigqYKW6UFgSt32jieboeXrVhOSleEleDRTMrfUCpsjzQ10we4FbGYJCYWcgB6eDlCKq
         ps1Q==
X-Forwarded-Encrypted: i=1; AL+hErEXidWH3w292TFSNsFuzJyJ9HR1kPrPjdClbSrgdR+IgA0xCCieVTrtRu1++NvlTwCDTAtw6QHTtoyQ@vger.kernel.org
X-Gm-Message-State: APuU4Z+Ln6IYWjd239mjUFpX5O5D5a7mOrp3gDuytqrLffgbIdJPrTTg
	95SWOT0MD+eNfL4DilioPsyGkXBciuiBPxCtwpAfCs9PSeICUzjNJx8Y
X-Gm-Gg: AZFdTZcpib9kZ9kLqoXnIDiwm1845VZvC5cGHmcptv2AefNikBgu+Y4eCCqkB6AqG5K
	YyFJdKS2vbYFMm0WaR2W+e8rqHf0CQscUsXhPBbfiMFkIqNP7QSiiw/Iuby6ond2CdVOUKJsJ0d
	Ki/Zvo3JdvgaV95rzLoe39quqwa51bOEvS2FAONt6H/zKhA7PWukvDqQHBYjM9Yg4iyg7khWT25
	VsTadnvDZimBFTgkbf6/CdMNSWHNuhvW+4Ly8iovSSeZmqowH0lxhC7Ahk6O4bQHMUndHN53j5B
	TvTdBPk77Vve7peeqv6lu6bs1JGBqkE9YHHO3lsWB/TxBfjm68B4cVxfHeVI2mz+Z89Ftk25m64
	o89uEMowh6qHDfq3mR+va27m47ldDAYZz+D0nAzBQO+gFaWv2SvIguDoiuPIbFiNqwn+QtZmDtb
	jpMyc3/WCbi/g+XdWGmmE4qmx4xcwteuf9Y3/6y82w5QypT5tsD5M/wLLes4mdnxM+B+h2tw0Hk
	/kNztKvTuIkaFSGbbdDlkdcpupwV4LSdLmaIgmTFV/jQv/xX8NLDDZPLULT4Gld/Cqtn4tDcflU
	MyGarHurTWJdUEQgeBIUU0Hg4jEICgqJFPJ4DuyNpUP0N5xJOY3DIVrP2fBB7OcH4+ozeYcS797
	yZmSIFTnLb+e3AlenZEomgmYg+i0o8buF68RHLE0aWK/fouRigDzGDm1m958HN96/oAncbo1lU/
	oXyUbjArerejThhdffrx4QNzwESAHmH3CPIx9/xNHI
X-Received: by 2002:a17:90b:57cc:b0:3b4:f23:43f8 with SMTP id 98e67ed59e1d1-3b41c908fa4mr30757804a91.20.1796062325483;
        Mon, 30 Nov 2026 10:12:05 -0800 (PST)
Received: from sid-dev-env.cgrhrlrrq2nuffriizdlnb1x4b.xx.internal.cloudapp.net ([4.155.54.158])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b3c71192sm37919254a91.5.2026.11.30.10.12.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:12:05 -0800 (PST)
From: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Allen Pais <apais@microsoft.com>,
	Rachel Menge <rachelmenge@linux.microsoft.com>,
	Hardik Garg <hargar@linux.microsoft.com>,
	Siddharth Chintamaneni <sidchintamaneni@gmail.com>,
	Gillian Laming <glaming@microsoft.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/2] smb: client: fix cached-dir and deferred-close unmount races
Date: Mon, 30 Nov 2026 18:11:57 +0000
Message-ID: <20261130181159.93456-1-sidchintamaneni@gmail.com>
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

While investigating the cifs_kill_sb() unmount busy-dentry race fixed in
"smb: client: fix busy dentry and inode on unmount from late oplock
break" [1], I wrote a static analysis tool with AI assistance to scan
for the same teardown pattern where objects are moved off shared lists
and locks are dropped before their underlying dentry references are
released.

That scan identified two more unmount races in cifs_kill_sb(), both of
which I reproduced in QEMU where cifs_kill_sb() reaches
generic_shutdown_super() while dentries are still in use:

- Patch 1 walks cfids->dying under cfids->cfid_list_lock in
  close_all_cached_dirs(), filters both cfids->entries and cfids->dying
  for dentries belonging to cifs_sb, and holds cifs_sb->outstanding_rreq
  across dput(dentry) in smb2_close_cached_fid() so dentries for dying
  or concurrently closed cached directories are dropped before
  kill_anon_super() runs.
- Patch 2 counts cancelled deferred-close handles in
  cifs_sb->outstanding_rreq while they sit on a local stack list before
  _cifsFileInfo_put() completes in cifs_close_deferred_file(),
  cifs_close_all_deferred_files(), and
  cifs_close_deferred_file_under_dentry().

Changes in v2:
- Patch 1: Filter cfids->entries and cfids->dying in
  close_all_cached_dirs() for dentries belonging to cifs_sb; fix
  function name in commit description.
- Patch 2: Update Fixes: tag to 340cea84f691 ("cifs: open files should
  not hold ref on superblock").

[1] https://lore.kernel.org/all/20261117001733.192399-1-sidchintamaneni@gmail.com/

Siddharth Chintamaneni (2):
  smb: client: drop dentries for dying cached dirs during unmount
  smb: client: fix busy dentry on unmount from cancelled deferred close

 fs/smb/client/cached_dir.c | 35 +++++++++++++++++++++++++++++++++--
 fs/smb/client/misc.c       | 32 +++++++++++++++++++++++++++++---
 2 files changed, 62 insertions(+), 5 deletions(-)

-- 
2.43.0

