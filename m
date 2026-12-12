Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797086541;
	b=vVIxo20hOA2UvsHQjgmvz7VnJKMzUQBGFvTsbeUY88LW8NFghTMncN5dTAYUd3pMsG4p
	 rwNfeAMnEf2L1hz6xO3q4QkBH2UH4K/8mwmmS4c3eQ3XKjAt58/TrWi/LR0fJJlU3iweG
	 n1ASW1565ms1xsJwwQVJs+CLzGN1B5AbCm7jsJVaYSSNLE58BQWmVAy/CBHkSjbrhSNhM
	 kTIpMXpyJCibZnovvNq/e4CDC020KJU7SnnlCmEioSdZk9Tl10Tc4gibsoEqsPLN1Gsmz
	 u24Z0IAxzIwqulp15Pp56usDGIOl+e+1eaMJqIGNO3+VyeaVbGSm9D1W35TM69hUeLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797086541;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RL4iBZTzpEnbXVSLFSh2P4x7D5HX0JHyRXQ3rUXdfDg=;
	b=I3h4H6xPBYkHGaPso1vsq5os11FVrki2pGdwdi9hEtpmyE5ONs9riHkkGvvUDxaF7PNx
	 W8ZkpRGICQLeKY9KYZ4sa33vdq92p9Sc+fe5XFVJbQZWPDH6FM2FTbGIdQ2sXTxVjxpsR
	 ncL81F3581lmx2Xyez3k7EGO9uFtz25SQ2tG2sDqMwHRTdaYB9uPd98pDL8pXOB/TOk5J
	 unpxc7e65RDuei93nAgxhnQfEMxJnZIbQTeeS/tI8VX5Eesw2cS7+V1fzVVZnqEcVTnD5
	 pnHL3Pe4YBO8mEDejLj+TQZo8gIX4dKy6w0uZH/3d5qhXjNqSASlAnPTMZ1Mnc5XfPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="r/BKQ3Km";
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FB1606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 14:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58FB1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r/BKQ3Km
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so7265575ad.0
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 06:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797086541; x=1797691341; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RL4iBZTzpEnbXVSLFSh2P4x7D5HX0JHyRXQ3rUXdfDg=;
        b=r/BKQ3KmSpF1qcXNNXZYZ7fyEvxxHcLDdcisXwTZ41/VyxpUwt0l3KtAgvAhxerpO9
         hYXexUr9rw0qegWpZ3v1sO/T+VarTBhYiBnVVqQmvdrWWHbBFHZ7dN0VenNyDf5cCjrX
         OJLKHSe8brTrvyIySj8Wlmgmwi3YAo94ZIoIOGq9OVWdMtsMN27TauGq64Ny2D8RTZ9H
         0Mp7OvOTMUyKZ/5saPU6RwHO90N+dHuiOeTwCwht9eU4o2554m+cnEPsAsW1LqBvZ1kA
         gha1MkS/L/cpiEDOQgsfeYB7HYPxQXk4ZG8qU3IrHkcX5IGHHCA5FxKlVzTLaacxsQju
         1+ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797086541; x=1797691341;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RL4iBZTzpEnbXVSLFSh2P4x7D5HX0JHyRXQ3rUXdfDg=;
        b=ZREe0eJsM+McvjU+xDTBaxzA+/QyJlZ0hCqbGE3oAUTuVk90amx96kZQXG39rNB88I
         Ux+MishfG/xrjSb/Pem9spZFQj5sFeU1mAOqkH+7R2O4cbd0FGHLoRmRImKxeXMZ8n1h
         aibAoQzAIXABMRbTxS0kZittgUWA0CKT2wwhVcJBomfpeKyrixzwRZLrWjLnJrWOX5Qx
         VV6acxUi1y4kdVnt6kncOGNvtGdscx6npVPfYROTHXZKGSxqjsKT+eYeTDn1R1Mmwuv7
         xNMYVgC+NM7dAHZebZw5qmhmWzGUjv/HHUfg1snl2z30t/3i9b3ImgfAOjBoX3H7VOYM
         Yb3g==
X-Forwarded-Encrypted: i=1; AL+hErE+IfokI5d5eXfpfU/u5JUy/xlV+ie9nwWw1IxD9NttBz2jYe7wXB88eAJxBmftKuZyd940RFE3MQoD@vger.kernel.org
X-Gm-Message-State: AB4q+uEenrDU+QxWvtxuz2K4vtAoinyYx+pey8y1bxzXvfWxyOb+2aAE
	Gl7E3QZvPvEj6GyqQMYFVnwuOwzqrYXuV+ok+nOUPiMimnDSJUGsiBzY
X-Gm-Gg: AZFdTZe552QszppYjaCX4/XJpg51zgf+gJi8ZI6/3elkaykbw9BRnoP95ta52CDXzNf
	kuAlP2FEBcC3ElBxWh3iIs4bsSfGIEVAblNWhmTBVuebaqj0MLpVUewTRPgk5/0b/4qUPKqPNY5
	ruJnKCd3Y+cFY+F8q6hCtlS3osUWvqdgtcYRc3rg6oKM18nfUcTTKntCQ1ZHMX+9xtA6gDmfXgK
	CQVuFiWyUJCdNAlhoEOolsno6j6G8DBGixG+GzKMggPKQyU3a4XYfzRIH2KfPgPAdYGAttCVSJ5
	7K3MVa8xOZ1NAmztbilPqTalkDb6howlDBYN0fizuCf6Lni2kcZHUi5UCE2OEaf4YKRGtUQ62h8
	F9WuGp8nUF5zL20CD3o25XGzmNrXKC7OLo7X7/ANJyKmCbO0L7fFTxTfS/5wK7hsMkzMqrwetCB
	+PJraRrxhnlXtdUv9DRFwTEic7AtPu5yI4b+emOXLVnVhKCxoThT8ZDOlz4zmvYSPXIna8AKPDB
	CjBm/twCpGkO8dZOTtCV97YxX8K/vPQHrgz3gQ097insvX4V1q5UYhHyay5qnRisxWw4nxeGMt/
	8zHYArdqKVge8hdTx6EM0MAyFGMh+yjEuJJVsqc=
X-Received: by 2002:a17:902:ef07:b0:2f0:436d:bdd4 with SMTP id d9443c01a7336-2f49f544eecmr13233915ad.32.1797086540635;
        Sat, 12 Dec 2026 06:42:20 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307896esm4075555ad.17.2026.12.12.06.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:42:20 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2 2/4] ksmbd: deny sessions without negotiated encryption when mandatory
Date: Sat, 12 Dec 2026 22:41:17 +0800
Message-ID: <20261212144119.40247-3-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212144119.40247-1-nanx95726@gmail.com>
References: <20261212144119.40247-1-nanx95726@gmail.com>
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

Reject such sessions at setup when the global encryption requirement is
set.  The check replaces the dialect test and also covers SMB 3.1.1
clients that did not negotiate a cipher instead of relying on the
per-request enc_required check, which is only armed when a cipher was
negotiated.

Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index f2deaade9..5932b63a0 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2701,6 +2701,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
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
2.56.1

