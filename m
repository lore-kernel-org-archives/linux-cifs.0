Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798298871;
	b=JF3zyoMCP60fj6/K+AKgggMyLTs4kc0ThJxMZRKwzR88227Nep9bP1l093pD+IjxNBLg
	 85bUbQemEhLfhWLNcVF0bu6R9TKo9UIrYfmFA+c16RT+630ZZyY2VTZWxCL8lKq98T9Mu
	 KUjOk4zolkwfXAFkN/QJfPmlH9H0OS12BEkzb1w4ttjdN+48f3ixHmmqiW7dD42/GPmoC
	 S/MHOfXKfGfyMNtAhqbDNZC1/YhYFi9jQU7wg+sD8oAMV+89fDaCg+r1pG457TBOMukxD
	 DLXngHOgo//itUHqdKpww9vaCgETgQbr7w6iL+rhwaqi5T2dkV0Y14KGYhzD9HQ3jDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798298871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7aju2B76mNx+SufsozpSkmmJ0LcfpYjzHUKUCmP8fEQ=;
	b=30ThJzB5LYiuR7wVqyuvI0WJEFdDpyfrGg4Om4Dd/AEmCCm7JNfl7gdtWHfbJbMRxO2o
	 YN68ymRD8fgL4GYxmZLG7NE5Wzmsq6YgchpRzW5byU0wu4GRPO+KeFfTVs+m53xczyuF1
	 r4u3HG45y3zRFF1pAYMzeWaLbqE+vJRx4q9p4VxSIaD9Z1/p5hU0o13WcG1Nnjdkb2zng
	 6icES8aeluJlQqdti2TLevUFc7GyAURkqDRbOA9yOMqiASo7TcMz8lJi55/rNKsXRp17A
	 /JaZcHHBnsfn/PPp7Ube/6x7T0PIxIg9CwL+Ast+SfopG+evVkV8NzTCKT9PPn/HWPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoWmj5EM;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEC35606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 15:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CEC35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aoWmj5EM
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce3cb325425so1740014a12.1
        for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 07:27:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798298870; x=1798903670; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7aju2B76mNx+SufsozpSkmmJ0LcfpYjzHUKUCmP8fEQ=;
        b=aoWmj5EM3qifPIkFopb1lsJoFnqphi7GqBDAbc1LHWrTrGhAIOktZSwRtYdL3rkLIn
         LLlg7mq6YtuZgM2pDmXm1JNBPVpB1aEXdlWFylIpj17xM93iGYI50H92I/15QYEp2SXB
         QJPtDATJO4TI7e1soYCI76aqKw9uqud+TLtq69MkdmOoxu/2OdOvBqPSvIJb8vMQ00e/
         XKVmJUXjC4s3Pr9+gTCouPM8ijS4LxZXDyPSZkX7EKNzXybS0qRwUOTwcVoUqu+TnwFk
         eMz+DRJ60NjnAZyyaCQDOiq6bey+XISpjqxSYPitBJpAmhFvs1C8NsTqxAgAlxBq1lcQ
         WV4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798298870; x=1798903670;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7aju2B76mNx+SufsozpSkmmJ0LcfpYjzHUKUCmP8fEQ=;
        b=EBJM8MzRynN0Pq0Gj27TXPjz9hSjpTTinUn/OgTzrxX5YaDW/i2aUPW3IotycMzcgg
         cVNT0dwi5sOm+NTVnYD95/RqkZwDoH7FratnpGBNBVmMQdFVvKo2v9gfES6+CkPl+MBg
         B2NZALyx+AcPbl7ml8IlFolfkm9bTCobEJLztfkolt1WMChor/GPpEPPF3GjjjCO55ou
         YWEkDmKARMq4VFgoW2NGV8iHMVYp4eel36y4ni0GiblyI+UtUJTHhyLDRMlnb5OQ8URI
         7/cR8iIBUTXnjU/9LN4QyZeQpfXjV4n39r5kgrJFYu7eSwrfxQsk9CpidmCh6Lxah0ZC
         WKEw==
