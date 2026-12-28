Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437993;
	b=nCoHKNzBHCm7I1gnUrXkR2JKSZhPlCa0xkKbuIj7ni2U64/YpnMqNhlDFDBRu03cKSqP
	 R9iW7JwXUwzXFE9kwOE+u/LaAocRRnQmVNopwwFk6rlDi2CKFOd7L8fAqL/g0EOqyKqwd
	 E342n/Yo+q1U/4NIPdhkduS7JiYVQx/CPCP8A8nizC1gN0XH404jubMuJ0g/QrloR1K80
	 v/bpyPOzIT9eEcGaBHJMoQh9xdCOG/6v1/3/EnWjmvDy1yiEd6rjlyayTMr++ndR0W70P
	 HkGiz8z6Iocdh0j/zw8d4H0rHg11xq4TUXeA58MIf9/L3Fc0hdD4uDDXoic/qqxRlbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NpzDg6NCG7ol4MD2DQO4LzB8YDz2DreGMewvFD3xu6Y=;
	b=bGIzu4zPpm/JMgotCKHrg4XG0DRN1z4l7kwXRwB49AaXPI27cmOqMsb86m4sWq/UoTQ/
	 +zPh0xvNx5XVYuKMeDSY5U7XhT97xooOLvgkyoyDYhHv6Y3PXC3tFwJ5+eaM6LySZSMky
	 BoZ1UBshokvGOz3fDTeidDhrCnOem+qspbgQLgib9UK6cdjFqGRrPBSBWt92TWs4fZTAy
	 NGXesQ+PrL8oyDOV8lOljK4+Ws//RCgfuy6d4GjpEWP6Vf54yl1FKnBtD12ChhUft9Dd/
	 eiZpHpSrF/xXrsSvxYzQDw5hbftSX8pDbgfC0lHfbbc22PH9yiR0KFntDjQ2GRtTJyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPRUnzWc;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCFE3606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 06:06:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCFE3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UPRUnzWc
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-9264e81898bso56997456d6.3
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 22:06:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798437992; x=1799042792; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NpzDg6NCG7ol4MD2DQO4LzB8YDz2DreGMewvFD3xu6Y=;
        b=UPRUnzWc/CKJqBqA66LxpWrsqaBFrDCYXfVgU0W7vgS25R6sl9Ethlv8B7oobbJr47
         3LIDiidvdwgkDkCxWlGpzdeY46fLQ35zCBySqeFPqavHqrlK4GKVFL+Cvkl2FRdyk3Vx
         z5POqEPvK9x5HLTKwPUhLDyHwcQIDqVP7/2yRdySljVAu879FU9fufd3vwSWRbs9rU8P
         luCdYJW5jyo3GokFF9fWHg7+d141pQAzUXk0YQtDRYVWH+pt7ZmJpkStmbBlSJ7JNVs8
         wmUIiMor1nK53paQm03RNBGU0s+2WsIPcHhaaN+65lL2Lr0gJ1pj45dpFVuGr2D+OChO
         kVkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798437992; x=1799042792;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NpzDg6NCG7ol4MD2DQO4LzB8YDz2DreGMewvFD3xu6Y=;
        b=UWWaVZwBlyaqfTcnYHac3x053wFr93yBbLyAWewxIU2P9F35dcZraSWu9yHaZtavjY
         tczs1b2eUseGEVElVxqfFHrOxN3+57CO8zTo5vimRk+QevWA0ct9HWHQIApZ/B+RNmew
         Js+fwYkL8jI1EYoWwNMhH5Pyo/L1uLT0lH6Q0HSkN2SY1jUxnbIJHMGQzQ8qZNonyfIm
         FvABjWLqUYYSZAyalOl3paY81q+M1VBgQ+XadL3+xey6QkjZ1w4Ee58H39GpdD+Dz7PS
         HYyQZgTX5Wf1jYcs/V62c2SAgo0hgSA4tCRZ5afhQgGvy3D8O4LeI+ut4H4gXpcvi4jG
         oqDA==
X-Forwarded-Encrypted: i=1; AL+hErGGtHYv4GRlnaUeoNYjCTavT7N/LRbmHsnnO5f6+9KyCgIWudAacBA/x/B5QDpljRHs/K2OPIeJH5UA@vger.kernel.org
X-Gm-Message-State: AB4q+uG1BgDCFcr3+D1gtuC/G2zLDitHqT/EY08QulpCSdSPfutFkmhF
	AZQ+MtHSzb+b0ppRd6BvM4JPdlxw2kAbeW1pBGO4APIQbb4EBfoOPZlG
X-Gm-Gg: AZFdTZcjO2bvh2bGYHrN2H0hLqi9i8n1szh2NvBd6Gj38JADHKy7vhoIPbtGjPN51wF
	tHehx2R0e1U3/fxH9Izo6Xgqlo9gmvkyGmF0ODMV3a07+OLeDvHLe/O7DD8xYJ+omKDrGvDMyJa
	G59splWCuv7hJ4kJkPigh7NEKJPqKW8ICDD+iJg2l8t5sVCHRdhPAMVmyYNFAlCrEU0GHsnDyCS
	MOdS/hlzK+ql3DqDAnu2wsISH0MHRg0OgZQoYPNAKQQVxp4NAYc9rVI86ORExmDmKMUa4CIZxMG
	Iqb2J1VqfB8a0DgeqcoD8bKKM/Xp5a8fpOuAQzfMt4upGa5DD5mR47ahh1WAqtVIts9c/IJuwlA
	r3SwkTge5qK307CBcuhb/LrGNIfrUEBsAv4VSnUX+L2FsKpzRIWlDED1VovCw6PU63a0QuPt5DD
	L09OfrGy2Z/7p7tlgXgLyoaHTxcX5fzApgAf9AIvuToG4IS4OKl7xBgtz+qdBOKSyhO9FIKZfLs
	CfSv6vM/19A5FIC+2fdrIsxijGXM2Kwbb9FLv08YJ8efmaFYP30XU7MdzXUK2ypUAeyi6GDM0FU
	oQ4wBAAIcc92GHQvb6tiPHpc72QcreQznqERGDsbp0Rke8FxWY3pP6TMlopE5/hQ3zHr394xFQt
	0JOjbqYWLoZB/dH9HtI2xMv+p
X-Received: by 2002:a05:6214:ccd:b0:924:9647:4894 with SMTP id 6a1803df08f44-9249fba1b77mr357066506d6.2.1798437991686;
        Sun, 27 Dec 2026 22:06:31 -0800 (PST)
Received: from WaitPleaseWait.home.arpa ([204.111.33.226])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92660890250sm89463336d6.7.2026.12.27.22.06.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:06:31 -0800 (PST)
From: Nicholas Gould <ng.contact.secure@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Nicholas Gould <ng.contact.secure@gmail.com>,
	Your Name <your.email@example.com>
Subject: [PATCH] ksmbd: always initialize struct msghdr completely
Date: Mon, 28 Dec 2026 01:01:30 -0500
Message-ID: <20261228060130.211528-1-ng.contact.secure@gmail.com>
X-Mailer: git-send-email 2.53.0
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
Signed-off-by: Your Name <your.email@example.com>
Cc: stable@vger.kernel.org
---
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
