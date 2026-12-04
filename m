Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367216;
	b=kXbuHosWkWt5797JbjSz7iaiNCXXUsgYWirXaC61+WjAn5KBB9FvzeZY7aiTxve/QT5M
	 kEfAMIFUzFo6H19em+kReUs/g/FRIXHlY3/RAqTeXF7zKaHZGroF7nbh4C1DHp5dLLuMw
	 Y6H3NDjPxKnc8pwZVhZGkW1iVIXUKuRQcqg04ROi+L1ZiWpb+hMNbWifkSxiMJJkBPEHV
	 m560g95Qz6Lch/sbnU13EUssSq73GCLucNNoTB3Lt0VE5Ciqy7ktajUetQhFGrt5cVRoM
	 Mtz357aZnceXO8JaUGixxuh4LjEcxTR67svSQ6fNQfw637rR7TMgCCNzMkIh292JkUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jNfEGUb8l0kJWqrzOe6WS+Y4lCPouZKbKZHK++Z7krg=;
	b=EWpoyNWqgHbOXfccRnjrlG5Ny/232eL9XdxMqObm3cuqB8WsV30U4EAZIkptciY6BLLg
	 mL7Sy1gI9h7JwZVlEc6dRWeW+YwGcg1IB/8yTDdkcIw/T3DDSFmX9T7fZyiO96lpYqtNv
	 8e+2Iw3Vz/Y0oMBxVf1Lc7/wiNss1/AjzaBesMth+EvqlPVgrI2Cu6NOY+13uT0osmmcx
	 /qvoACxowuV2b35GHfs0oePMDxVGWZ8roWGKLUuEt/yBNkEeIqzwVr26qOXxg3Pgiq1Zd
	 X68lbv5Or+igCzVek9LY3Bc3bXBav/6IA5mdZEEQBBeSt6jkRmwN3vzDyZPL5f4kRWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=nO5PnHkL;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBA9C606A33D
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 06:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBA9C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=nO5PnHkL
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4a42b34e930so478359f8f.2
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 22:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796367214; x=1796972014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNfEGUb8l0kJWqrzOe6WS+Y4lCPouZKbKZHK++Z7krg=;
        b=nO5PnHkLjWUyKefBBxMjOs88m9ZFcVfC61uJHd5AyCXif85p0JiuRnxPvAQAuEKM/0
         tZ3Ioa50k1vVXwoDRP8MIxzn8R1/yNn+8kxbcn8AwbcJiAC8l4UovsqdjICFQgaY4I/H
         Ev3PdR12Dxm+tzNcZi1V3+P1GZVzNSM+chjEz1xJUr5J7vgys5f3u0M/YLlaeo7xXMWh
         +8Nk1EeZLnptanzcgRfMWD2UUsie4+VAKz5kXpWcn8IPPvWtUzzfWZQvib8IQItjIpGj
         pWNCc7flZz2l1lFsY+gwqpGXwOL9wV4yYbAeEkYdbLCkE2HOdoou57BLvedaRVMoS/qb
         99LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367214; x=1796972014;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jNfEGUb8l0kJWqrzOe6WS+Y4lCPouZKbKZHK++Z7krg=;
        b=qc1hX7Q2z4uSSeEw/xVAR+q4lpYgXHssfBPR1dcmCImlgTrVGmEP1C4ltZ0crh9rS7
         mbPYKW7lSCwNpHG/X/vYAiU9jvKXVTsk2uZplnB1kLQO8EQH0e6sCEc/TT64XJVnkbQW
         xXrX39a2d+LX8L2Vgkdfi/XhcHHo5Xw5GKorwjM+Zb0iSYFJT1F2134SUEj3FW7aHJ4W
         7mJ1ej5acMxUvnAnuPUPV6k0av+9PMnjiKYlBATkoqEg7ZSqXDrb1JJR93jAf58nYx3M
         wnpbdBeKviazJVyI2Vb5zOdcqm2xfFo0JVTUfUmaiXwdg+JvGkIf7EF0w8HjU2az00PN
         Q+TQ==
X-Forwarded-Encrypted: i=1; AL+hErGKHfh4XnOJQfmkxxdAyM+Df1LYOtQxLgK7qBpPAJ1Gt/44V8g4fnztWPNcQqFeLTk7eALZtcjeHUVe@vger.kernel.org
X-Gm-Message-State: APuU4Z/4oy0AVzKtFzBOkKxCmQpRPgm4ltEWA6E3o+od/phqj8SwC/hy
	UrR7C9vz7QdKuQSlCgrA4es48YogIDcYmJKevD65evo/LV440MefHg4XzUShSxMrBEYq
X-Gm-Gg: AZFdTZcjF377FxBUdggkXO/6IEWP4L87scFJbmQxWBU4RS8URnRVqLgaq06ZIgFRXfu
	H8R/YpaVJXEltRmD5vPD8Gx+Q50HBwryEtvwsuvll6HVXqqOhU9sE0dYRw0+Qdvoeq+Jj15BKzW
	as7tUZ4hKtY6xG5/drLSKo1x47dZM4teDEtk843Up15cx62t8scKxlpm8OIYVE6pIxfXuejzGuW
	40DYXqdo7EYYmG4Ent8Cl+xN+SLPSNrPgjeN6YY3P0XHwW/kFg8J1cx0ZptDE9NRITHAWH9Cv8s
	YT+Hq3p/JiHopH/4ZQ6PobwzlAUamOzMj88v4NUfLVmXfRvISKNXazSXIIC/rYwYlLpsPew1zV2
	xdw8XLYCxdfLYPrr5BhX17nlBxP6pcpG26Oswi0s/woL5U2cRy8eG3XFL+DVDhWju7+xF7c+/m/
	z4Euxqco+lGB+c7C4QIhOMMPyBNhONbL2UVL2UVveWLUpI+t3ibbeD1O0pGSyOJ5V4kipoLi1uf
	sxiSqEGqoUZAmzn3xaVBHPwX39lFCWFuyW5EIqR/+ydU2O10n7sBF0Jhoip5VXHGkPiADiLBAaQ
	SNIKz52dDk0z9nDdZyiWCxqC1gzrrdQtEnlHHfq00J6x1ieqxYt/M2JpEAZq1wA=
