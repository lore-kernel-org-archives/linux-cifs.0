Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796092011;
	b=AAA1zY3fvr4s+HIrb5Bx9nnyq6fI2F+gf2qfThhIzg0Gza/+YXr1wlb+fvcLaYkrvMNc
	 2El8lxAjMp2o7SrWAU7advqLSxUwMcUhFtBYaWzlzPblCSNlnMSBg+gHAP5vM01yH7AOL
	 0MjcByzZM1UA12hTbaImAwetee5x+kyM1F8Di4uYtO6XICH2toTq46UFNbDa/yM3eVarK
	 Crz81IlkKrqTUUD4TinL7ZE8lFuJ4P7Gz/9PHx5W8RlyChQyYZO+6mQKqnuuMqXSv7/Hc
	 ojY83/aCmEHuiy9xoGPx0+ZG+VGvNPwIopSGwkFMuh6R7GS3EHYJrLFrSDgOVNgK65g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796092011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lMGttAiS/sliiE85aipEPX+gZqkwDl8TOWD0X0qrXZ4=;
	b=PsrKAlW1FHEfIcykKkb0GFUdqx5bQG0VTMigbFerErzGAylHXYnHEDlwOT0ihB5wqV6r
	 FU7ja9V4sUwTXCNmaH2uPLtJwi4NjbQJn4aJ2K0Mss/X5yRmV81ITW/E/AyCBmZSvSGjE
	 DHYW3NERapY2c5nlz/2G/bpY6MMqvl8kilzn/mWB+91WAOcIjN7b1dLCij0V4XDR/DSc5
	 NdWA31xuvk6aov+YdAxIRhK3q3y6O1UEp7Atj2sJZ4ncZccwdyGrRjg4TmUv9YxUl5Xp0
	 MLbgxaw2AlQDP9rJt+BrH63q9h4ZvAZOlOGyjN8xLLtKc39XSCUmC/kIwGo+pHaMnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrCBqedf;
	arc=none smtp.remote-ip=209.85.214.195
Received: from mail-pl1-f195.google.com (mail-pl1-f195.google.com [209.85.214.195])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB0C0606A32E
	for <linux-cifs@vger.kernel.org>; Tue,  1 Dec 2026 02:26:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB0C0606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KrCBqedf
Received: by mail-pl1-f195.google.com with SMTP id d9443c01a7336-2f0634667aaso43334575ad.0
        for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 18:26:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796092010; x=1796696810; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lMGttAiS/sliiE85aipEPX+gZqkwDl8TOWD0X0qrXZ4=;
        b=KrCBqedfbhGQ+NnXA05zmnjCLoVBTR/nB2dI498O+Y7QjQEO1g84KYWFF6hfxX6Iz4
         QYWnDaIPdTGFgwQKsEx86vmGFw5vd0UY/LkqhL+WOuVrtQ91UXQO7AnvGcs1Qar/VLBS
         UO496HyRADinoqXb4vwM9qE5cDl+gi2jRD8QISBOEF+2dPgD8nHgXlYMEXv6ZjMiz7tH
         0OYHjt/IAshLK9yUm2QgA4B3Ad6Q5fGiScSuHtJBlSa5GqutA+z0V2xqRZbzqB9+MHCw
         gNZ7sfQjyOqmPrGTK7qIUKGjtHJalZ3/aG/0BctGzO+6caj+NbCibZKwbDqQljL8FbI6
         +sAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796092010; x=1796696810;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lMGttAiS/sliiE85aipEPX+gZqkwDl8TOWD0X0qrXZ4=;
        b=qjzTZs9dsDQgroEbNxYMzLjWxDsj1wz7ZfnS4VrWTUZtZjnHUhTUjY+BrgqUtK8UO5
         SOBKOy7lWBrff4Ed3Y4inicBEyWIIBbmtvLdx0RMudKS87gR0Woz67N5cGClfIRAMEjP
         zDH8O+I4tmcG4bEbsVdX8jjbEvzLgaTWQdbU+j781LFvLcIlZ8dHsS3WQeMNzwFYdb7B
         Y1JiTfMgfvSRA7EkpNkY0MK9PBTyb41jTc6uQ2jnZuMn1FTdx/vxavFU/eVlT2/J98xz
         bjS29PJy2MpdvfjBTjjYZpAjn7hsHLm21jYjGh++FTNTShdj92wYX0yKiae6rGOkFjMn
         v/Sg==
X-Forwarded-Encrypted: i=1; AL+hErFnugrp9XWf1+7aY1lLzYHwMZfmBWUrL1Z5yY1kzKA4lyDH/lzCDKO/Hc3cL4Yw2jEl2QAf9qK88ium@vger.kernel.org
X-Gm-Message-State: APuU4Z/2F8ftNJGnSa61bA8grtO0ftQGD5kiCaTGtBOKj92EnTHSjBVA
	MWuxSoBYewLT4Iq2Cdfp4oY6sgAx9BgdWv2+cE8Xi1IMhw2GcQbZQn9L
