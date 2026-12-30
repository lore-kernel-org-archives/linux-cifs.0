Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617225;
	b=r9SopujOlrJGD7BbN80QkdSxU2CVn5sw2UObCDI/00Lgau1jm8DlH1q3R/fJ+2Sa7CaJ
	 Xm5s6Go65hQo4+8XtvP2cgX+sXld/3zC0RNlE/H39GITkFkENHTwfsVggyPyfC2GT6xuP
	 dxb1TEppDZeVFr7GSU08o685Uq+KUf5xAPcojMeiUjAZy5KiwckVsI4FmN8QRqkQNHbdZ
	 haWItVc8MvFWi38KkSv4/fhzVjcru/LnT1e/fYvzSo75mFk/MEfi8djtNpLYTUkqBy6A+
	 rLHuSxF/Qn5xzGCRUR4q4dbD142tN4Y4WTxuOM6YdNCW/qA6BRB2PrKFVFe63TjRNRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617225;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bRP8TethTbjuyT/gjkQkxP1MokcgZj8YzqcwNJKbipI=;
	b=dfryPrFuuvqqs9wwD2nODcR9EHGY2bgkkNAC7A5iVvI9HeQriafY008NGZotLF/XfePH
	 RhFdOWJBp9AnrsUWMrvzTlcuJ2OWLUpOieCionPsmXAf1P9ziqbMjzkQoxE86uFl/FVzt
	 myFaLUjfOZcJJI65ZpQrEIvgYxmHRRJoKpDJcwpamf6ddaCtVMaoUMxzJojdTaRW1Sl9V
	 ydJElSr6paYBvOZIMS+K512CLZenxxKvn8fTk/oCNlH/ubD8+IC8IB4FAe4bsaJcolfAA
	 ZxWZn6vPcHFnO5ea8+1naum3YobRs5fQQLGZ9eunIdtXu1y+hmYWQGqnapHiANEB5nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaxixfwU;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8B5C606A693
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 07:53:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8B5C606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VaxixfwU
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-33e5ae86ff2so2241007eec.0
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 23:53:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798617224; x=1799222024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bRP8TethTbjuyT/gjkQkxP1MokcgZj8YzqcwNJKbipI=;
        b=VaxixfwUc3zlH0lgCb7f94qyjKhYE03EsiBmvFWdi9Cyu6zzgZTU+tnBFhsLCOZPh1
         aIcjSyQv87WeaTvwW4uobxdV2z46x/CzzfuyuePWOd+HKAr3LlqsmnOlo4oqQOwl/uFU
         QdDCQ9DbiA+I1UapMsz7t0x7cq0CeLl0OnxGoBjuxIeyqqLxoBIj0Q6Q5Fj6F4Kigkkq
         fMNsSQyI409wqSAh4YhwKx3K95nIwakuOxkwIAV7BB/uoZqq6T2riiiqEKEXXDvjFIsi
         JEv6LTPIsEqWdU5gdnD/1EGQo+FSkpv5RXGSGkymhXoScjhdvuX8VcEBHFctc7KdPmcu
         Uq8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617224; x=1799222024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bRP8TethTbjuyT/gjkQkxP1MokcgZj8YzqcwNJKbipI=;
        b=KecNvh2+rN/1evylF40VpbbXFODLJ0woEiXHbS27V5vrP7ftjU/1WR6MB564xAygZG
         lOlhnGgnFmgDuO65DXOpJQp+EOEUqrEfJFWXsdEzM9F+C1R4yHRJ9BlDI1NbSYR2ii1Z
         oxhg6AR2mJnNeXuDznknn5xz4oymOgPQRBaIXpqWCorUkQtdTRW5Hs3XQ/aR2wj4Ilqu
         OKrCznMzLG1+EsEP19NScRgk7bwYpXl2OngFzgTkcKAf++qEBLwq+67wobQyPm9grg9M
         aPN2qnp6EGtGeAxiGTYi69+ufesNkvDpEUvHWwnLP846txki73liwdY+FkO8Cjm5CCcJ
         mtFw==
X-Forwarded-Encrypted: i=1; AL+hErHb8fM6fZWAjiikHaf9N0JLuQyrcjVY1nu79KqrbJBznyKn6obY1+ohhW4tDNYzLZ6VtZNEmxlpHo6B@vger.kernel.org
X-Gm-Message-State: AB4q+uF72/zoiCkx4Jb0V0WWzyquuc6KBCrqOLBWctcwSE28dPgGQ6rh
	eWqVw9Os/ws6quOC6dZuWHHspSXI4Mpbg/LNDYAUu5K0obvKbBD8d1ck
