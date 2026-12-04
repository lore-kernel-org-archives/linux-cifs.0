Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397298;
	b=sYaAArRxINTqxCPf5ij27Azr6Dt1N0ym2MGvFRuq87j3jWH+lbE6fttqOa+jOk11SNak
	 wUEefrJmqDKAPIGwc67kO9cV0metlF2/vz4wQUjQxpk7YXTCksn2hMm94OOnTtGabMT24
	 Zdz6/oR/hhOIIsKq+IRWPXv6yi5Eb6YBk7kNlUimgPtuomoEyOHOsXuCtWwdpMzzpAjaA
	 ax32eSnNdBd5KIfEDkGXL2iS8mn84QUp9Yixs5jlYUnoTPWQodVbpXgXmgrZnbLJ+VZ+p
	 uKrBbTpXHHRqnYHWdM7NlA0MfICWPJog1qwizCWEhqawooITh7tt5UoOXKaBu8RQB5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397298;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CMtFeDxb8t3+Mcbz9X2EwoeM6Lj25EVKDCcFAYqoTLw=;
	b=5sHfJr2Mr+vVUzi+LK8taK9e/Stb/GajkdbmTM0rbFdnqPjAJ7VDHdyWgelAJkzQe/Ag
	 TmbucLW6h/TGPR1AEheWS82sTEfiDiwAmqrZ44TLj6eIfpyIrjl/340oWv+LsauksgOvD
	 aV5Rqx22nmxTWvD3hqhSgQHlIdAY/r4k5Gqt8w94MGjI+8DTxE9uO/ozTizCocOXestAZ
	 +b3F2x3KiwP5VrymHdZHWklACnVxV0O0stoRiOL2FU4ZxN0Kh9jmSwAkVd9EYPf7GQwm+
	 Rk6KbwPlkMJ4I7f0MgnGinqUVuVnXL5TbMxPGrH0+Hn/L31dm24FtxC24weIt+PRJpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=GsBBUHom;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC971606A338
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 15:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC971606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=GsBBUHom
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f0426a65e0so6846405ad.3
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 07:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796397297; x=1797002097; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CMtFeDxb8t3+Mcbz9X2EwoeM6Lj25EVKDCcFAYqoTLw=;
        b=GsBBUHomvhjPII3rakfNR4xezWvrlZwRozp+LoaKIijGfBKTNsjPE/kO8ATWGd5YDs
         WfO4CKnW/9QZvAboXaV1N12L+WL3DUCAC5AtyJHRfUmXHBctvuzsHFLJfG+suMFfA8YD
         CiQVzAFYw7KjcCVyFeUBJY+uxzxFXJCg4Jk7E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397297; x=1797002097;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CMtFeDxb8t3+Mcbz9X2EwoeM6Lj25EVKDCcFAYqoTLw=;
        b=jlqd5aYx2HxAFU8uN2U6VXWAU2ljAdMWFee+Z5jRh3yksDINcFbnTuvp+UAc5Fxceu
         NowUnYXS4gdrH+Wr4mdklS1Uf/VfClbF9BmQjHmCsG6GJ237FMIsvJZ7P7x2gNp3xJPb
         gs01rzx3fhJlGmoDyRM5EEcslZzS+n5bpPlFf0ZMGym+sLnUFWks0/Pg4abShX/zfy42
         nYdEL0Bh6cnwl81ivTrGSiebyi3u60b7su7BMvYK2a3U7Zu2rWK9FeLTGhYKrKLRSIky
         d7t3eidkPvLsAg3zZBuRAN/DEeoD26ev7kncuGkLqR/iOgKxMsrV/kU12yppC3svPVrd
         dn6A==
X-Forwarded-Encrypted: i=1; AL+hErF7Vq0wGzbEpv9dUHBnSTOzojbw3YpxX3Sp2es42UtNBkc2RYpbZW3beILYbMUQwc6s+3KthoxsCQFK@vger.kernel.org
X-Gm-Message-State: AB4q+uFGPzSNnePSIjHngZJMqDrZJ27e6xlAzSKmjlZ84iDTRbefwhbM
	Hvjq12jS3y6iYHUZazPV8PIobH+vTjKKPQowo4COmhPWYvseZKlbSxZS8b/tVrHREpQ=
X-Gm-Gg: AZFdTZf5qx7ZzX41o9oXxwohPxU8mjhSSdQatO1Cr9weG0bON82JiqhtWSX/nxDXLdr
	4TpV2l57CDOCElPeKijBfXfxg69oZLIFIZBlwNqA5K1iZxdlXbmxYPNgCJuKT3dWPQ3/GMzfvq4
	4uRh8JpIhxlKn3koTo4dDNId9zmNj6z94j7YEb6/+ax6kIBi2xJEpptIbPeszGF9wYmF6fWOpW+
	N1KuTSBSuZUqXkjLxC9u1R/aM0eenyyppCZssWxfRb6Iy1qGiMdq/ovZlHsqy58Kk5rWt1ho3iR
	nYubfDJQw793EKYvcAvn2zbIpvVhepHs8bcm6G06qnWPgF16NzwOtZEMZ6V4nMYJyWDVN1n8MCc
	HsqLDQJfVWyT+47kR5qSX9+23VjwimKGkFICNSxitr1T15eGheCXarBYZZgGfKhNpWbZ6e4sKTq
	/+IL8Q9SUcswD7mjHeKXQRxgD/MIFNk7fZhunRD/Errp6R16Wx7+pDOz1jGsXkSpezCZE3zL4ns
	28RAwzceagsxST/qFMtLCGRk8mD6Fuxg+kDSHDNKwfefhBjObu6sRHOcbjGsf431DFuMuTGT5l5
	ieioje8+p0G3vc/hmvercwcruQZyKD3vBXMrope6R1+cFRqB1wRrIUzvNEda0job1j/FGaipUka
	xOhY9cCN5jsmaTgd51C77GW9HNHOK1GXr4lxAveX/59ctr3R9JAuFxPV1mZv70aDm
