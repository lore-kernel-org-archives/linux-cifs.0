Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793989;
	b=1HmpVxqK0lOqDFkT2/PziKo1t3IdglFTE/bBcP0J6n3o4y9Y9SXzG0fjd9A3kGjxxqt3
	 fZVJSU4QI4tY1ODLo3Os1WloUUCk2OPqz1oSYDDvn9gKdn0V8kmNa9J8vnhaBwWJby8g4
	 hGiZhNFnfoY7p9rW5518vHBWMEcHomi6wSTyLzS3uk4vHkNCDq6eJcu6HUkkuAWkRl/j6
	 /2g62rAf+w/VI+PMnj/loBFh1wID95/7wCRXbgJEZw4QXb2IgmwDWpTzY2zkhnRLyJy27
	 Ibsdec4s7c+OFLlwiQ6cu65OdccWozSGsy3gfrlXrl8nDf/8RXvurglHLldDwPBN9Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793989;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+YblewkpswyYNj653Bf4vpzxfhz7Cp+o4FMegNEHxu4=;
	b=3AWJZgISd1GLYaxKXDSF92BagGDjswiVM6Lro4dvi5X5TGHTCDODlEE/viSxiNHsvVNy
	 D4GlVcPZrUmqi8CrQwAuvpBfLzu95zLEZQ6qCMQdfG3f6jvaSkd4kEB9+l9400qH1N84Z
	 /EQAQJNBcnOqK5qto8bvLrLHjAgMLBWqyLzy59ODKHYBXRP4/BSyA8zZJQ3gQ/c7LdY2S
	 v5p9AKTcgtqogAUgFo3+fKIalmnmtqgZasxI7Pq7tRjDmgBkousaXOMDQAliTb36N7fxl
	 ELVorGJpMV5ysIPjaxfEsMWNbeZK0Vh4wueY6ekuX2tSNETf8010VkS2RYk8Fjm68bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIk8RdIL;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B52606A683
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 08:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B52606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TIk8RdIL
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-33fb4680717so17967637eec.1
        for <linux-cifs@vger.kernel.org>; Fri, 01 Jan 2027 00:59:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793988; x=1799398788; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+YblewkpswyYNj653Bf4vpzxfhz7Cp+o4FMegNEHxu4=;
        b=TIk8RdILWecrgfGNzJOo9WKHNtNxqYviHwt1nRfKc68NlRNaDW0XbS4plxO6xbkNNZ
         66Ez+MeRtEW1veg0uniZbA9pcWJ/GS4h6S2FAPkR+CJZ3EpJJ5Z4QgT6x0aPJ2XxQWYV
         2JQ2Rb0JeuJfDgD1WYY6RCdSCZehPvEQ9nou85ydR/nWjIWDozlqI8bBO2aU/E0CBw7T
         7HBBOsktuR/mvCHfsCiLPqYaP3M4Tdftz1R5txd6/4xNLSVu7nZwdxfh3XohzGpfvQFp
         ri1TQGzNIEp1cegjDJdY+sXI8BAk77p4gbKyRkMLh4K6fuBYjALanfoDb1mKcXzGuqbg
         Lf+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793988; x=1799398788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+YblewkpswyYNj653Bf4vpzxfhz7Cp+o4FMegNEHxu4=;
        b=vwfspbrYvVxU788S8rFOCmVc7aCOt2zc1df681zIsDRIQBEMAEqA67546rdyfFhlj8
         lHCI/vDdk6sWA8MiU9rv+Q2/zTBwFsKsDartxB4MEIU+nTBzMOqNkad0MU91YfFvpnDT
         GsPG1/eZk2gaOyRNpP67ea7Tu7eBFwF6jZ7cJqm8XW6hy+HhAx5LZ3nPpGn2m+GoR6Ox
         kob/VC6aEJO+P3NjiSPVerZN5I4ytH8Q7ToDa11W0pmBG2D567GMBmFOljWhRfcHV1Z8
         gKOFe9CRjzSWhu4OrfEPiJN4eIs1mQ2ZNd+5GvGqFCVZuR2QVQtyfNu5zWq1zwclPUFF
         WxCg==
