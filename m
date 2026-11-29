Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795960550;
	b=XoURnRGG1mYjp/gvA1QgDNCiux6y7XLIhnwtesmpbpJxAF8D/LqcMyPDhah+5xFknyVK
	 dZJ94GnhuVyRgsk5O0OMrW1JBz9Op0xiNgEKJrO+v0EwjmSvIx4x2M/ZvsgQBZqkA01lh
	 PJCNxvm1/RMeSemMEOMGwhikxkHswpGaG70lIgK3YV2EyYTCpMRGEf/HLFp5d2dxcqj04
	 42HSHaRNoQ5hKXx7k8yw6s2nBWX71TdnUi46nIYGaEu+VLZXbUG54neXE/OjyuSRq1N3C
	 C+Z3ad1nDJUltn6iKEziuTapHF97g58X27X57+QZoEbmgjQGhSiVGDEJG049j4unk5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795960550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=tRRS6P1+kRdA8FfpeL6dSiDiEl7Mv5vUUjQ3RK1eR64=;
	b=CRydhciyIdr6JZvXG0LK1rGU3xQiwco9mo7U+psadn7hTU128AHMmWtJls4tATV82xOd
	 R8Rtk3yd9zQIY5chPmEmrXfJZJRuLSFJThAxFcvUj580Slg2Xmf+a8yYz2x1aqhR9cHgC
	 yjFYizuEUksayRzQ4e7VfajZj7i1VesJ6OHicTTaMc1T3d35LG6LnO2OhSAPPtOU7Bi4B
	 slRzbIcsrM3bqoUFqsiDNlONlivD3xamMCpTQkKUYfJak7CBKJPa6+wiJAMA1bYV+HPFt
	 kTu6t5j+PAs1ow+7MJxjr+5ltA+stiVHRR0vZMddqFDlkwOdHsEsUBmgjLoTQzi/BDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZ24zMWP;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94A1A606A331
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 13:55:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94A1A606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lZ24zMWP
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f0918f9e8eso27903875ad.0
        for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 05:55:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795960550; x=1796565350; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tRRS6P1+kRdA8FfpeL6dSiDiEl7Mv5vUUjQ3RK1eR64=;
        b=lZ24zMWP8s6mCV5tWtgWHZrMVo6F0VRMvSI8tK2XuHpHx1HpOaJu3E4IbCwMBSfYJk
         2ozX6rsmlWNUYfrDuHT+gdFlKVqro91jHvWzVc1b58SqU4QjywJ8oyBTWpkja/wEOPU6
         wUdgCeJzXy/2c0+kV0AZA8uY2CRWN+5hTPZYXvlRvoBWfBNzOcb3xyLVa9AGeNLO8R5y
         97drwVeDQu9qPTVZ6nw0f2TY+kWhbGpdnt1PZyyZZCyUiMGWG6ecMLEVfVMznIX8G+ta
         LX3zPmhup7h11vs1CKSn/jm6yEws9EeOhaV0R8BDnENtx/QQPhdoOnyb/hpEVLfUk1aQ
         R86Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795960550; x=1796565350;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tRRS6P1+kRdA8FfpeL6dSiDiEl7Mv5vUUjQ3RK1eR64=;
        b=E2DdqzH3oZQK6tQBS+hBjrQQOdOzPxp2cZX6pxoZV1dJonFXUYg3jXPVgb4VnQsZbk
         1KtzSCPvHodwRroMd0nMx2b7nnLPLBsw6uY/0P52LoEm1lImQok9SE/+e0nyjB9gwUTd
         IdhAGZ/2v5zTr00yG2N0AUB7TYGTHT5moIYvbVIEJ+7CBjIx0YZW2AZpJVgNMFE1LHqu
         y1y8PfuOPyc9AB2XWhqTESppYk1qAcOHQTsnGTt4WrYPl4x5/Euy0yR+lIu28ZfqkeJa
         PTaKvquu8RKbLiyklwNNS0ooNMAhyo1i/PiONhBkRBTK1q9wLGm7bbfujEtX9dXaeFCE
         dY2Q==
X-Gm-Message-State: APuU4Z8cpz/HLPnS9jjWX6Zb4XYtaR9xjxU1sfrLkXApA1MUp+CF95jZ
	H/N5Sv1uMUzoMjWGJ7BIoEgTb7dAeBUFGWYgSbPKFwHX96eXK/Yfr+Ka
