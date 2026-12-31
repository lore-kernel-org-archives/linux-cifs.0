Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798689086;
	b=fduQPEi7ptcWJ6OazPDPhZue6FuMWcUBvnwgblyFFqyXPYzBs/WuIk0USMZFX5XpmSN6
	 BuK03Bx/T2zRMqdX/LEExQ2Qm3BakrBZjpSH5hbaeT4mid3tImhz6G1tfNXAIxIuaFv4I
	 lt1u90VZ6g3tm2oBt6SxuiyKrGaS+GLhvrHlfh1v5DDJFfzhnuQVzrG0P37ZO6iet7o1Y
	 3co4fitzyjcrExZPw2g6Vi30lX1etKx89wVmsbYA8u+fb95Ys117o8AtXphYtGqplkDWw
	 lv9OjluezsH7e9pQdcgfT4b2v2Dk223ikpJdmoHT0aFMuDCOjgo92CQDp0EtfAFUNAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798689086;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pAOIqgV6OoCih7dritTUQ3XKUKdv2X5oGl/lk7BAXHU=;
	b=UwkdiXBlOAEXObd9hjJZJ9Am1hq8GN6F9HhtBX4TqhMMfSS1IuDoClzRu4fW8hxKy5Lm
	 mUxq+Ci5MT334GeBYJ3m7k1gF73jL8ZLFIXn+9H+6Hk8ZiHWrFWirC0x1aNhs1RKSBHh6
	 O0vj+N5lP3xIk9G86rPQXeQnsfRjQU540RMctLIng6iBZSWzfvDzqwqZNVBD3vD+S2lOs
	 qq7lcSDXi9BcwRzaiS1ixBkK6tylKJD1bOpq7pgMxfZQnmQaKW9AkVtkWI+rbxJqfmVM4
	 fcFcxoUzWqLP5RivUXndSep5MsDfbO+HNaiRVoDSNlNLwosVwaAnyc110BporJ57R2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=AqcmgjY2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xryY3cGU;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EFAA606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 03:51:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EFAA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=AqcmgjY2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xryY3cGU
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 86F481D00176
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 22:51:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Wed, 30 Dec 2026 22:51:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798689083; x=1798775483; bh=pAOIqgV6OoCih7dritTUQ
	3XKUKdv2X5oGl/lk7BAXHU=; b=AqcmgjY2DqhEVcW//UNzBnlgseUgqG+XYgFFk
	94GxN0sb74UKMR4r0hbzoBnK11aD0bdQkJow26ZDEm/KSRFV9m5vdqAZwPzo8bjK
	HRyJJvNrd/3uNIi2yKboysOJ9RdxDsXfW9UG3mJn+KTAYRwt7yCXCzNes9yfWoBE
	7CWKoLvV5XsPMzYEmE85rcuCDL0EE9C5BNl+q9FF4zqHLgayKQmlAOJnlGp5jks1
	lLJuUK+htub5zMyUyPBLwxGoZrrkgy6koDTOiN2mqqTIMR4BaCkrD+uHwq+zjyD7
	0boZLKYR/ro4UKITOQYtPcOgHzuxf9Z2oaF6JqFxAvEH9s7mg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798689083; x=1798775483; bh=pAOIqgV6OoCih7dritTUQ3XKUKdv2X5oGl/
	lk7BAXHU=; b=xryY3cGUCDSFtFWXP+RBAr05M300A/lM8W18KiTBzx3kHYBqHWY
	pC6HBiLxUmSodkKnmxT0wkIvIEaWeXR9HqMBvRTc6uwnljZEZk5L44rLqX5g0gf+
	p/YzRokaPMrjiy1+e7nUYCzsFiT/S8/XzPHa4Dalh7I5Hoig2hfF8oWOuUG/7MRA
	qvJz6G+IgNS4sXhvslEPCoTryl+UQ3LDvWNC9MKLH2J+Eyct7xesiy7pp68CffsV
	FJjWy3JlzgFlWpbSrsv09I9VASufYMBfQyfzGVy+WIEc3IZojFfB/AhpYvM5wvcY
	s66Q4vXOtHXwiv+CKJCADpjtna1dG1nVnpw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798689083; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:iNHizFADkewbN4LN3VTE57mUCjj6jFD51WSUabFpRl/3thb
	UotUElM9fbara0l7YUEPTE/TcRkEwZrPV8+ziLy2lWNSR+RGUKH9IQ6txLDqlL8q
	0AW+i0kveCVXd2IwpK+aDngVOFFqfIKnp5bFVVQw/6KQVG1e4JTiT+PT9EDR7Vi/
	0/FQysiyYshNfTX+ESNb0jmkSTPa9eKr9Kb6nqbXgNa/11jC1ciU7Wgarkzyb7lx
	XolE/YTCkacMotmDnRqXFKegMGhauf5RH89E/KwCvQ1PQ6ucuBLMUpWSGfbhKhMH
	K7nD+7BGpvQhuL0q/jMxHR72Jj6jrP/NShPh/Tw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:78NROh5AI5XEAVpPjaYmfU5AG+uMobuCp2IvECjgk4w=:/uSeH7Xps37OSy9u8e/gkQ6Bj4uV4Zxx3zApXhV7XvI=;
X-ME-Sender: <xms:O9E1awdryRmPmODaeOTWrM13bjIF4GZEJziCqYM2LwbgkwpcmGtfCA>
    <xme:O9E1ay5KDjyFFlV-Zwxfn2Vdjaik6biPp695coFl6aj8rr9Mn4MD4woHFrv7hWD44
    5bR81dJA-x67lfgpq71Dsc2tVvBXUN8szIEuV1yGR3SnKYRzIxj7kmb>
