Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798439410;
	b=ghxvqwNP6GEleCeAqRqtnwrqyVNJ6cpPBMv/ETmmKarp2+002mL3BGRotMQCJk5p0TOs
	 YAl9NopjKRlPLZqxdIEhdJH1t/g4LqEWS5fuA9oj2Gprs0bRuOc+JeAmflRywhlZz4jPG
	 0Ne3BvtCpixO6n0MBMay3Ms1QnXXHcWWIAC0da24Zgi03ZCcKbhXbpNDxbSlxSqbG2OOi
	 1qgS1O5VP/17nyTNihI2ct1CwGlWlEdR+YpmxpL0sG8zmtgebKB34/70qS8tQTB64DZIQ
	 tE5SQLmCh7Yn7xfJSwBfhrQUCYd4aktKZ8BsS6YQYfe13CntoRJSxy/AXweIsLZc/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798439410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uhbY1EycGf8DyFBXJwmbK6h6K+ITMQlr7vIg1RYAuJQ=;
	b=aDYtLFzToUOWNXWimW33mgCA3gOgwKBuclSAERPsktXxERPB6bSa7Dk7SPQpuy4Bduyp
	 e5rpk4MNuXmTnTZZeMo5b8o1QR9nPcAg1ad9EVzLnGl7V+4bEOCmrLYUEWeZKP7AjAaTh
	 F3jpGI6hoEdouILBmz9JhDQXHKPYTYVlncAscTxX3Y0+NHaSdZdnZan2NyWBq3Vv9aOcP
	 goqGwJWXikItTHyIczkaHGfSczh79NfecwMprSo1UP7uPv3DuKEcL9iotJ3irGvxNJ/3E
	 MovrxWy6NclXMYD8tYMNpKKKBRqgCUVVTmCY1TPFGYG3GgoQ9P7QQIMUe6FI+8T5sSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JigKZlxJ;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E30A606A682
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 06:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E30A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JigKZlxJ
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b8f515db4bso41122787b3.3
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 22:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798439409; x=1799044209; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uhbY1EycGf8DyFBXJwmbK6h6K+ITMQlr7vIg1RYAuJQ=;
        b=JigKZlxJxLIotJJ1I8yPvqPkgUpe3h6RSIiuafENSOsoTS1mJzhpDCh+0M2PFCMfPm
         Lh3LD4MXw4mpftNS/oHKXGwQ68OAhGz8PxxMCq6lqZ6mYrtJVc7OfbnTchcjizb+yt/4
         9rKtoGfUgT0G3en3+hVenqRO0wL+DAc56v9O+bXspn8Y0Iht8P5AGNeXSSBV82oxA28i
         HGVqOpmHqRMDHcltT7WKVTUcl5V9YD/K2slvyS8jhOciZZzySEZFJ/Kp+n/HOiQ+acZa
         5m/lfxBmzn+94LeVoou48lG5sSwEZQF9F5gM2KHniErZ9KfuU3dXuXIrdfKOPtC3Ut2P
         vJww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798439409; x=1799044209;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uhbY1EycGf8DyFBXJwmbK6h6K+ITMQlr7vIg1RYAuJQ=;
        b=RV2y6RAet2meoBMxh+rsMaG5yZBTNzorxhnfZKPDqP9LhHtJN9sb+wgAyBlIGVVwrK
         z4faHeJnBJCXfDZME3thvVqpYOSP8F0To5r0AQ3jlIpN4bgK60nY/X3XVDxlos2l4R7i
         3/eJxzTIscdSqMwIJW67UBvqC1pmPvJQK1bUKlHt+G/KDG0iCmxItY9anbWF3JeOYxTc
         mbLTAe5dFdZdiqpKOja9it/NsvBchaeKoUnSY9VGn5BWjkaIJuMUnHoO17xS3efd5cRI
         PPav9o02NzBNvqtCwmcT2Qahj20IlQUBqgEq2TzP2UdEs7aerITnv5T8IgB3pJa9ESYz
         I+RA==
X-Forwarded-Encrypted: i=1; AL+hErHSRK/6+6z6MX39USMzTlOjjJIw1oPyMOE/VvfS2TiTRwa+tZ9mxRTlpLWqST/77dCN3CltdA2Avb7r@vger.kernel.org
X-Gm-Message-State: AB4q+uFM+6BWqIpyBRDKx/SHTqVjg0cketOYvBSHp2WVXxSpDpPsxCnK
	4iu7cMr6+efQIEaEorL3bD5UL6QgMPOuK9MA/hndb7cvQXe+EOAGQjX3
