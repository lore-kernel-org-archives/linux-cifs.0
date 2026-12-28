Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798438412;
	b=VWslOe5ewVpIHBnZLzvbpabCuCUSS1kPJJ/K+PzGr7R9aV2ApcoSL/0/HdDqXg3yDNfy
	 pEvAxYnQqGZ2w0aQ+izUwEl4RCBlulQ3xrdjYnqAz7rYTriYzf4GrqRfR94KTM/HPJFhu
	 /9I1rtT1RmGWMdAukpsvIWWTOa8+zMyUJ7YC5BVjd/YzHnHB93m78a8w23G2Is8gMl0VE
	 7B7Oi7CwtbDZPrefAQaX10J1fP6p8d2fUv2NWO6L3vUTCsxkOyuyxIxvcRR0/Dv/OJn+C
	 nlm49s7p7sLduxoqZsojtnKnXVRy+mfgd6JyKVpe3ZTFR0bbCYdk7JWAnnZ9Z5JLO5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798438412;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
	b=BFJ1UUKv5xrQt7If7CVOzdN1fLJoxD61PjSUaNW1Gx1FALvkEx/PSwxEJRF6xggvsNsu
	 Et52d3+/Fgl/l/T3XHH6YhU36ORV0Wmsoo02sjbJ3O0zjXvM8u0xPFBBa11dA8Cxi5ESo
	 wB5cj7VDyO+e1soXvnBrV6AbprfVw7YcYkH8GJo2320OmTpC83KrNynTA17RbJhwBUma6
	 b1BnTXMekjU62aVlQKrp2weL75L4cW/2IJ6rN19eoD6DcbJ9OlH4FH0uKSdW/tzSflyFG
	 VsaKh3Tw8ItNeIdS79nOkTP5FaaGz71rR7zNgbAh0qZOKZvVBjO7nL6xnR2nwcSZG0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OL4QInBo;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D4FC606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 06:13:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D4FC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OL4QInBo
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94b098d8ce5so390914185a.3
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 22:13:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798438410; x=1799043210; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
        b=OL4QInBo319vkqdrSwG/q7wH232snTTi8AeyEy1qxqi2jd8eEiFSKxz161iTyF+rIR
         3TAt8gyFfPPVQHAQYtiZTPBxSb/nOgMnN7v4eqP4D8juXYNv0Lougo8uYaDQXhjIGoFf
         TwGZ6x0eMUBnrtOZ4gd1AGGysTgMvQfqLmfkjaLHN1OPCplWr0S/dakDXs35PTADfTCE
         f7XHrjNFS6BzAAuztAvpam0NTtQDQv675LaziJobdQ7BHGF0xdZc0wmG9HQzF4t0vRK6
         J1y9AHKphPYbwGA96dwd/gXk9gixG8f7COAFlsab0A1rpsJK1Svs0DVEYeeDV3tXYv/s
         A+Cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798438410; x=1799043210;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FVQfgf4k8fMuqcMPSa0GvkBVIF5DFPvosiv/Fk4rWdU=;
        b=JOCwdIJ/KVazcO0dHsXz4+9OAbbYcmRZ7HeBgKdt55LPW1TJXyNsyKyLs3K+XpAqaV
         JNty9wpTKwCnqbnnRqyp1l3oSAVWm2cyTqosCbgs8cLTJGL8j0+06VEXPTZteydWx4sg
         UbKqN0STo/XsCJSFMbhTHLy3wYWshPtasPZzMFRndffVlbLGtSMxS4O08GvsF4zpNwv9
         bbiSvlhN6MPOf/rFIiiK2heOF1xHjVBq2hGnXFO95MjrjlYEPRUvxNHMx1l6KAzQWQuC
         MZDxzHw8vWY8x0heBjj7Q+vfc+NRy2nuz10VWCSRN6sachaw579LwTwxROO0Q4nAmkO8
         ZLjw==
X-Forwarded-Encrypted: i=1; AL+hErFjCDmvFUEBbPp/rfgxgYpkwicOHh5UwRaE2Otd4Pbd6WMk6VmSu5xmO2soyAfaAdKKtP/ly33ip6/D@vger.kernel.org
X-Gm-Message-State: AB4q+uF1uTYRuV4ETBqFCuaKLDJk0YFpx5g3q3AdGEk6RviGtKbEn3WW
	oxk5lK0SSAjQN4JyMnvAge66+2mPy29GfYqMQQH1ZXuR2Kbt1yVxaBWr
X-Gm-Gg: AZFdTZdOhiAvDFOzzREel85nYoiTfKCeJF2xeOiqyfUtYShIotMkGXGDPOirJoeTmSw
	LXBMjnbBXqeeoyMZAzHjL9AIzVhRt4g0ughFcEmdoDgLXotfSF6jvYavP1Vm8pQeAJ/eXr2jGp1
	a9Dy+L7P5Ik23WoOsRmbXqadzCx6RvbSwXbPg6Sbhtc0uXTMGs3Ad0V4Dj/xGCVUtXf8abhk5P/
	BM3RrKxb4NDMfR8U8utIdLFWlSAbn2zrFkg1Pz9b9xxHcHEyy3XjfBGWKDqFbBQC5U02EV4hkBw
	0rDuXSdc3Clb/vNqOWc6RWakc90cppDSoplPTKS8HFCFHjK9ZGsJuUxsBLyl+J8c7D2didVeYlf
	rh1Ly/8jb3gqLwuKiR985xP3ibYoWofDVoX8X/HuurXgTDDSn+xQ193jDJJombiczOkMi2nsIxJ
	5wJ6GutLLJdSc7jHkcSLlrfaz6m6yCVZ7UWRCVWWYkFiZeHcDwCTSHfZlTcv7dcUXIctziuG8fC
	L50ltVQ1QV2U/+P7wg6fWY+V6cz8xm5f6Zsf9a3zeu1M1WO95hlIRtyU8IzWaxlhs0p+OEHHh3A
	ycyP3MdT3fnqUGzozAF8Hcxg14QTGBjcSOILUS5zCU/bWcdBkadUwosqEVP8BEJqn4lJSTu4bSz
	x9sc=
X-Received: by 2002:a05:620a:198a:b0:94e:4830:40c1 with SMTP id af79cd13be357-9562e5cf656mr3398627485a.68.1798438410536;
        Sun, 27 Dec 2026 22:13:30 -0800 (PST)
Received: from WaitPleaseWait.home.arpa ([204.111.33.226])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-952f9580240sm1961958685a.40.2026.12.27.22.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 22:13:30 -0800 (PST)
From: Nicholas Gould <ng.contact.secure@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	Nicholas Gould <ng.contact.secure@gmail.com>
Subject: [PATCH v2] ksmbd: always initialize struct msghdr completely
Date: Mon, 28 Dec 2026 01:13:27 -0500
Message-ID: <20261228061327.219738-1-ng.contact.secure@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <V1-MESSAGE-ID>
References: <V1-MESSAGE-ID>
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