X-ME-Received: <xmr:O9E1a_u91_buL7J34VYRlAZKo0j6XTU9le6pqCzHrKzxti2pxsE1uRTkd7pml4Zj>
X-ME-Proxy-Cause: dmFkZTEtcAUM38cTXNMeuEPvS1qdRSyYmiIoZ1zQBqAU4uM6xuEad5hoAg6wwnmjLbNDsY
    +T6W/YYAegGzHmHlNwXgxiR9SnvRVTR/dNCrc5gWUKWjc1hwKlA/gSFyowyAYqpmpcHowZ
    ckVI5kCw/EH3XXR/iB54wD7grE4xNN7vKpxVgdR0OIr8da6Eo9SVi1VltYkptH0yH7Z9Sj
    UcGygLW7TsmonbceU4t+gOIfNTJw2p8KB/5Hhd2OzWCBXFPI1z9vOrvNcUpgDNtq3mMKMJ
    KD8sHwCP4txsfQXOC3V/sq7aazKFX2YfGg4r6hlbsUgv6xfxWg1QqXssMKV7+GUoy6A0Hm
    zhL80Wcu6JDDj1oujmUp+noR1IQZKoxWuDICEnXI7XivOeoOpy2EM4smGtaPlqWtdfnbIV
    Gx1cBVscypdtnXRmZQb3v6pPxSCJf1hJB4HBsWHJDOD0RmB0VDElYSxeqQfYrMxhuhH1Iv
    OIv+41rtVg75DFPNQZrVTdj5DV6dvWYK5d5S+1jraCrtJaMPNQ41LYxai3c5G8FMVdpO0r
    T2hjVTQUWY6Q2zpteyaJxAEjHJzcldM1kSkpWeLi/mPI/Zyh0ZNhKa/Lbmflffpf87tM9C
    zwg5SrM/vYbq7lx3EsYERNRJsvy1jjvOGTVTXPDXCBwNsnqQ6vSMVsRp34nQ
X-ME-Proxy: <xmx:O9E1a6jFPA6M0y7jrAhpQ6QleHFvrSXul5KnWherZeKSvkof5S3TyQ>
    <xmx:O9E1ayp0LwSb8z5YdmmkYc4eBdbiGeAoK4d5DkekURxarHbKkGpEtw>
    <xmx:O9E1a_sss3u17HbFsxXPJdyAQrhx2KxO9OR83x64Gc210wAmlt-jiw>
    <xmx:O9E1a9ZmpFqYPFYwB8ACkrYCeHUQ6Pww8PR5QY8DCakLZLpYVp4yhQ>
    <xmx:O9E1a8wHklnVDKrGi7pb3cjqINz9U2tUnoxfZi9_OPVqiQZkrpLUDOSo>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 22:51:22 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v3] ksmbd: honour write-through for a named stream
Date: Wed, 30 Dec 2026 21:51:17 -0600
Message-ID: <20261231035117.1354425-1-icb@fastmail.org>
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

A write to a named stream ignores SMB2_WRITEFLAG_WRITE_THROUGH. The data
can be lost in a crash after the client was told that it is on the disk.

A stream is stored in an xattr, so its data is part of the metadata of the
file. Sync that, but with an empty range for the data of the file, which
the client did not write. Otherwise, an error in writing that data back can
keep the stream from being synced. Some file systems, like btrfs, ignore
the range and write all data back. Some, like ext4, still return an earlier
error of that data, but only after they have synced the stream.

If the sync fails, so does the write, but the new data stays in the stream.
The sync always fails for a stream of a directory if the file system has no
fsync for directories, like orangefs.

A write of no data does not change the stream, so do not sync after it.

This only handles the flag of the write. FILE_WRITE_THROUGH in the open is
still ignored, for files and for streams.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org # 5.15.x: fc10b6918ee9: ksmbd: do not open a directory with O_PATH if the client can write
Cc: stable@vger.kernel.org # 5.15.x
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
The empty range also saves time. With 128 MiB of the file not yet written
back on ext4, a write-through of 100 bytes to its stream took 12 ms in a
test, and about a second with vfs_fsync(filp, 0).

v3: Use an empty range, so that the first page of the file is not written
    back. Drop the error message, so that a client cannot flood the log
    (Sashiko). Name the patch that this one needs in stable.
v2: Do not check for ->fsync, vfs_fsync_range() does that. Do not sync after
    a write of no data (Namjae Jeon). Rebased.
    https://lore.kernel.org/linux-cifs/20261231011117.993384-1-icb@fastmail.org/
v1: https://lore.kernel.org/linux-cifs/20261230161508.774554-1-icb@fastmail.org/

 fs/smb/server/vfs.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 30958acdc55..a0a2a61eb8b 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -597,8 +597,15 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct ksmbd_file *fp,
 
 	if (ksmbd_stream_fd(fp)) {
 		err = ksmbd_vfs_stream_write(fp, buf, pos, count);
-		if (!err)
-			*written = count;
+		if (err)
+			goto out;
+		*written = count;
+		/*
+		 * A stream is an xattr, so only sync the metadata of the file.
+		 * The range of the data is empty, as its end is before its start.
+		 */
+		if (sync && count)
+			err = vfs_fsync_range(filp, LLONG_MAX, 0, 0);
 		goto out;
 	}
 

base-commit: a966d1f9bbf5c6bd12846ef05c2de157db24b6d9
-- 
2.47.3

