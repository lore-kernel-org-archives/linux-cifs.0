Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797401548;
	b=a+FPA+E8IPAv8BpS2aY5z9dCpg2RHz06vTClhRdFjp6uWqCRWvx9Of9ahaY6INLhtBgJ
	 R9YboutjOfXZuaVtO4/GBBTmJklsmFl/1kRmZhZLvNiImLzVbxJJxlSsQl5Mp81Gs/1BS
	 zyXGW83n5RkHXkRNNSrV6fkAPwkG9sboINB2oUwfF4ZltDUFTsTxeTx0zFwf/yy+tfLMq
	 +lPtVFyV2q/arhUE82PXtQ4scVQD5m1UyhPu0wdIta06mms2R/kR2jcI5o0vhV6nhse35
	 uZGB1aB7+qB5APPicnb8dvXoX5kpthgO8D/9fRXD4tLw1j7sO5jwZoNv9dyZdgnOSkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797401548;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oT37f8+F2nA4H0pBrS3evVNbp3OkjZxjEOi1xNLTMRU=;
	b=SxuWU8AE3H0drjEhKfX9k3FpNhI+0Fypd3/6ReAu62ujlPhUIFJ7y2BNUWPeMJWrpv57
	 9g8zngAKvrxd/r0LQPY7fScEFnZmF4kSDzednLHfLudQCBYXvO/6yyZTPBbPKhPoWvzfN
	 A+wLU4tneMW4c0Dem7Uzhlp12OWc1AEOzBIecu/QSY5aSMSu0UOhHdWUniqx/rmFwiaVc
	 xDeE5youx0DRceOGAZQhlXNwT4DzWsxH9sVlgilqqtIy3zaj8HgeliEAQK4x20a2uvQiC
	 Te/OPV2DMC4lS7tr2pKIFGotRyK278orFQIvzJg0ejKp8lPfY6lddvRfqApkog8FuSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpJd+jMU;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5792F606A324
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 06:12:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5792F606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dpJd+jMU
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-53664b4860bso15333581cf.1
        for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 22:12:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797401547; x=1798006347; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oT37f8+F2nA4H0pBrS3evVNbp3OkjZxjEOi1xNLTMRU=;
        b=dpJd+jMUlcHAKlhItGvwOaoUQOyy30va57MnFBw2YW3OqYPb3OjpPHyWGtxgmWOS5i
         OAbmAoXS+HezWS1BsXv3MPY83YgK5Gecw664FtJ4G6CoOslBchqHWnr7D2HIBgINocTW
         EuLhrLQoMOTdASN3yFZ75lsah6n+/LbAUgcEWVK/IPE/dZE5FslvqJEsO61i7i9mDryL
         OxFwhqv2QXFdZWiDMo4YLKVacreVhFZ5aQaThECFi+NS3SbEuD2g+puindIfiiHgjF6q
         8F7q8YZUUVnJNR0bjQzCcyZ4Ry92dFSSrrgEgGnlCKbE2v3rtS83VVgijzydZqKRiOpt
         rV0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797401547; x=1798006347;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oT37f8+F2nA4H0pBrS3evVNbp3OkjZxjEOi1xNLTMRU=;
        b=Kdr4LzQu6vwerYOic34U5VrPYaq4zEFBtoDPqJQ+xo7Tb8e4v2a53gzb+Z5EXI2F5Z
         RYSKV0a4cHlKOzXu+vH6XZGv3A3XwKDbbZ6QuNsP6BYEXxmXeRjlBmXgLiwbLx1Ui+xD
         /O4ftMADDml7zXekLZps+KSF2SVebBNKC7g5peYVis8Fdx4tSmuDLhRqBLljW/f407ql
         OodQpFgPZ5wer7XGhjLFR/mtYwEH3UhbjVPPW09Csd+315euj0qMEo2U7KVBqwJvXogk
         QHQZJHyu8JEhm9Lq7QaQsvzhMJWNf3xFyZG0h6gVkIKKXdGwDE8HGB/Y/PGN02+B/WwF
         UoGQ==
X-Forwarded-Encrypted: i=1; AL+hErFnH7OjtJY0LutPs/VmDP8WB6pv2oW4dekT7cG9mcaqEQuTI3kiEou001RRVrKpqsYa6H16ymqD4Ag9@vger.kernel.org
X-Gm-Message-State: AB4q+uFag6dDH6qUVqDj1TvObMPoG/XIkn+FHHHmBjGPy8dDuoc84I50
	2k7Et85ekCE21p1EVuaUvTHvZUR8PbRqTcpTWPjA8YGSf1OcI1cLsDRd
