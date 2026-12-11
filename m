Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973442;
	b=hwk02Tw/gxoOu2VnNiihOxTH/mebLu2hqvgd5pA8gofldDcTdx1KSHzfMvq3aStxKBuV
	 CLEsVoOsva+1g2vadgDArdSnitciWilwFlcM2XkU4ZqGSrZYORWjwthKimSC5Ysj730GM
	 uuS5gNHpy0MDGyRPE8IPX7Ybx76kWZiQWmnNt+ArewZdelRds2nQf0HaCtbfGaZHH+juO
	 GFMwcI9lCaqttx4swaCmqLchTSXq0h3X728PNUnkEihtxCwOAGdeRI1A1cWaXhIUkNHHO
	 WDIWWZd9bTqcG1kS2KbE0cgVi875Gv3wJvDzqRcYajeF84ggxxaIsqNN6g7bvRKRZLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973442;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Uw8d4MMjdvn4M/p6Zd5PJcB2Mv4QIsWm7D2RxRHd1mw=;
	b=4XvSb0O6OfhqG1sPl98mdgZteLF9i3kURcYRxSi8dtBuCf3O0e9YHkIXTv4C5QCWV99K
	 i4BCoDt1krxyjiY9NPf3JuQgCsJAxWCDl55bIVTWHeNLQCvI+9FjWsGbuAreYkCICEovx
	 eT3ZSJvCn19eU1ltYWgiTL/PwD13B8G98qjgnpx5MBTml3+fSp2VCF92dLg97svbV6k/w
	 +eDveQZ9DkdF9VwL9PaIurdMisE/RuznQFE75HUqSDkl1X/qqoVNaUHkCpD148x/wBDpo
	 2zJZxmOwThO4Ej4+kWvqOIoXnUvXElmGxyRzVIjeJQor3HwHs43rwio4HmvMwn6NqLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=DaiMMREc;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B0EA606A327
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:17:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B0EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=DaiMMREc
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so3307585e9.3
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:17:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796973440; x=1797578240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Uw8d4MMjdvn4M/p6Zd5PJcB2Mv4QIsWm7D2RxRHd1mw=;
        b=DaiMMREcVMw+Z/qJuBKstg4QPH4lOJPIxXtV7h61dhebIIcxBMn4xdqwXsjcuk4JHL
         7MzEGIbNIoHpXQcJxWzAjlMcUwR7CZ3UYqE50C0yxvJ2wty6AgfyfwGhOVniSjsX/4lY
         2u+DSsfBhVdwEPh5Es1JW1CCmDOv7u61uNMV0ykoo0nsY/hxw4wgu/7hZntZUmiWj4mW
         /9FzLUqynSSgXYY5e2Y8aGD0674M0u3U/p3HMy3oiAfqxRGqE6GCHkiEiG4TdmN6WvS3
         nWizTaIaVXGlA0ysls734IhrawydN2B8/TyBFeaZGRLuzioMx0/lf4/KHM2QfTC8HeAW
         lV8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973440; x=1797578240;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Uw8d4MMjdvn4M/p6Zd5PJcB2Mv4QIsWm7D2RxRHd1mw=;
        b=eVI1L7DdJhnmkHhHEpA7NQ485GjAiKPWITvmFXizd+3DCY2Hd+QyGXoCG3UCfVNLS6
         PPX010rk8/n4nqsCkjQzQWFyfvp943P7rYg0uFO4RdpO6of+rmpd9jvESYgddDXztpn8
         L+fB2xQlpTHNrmeZAmZb4RwYPu62K1cgskEa+19+XugQGkF0OCqxp0KYSO7JiqvazuRy
         swdmozHMVNw4N6kOS1PIOOK8s4qShAIqVZk+Vo/jYMqXKmgXsugxrj2GXacrYVrCBb0T
         ME7yFXYHMhhivH9tROyfC+MqaFxTOVJyF41l9PQptC8lq/MATGqI+wZfJQGqlniv+I/0
         5b5g==
X-Forwarded-Encrypted: i=1; AL+hErHwj+N3cx+l7ywifERGoRKvOcKZwEyQlFSOCnRGqsf5Uk6CISgvbH3y8FM3+bymGMlejEyjQ/amlPiG@vger.kernel.org
X-Gm-Message-State: APuU4Z/hDA85OwzGI+u6jisceAKv3jEPSDrlm4TkxmqlX1xjMk+tNMW/
	iTsSWTApNH3joHfDQIBIh57lCOwiohkTo0F9lk908YtM6yZTmReeJtQaB9XJfQLP4Y3z2boLAgn
	f00452Wu3