X-Gm-Gg: AZFdTZd+eKEocImxQyMAkKafr7OlRhds0qSIjvy1GsHWEVg/jtKgp1Bv7g0/A4GeoNO
	glJ33EwohkrP40GDDAfXhPIqS6NEYr2pYC8oCYGoYjx2WWrZNDgX/F8NZ+75xkOJoIb9aY5WP/0
	8awMli1XMgF6EjqER1cD2eafCIHN4U+X4CLA7lhm1u5snbDxt7MGi+Yfio+VRfBS0lV1SPO+hcy
	+hamDF74FIQzpTPtPxT03RQxJjfcYEd67q84F7k80fELUTm2ZCuJbOUI1DnYsY4mcZ84sdv7i+i
	+MJjEn+HM8KgAy/JmpQ2kqJAmYSikNKiU5wQlP5PDx9mYIVSbHi3pgFdWIsA9VXSCtLBCgznFjE
	6jRjmXzDmayvW7Qm+f7MpXTC/bYnrCWqrrQa1k3pSqSco7MFOlHJD6h28leCeuwjdo4juY9NKt6
	nj9etY8F4ydX/e5S2DDyPyEvbF6lZqltMtylGmrK9W4xXcQlER06l26L8mgdIralu2SzL+1iWoP
	FLAFqDM0VNlGQz4wPe97YLBdcnBpD/xwrkxQ/Jh/0/Ipb5P0TNkLmtenDpua6cu3BV0GyGRgb/z
	Ec6xJCu+KCL6Ss+9A2Rj3GOJqgoSl39I+aoGsCc2igUsDhi6+e49YfFrOErAGg==
X-Received: by 2002:a17:903:4b48:b0:2f1:2a68:11bd with SMTP id d9443c01a7336-2f12a681c6cmr78801315ad.6.1796092010016;
        Mon, 30 Nov 2026 18:26:50 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f0dc0ebsm169664845ad.33.2026.11.30.18.26.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 18:26:49 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Ian Bridges <icb@fastmail.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Steve French <smfrench@gmail.com>,
	Tom Talpey <tom@talpey.com>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	linux-cifs@vger.kernel.org,
	Hang Nan <nanx95726@gmail.com>
Subject: [PATCH v2] ksmbd: reject a short NTLMv2 key instead of truncating it
Date: Tue,  1 Dec 2026 10:26:41 +0800
Message-ID: <20261201022641.4744-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129155607.1935125-1-icb@fastmail.org>
References: <20261129155607.1935125-1-icb@fastmail.org>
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

ksmbd: reject a short NTLMv2 key instead of truncating it

calc_ntlmv2_hash() feeds CIFS_ENCPWD_SIZE bytes to
hmac_md5_init_usingrawkey() whatever length the daemon sent in
LOGIN_RESPONSE.hash_sz.  A hash shorter than 16 bytes makes the ksmbd-io
worker read past the passkey allocation, and hash_sz 0 allocates
ZERO_SIZE_PTR, so the copy reads from 0x10:

  BUG: KASAN: slab-out-of-bounds in __hmac_md5_preparekey
  Read of size 16 at addr ffff888007cdf8c0
  Workqueue: ksmbd-io handle_ksmbd_work
   __hmac_md5_preparekey
   hmac_md5_init_usingrawkey
   calc_ntlmv2_hash
   ksmbd_auth_ntlmv2
   smb2_sess_setup

Padding the key down to hash_sz is not a fix: HMAC-MD5 zero pads a key,
so an empty key is the same key as the all-zero 16 byte NT hash, and any
client can log in with it.  Ian Bridges reproduced that with a ksmbd-tools
entry whose password field decodes to no bytes ("alice:A") on
ksmbd-for-next 4543a3349127: an NTLMv2 login using the all-zero NT hash
succeeded for a normal, non-guest user.

Guest accounts never reach calc_ntlmv2_hash(), so there is nothing to
preserve for them: refuse the short key and let the login fail.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---

v2: reject the short key instead of truncating it, after Ian's review.

Truncating the key to hash_sz does not make the login fail: HMAC-MD5 zero
pads its key, so an empty key is the same key as the all-zero 16 byte NT
hash and any client can log in with it.  Guest sessions never reach
calc_ntlmv2_hash(), so there is nothing to preserve for them.

Thanks to Ian Bridges for the report and for the ksmbd-tools reproducer.

 fs/smb/server/auth.c             | 4 ++++
 fs/smb/server/mgmt/user_config.h | 5 +++++
 2 files changed, 9 insertions(+)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 0c51ca0cb14d..eafca0038378 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -79,6 +79,10 @@ static int calc_ntlmv2_hash(struct ksmbd_conn *conn, struct ksmbd_session *sess,
 	__le16 *uniname = NULL;
 	struct hmac_md5_ctx ctx;
 
+	/* a short key would be zero padded by HMAC into a guessable one */
+	if (user_passkey_sz(sess->user) < CIFS_ENCPWD_SIZE)
+		return -EINVAL;
+
 	hmac_md5_init_usingrawkey(&ctx, user_passkey(sess->user),
 				  CIFS_ENCPWD_SIZE);
 
diff --git a/fs/smb/server/mgmt/user_config.h b/fs/smb/server/mgmt/user_config.h
index e116b2ee9917..4011bf3b6d65 100644
--- a/fs/smb/server/mgmt/user_config.h
+++ b/fs/smb/server/mgmt/user_config.h
@@ -46,6 +46,11 @@ static inline char *user_passkey(struct ksmbd_user *user)
 	return user->passkey;
 }
 
+static inline size_t user_passkey_sz(struct ksmbd_user *user)
+{
+	return user->passkey_sz;
+}
+
 static inline char *user_name(struct ksmbd_user *user)
 {
 	return user->name;
-- 
2.56.1