X-Gm-Gg: AZFdTZe1RxctY0TNYJSOqyq0vi0YcoU/V8s0USzV4PZ0/NE0BkmHm69k1FNm7aUGKXt
	c/skIHEDt9aYDukGSfCVI4vB2287ZzS5sZiXUH7usr8auffRIhMUc2Rh41JgQ9I2NPPnN55OJt2
	ky6wAiWhQ/FAWaoXNRPZ+v3IAuMtese1d8sfWNM6JNUz+v/QCu3eOtC6Id6zxqbvibDpz+f3HBm
	Q722MMgP1zj44c/v4ptFiB91T7Ui8pQX/PvDR+Ea5dC1uF0y3lDmnbE0j4BDKf4vzhcA9Z35PNw
	JrMGzn/RXQv2+NT3ExLNi0pLZtCMnB+4kqdFAm4GGOflE10lz0y3PDX+4ypoW6NK8/XDo2cmC6a
	GwJI9Ki8hPe38jg/jBopUhdaiRM7sIq+c/TLwtNqDEvcoVllUsqnbQj9N3xfEH05EhBaM6AEHA1
	ftWKJHafomiiFDLZbwPSkIfsQeDHY5ghXPxnpyjiLPP8lPHa93MpSwgzUmWBRG19YSRYlnB/AIc
	r/gIO/tz2lTejpvp3H+0gSugqQZGqjEr3+Xkbk9XVPib1e1g+cWAT5xs3BMkgGxkhXgDDtqjPRM
	gnXQpl/Vizn3OzPbxprhu57SRSNy67J3+XDMXMg8HtfPLf1I+JJtZhheNWWcqLaUQ5SkolFhOhq
	v3w==
X-Received: by 2002:a05:620a:390e:b0:93e:f97f:f245 with SMTP id af79cd13be357-94d80138950mr194074685a.30.1797401547266;
        Tue, 15 Dec 2026 22:12:27 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id af79cd13be357-94d37d427b0sm118627085a.0.2026.12.15.22.12.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 22:12:26 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v4 0/3] smb: client: fix lost mmap writes on close and stale splice reads
Date: Wed, 16 Dec 2026 01:10:41 -0500
Message-ID: <20261216061041.be6eb077c79257af@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dirty MAP_SHARED pages on a cifs mount can be lost when the writable
file is closed before they are written back: later writeback finds no
writable handle and fails with -EBADF. On strict-cache mounts, splice(2)
without a read lease or oplock returns stale data or stops at a stale
size, and under forcemandatorylock it ignores other owners' byte-range
locks; on SMB2.1+ forcemandatorylock also drops a granted batch oplock
to no caching. Patch 1 starts a best-effort flush on close (it does not
cover writeback already in flight or a held inode writeback lock),
patch 2 fixes the oplock check, and patch 3 adds a strict splice_read.

This replaces v1 [1], which should not be applied. Three known problems
remain unfixed: stale page cache after remote edits on open, reconnect
or lease loss; missing barrier ordering between pending invalidation
and oplock-level updates; and byte-range locks across a disconnect. On
cifs-next 46468e30a3c0, passes across our 92 test cases rose from 25 to
33 with no pass lost (57 fail and 2 give no verdict on v4).

Changes in v4:
- Fix build error reported by the kernel test robot.
- Patch 1 is v3 1/3 [2]; patch 2 is unchanged from v2.

The series is based on cifs-next at commit 46468e30a3c0 ("smb: client:
apply traditional oplock breaks on SMB3 connections") and also applies
to mainline. Patch 3 no longer depends on "smb: client: compare lock
owners in byte-range lock conflict checks" in cifs-fixes. If it goes on
top of that patch, the new cifs_find_lock_conflict() call needs a NULL
owner, like the calls in cifs_strict_readv() there; for CIFS_READ_OP
the two forms check the same thing.

v4 was tested on cifs-next 46468e30a3c0, and v2 and v3 on an earlier
cifs-fixes (54313633605a), on arm64 against ksmbd, with and without
leases, with lockdep enabled. v4 is also build-tested on cifs-next
(x86_64 and m68k allmodconfig, W=1). A reproducer is available on request.

Found, written, and tested with AI assistance.

[1] https://lore.kernel.org/linux-cifs/20261213022640.22ab5b4477977644@gmail.com/
[2] https://lore.kernel.org/linux-cifs/20261214012955.5b695b3a296140d3@gmail.com/

Peter Graham (3):
  smb: client: flush dirty pages on writable handle release
  smb: client: do not treat batch oplock or NOCHANGE as read-only
  smb: client: check read caching and mandatory locks in strict
    splice_read

 fs/smb/client/cifsfs.c  |  4 ++--
 fs/smb/client/cifsfs.h  |  3 +++
 fs/smb/client/file.c    | 44 +++++++++++++++++++++++++++++++++++++++++
 fs/smb/client/smb2ops.c |  5 +++++
 4 files changed, 54 insertions(+), 2 deletions(-)


base-commit: 46468e30a3c0346d29e11f4967bdb0273ac4c6c3
-- 
2.53.0
