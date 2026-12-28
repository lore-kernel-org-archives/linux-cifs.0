Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438590;
	b=KzfUbyl0zOYAEKSERB4HsxlSjPsTOeE6mpWSZvAfEHBTLeAugCInOGQ/ha3dUzxJXkJS
	 9+Tv4mTSXPFCOelxrFcSzKFxw8PJiDJUl0BsTQ2P5pr5ifibuBcOEgevxuFW7P4o6ZYJy
	 ys+53EXZ2sSMpMXdLtwFMeY4WSsxnEvxQRVe+nNbP6PahT+EA+M92CiaB3UfHaZjB79tz
	 LHVZrFAWGoISbrGw+x8YeOtWpuskn7Fqp/GE/xisYCHcyReScSLQkG810Yf6zcq5rSOmB
	 e9SxjhhSCGHLK2lW78CFfEYpGctmJDlWubvh1QqWH56IdgemK6I/Aai8K5OrfvGPzzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
	b=B9v9Xwif0Ee2uJymYO34Jm2WedAQBOeiMaI0svtyzP0EjP8Wfl3xbazgjuVw8H5rEDKn
	 wH9uTcE/2Y0AmV2/8QecKdE7a2Eq2Gsjf/ivkk0ykvmVQ8H6MeQtoRkTFy39bCcZVCSeK
	 fjyx06J/lf21wESZ3P1DTr6f9OePjTfX6tgKrxMSqnZRVSzLhLPQ6MXq2r8PMmUCDJn10
	 EcdFQ6Eg3GTjZOJF5JbPHwurKU0qZnEw7/oi8nI3SGcRoFsUMhhTFKyRK7kr2N8gLttGK
	 ocs114PKjVckZRyjk6ZrXEe9gmTM/jslljoea6svpXupeWoke/t0d145KxvaP9A5RQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M97tHzE4;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB17606A683
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 06:16:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EB17606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M97tHzE4
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94f7bb4890dso831505585a.1
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 22:16:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798438589; x=1799043389; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
        b=M97tHzE4IjsxqT/e8/WByjtQYpZioIcxa6FNMrB6GeM9kP5AULvTJBIz8PVCnw20uJ
         qASrlwGOuVfzvCf5XdO3QEDH/vw7b15TMWWjbU6U4ZwteVZtJM0cTq3ePxaIQdCE2t2O
         +uhA2Odsl2RrGkw5KqXQIKy+8mzE1sB0gK2mbuaX1hpMags3gfpWJwHIfxXApO1TbFFs
         QclSojRPu0DEJqSvb4K5T5yrBDV+lkaZC07Juh+DeEKdcc+oxV6DTgjyoBpeou8fHBNW
         fNoA4CyWEG9m68S7H+hEy87nqByj9T1Mn60o1alldfgfnmjW2iu9hi0xSdBNDEexxpxL
         Slww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798438589; x=1799043389;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
        b=k10qgbS6Xr9U7gBjut5vI+XpOlzRjk1lEsAERRDxQ4lnEEfxQ0fSAEaZeNBoHRAyxe
         FHk/ieoM1y5Y0cDmwnz/rGZ7GAZxdErXhOujTMj4urAiP6Q3rZHNvnQKdTqtDvWhC/HW
         qd+nsZUVUGd/SZ25bos0DtW4WTHHiH68vYikCyvH69nO8qKLyj1aNVUmWoCVAqu3j6Wv
         sWCrjNvw5ZW3VYzvq8iMNfbqXZ8RDqUKxsdJAVJo2gW2iep0vp5uzeM4asCycpk7+o9T
         nnaLgFJfOtuPetO6NcmrQzDcOh3W1UkyEY4IJAGFl+gMrn8b5hO19Vw2upIIVKf4oS84
         vH2Q==
X-Forwarded-Encrypted: i=1; AL+hErHYxYLhHW4MKe0qFEwPe7rh9j4nhkQ6bTWrggV8qPSwwQymMP/guIv8kHHx7UrAkklDOHpUtPZAjJnF@vger.kernel.org
X-Gm-Message-State: AB4q+uGh5Jn7frHEyMiDmttjEgTq4WaLDgYpN7z9rKRQzpajc7IAz3mL
	JPZ4XIZD9cQZrMFp2RbPRleS9KMatXrII5riZnENH9UtLrgEvTvctZGXCMkZkiZ+
X-Gm-Gg: AZFdTZfBiJ9rIuQSsAHcsO2m8LMgTbDTzW0GHHV9XrzCrRfVMrbg2RxtObtooFSK7ko
	eS/EsFjn1xwF3gMcp/MI+1nuL/NXK9R3JhfvqLlPuad/p1MnvsYuSsC5jHdnr05IMYB90TCwdkz
	CPsLCGsCDp7PcwgkCvox0xgMU43iMh7/7EC2+PHkodJj7Wzfvr2iyI4H3EclthGesMbraaT0+Xq
	qPfiB5d4d/6NwpgfiXCL2ihqs/wmgcCWp5IBZ4DPgUqEp4MWnAUMPHajl2aJzWsM8ssTLee3fOI
	fLufRXWBQ5tDY057fJinAjJeqs03FE6uWQiWubSdJCVIINX3v51eJjuZIJ5TP0qmY7rAR/g0mLc
	z41zu51nWlgBf7xdDHWkMHUTVJtmHuARLTs8iCHBirGQLapR60Z5w4e4gPwN4uzoRlpjy2DBDoo
	zXj5yuIvcsPqRwH5+Q3n+7q473uuH3CSyYgf1ne3hOh5NhKawtQkdkFfnC47nK1xXfqPrqo0jig
	EUYkl5zYa+QCpYykfmvSk6VeOZ7MNj0UsaqJ5V9qalIXEoLGD/I8mnbL1v1qL+/ckcTgqR3HE9E
	4eMLsVV4VMgwozPDithCiPXvHe1bwpGQF1ngKwlbejmLc3iyCpzjglJkd8VY5hnfZg/Kf6M4V88
	UE18=
X-Received: by 2002:a05:620a:1a26:b0:94a:d3ae:4a25 with SMTP id af79cd13be357-9562ba34369mr3577939785a.70.1798438588843;
        Sun, 27 Dec 2026 22:16:28 -0800 (PST)
Received: from WaitPleaseWait.home.arpa ([204.111.33.226])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df42a410sm2050849385a.16.2026.12.27.22.16.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:16:28 -0800 (PST)
From: Nicholas Gould <ng.contact.secure@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Nicholas Gould <ng.contact.secure@gmail.com>
Subject: [PATCH v2] ksmbd: always initialize struct msghdr completely
Date: Mon, 28 Dec 2026 01:16:25 -0500
Message-ID: <20261228061625.227764-1-ng.contact.secure@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228060130.211528-1-ng.contact.secure@gmail.com>
References: <20261228060130.211528-1-ng.contact.secure@gmail.com>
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
v2: fix Signed-off-by (v1 went out with a placeholder)

 fs/smb/server/transport_tcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/transport_tcp.c b/fs/smb/server/transport_tcp.c
--- a/fs/smb/server/transport_tcp.c
+++ b/fs/smb/server/transport_tcp.c
@@ -413,7 +413,7 @@ static int ksmbd_tcp_readv(struct tcp_transport *t, struct kvec *iov_orig,
 	int length = 0;
 	int total_read;
 	unsigned int segs;
-	struct msghdr ksmbd_msg;
+	struct msghdr ksmbd_msg = {};
 	struct kvec *iov;
 	struct ksmbd_conn *conn = KSMBD_TRANS(t)->conn;
 
--
2.43.0