X-Gm-Gg: AZFdTZdalti3PbgLOkDJCs/TxMY9Y1IGkbqxz9/dpKSyy0ffRUCSuli31Bfd8xe63JD
	zmkY6JzvkQvmfNXoNQfDR15DSc50YCRtMUfnMXO02Gsgt1TV7+QU8jVRIso9TiNZr0FTj3Nz6Fo
	tri32AaRq5GPtCB42tTvTv9S128u5EU3faZebxMGpiUPLpeGoU4oyWgEBDTwN/ofO0hhFixHWny
	tT97TtXg66BwO0ryn+Wf0LVIxQdL/I3UiX/Hidk62+rJonvm8Q8oLai/DB/H0CkX4/YjGtV7V60
	myzlkQ3Y6vpyB8l9ZbN93xS9/3LtwCYT+uXjYpLPrGPZgbyNLxx1pdgxzfUczHjR9cdZbKL4hck
	ngX3YrlPCEaCnSNozkjLhZcbLwhA21cv6PDaNc6XFulyPyzynRcXzPcjoZJ3LdLeuoju8h0kKIi
	jTLWS+zfjO57lKI2SL1GkfSZpJ0MmqYB6Lb1ldCXwiRBVaNUpxCU7C6TCW/Tb5lRuOIz8eIlAI1
	sV/aITepwfJjxDz0L4LtqFhBLaoyYTV8rZJo8kUFxX5q5FYq5d5R/2pZFGDXi9uZuznKlfAz68P
	J2hbC7dymZH8FzzQsw0i+4dRdZzlgb/0zvbIInq9hGH+Wk2nbp7+ORWQj13sCtt2QVbV5z02Y3n
	VH2k=
X-Received: by 2002:a05:690c:441:b0:8b5:f6a2:3b9a with SMTP id 00721157ae682-8b91913e8demr46909237b3.15.1798439409022;
        Sun, 27 Dec 2026 22:30:09 -0800 (PST)
Received: from WaitPleaseWait.home.arpa ([204.111.33.226])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b9615e8626sm22068677b3.6.2026.12.27.22.30.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:30:07 -0800 (PST)
From: Nicholas Gould <ng.contact.secure@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Nicholas Gould <ng.contact.secure@gmail.com>
Subject: [PATCH v3] ksmbd: always initialize struct msghdr completely
Date: Mon, 28 Dec 2026 01:30:04 -0500
Message-ID: <20261228063004.236756-1-ng.contact.secure@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228061625.227764-1-ng.contact.secure@gmail.com>
References: <20261228061625.227764-1-ng.contact.secure@gmail.com>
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

ksmbd_tcp_readv() initializes only msg_control and msg_controllen of its
on-stack struct msghdr and hands it to kernel_recvmsg(). tcp_recvmsg()
then reads msg->msg_get_inq, which was never initialized, so KMSAN reports
an uninit-value in tcp_recvmsg. The ksmbd receive loop runs for every
incoming SMB request, so the report fires on essentially every connection:

  BUG: KMSAN: uninit-value in tcp_recvmsg net/ipv4/tcp.c:2968
   tcp_recvmsg net/ipv4/tcp.c:2968
   inet6_recvmsg net/ipv6/af_inet6.c:652
   sock_recvmsg_nosec net/socket.c:1152 [inline]
   sock_recvmsg net/socket.c:1174
   kernel_recvmsg net/socket.c:1199
   ksmbd_tcp_readv fs/smb/server/transport_tcp.c:424 [inline]
   ksmbd_tcp_read fs/smb/server/transport_tcp.c:474
   ksmbd_conn_handler_loop fs/smb/server/connection.c
   kthread kernel/kthread.c:436

  Local variable ksmbd_msg created at:
   ksmbd_tcp_readv fs/smb/server/transport_tcp.c:404 [inline]
   ksmbd_tcp_read fs/smb/server/transport_tcp.c:474

struct msghdr has gained several fields that in-kernel callers must zero;
initialize the whole structure, as commit 78fbb92af27d ("nbd: always
initialize struct msghdr completely") did for the nbd driver.

Fixes: f94fd25cb0aa ("tcp: pass back data left in socket after receive")
Signed-off-by: Nicholas Gould <ng.contact.secure@gmail.com>
Cc: stable@vger.kernel.org
---
v3: drop now-redundant msg_control/msg_controllen init (per review)
v2: fix Signed-off-by (v1 went out with a placeholder)

 fs/smb/server/transport_tcp.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
index 870f3cf0c..42734c486 100644
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -401,7 +401,7 @@ static int ksmbd_tcp_readv(struct tcp_transport *t, struct kvec *iov_orig,
 	int length = 0;
 	int total_read;
 	unsigned int segs;
-	struct msghdr ksmbd_msg;
+	struct msghdr ksmbd_msg = {};
 	struct kvec *iov;
 	struct ksmbd_conn *conn = KSMBD_TRANS(t)->conn;
 
@@ -409,9 +409,6 @@ static int ksmbd_tcp_readv(struct tcp_transport *t, struct kvec *iov_orig,
 	if (!iov)
 		return -ENOMEM;
 
-	ksmbd_msg.msg_control = NULL;
-	ksmbd_msg.msg_controllen = 0;
-
 	for (total_read = 0; to_read; total_read += length, to_read -= length) {
 		try_to_freeze();
 
-- 
2.43.0
