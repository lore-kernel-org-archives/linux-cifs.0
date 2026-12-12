Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092476;
	b=RcBPOV/hXQTygXjn8dHXDMSfrXm1j0q7IlivCadUFB5HYgDNeul6gl5Axi7iHTcJWljw
	 MPSDdRZBDCL42794MvPu5ugnhxdO0wr5X84q45l5O+TIkzX+gPuVXYiK7Tm2Cf8futsW9
	 H3W3R8oFWFKxBva4pLDHmEdfoPGIsDXG+WM6UJnawJhpw8Yi4Hgt21GbwhxeEFViwGa3e
	 Bo+PDMJZi4P6crZLrcH1puFczw3zMaOBABxmOdM8HQP5It98IDu0aw4fb85PYWg5xl7eW
	 g23Pb+UPJHcOMqN9pNwpq0+FgT/7B2iSC01wjcUQCZReQcm4FzcRvrT0jXeVA0Cqtdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092476;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z3C+yDEoU1uK5FZEMDbyx2eJgzGN/CyWMIntlePSQEM=;
	b=41VLP6X6uQZyTvaa6w9B9RDEaN9lQneI6ze1K+D1JW1qlU60cT2LvyG+RWWqfgvZYQ9v
	 ozyKnGm4Yni6+/D4ZRQpvJW/UW+gQyI3pHCOxFdq2H014fy11fKvvwele+MzTggDUkFgB
	 XAp+4vFeXmfXdKqLGjph84tpyn07PgSze5pWW2w7ieLWLxM+hmknPS9DyK8lLZH3An7y5
	 ipTrN9po+f5WESZO/9bSrfwLCeP7QyOSSd8fC4rZkcTYojMTIpW3GZ3b/2hLWjIEjMktF
	 IqOq791UDK46PDPZV/NfikzrbmovbZqfAPx7lauVCa/YyoRYu0bVJ6Q48Xsvb51DixA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="BVYn/Mcs";
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14F6606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 16:21:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A14F6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BVYn/Mcs
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b52896ae66so1043757a91.1
        for <linux-cifs@vger.kernel.org>; Sat, 12 Dec 2026 08:21:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797092475; x=1797697275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z3C+yDEoU1uK5FZEMDbyx2eJgzGN/CyWMIntlePSQEM=;
        b=BVYn/McsVXzYcHbuQcmTqdnjLxsskVJxXp80i3e1SbZFNY9PTltTTt+epABJMBbujq
         RgiErtxGpFqhRGy9+7BGVn5WA3p/D6x5aoQLM4hAc3FLU7EU3Y/zGrIKsjOJVya+WBG1
         POepTkVzirvDW6jwWwIciaqhXqYJneydhdLevCd4JhwJlcDW5ee0TMV01a55bcMCgbWS
         Gux7SA7cL8IRIs/1ln1NqqHUxKl6IiqI2GLYUEuq91KFBZgUWlSqnPZBaOJ8Xw6O0yfo
         ICLkos3vv/CHed7/yexzQ8Hn/alpfgZFBn1LPWtIh166cW50UXgInhTWJ7Y76zsV4vzE
         YyeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092475; x=1797697275;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=z3C+yDEoU1uK5FZEMDbyx2eJgzGN/CyWMIntlePSQEM=;
        b=tV1h1za2vu9eEerNo0YhoYz/KsYDMqCN8mVukwzR3geiOFVDrQTU3EAAAbL0J1ccpR
         vP2UXQ2T841yaon61uzNapHkIRozULxuKDku/GqvBLD3KlvS4nUi99Ie8jZATeswWifL
         UMx+28193b+OjfuOI5WGXrJ/sH0lmQ+aLhBFoMYhTAbDViDRkifMoIxF1qw7jSTCEtoj
         roY2/RaL1KzzUMiMuInCWnAHPKdxcuriqN4lh3ozUkNhQd+sz5y3HIQh65jNCP0rqG3l
         RSjvJCW7Z/Kzx3CDWz5AUBvYNEudigp6wNDPzHgB9XVHGxdO5i48GPQV0ui58MPRxsIo
         HDxw==
X-Forwarded-Encrypted: i=1; AL+hErH+j8/nYYs0zd1OCR+ODl/asjYgjxwSFf7QaZ/PlXgl55ezXpK+cwq3j8fMtKA8iG9r0YUnLwiNmYQx@vger.kernel.org
X-Gm-Message-State: AB4q+uFxkZYE6Q9/w1sN1fL2u9WNO696dx57J/2TN5ZX4ymUmMl0wg7K
	4mHWhJd9P6eARntLtXlnZAcUEOCUhlYZU5BpVNjyf6C3IK3WHh8vjDP5
X-Gm-Gg: AZFdTZf6x7qHLPwWB0xOezsv8ZL5ZHW1mv7ddNhnQr8k+5ha/ipgHlex04tPt6KD+gm
	6XfGUcW2WYIc2AYuPF8qPpEM3syAoL3jVn29j/1c5NUz9l1fb8/R8hBTwM8cfHiD+HHm3p/DuER
	TsUszCdL/+ikfCWZoxHQVr5K3jD6bKenr6/0D5eZ1YoPkpSPL5nI6U0OqykG5Z9m/xkWYyGknKi
	3g6Q14Q3xW/jFH2ND9gkUMSpO0biCmwU8eBulcB1SHHTX4CCRaFpzgtTINYcHVJ9uI31FNSA2zS
	W5Ya2d42aejUv87LCwfSnA2O4P993E6sT88P7sEhHcq4r5l3aomPpFOTWudSm/G2EIRNGA/N8TP
	FqFO4buy29JTxDBNEIEvkvzFOKVDiyLly/JXQPX0opjygNAg+s20LJPQU3CA4oH2aPY3bPNsUMZ
	XOr+mY1Vv5LiiGUDTx1VSqugQ9pfRQPmLWaE5XJpu3qsag+YW2yD5hcn81aa8F9xic/13J0ypx2
	4EsJ6a07aBbRn8rzO94ICbrbSsssr6vXog2GnUQEbxSGeIpLhoDZkHu8k2zjOnXKW8UQyVLnSwW
	BfVjALzFgdN0SK3mIy6z4i7k4P0Sm+T4rTyMsPc=
X-Received: by 2002:a17:90b:180d:b0:3b8:a728:4536 with SMTP id 98e67ed59e1d1-3b8e9fe1df4mr1002084a91.13.1797092475006;
        Sat, 12 Dec 2026 08:21:15 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44d937bbsm425393b3a.30.2026.12.12.08.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:21:14 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 2/4] ksmbd: deny sessions without negotiated encryption when mandatory
Date: Sun, 13 Dec 2026 00:20:37 +0800
Message-ID: <20261212162039.61961-3-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212162039.61961-1-nanx95726@gmail.com>
References: <20261212162039.61961-1-nanx95726@gmail.com>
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
index d8a8d3339..eafdd9218 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1732,10 +1732,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 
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
@@ -2707,6 +2710,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

