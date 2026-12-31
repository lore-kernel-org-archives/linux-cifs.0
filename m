Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798679489;
	b=uiZbabKWEFciXGBfCFujgD9FXC61SRWQ1S8H+Z7cTS14rDFKjwmhlK262kP0ARa9F4t3
	 qzluUWatUEDX8ieEjsVrlRx7c0lERcJ+1Ye7A0E3tCbi4bTd7gOuSN4rg10VVvs5wDCY5
	 UDnIO6nmseBe7LuMBkNaPQxmGTB/HTNQTgJwLyHJzscdkqeubPTEOxyxYhF5M/2e6h9CA
	 fQA8yvKN3+34jqaT+lcJAewGJunBj2anVC/ya0BIhZMpT+yb/4mcaS2d5K5wbZxEWl43C
	 JTwBsFMaDM8uZcbO9yqwj/CIPAdT3hMLzXfsZQ84flMBgvkBDj7RjYtwW8dOStyludQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679489;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JsOrEQbpXQaJhiJPyX3QqIHAnXv4VJ9UxvxJ78TLvcE=;
	b=LMx4kCv0Gckz49NaRLotDJAs1O15HulKUyG2Q34Il5ERn0GFySqApCEEL3T7+VmCpN4b
	 Y8gVCYCCQb0fcBbCLVQXpRUOogbUx0Jd+Z9Rb//qsBvH1MdnVD8+hYs4Gw5LFGJ47O/Ey
	 uBY0SXYcVCBMNzxqP0gItLdNhuOG/LoC2PCmJRp1c3bK0sWG620GWa/ImpWxO6k7E8THV
	 GBkYr3JEAcsK3G7cQBETcItEMPcHblG+4b5AA/eP3cirfQ6AziG4xIccboblBLvJLfR1g
	 d9zpZsQrPcvuiLyKRXPC4NsZaXHsBkPoLBO6sBq1lHe1sICf9tCZB8KNoB0HapVCeqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=cpopThRK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZzMRazUD;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54BE606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 01:11:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54BE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=cpopThRK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZzMRazUD
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id C07571D0002F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 20:11:27 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Wed, 30 Dec 2026 20:11:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798679487; x=1798765887; bh=JsOrEQbpXQaJhiJPyX3Qq
	IHAnXv4VJ9UxvxJ78TLvcE=; b=cpopThRKpKZGKQI0bgv8Tw+6sEdZN+7DusdLa
	fPovcKX//DyPtuJhibLm3na7/ZPxCvFO3W8d5zr9X+bWr/asw7GIDQS+z8WOSkjp
	TGDCF2XVK3KivPHAbpBH7uqs231lK2DNakif3RJd3zD0z5uVkGawpDcHs5mN0y4W
	yUTaOGEF0c34Fna0CJBUeMnPMVr37qYvxu0ipKquz+MgXPoDWRFtVYXGNFrUVGZg
	pVCI+RfXmMRVn/ed8Hl2qIZrprUYZfSoSwCskKf5NgKVgtsTpajypX7dPr9uL9ha
	GSJguVVFympOH14s5kB5m9KJi9KImL5U9kTH6LF3IB/axQpOA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798679487; x=1798765887; bh=JsOrEQbpXQaJhiJPyX3QqIHAnXv4VJ9Uxvx
	J78TLvcE=; b=ZzMRazUDo3aLZmtG+DyarTES0tUHW9UK2522yrA9wOljtLPkwA3
	8BUAf5r1llIjCp7OIbGtAGsbsQhvbBs23WLW5lMMR5g5tQ9ZLlMPXwqMoMYWJ6Fh
	Yr/QZGynel5Un05lkB5zcsYASxkKkXNl+aC3Xl90PcfBTtrtXa4nyfnR0ZcKB6JI
	dT/xS3we6Rw92WIYePhAQ/4lJjQOg4NnH4NOmnbD63nFKJG7po0O3VSadLp9uIfU
	uzybY8highLkt6IZgkrX8Xajd+f9zu1KvblpoZDEjwx2E2NKW3Mh4ukb+cr5JA4H
	EDId5m7XZ5UHzTSxe0munTBcLR3m5ZpTtag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798679487; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:AHJ3rGuCT41985+uFEkv/BuLqZKT0fVuW7OBR4Ue6xscYTP
	1HIWdSLHSBTlYlKXDrYM5KF8Q8pqGvcj1Iftzv3mqqRfUznSSJdnlpI3D4M2S/lw
	37hhsblpRhfcNTLwsnK34Ed1IUQEiRrELyV4Q58uQqbmlca8Bv+IxsY4oKtkcatQ
	OxTY/pf9WB+urAV5+gvw+jRtdiEgUOOERYqv6Rrr/R6P3NHCsD/wpB5DhgHGbqFN
	h6ulI3QOgGvF95vh6v4B3qTonPiftWDT01a6pMrgT2ZjcunogCPNQRpHfexq9kJU
	wFzJed3BJpP1FNTQ5bgZNAOFHq5pE3SAOO2ycgg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:CsXc7FBnDpZq2R2gfkG5Cd1y12sqCv0XqvyHHUr97Hc=:KIasf4iTgxO0YMrHx3QkNL1fwA78lSxTbsR94PPxy8Y=;