X-Gm-Gg: AZFdTZc8j99dZAtTwy1mkUJnmuyrIJ/N1lxChqlrzJi2JZYpKfTjCUwxa3e14i7m13F
	tvQxyL3yIGcTEvgW5uKzr84kMuGwiafMNQI7HBBolj7XNrTIo//nIYCaV0hdSEJtbWXkFHdISv5
	BAxOJtcOpFdd0AugPuXFuSBZhqpsN0MBsUNBo8D+RizK2QcarhBqLObMIgQKnvUyOlPNfsP/22E
	oiMGnYRbd7s0lfPbQku3mxEAhK6gH881sjNXJKUwisMxPmraldaRR+KE1lAi8ueKWZFWMTj2wAR
	8JjdL+oZXR2Ob2gLlppIxWMNbB8zn/b2rf5IFIoWn4totRWKEYFdlsKEJSJB1LUAZPWSbRYQAsl
	RZCnyp/knBB6+0iCbHTeSY1o8WWXiiHJuPyUqhjlnFz17hBNTUPM7RU85kdy/X7JzS5+kr8cDAx
	yib6UQHURouNPFDjvgVgkPNaBPzbdVn7OCsWwmZPz+opp6k4LYPpa/AynEoL9fCM3QtO0xW3VBm
	kee7L4VoSVpOvWFfwvEsuXYd0WXsKoM3ho5yC/fkQ5ovmwQvNx+5zdIpBN0UBMa6Rp7opBbyL3l
	dAj+j58QO7/Ky+e06lq0AoHCR+Uftu8EJ4Hvm6qiSNIohixQLe6ajAR94BZLNpo0k6cyHBJwfZG
	2iLrncMcvgP+0CwzvT0YwkhGfrpNaRbGLf1HFlJwFTnQz
X-Received: by 2002:a05:7300:5408:b0:387:3248:15d4 with SMTP id 5a478bee46e88-38b181e807bmr37192991eec.4.1798617222901;
        Tue, 29 Dec 2026 23:53:42 -0800 (PST)
Received: from localhost.localdomain (ec2-3-36-107-157.ap-northeast-2.compute.amazonaws.com. [3.36.107.157])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm76874269eec.1.2026.12.29.23.53.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 23:53:42 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v5 2/4] ksmbd: deny sessions without negotiated encryption when mandatory
Date: Wed, 30 Dec 2026 15:53:26 +0800
Message-ID: <20261230075328.247600-3-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230075328.247600-1-nanx95726@gmail.com>
References: <20261230075328.247600-1-nanx95726@gmail.com>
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

"smb3 encryption = mandatory" promises that clients which cannot
encrypt are denied access.  SMB2.0/2.1 have no transform header, and an
SMB 3.1.1 client can omit SMB2_ENCRYPTION_CAPABILITIES, leaving
conn->cipher_type zero.  In both cases smb3_encryption_negotiated() is
false and the session setup path let the client authenticate and use
non-encrypted shares in cleartext.

For SMB 3.0/3.0.2 the server can set the request capability bit when
mandatory encryption is configured even if the client did not advertise
SMB2_GLOBAL_CAP_ENCRYPTION.  Require the client capability as well so
those clients are rejected instead of being allowed to establish a
session that can only fail later.

Reject such sessions at setup when the global encryption requirement is
set.  This is an additional check; it covers the clients above instead
of relying only on the per-request enc_required check, which is armed
when a cipher was negotiated.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enforcing data encryption for this share")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 2babd40be..3eab11ef6 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1750,10 +1750,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 
 	/*
 	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag.
-	 * SMB 3.1.1 uses the cipher_type field.
+	 * Both sides must have it: init_smb3_0*_server() sets the server
+	 * request bit when mandatory encryption is configured, even if the
+	 * client did not advertise support.  SMB 3.1.1 uses cipher_type.
 	 */
-	return (conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) ||
-	    conn->cipher_type;
+	return ((conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) &&
+		(conn->cli_cap & SMB2_GLOBAL_CAP_ENCRYPTION)) ||
+	       conn->cipher_type;
 }
 
 static __le32 decode_compress_ctxt(struct ksmbd_conn *conn,
@@ -2766,6 +2769,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * A client that did not negotiate a usable cipher cannot satisfy
+	 * mandatory encryption.  This covers SMB2.0/2.1 (no transform
+	 * header) and SMB 3.1.1 clients that omitted the encryption
+	 * capabilities context, leaving cipher_type zero.
+	 */
+	if ((server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) &&
+	    !smb3_encryption_negotiated(conn)) {
+		rc = -EKEYREJECTED;
+		goto out_err;
+	}
 	if (!req->hdr.SessionId) {
 		/* Bound abandoned SessionId-zero authentication exchanges. */
 		if (ksmbd_too_many_session_setups(conn)) {
-- 
2.98.0