X-Gm-Gg: AZFdTZcx0icH/uN2pm93OqAgwSQ4O9g0+nq0ADknohukIxH0B+O3BFIWpJ28ZLk82qO
	g1CY+VDZvZa6nGCvSGY5HqymG7Ydlt0H4v7bMxOhyX1JrtmVlsFnNdQdBJjuR20gs7Khht9GTus
	a3GfxN+iQ5cDwojvz7RxJ3MD9OIlvvc6XxofVjE047Ngnxy45f1LpH/TGoCD4TGiI+i8zNDpbIX
	NHe/qikNMXZO718S834hizLh5wVLyO/cuo6G/47RxxOguunrmG+qui/lIofFzpIuU8HjkWMNbMY
	JADhZ96CU/Kkcb6E2NCGeo2dZFbSjVQolfLpBQWemFNoaNZxeo6tn11vRWY5isJFVlifhmN3t7R
	PSHYlghON7gj1KsRxSou2dCWMliZjs1dI1fmV45PrpWcYRIBX6pbDCqGPOv36GWgX214vatjrg6
	/IFH8W8J2AwN27gnEbB6HhQf/gvomQTwZQBryK6sxhU62qprZ56ZHyho8fF7M0dG+W/nYx091A+
	Z58VA9T3QE5vLaNwcWxyUoJuibJYa4E6sg/HsEc3p/eX3Sy0bqdbimJgGfrmc4IrIft28d8haaM
	MTCN+B21wb/v+zElcpXZ2kSJXxRs5z00k0xzyIItPbWZUyAp4bb+nTomw04yidz0yDtgdmmmJTs
	T7nmINpW3mgBPfic=
X-Received: by 2002:a05:600c:3b8e:b0:4bc:2aa7:a6ef with SMTP id 5b1f17b1804b1-4bc2aa7a9c9mr19486845e9.27.1796973440629;
        Thu, 10 Dec 2026 23:17:20 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm3553941f8f.10.2026.12.10.23.17.19
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:17:20 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v7 6/7] ksmbd: refuse session setup without encryption when it is mandatory
Date: Fri, 11 Dec 2026 08:17:12 +0100
Message-ID: <a20956efc98f9b9a3e76f06a774b88efb36352a9.1796893705.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796893705.git.research@rootsys.at>
References: <cover.1796893705.git.research@rootsys.at>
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
does not tell this yet: init_smb3_0_server() and init_smb3_02_server()
set SMB2_GLOBAL_CAP_ENCRYPTION in the server's capabilities
unconditionally when encryption is mandatory, so it holds on SMB 3.0
and 3.0.2 whatever the client offered. Make it require the bit in the
client's capabilities as well. That changes its result only where the
server set the bit and the client did not, which is when encryption is
mandatory, and such a client now gets no session, so its other callers
(the NTLM SEAL flag, the session key setup and the share encryption
check) are not affected.

Clients that worked before are refused now where they cannot encrypt:
for example, a cifs mount with vers=2.1 succeeds under "smb3 encryption
= mandatory" today and fails with EACCES with this change.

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
 fs/smb/server/smb2pdu.c | 26 ++++++++++++++++++++++----
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index c1423783f48d..b31df6eba03f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1730,11 +1730,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
 		return false;
 
 	/*
-	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag.
-	 * SMB 3.1.1 uses the cipher_type field.
+	 * SMB 3.0 and 3.0.2 dialects use the SMB2_GLOBAL_CAP_ENCRYPTION flag,
+	 * which the server also sets when encryption is mandatory, so the
+	 * client must have offered it too. SMB 3.1.1 uses the cipher_type
+	 * field.
 	 */
-	return (conn->vals->req_capabilities & SMB2_GLOBAL_CAP_ENCRYPTION) ||
-	    conn->cipher_type;
+	return (conn->vals->req_capabilities & conn->cli_cap &
+		SMB2_GLOBAL_CAP_ENCRYPTION) || conn->cipher_type;
 }
 
 static __le32 decode_compress_ctxt(struct ksmbd_conn *conn,
@@ -2424,6 +2426,12 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2708,6 +2716,16 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * MS-SMB2 3.3.5.5: when encryption is mandatory, a client that cannot
+	 * encrypt gets no session.
+	 */
+	if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION &&
+	    !smb3_encryption_negotiated(conn)) {
+		rc = -EKEYREJECTED;
+		goto out_err;
+	}
+
 	/*
 	 * A binding request names the session it binds to. Without one, the
 	 * request would set up a new session as if it were binding, skipping
-- 
2.43.0

