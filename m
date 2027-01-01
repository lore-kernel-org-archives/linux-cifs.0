Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798793984;
	b=uSVHsJvG61qX0LSfi/QK9M+7W4xWsCi4u6eRJGqmKi5osjpVpIoW+Z9BFE5k0umpv1ym
	 976SGbkbvEZHxKwR6rQ3CV24A+vsNcXr7+Tg2URM+VTRj4ectWUqMMgOEoD8ehBG2NGl2
	 bjOP1b6WijfQ1Oa8Wr5EkZQwfRY60Scy/V70GWOhlttInr60XTtnEPAI7B/rTeYhJ6fcV
	 1UJS2GjlGFE8rySB38kavPM9aL5wdkFxrORMQbcKtUPr2Wyux7W099HU2qDkXRzg+QnV9
	 yn+kTlfpB3iZDtbUFYDBv2EI0WnIQeM0GLo1yOEW+tH+5xiBwRObNpOR6eC+bGdsMig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798793984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BCYfXTI+3G1PTgLZutB0patm7xf66jb4NbtR7pWFX+k=;
	b=zVWkpS6OGKxIVmQ94yHBv1K7U3FT81jb1KgsFsimAN1enXYpkVCzg3u2NVJUZoewONnQ
	 K+p6lXMrtbvj51YlKeDwtzo3rTfDi6H6dx495NuPVjsNV0HZ5qJRt01tmNvlkS7NAnWf0
	 7QPQwrp+UAc+GLVHaj18Zv7ptAlisq0Peo44prlTZO9Qm4yGueEORmR3OJmP2w0Z0v9Ke
	 C2yuhCPTElM1nDfD2pgAkTqvb9YerjZNuwD5SVVIgYamRt/oThiBf9ju2lJkMT+Yj00YV
	 q9i5op6WjSHmC/TAv2lS/JEdCWABRIYOlbD0aoXTglgvGIQKG2v+8lUYprtNJ2Kmtng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MstU7Q7F;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DAD4606A683
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 08:59:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DAD4606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MstU7Q7F
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38a2a394335so11521552eec.1
        for <linux-cifs@vger.kernel.org>; Fri, 01 Jan 2027 00:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798793983; x=1799398783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BCYfXTI+3G1PTgLZutB0patm7xf66jb4NbtR7pWFX+k=;
        b=MstU7Q7FFfCbFA7LcJKiRcn8CRn0rnUC6KVGz5VgQ/V6nv5MThuj2kJZfqgq32kKZS
         IVqS0z8wZxHVgt4LzCpsPBE3SSEkXyDhBqAz2z2niJ4XfqCb6bdbOKw3fKo23uf4BrDl
         Wjr0NzxvKw/9HFhk/nyQBZ5YyiVT9LYPX2j7CsrNrQDLUGMxuCXLwM5adaFu+r+A8yx/
         BpqElHCc/ni7e1I8KzxueRVZ8Of2gitB1h8dnff6UB8mgTZ9+S5rGe+DfY/A4xxULDX5
         w64oX6AByrbECwYw8HsklGEGQxpHQML3cUdPXYoVFH/D6Do7D+DczqE/Y7sa+q7QibLv
         Ovjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798793983; x=1799398783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BCYfXTI+3G1PTgLZutB0patm7xf66jb4NbtR7pWFX+k=;
        b=eTVJT3mvqfEAjuvu+Ufw4B1erAoYtobOcoIcpGbbeFH0bw1cYWsqSLyuQcMrTHog/Q
         JMlSekYMsO/uIfKYVKgwtUczABSREXJGggfmLffcXLk0AbI3hWk4fY35rzT6AR65G9so
         2c9zhRCayjwS/u8WGwPyd1NVsDYcKTEatF2zEZ1CBM6XvVhnXukzz2HQ6LxzER3bsZUL
         o2zsTT5jYHAA/fmoFBumlapH4I3KaEnUwngaGE6GTmWFrMaYGNJXkSA71IogTrXQRiBG
         nUwet6lMdm4oGwtxQG2TT5KpiubLXJpyDLF0ChTYrK2alEUIMLtuMV2IcxdfEXk1SAGt
         oXXA==
X-Forwarded-Encrypted: i=1; AL+hErFmK2LE0oe+lwBcDK6f+W7fBIJfEZsN/FczoRoQ4iM1jPD6VKPiRe9ZqQR26RVkQImS1IOEuxOwTGQL@vger.kernel.org
X-Gm-Message-State: AB4q+uEiiYGXI756bgzwF+uBv+1xD/Plo7vj/mdR6v6Twt1OtVvE9zHS
	j92vh0SS91cv4it+OADlUr8IKCvPzkUhcw0S+RU6gJJdKwVHLGW3YP6Q
X-Gm-Gg: AZFdTZep6Q3b65mtTBYvtUiy8haleU3Bkh9yAOziATrzy+ij7PQuUscsUIoth+1htmr
	aCiQVGsexb1haRzvIvxwN1CJz+8gDFDe4FXpQnyKodVsBKI1tV/OnPyfWLSaRgXr48rZDLEO/Gc
	F3rR+RoYjMjfTb8t6N+AXvHskYtbUtPhBvUcS89YC2EDNzAw/CxEsUJtvAvtWVPSBv9ypxFBuUs
	NxoryuIurZ+PhkUjHvw0n2Mwao1Soy/Auevl9FqD6PSALnCuw9exK1bMQWTVjUbD7xMQspnSs17
	8cIpL+7ZC5QipMnWLsM8hZffWjNPwJ0ipzuB1A4TjIgVF6P4TC5ZGGG0u/YYoqF99DavFaup4eO
	2sHaW57X9u9yshDZctXfpiFNgl7J7jiyP03fktclj/6hCIqIXzL7nnf+Pf7Vwhqm7j10/besbie
	eTs63TfQf1QvxnyNU8Bkp/FdgTjiNUCFt+/wrOo2MHA0BFWOfgoukCag/vPQyGf9Rsz9V+h3ZQZ
	cDe99dFKjhNhGmyhw7t45xOCMkoAkfuZu+nk0dgMFQpuROJOXZL5MQoAwVtpvzG5GqBgPBrJmzI
	Vj6N1ZLwzi3AcBQuEMGo22ANhrg6+xWRpMKoAUQOCAXhf/guyG5FC+jH2uvPGL+e3Nq02bVEDa2
	SOTIPol8jZStvq72gHI0EvxNXm+cVNB0VoGbWZZ9jREA=
X-Received: by 2002:a05:7300:504:b0:379:f7aa:1013 with SMTP id 5a478bee46e88-38b182a901cmr48191995eec.15.1798793983380;
        Fri, 01 Jan 2027 00:59:43 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38da5a22b2csm4074623eec.24.2027.01.01.00.59.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 00:59:43 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.6.y] ksmbd: refuse encrypted messages that are not SMB2 requests
Date: Fri,  1 Jan 2027 00:59:16 -0800
Message-ID: <20270101085917.24795-3-macncheesetay@gmail.com>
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

Close the connection unless the decrypted payload is a complete SMB2
request.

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
Tested on 6.6.167 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 2f5c0e4..c361373 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_abort(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_abort(conn);