X-Received: by 2002:a17:902:f706:b0:2f0:4f8a:c166 with SMTP id d9443c01a7336-2f1ba181c8emr19257125ad.56.1796397296863;
        Fri, 04 Dec 2026 07:14:56 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de128c2110sm1756325b3a.27.2026.12.04.07.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:14:56 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ksmbd: compare the passkey lengths in ksmbd_compare_user()
Date: Fri,  4 Dec 2026 20:44:51 +0530
Message-Id: <20261204151451.3533017-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in>
References: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in>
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

ksmbd_compare_user() compares the passkeys of two users over the
length of the first one:

	if (memcmp(u1->passkey, u2->passkey, u1->passkey_sz))

Each passkey is allocated by ksmbd_alloc_user() at the hash_sz of its
own login response from the user-space daemon, so the second one can
be shorter.  ntlm_authenticate() makes this comparison when a session
is re-authenticated, valid or expired, between the session's user and
the user just logged in, and when the later login response carried a
smaller hash_sz, memcmp() reads past the end of the new passkey:

  BUG: KASAN: slab-out-of-bounds in memcmp+0x8b/0xb0
  Read of size 8 at addr ffff88805834a120 by task kworker/1:0/26
  Workqueue: ksmbd-io handle_ksmbd_work
   memcmp+0x8b/0xb0 lib/string.c:665
   ksmbd_compare_user+0x82/0xb0 fs/smb/server/mgmt/user_config.c:108
   smb2_sess_setup+0x222d/0x3610 fs/smb/server/smb2pdu.c:2402
   handle_ksmbd_work+0x4d7/0x13d0 fs/smb/server/server.c:223
   process_one_work+0x6f7/0x11a0 kernel/workqueue.c:3497
   worker_thread+0x417/0x7b0 kernel/workqueue.c:3580

  Allocated by task 26:
   __kmalloc_noprof+0x357/0x810 mm/slub.c:5556
   ksmbd_alloc_user+0x122/0x2f0 fs/smb/server/mgmt/user_config.c:60
   ksmbd_login_user+0x7d/0xd0 fs/smb/server/mgmt/user_config.c:28
   smb2_sess_setup+0x2172/0x3610 fs/smb/server/smb2pdu.c:2375

  The buggy address belongs to the object at ffff88805834a120
   which belongs to the cache kmalloc-8 of size 8
  The buggy address is located 0 bytes inside of
   allocated 1-byte region [ffff88805834a120, ffff88805834a121)

Users whose passkeys differ in length are not the same user, so
compare the lengths before the bytes.

The lengths come from the daemon's login responses, so this takes a
daemon that reports a different hash size for the same account on a
later login.  Like the upper bound on hash_sz in ksmbd_alloc_user(),
the check keeps such a response from becoming an out-of-bounds read.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: a58b45a4dbfd ("ksmbd: set RSS capable in FSCTL_QUERY_NETWORK_INTERFACE_INFO")
Closes: https://lore.kernel.org/linux-cifs/ksmbd-compare-user-passkey.20261204@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003) with KASAN, the same config and
image before and after, only this change between the two builds.  The
reproducer plays the user-space daemon over the ksmbd genetlink family,
answers the two LOGIN_REQUESTs for one account with hash_sz 18 and then
1, and re-authenticates an NTLMSSP session over TCP:

  before   KASAN slab-out-of-bounds read in memcmp, from the call at
           smb2pdu.c:2402 (on 7.4-rc5 the same read came from the
           valid-session call, then at smb2pdu.c:2344)
  after    the same program runs to the end, the re-authentication is
           rejected (STATUS_ACCESS_DENIED, as before), no report, twice

 fs/smb/server/mgmt/user_config.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/mgmt/user_config.c b/fs/smb/server/mgmt/user_config.c
index 5efc3d7455b9..2bebf1ca0d80 100644
--- a/fs/smb/server/mgmt/user_config.c
+++ b/fs/smb/server/mgmt/user_config.c
@@ -105,7 +105,8 @@ bool ksmbd_compare_user(struct ksmbd_user *u1, struct ksmbd_user *u2)
 {
 	if (strcmp(u1->name, u2->name))
 		return false;
-	if (memcmp(u1->passkey, u2->passkey, u1->passkey_sz))
+	if (u1->passkey_sz != u2->passkey_sz ||
+	    memcmp(u1->passkey, u2->passkey, u1->passkey_sz))
 		return false;
 
 	return true;
-- 
2.34.1