X-Gm-Gg: AZFdTZeKzux13B9o1qbSPTL5CvCiky5ajVvt/0k39aizubDkOBJQC0yhn7k08EYNUIk
	+A/FjyiDVD7/FWTbxBRW+KA/2eBIbRrQGXmxhsjI8PHmyiHLJwx9YrB+GUPHIe2VP7wHZghWkLa
	Ipi/pcr35Lt6gH5lQkO832pBY3LZvDZD+rHP+iLAm/jGJdaUpoVvkyfhJ062ilG2+lyXSL+uJIZ
	eo/+v4F5pmCG35PetGpBW4Jf4mfbwKRLmfEPzUcyG/1QOQGP3FxvEuBpcmd3QBY5ZZa3VgzYwlD
	sdpG4ku25pAtjWYJxacbXKPcQiMTBnefdQojdFALlQcLFUCBm2bg5b/jhZ7qX9KF/Eado7HrlbM
	ug/oS8Ngfq+tvllVaQTkRHdhif8pmfL7ZFjm8TAetWm1Nc3oOxxEHzYEVbSFGhpH+xl+4jw/4YQ
	dgO1kI68yoX0SOy2bMQleyWx8XolFKR/vweso4SFCzcpAnYPAEXWQ48oJAheaapmlPOXZMgTctX
	B9uafZh68Tqk48xnfguVSumHpRhFD4+sIyZ9rrp94bmxDVDZUO9K/Rqv9fe+rpH0Iz1HM9ZTYmN
	cJqxHvO13fjdWmQXDqjdW6U4YN/9sIItOj7aQ3yZYUTNKBEleyXvxMGzCLQT2Q==
X-Received: by 2002:a17:903:1987:b0:2f1:1420:24d6 with SMTP id d9443c01a7336-2f114202607mr92623885ad.48.1795960549804;
        Sun, 29 Nov 2026 05:55:49 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f120016sm150329485ad.58.2026.11.29.05.55.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 05:55:49 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: smfrench@gmail.com,
	linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@kylinos.cn
Cc: linux-cifs@vger.kernel.org,
	Hang Nan <nanx95726@gmail.com>
Subject: [PATCH] ksmbd: bound the NTLMv2 key length by the login response hash size
Date: Sun, 29 Nov 2026 21:55:41 +0800
Message-ID: <20261129135541.378902-1-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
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

ksmbd_alloc_user() takes passkey_sz from the daemon's login response,
but calc_ntlmv2_hash() always feeds CIFS_ENCPWD_SIZE bytes to
hmac_md5_init_usingrawkey().  A response with hash_sz between 1 and 15
therefore reads past the passkey allocation, and hash_sz 0 allocates
ZERO_SIZE_PTR, so the copy reads from 0x10:

  BUG: KASAN: slab-out-of-bounds in __hmac_md5_preparekey
  Read of size 16 at addr ffff888007cdf8c0
  Workqueue: ksmbd-io handle_ksmbd_work
   __hmac_md5_preparekey
   hmac_md5_init_usingrawkey
   calc_ntlmv2_hash
   ksmbd_auth_ntlmv2
   smb2_sess_setup

The daemon sends an empty hash for guest accounts, so hash_sz 0 has to
keep working.  Bound the key length where the fixed-size NTLM hash is
assumed instead of rejecting the short hash in ksmbd_alloc_user(); a
truncated key now yields a different HMAC and simply fails the
authentication.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c             | 4 +++-
 fs/smb/server/mgmt/user_config.h | 5 +++++
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 0c51ca0cb14d..217352b22631 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -79,8 +79,10 @@ static int calc_ntlmv2_hash(struct ksmbd_conn *conn, struct ksmbd_session *sess,
 	__le16 *uniname = NULL;
 	struct hmac_md5_ctx ctx;
 
+	/* the key comes from the daemon and may be shorter than the NTLM hash */
 	hmac_md5_init_usingrawkey(&ctx, user_passkey(sess->user),
-				  CIFS_ENCPWD_SIZE);
+				  min_t(size_t, CIFS_ENCPWD_SIZE,
+					user_passkey_sz(sess->user)));
 
 	/* convert user_name to unicode */
 	len = strlen(user_name(sess->user));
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