X-Forwarded-Encrypted: i=1; AL+hErF/KQ5PVeD3wE0+teVLI6L/iLZlpZwo33M+kcGU2Exa+dT4spl4dh7QDZt/PNFQWVcuG0vY1TZRCbFx@vger.kernel.org
X-Gm-Message-State: AB4q+uGSaW9O25NgvPjWTRAzdR/V+S2I7M/bapKD7inKB43bhJOj+a3v
	6iFDQpTzlZ2g2xCbAnhNpru9B8YkHJH+K3eo+QZSSrF3WPQ05YxiI0On
X-Gm-Gg: AZFdTZcy/lpizY9aQQ7YFU2c4im7SEHDliitYdCouAwHbHc1q9ajMQzyolikifo7fXi
	J8vcMaZ7/y2/O5//lPKcsMh5EAdXzr4g5EamuNQecMzn2CZN6Q5uKTs5dtJ6H3TjKsEAvl/Qb9N
	9kyYfA27ZmqUuIg6lYr7A51dt/7aIoAVadPYM2H5I0teLRRgUVYPbv5vIGCrKpq5Rl5wvQwkPJA
	BQigOB6z41TP2/6DePAShxXYZXo1mK3o+fyNw48cyF45HSF7XX4SPASJ3GNIWjcqLhn3/xFgIDw
	tPrIBNZ00GK3Yy1CMsQgfcZOBxBrYFTpOnJ4WAo9OvkBCjdYKMEaCCloRuduv2j/D+RoHkcv2eU
	SkUnyfgORw16Ok2l6os7ojrZ+WNb/XqqFnkrs7BQIhmfxn/ydhzKuXM0o/uGdlChaerSlcPSRox
	dnUYuz2YdUDV/P3J7oqkTD2cN/w0rCUY1Rl/cNNUfNSZ/vWalu0wJQRKR/HCU9wVp6wR6CWqeXP
	j74CBkeJZ+y2i2IhR5fa16YeOLU0699BoWKVfNfkdioGdNjhUEDwmu1sEBdnh/k92vYibQsjR8N
	VFKCXAhKGNN6Aar4EHn6LYDoWUXkuxv82RGOaowp/1uxh1Zlsv0ndHS1n5Sc6DreIctHASRvctn
	6wEQ5nbLY73ErPjGk3LsT
X-Received: by 2002:a17:90b:584b:b0:3bc:c6c:ad9f with SMTP id 98e67ed59e1d1-3bc0c6cc360mr7064420a91.31.1798298870010;
        Sat, 26 Dec 2026 07:27:50 -0800 (PST)
