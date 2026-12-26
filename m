Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253520;
	b=eK33/LOvYmTL+yBkxZPLpPtM8Rru27BY6DMCytgpjP0wokxiZSm7vegnhwLcq0DEIP4M
	 cy08AoteINwah4weTYRHczufE/VQAqqKPhPhXH7xWtEKvgwIVHE5EqZJEOQR69bUMpGlL
	 BLgYO9u9rKFB1ismEGqzfm0UJZyhOij6+ki7yfQYCMmh5O+oek994d7VwSlXGcOzQlAb8
	 xK+9vD/8cP+AFO36w7vFqdquKBf8+VjRfkC2w+As86o0OcTv8ceFodPSkUqzhtNKVIhiC
	 +g52XyVMynAMd4z8lwknOvDXQZlV45MGKSZYUx3FYd+obH7jep8ilevUVCvwklR+HCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LREE4wQXFkZa5oL3T3dyXaz1p0uFBxDnkqFNSskqA8Q=;
	b=HAmpUJA7lVcuL5zDnlAjKRWky0z4cITQWmNs5RhoFiwzpXhIuqeyqMM6SLHLBPH0ZrVz
	 3qMKhk20BMu1mP0JFxrHeaz0PjtPwp0afM9xhb/aoGfInppo6VdaWcLd8c/PocBWQJ3KZ
	 DvqBveRGmzoGtXwWJd9FctvPYCiZzlgH6upgyPqfXdXx3TY+gcH+LwxHXXtTH9e98Xovs
	 UnBdlEzo1uwzxQZ+V2kInjT+IgBU7kLTlrTCWioyB3eQ5Co+JHiwNeeREI8SBEfiRC2Yl
	 qE3A0YZlTJc0zC2yh8sxqpGck+1RI2QiZmxafIr0FROv6fHVRg34nZc5MnLyCkmSkVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpOqMRQL;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87412606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 02:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87412606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vpOqMRQL
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a3a7cb097so7396995eec.0
        for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 18:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253519; x=1798858319; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LREE4wQXFkZa5oL3T3dyXaz1p0uFBxDnkqFNSskqA8Q=;
        b=vpOqMRQLfSwRA/YFTeo5sOSozest/QqO5k8aBkQJBasYA6GzINRYkaOsVyNgvo3ngl
         yrOS5D1Z4mV+eik2ADdtoXEvNlw+nM33DOIC1PYDanqwRuec1cC/CevinHHEGqSVxjWV
         /1mdqr+/rNz7rEjwlxCcQaDUAGl4QhN/LXX2TAJMRjX8Jlh2CKRKTnXt+ZBNZDS54lsL
         tZAAmCKQQwftbiIVHW7efVnx6WGLF5h+0AhszJtGkbNW0/C9BeXnMy6QAm7lhJ9qAnFh
         zax7bcmob3cX54KVbw2K8+Ad4tHmpayWnPwF23NL8lNq9vh7JSjtR24WWHxh7SArHRDB
         O1mw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253519; x=1798858319;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LREE4wQXFkZa5oL3T3dyXaz1p0uFBxDnkqFNSskqA8Q=;
        b=VaExDOHsKZhAVsbCtqLox5+dZHSxuJ90ndGSGqCcrgd+fZpZm5Erw+KluYFz7P5WPD
         raF4XS2tiU8k6BboeIg6MJ5p+pUjkKscndl6FKLP+wpo2uB1x0KXT/FrDYbOwPJNHndS
         GyfdoUzlvG+w3pd0kzDElbaJGn1IuiD9lVMXigIXVh1Orfv55GGS4BkzN5LdI0oQIRkY
         yaSORCYlbyS9VnpYhRkBNKkbeRhLJaJ/AFmFaMPM/MkRwexLp9hZSp+Vu/5Nw1qGJ7ua
         KLPpTLMdNibKxzNBKl9doGrxnqldKLeIrU9TIeaLcwgdL5XdZxQCHbJcMiNrMoNNsiLY
         EseQ==
X-Forwarded-Encrypted: i=1; AL+hErE88JlMU6C9W9O+Q4czSvOc9JNLB7xvHwI6k9Ho0dxvnSUfCw70ozX4D/a5aNT4RC9KC2ITJ5qnDa9I@vger.kernel.org
X-Gm-Message-State: AB4q+uFcDvBTrVCPkOP3kkSFGTjqToMuEnStiyXQanYTtl/zAYlOgFSs
	t9yuDv2BmqmCxgp7Mr4WUZOK91TFOdj6+EkLJaAjnqyEtWY5+PR6DM4p