X-Forwarded-Encrypted: i=1; AL+hErEiPI5f6bCwz0svLyW7F/0L1n4K7hYLDsXwQ5CS3CX+/2FGcGi2BTUWIIcqn7ctciT17epsLc26Tgpv@vger.kernel.org
X-Gm-Message-State: AB4q+uFIUx83nqPwSnxSJDJDTCf16seQaOy+vgskux0qUwr2c3+I/9Q2
	CWkGOcouOM2mas7Rpkdraa2g2EX1AihZI/AYMqqzSHUR4r5q4GuA4h4f
X-Gm-Gg: AZFdTZeA0UD/WZSHyG5zc4cS4e0kL8tPuRr132u9erk2ppiYJMb+eqCIM0aTfp3fJkz
	AscepZr+Oijai68JkK2tzPWI3mpJPv0H/kynRLwJIEwOytm2XN1Y5cZmJrGFKUEggUWKkQu/sdD
	qjHhRKXOqBrj+VdRybEXZ7iDh873CjQLwZsNLyPQmIqFpToZPFjogOMVkE5eYRlU4RJWtYDsusB
	/G85kgY5AtQ0J7tJv+njE9CgtnPg2lrmdnOrBS828vZoQy8rN/Ij6HbFhkObqYnYQDCUnHgPiSK
	INwxMJNxYf9VWrKvSRsi0BGwzMTI57QCPOPx2lIoE4G6IVueriYYe7KJB6DuGnYOqZ+OGrw0DPX
	YANSoNwlL1uCfohQFu/sSu77g4r/Q3aDw0D80RIq7NRp2WSIzGH18Hytw5eQvjkdzXO/bkxv4Sc
	MTbG39EhNmPnCjbQQFKrRpPPlq3vv/3OiHAss43K8Lh3va2vk+LSN4Zun+ftUtjxqjh6R3MAKXv
	MhqBGvUmGfVnVKQj/N3AtaKnYq1jLsaehRUWXb+e8kvappXjE082yPqyvkRvjUtURJEF3z19ezW
	5oohQhsHO4DhEjZ6cqGuj75pdis0GTLTsgkXF6De9w337hjq/SEpf63e/iZn/iV9aDkbCm7rDVc
	FMWCLov/wNiLZStjU+buNK1KsCneQiw1TBRrmrDWDHUg=
X-Received: by 2002:a05:7301:9c87:b0:38a:bd7d:df06 with SMTP id 5a478bee46e88-38b2791031emr51467832eec.17.1798793988243;
        Fri, 01 Jan 2027 00:59:48 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm4074623eec.24.2027.01.01.00.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:59:47 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.1.y] ksmbd: refuse encrypted messages that are not SMB2 requests
Date: Fri,  1 Jan 2027 00:59:17 -0800
Message-ID: <20270101085917.24795-4-macncheesetay@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

ksmbd_verify_smb_message() accepts a message that starts with an SMB1
NEGOTIATE header without calling ksmbd_smb2_check_message(). On a
connection that is already negotiated, ksmbd_init_smb_server() refuses
such a message, but it only sees the outer header. If the SMB1 header is
inside an encrypted message, nothing refuses it after decryption. The
request is then dispatched as an SMB2 request, although its offsets and
lengths were never checked against the size of the message. The command
handlers rely on that check and read past the request buffer.

Drop such a message and mark the connection as exiting, as the checks
around this one do in this tree, which has no ksmbd_conn_abort().

This is a partial backport. Upstream got the check in
commit 6639b6928ba2 ("ksmbd: handle encrypted compressed requests"),
whose changelog does not mention this problem. The rest of that commit
extends SMB2 compression, which this tree does not support.

The follow-up commit d00f935ad0f1 ("ksmbd: fix smb2_cancel()
use-after-free during request decompression") is not needed for this
backport. It fixes the part that replaces the request buffer, which is not
taken here.

An AI tool was used to help test and make this patch.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Tested on 6.1.197 with KASAN: requests that caused reports before are now
refused. File sharing with smbclient and the kernel client works as
before. That test also had the pending "ksmbd: fix NULL pointer
dereference in opinfo_put()", which this tree needs for normal use.

This tree has no transport shutdown for TCP, so the message is dropped at
once, but the connection may close only after the 7 second receive
timeout.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 3ca7fa8..46e2595 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -184,6 +184,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 			return;
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_set_exiting(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_set_exiting(conn);