Received: from localhost.localdomain ([112.158.7.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm34106359a91.17.2026.12.26.07.27.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 26 Dec 2026 07:27:49 -0800 (PST)
From: Jiwoong Wi <dwdnlzj@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	bobtobabz@gmail.com,
	Jiwoong Wi <dwdnlzj@gmail.com>
Subject: [PATCH] spnego: serialize access to shared Kerberos contexts
Date: Sun, 27 Dec 2026 00:27:42 +0900
Message-ID: <20261226152742.88311-1-dwdnlzj@gmail.com>
X-Mailer: git-send-email 2.54.0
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

Each Kerberos mechanism keeps a krb5_context that mountd's worker pool
reuses across authentication requests. MIT Kerberos requires the
application to restrict use of a context to one thread at a time.
Concurrent requests can race while updating its error message, causing
a double free and terminating the mountd worker process. A client does
not need valid credentials to reach this path when Kerberos support
and a working service keytab are configured.

Add a mutex to each mechanism's private Kerberos context and hold it
throughout authentication, including error reporting and cleanup. Use
a GMutexLocker so every return releases the lock. Initialize and clear
the mutex alongside the context, including setup failures. The existing
shutdown order waits for the worker pool before freeing the contexts.

On ksmbd-tools 050c9a21f30b23ab814bff10a299cbe21d1fc937, an x86-64
QEMU test with ASAN-instrumented MIT Kerberos 1.22.5 and mountd reported
three double frees and three SIGABRT events for 2,048 failed
authentication requests, sent in 512 waves of four simultaneous
SESSION_SETUP operations. The same requests sent serially produced no
ASAN reports or aborts. With this change, the concurrent test also
produced none. Four valid Kerberos authentications succeeded with the
patched ASAN build, and all four existing make check tests passed.

The vulnerability research and validation were conducted by members of
the Tobabz team as part of the Best of the Best 15th program.

Fixes: a2431ebc6d27 ("ksmbd-tools: add SPNEGO-based Kerberos 5 authentication")
Link: https://github.com/krb5/krb5/blob/master/doc/threads.txt
Signed-off-by: Jiwoong Wi <dwdnlzj@gmail.com>
---
 tools/management/spnego_krb5.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/tools/management/spnego_krb5.c b/tools/management/spnego_krb5.c
index d1e6615..4bacc7a 100644
--- a/tools/management/spnego_krb5.c
+++ b/tools/management/spnego_krb5.c
@@ -38,6 +38,7 @@ krb5_error_code krb5_auth_con_getrecvsubkey(krb5_context context,
 #endif /* HAVE_KRB5_KEYBLOCK_KEYVALUE */
 
 struct spnego_krb5_ctx {
+	GMutex		lock;
 	krb5_context	context;
 	krb5_keytab	keytab;
 	krb5_creds	creds;
@@ -184,6 +185,7 @@ static int handle_krb5_authen(struct spnego_mech_ctx *mech_ctx,
 			spnego_encode_t spnego_encode)
 {
 	struct spnego_krb5_ctx *krb5_ctx;
+	g_autoptr(GMutexLocker) locker = NULL;
 	char *client_name;
 	krb5_auth_context auth_context;
 	krb5_data packet, ap_rep;
@@ -201,6 +203,7 @@ static int handle_krb5_authen(struct spnego_mech_ctx *mech_ctx,
 	krb5_ctx = (struct spnego_krb5_ctx *)mech_ctx->private;
 	if (!krb5_ctx)
 		return -EINVAL;
+	locker = g_mutex_locker_new(&krb5_ctx->lock);
 	krb_retval = krb5_auth_con_init(krb5_ctx->context, &auth_context);
 	if (krb_retval) {
 		pr_krb5_err(krb5_ctx->context, krb_retval,
@@ -341,9 +344,11 @@ static int setup_krb5_ctx(struct spnego_mech_ctx *mech_ctx)
 	krb5_ctx = g_try_malloc0(sizeof(*krb5_ctx));
 	if (!krb5_ctx)
 		return -ENOMEM;
+	g_mutex_init(&krb5_ctx->lock);
 
 	krb_retval = krb5_init_context(&krb5_ctx->context);
 	if (krb_retval) {
+		g_mutex_clear(&krb5_ctx->lock);
 		g_free(krb5_ctx);
 		pr_err("while initializing krb5 context\n");
 		return -EINVAL;
@@ -355,6 +360,7 @@ static int setup_krb5_ctx(struct spnego_mech_ctx *mech_ctx)
 			&krb5_ctx->creds, &krb5_ctx->keytab);
 	if (krb_retval) {
 		krb5_free_context(krb5_ctx->context);
+		g_mutex_clear(&krb5_ctx->lock);
 		g_free(krb5_ctx);
 		return -EINVAL;
 	}
@@ -386,6 +392,7 @@ static void cleanup_krb5(struct spnego_mech_ctx *mech_ctx)
 		krb5_free_cred_contents(krb5_ctx->context, &krb5_ctx->creds);
 		krb5_kt_close(krb5_ctx->context, krb5_ctx->keytab);
 		krb5_free_context(krb5_ctx->context);
+		g_mutex_clear(&krb5_ctx->lock);
 		g_free(krb5_ctx);
 		mech_ctx->private = NULL;
 	}

base-commit: 050c9a21f30b23ab814bff10a299cbe21d1fc937
-- 
2.54.0 (Apple Git-157)