X-Received: by 2002:a5d:5d0f:0:b0:4a9:df02:6040 with SMTP id ffacd0b85a97d-4d1e263e9ddmr2343595f8f.3.1796367214390;
        Thu, 03 Dec 2026 22:53:34 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm3637349f8f.47.2026.12.03.22.53.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:53:34 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v3 5/5] ksmbd: refuse session setup without encryption when it is mandatory
Date: Fri,  4 Dec 2026 07:53:27 +0100
Message-ID: <cacdbdd413b054cc78f42488c7416139706bbdd6.1796365947.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796365947.git.research@rootsys.at>
References: <cover.1796365947.git.research@rootsys.at>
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

From: RootSys GmbH Research <research@rootsys.at>

ksmbd.conf(5) documents "smb3 encryption = mandatory" as "clients that
do not support encryption will be denied access to all shares". The
kernel does not do that: KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION only makes
the server advertise the capability and set
SMB2_SESSION_FLAG_ENCRYPT_DATA on sessions that negotiated encryption.
A client that cannot encrypt (SMB 2.1, or SMB 3.1.1 without an
encryption context) gets an ordinary plaintext session and can use
every share. That includes an attacker relaying a victim's NTLM
authentication, who chooses the dialect and NEGOTIATE contexts itself.

MS-SMB2 3.3.5.5 stops such a client at SESSION_SETUP, before it
authenticates:

  If the server implements the SMB 3.x dialect family,
  Connection.Dialect does not belong to the SMB 3.x dialect family,
  EncryptData is TRUE, and RejectUnencryptedAccess is TRUE, the server
  MUST fail the request with STATUS_ACCESS_DENIED.

  If Connection.Dialect belongs to the SMB 3.x dialect family,
  EncryptData is TRUE, RejectUnencryptedAccess is TRUE, and
  Connection.ClientCapabilities does not include the
  SMB2_GLOBAL_CAP_ENCRYPTION bit, the server MUST fail the request with
  STATUS_ACCESS_DENIED.

Do the same: when encryption is mandatory, fail every SESSION_SETUP
with STATUS_ACCESS_DENIED on SMB 2.x, on SMB 3.0 and 3.0.2 when the
client's NEGOTIATE did not offer SMB2_GLOBAL_CAP_ENCRYPTION, and on SMB
3.1.1 when no common cipher was negotiated. smb3_encryption_negotiated()
cannot be used for this: init_smb3_0_server() and init_smb3_02_server()
set SMB2_GLOBAL_CAP_ENCRYPTION in the server's capabilities
unconditionally when encryption is mandatory, so it holds on SMB 3.0
and 3.0.2 whatever the client offered.

A guest session cannot be encrypted either: no session key comes out
of a guest login, and 3.3.5.5.3 derives encryption keys only for a
session that is neither anonymous nor guest. ksmbd still derived them,
from an all-zero session key, and replaced SMB2_SESSION_FLAG_IS_GUEST
with SMB2_SESSION_FLAG_ENCRYPT_DATA in the response. Fail a guest login
with STATUS_ACCESS_DENIED when encryption is mandatory, as Samba does.

Found with AI-assisted code review and testing.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/smb2pdu.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 02474030f211..51d7b6357ebc 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1689,6 +1689,21 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 	    conn->cipher_type;
 }
 
+/*
+ * smb3_encryption_negotiated() also holds on SMB 3.0 and 3.0.2 when only the
+ * server set SMB2_GLOBAL_CAP_ENCRYPTION, as it does when encryption is
+ * mandatory. Whether the client can encrypt is in its own capabilities, and
+ * on SMB 3.1.1 in the cipher both sides agreed on.
+ */
+static bool smb3_client_can_encrypt(struct ksmbd_conn *conn)
+{
+	if (conn->dialect == SMB311_PROT_ID)
+		return conn->cipher_type;
+	if (conn->dialect >= SMB30_PROT_ID)
+		return conn->cli_cap & SMB2_GLOBAL_CAP_ENCRYPTION;
+	return false;
+}
+
 static __le32 decode_compress_ctxt(struct ksmbd_conn *conn,
 				   struct smb2_compression_capabilities_context *pneg_ctxt,
 				   int ctxt_len)
@@ -2376,6 +2391,12 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	}
 
 	if (conn->binding == false && user_guest(sess->user)) {
+		/*
+		 * A guest session has no session key to derive encryption
+		 * keys from (MS-SMB2 3.3.5.5.3), so it cannot be encrypted.
+		 */
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+			return -EKEYREJECTED;
 		rsp->SessionFlags = SMB2_SESSION_FLAG_IS_GUEST_LE;
 	} else {
 		struct authenticate_message *authblob;
@@ -2656,6 +2677,16 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * MS-SMB2 3.3.5.5: when encryption is mandatory, a client that cannot
+	 * encrypt gets no session.
+	 */
+	if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION &&
+	    !smb3_client_can_encrypt(conn)) {
+		rc = -EKEYREJECTED;
+		goto out_err;
+	}
+
 	/*
 	 * A binding request names the session it binds to. Without one, the
 	 * request would set up a new session as if it were binding, skipping
-- 
2.43.0