X-ME-Sender: <xms:vqs1a7EDT0gtMVdSdTBZ98YSVvr68dwPTWRObnXOR2VxiyLgrJ_iow>
    <xme:vqs1a5AG0TqdX8zI_pnuta0T-VcxXblfYULJnHfPkq44CWvGCoFTPK6PuoK04bP_B
    JxK7FuCw04Qirq2d3HsQXOl62W2qw36jw4lcBC8ZE70WwXIU8O6RrEL>
X-ME-Received: <xmr:vqs1a7X_WQvN5Ba8FbjvQHo5sBwd9KNJiSPIoFAihQsYZcx6PvTYGaaUfIvKZAut>
X-ME-Proxy-Cause: dmFkZTFJRPCOZJ/8AktgOC/5DILPqfPg6bOGFj/dhSKxhoZTHosunsdXdDFs/uZxGP3dKr
    0gPjZnTt8MYTxV7PXVyjlFq4bL486BkDp4UYqQ7rAYAnMrS4Z5r0cNew1BiUSC4TeVw0K1
    77jv1q3VoS8OrEIjoQeqz/p9HCq7+J/MTkmF9yYSWcuhkqYMi5SZQsSiKwzZomcOHmYajU
    YxLqooE7N08TAxwnR9IwiO2j5mTFbfsMLpJmy5kIKoao1I182wxu3cmVGfHkqJHXg6vFHj
    XWKK+kB+DXy/jz8E/0zLU7znKbFxUevUn9BMbaaaNHAsBKMgLrLVHoY2Qr/WmFn9V/Ofmk
    SpoAgjIoLlctLfgN5VuhbkEatYXP/fALXks3OAhcLDUpRkFxe2wb6oaT+NUfXhwfp24Qyn
    7mfYq8A0/xE2KVV3GxtheDRNhmh4EpWwj681AO23MtujTrqvwWNx1IGckhBp7BwygfYx8k
    PkMz2DaBl6/Bb56rP8rW2OCrw1ejc4qnUylq+vMrYe7mhwU0xoIGmq6sOOm3X7qEyRGFIu
    v9OyCWPIBANx6IZLUucDTyJFTUZfRgAO0IY4zCmk9AEX5v/p2v4Ls4sNa6qhMviEksoHMe
    6Uj9h3fmXuokmp7ckO9E/FHAVVtyvSM8YQcRSKLKV/+9IMAeHJlRi4TRjUnw
X-ME-Proxy: <xmx:vqs1a9rdN7TdlJorzT0PorvDw9hVZ4RVNgtcQTX9jCpBqZ1ZzfjYvA>
    <xmx:vqs1a3St7fFIX9EIxrMuxIc-m3yewwUrU2O2U5OZ9SZ4Da6O2jO6pA>
    <xmx:vqs1a30NYpmgfXjX3zVQoJUlrl40Tq6FaLyWcjWd_EIOw4u0tfTD4Q>
    <xmx:vqs1azDKps_EOyTNThiZIf5rOLVgXrPMwiItrbZLCJcpM_pftDtrIg>
    <xmx:v6s1ay4o1-eyjWLDjdaOLsc6c4MwqKWTqZH3WXudvgT50Eiz7OhOJIR_>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 30 Dec 2026 20:11:25 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v2] ksmbd: honour write-through for a named stream
Date: Wed, 30 Dec 2026 19:11:17 -0600
Message-ID: <20261231011117.993384-1-icb@fastmail.org>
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
file. Sync that, but not the data of the file itself, which the client did
not write. If the sync fails, so does the write. This is also the case for
a stream of a directory if the file system has no fsync for directories.

A write of no data does not change the stream, so do not sync after it.

Fixes: f44158485826 ("cifsd: add file operations")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
v2: Do not check for ->fsync, vfs_fsync_range() does that. Do not sync after
    a write of no data (Namjae Jeon). Rebased.
v1: https://lore.kernel.org/linux-cifs/20261230161508.774554-1-icb@fastmail.org/

 fs/smb/server/vfs.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/vfs.c b/fs/smb/server/vfs.c
index 30958acdc55..ccc9e28d610 100644
--- a/fs/smb/server/vfs.c
+++ b/fs/smb/server/vfs.c
@@ -597,8 +597,16 @@ int ksmbd_vfs_write(struct ksmbd_work *work, struct ksmbd_file *fp,
 
 	if (ksmbd_stream_fd(fp)) {
 		err = ksmbd_vfs_stream_write(fp, buf, pos, count);
-		if (!err)
-			*written = count;
+		if (err)
+			goto out;
+		*written = count;
+		/* A stream is an xattr, so only sync the metadata of the file */
+		if (sync && count) {
+			err = vfs_fsync_range(filp, 0, 0, 0);
+			if (err < 0)
+				pr_err("fsync failed for filename = %pD, err = %d\n",
+				       filp, err);
+		}
 		goto out;
 	}
 

base-commit: a966d1f9bbf5c6bd12846ef05c2de157db24b6d9
-- 
2.47.3