X-Gm-Gg: AZFdTZdAZ9FMFeCG8duH9XQFr4nP5ad8zoSGy4eRF72pnUQEjaTb/YGqx24U7ZmflzI
	XU78wtAdPCuCPCbRcf70pF4oQFy0H/lysqMjDEcuOdzyx2/njrugWOCwVc1ZZYYglrGase8/Squ
	Lz+Dx5JW4o6R0jhVwsgkNU4sBveRWSfpnTIYmPppQvehfhAE7iaPtKdChfJ5Q91T1f8Q4I6unmc
	Q2Xta0UtmIcuHIT5+hCKedqAWP7MDmaU01naFo65nmqobGmQAIIjAdMuWh6jTFdenFFML5jM9mo
	V7DiAnjHNVW2l26m7lqDRQ7v67FRNJY714dz2JazayvAMOvLjvmxm3Ldub3VGIn8zaiTMTC99rH
	WACM9/kn6F+tLPcPZ7i7zt9tB4mekdMcODc03sk25HVVZ67IpR06/DirJjHLnHVrrwZfwVg9MQg
	vRp1MJsiUeozlVwMC9LloixgzT7cAWW+mCBye4dYg1AeJHSSL0qt/cNMRWQAJqxwJ4eLJoSFzVz
	vaOjAlWoqfv8Dlr9v9ivDrUnLmrrKlz+g7d5pwJGXgH3mStfqxyCIpiNbAzLomcSEGPgdkaXHGk
	i1Y7QS9I1H4T5Sr0g04c7CM7eq/gv1XGagqWIUmvxlSxH4MEnyc95e8=
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr18589540eec.4.1798253518612;
        Fri, 25 Dec 2026 18:51:58 -0800 (PST)
Received: from [192.168.1.10] ([138.2.227.22])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm29193198eec.28.2026.12.25.18.51.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:51:58 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org, samba-technical@lists.samba.org, linux-kernel@vger.kernel.org, syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com
Subject: [PATCH] smb: client: zero-initialize resp_iov in compound_send_recv()
Date: Sat, 26 Dec 2026 10:51:38 +0800
Message-ID: <179825349808.21532.13476267572433461306@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

compound_send_recv() initializes resp_buf_type[i] to CIFS_NO_BUFFER at
entry, but leaves resp_iov[i] uninitialized unless a response is copied
out at the end of the function.

Callers such as SMB2_negotiate() declare struct kvec rsp_iov on the
stack without an initializer, assign rsp = rsp_iov.iov_base right after
cifs_send_recv(), and pass rsp to free_rsp_buf(resp_buftype, rsp) on
the error path.  When cifs_send_recv() fails early (for example, when
the server resets the TCP connection during negotiate), rsp holds an
uninitialized value and triggers a KMSAN uninit-value report at the
free_rsp_buf() call.

Zero-initialize resp_iov[i] alongside resp_buf_type[i] when resp_iov is
non-NULL so all callers observe deterministic NULL/0 values on error.

Fixes: da502f7df03d ("CIFS: Make SendReceive2() takes resp iov")
Reported-by: syzbot+ee68e8ce9c27df02a299@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/6b2cad19.eb87b31e.378437.0018.GAE@google.com/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
auditing compound_send_recv() callers, reproducing the KMSAN
uninit-value report in QEMU x86_64 with the syzbot C reproducer,
writing the fix and changelog, and verifying the patch before and
after the change.

 fs/smb/client/transport.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index ea1f4fe42..0b1ac1e0b 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -929,8 +929,13 @@ compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 
 	optype = flags & CIFS_OP_MASK;
 
-	for (i = 0; i < num_rqst; i++)
+	for (i = 0; i < num_rqst; i++) {
 		resp_buf_type[i] = CIFS_NO_BUFFER;  /* no response buf yet */
+		if (resp_iov) {
+			resp_iov[i].iov_base = NULL;
+			resp_iov[i].iov_len = 0;
+		}
+	}
 
 	if (!ses || !ses->server || !server) {
 		cifs_dbg(VFS, "Null session\n");

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

