Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885890;
	b=nShD9wcgLLYr+4pvNkfg/vByOgTIU03zvO2HQoScTlPaoCm6iibrRSk66W3i1niN8r5n
	 7ZMA4sKBP6EaQ0HizI19Muiq2qdMeOo0RsfL1OBWV6XusG4NB2nCzUFcG/GnhkXorB0PM
	 12liZj1NM/bVgY1ZMJjOYn4bjc16hjiFoibTYf6U6wr0nAzHei4ih8ZORmZHnoPshGOQz
	 6WHg3mAlwkL1f4dUUFdTvlDYPcKpE+cJnXTIdwzSZ/LGQZ1POr0sPJbPPhxH8VdCnMWVk
	 nnuKEPkLc4ohXXzoSVwwOnZpLjcD4TZBkbus6B7xppjgj/ACXR9gaHKfjq5yKSJmggQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K4ZZ4A2dMSCTt6GicxBQfWoZ1610pBwvBzhQy7wb9aE=;
	b=RawGguO5pxWwPp8eG3lFdLi6HoK9X4pvRbN9jrAuIeWSFLYDidAPLsUMT9OKNhY+pwhC
	 4IYDweeQqtB3OF1p7HEtnXXsAmfVr4eRf/LoWBUwSse8ZYX0L+GxMldE1KqGd7Eed0qEQ
	 a8oI5SOb8O3P98EEpO900qLrCzfAh3cxwUtywMH6t2PH5GyBsxWMyYKDsBGU0pyw9sX/B
	 rMSH330ZlJalK4jUJ4emiYGYetr+XFSnSqSS9mBLyBhSi2LUkmQOq+JtWTfTE5aa5gEYo
	 +axJpQqc+Cl+Fh/tSfgggud8SS+/2UV9VKdaRh8soV177nheQ80lxcnuBQAz8QEvssQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=YI1rbFq2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6181606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 06:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6181606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=YI1rbFq2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a5177d78c7so15629645e9.2
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 22:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796885888; x=1797490688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K4ZZ4A2dMSCTt6GicxBQfWoZ1610pBwvBzhQy7wb9aE=;
        b=YI1rbFq2fUUCasV3Awy6o/IRx4ciaW7jJRjXtaUQUd29jttmF6lUYVpgSv1bUoTgwV
         /0I3qLH6DKAmjVvHivB+kSzyeW0C1YtpZEovW8oELH1/mDI7Gull+4mIpPUyYsViPE89
         ddk5KThJ30mk2UEH1JEUB33E+eTJZdavyEVnQXWeCYWoNbhLqlaBi+AgB05rrHmlviHj
         UDQL1B/CRtK8er3+J22IVHvBrM+w90UUhY8O+6XQMqt0FeMrbOOr8acWPp+aUN/u80kf
         uLf4vB59tWd0WTqXWY89MYdBIPrQK0wgSaGuVclQIPWVS537HJ/52fGmNv9p4YHbVtF+
         a7fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885888; x=1797490688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=K4ZZ4A2dMSCTt6GicxBQfWoZ1610pBwvBzhQy7wb9aE=;
        b=i/AlEkDfCgWWpzGIEHT/dTPPQJkPtDjeBQC+2bRapDfzwQ4U34vacSHlYn9pNEyTNe
         ICRO86SpsfE09qckjFiS8gfCpVx+A03y0s9Bk058GIdREaha+NA3jo2QtX67zNvlKego
         NSMg9pbXs47DC3Bw0Zq6qgAJdwnEWdq+3vJetHk3ymG269KHIBYS7m0+bscVvSPeHwVb
         nqOWZv7AYBiMnoA9ICILYSvTjAkXOjOETd96aeo+UmeuUMisMLVLl69+F0xfKqWdqoQ9
         9KaIcLeBthoMYoKdv2RrccW7eZHuSjD8DYu0+y9O0HYtyQJcFJM2Ne6wkghJvrUB+Lzw
         Rivw==
X-Forwarded-Encrypted: i=1; AL+hErFzB+C8jSSwPcIjjdrmiT8C8+fJx0veHwBG1kN3pcoS32jtENPIyoC984Hkcn/dMSIv88JiM6dXNZ1r@vger.kernel.org
X-Gm-Message-State: APuU4Z+0iXQ2Uts23r5d01palzix/LgYxgNEB72du452+KrEWvffdQay
	382NTgOLrKAk5ypyjgm46+Cg3Rci1T/mBFTu/VRpRmjtoMHEcnScBm3vWdPaY7Zr1mRkYd3pUJt
	mAZ0/lplo
X-Gm-Gg: AZFdTZfuNRRwDV13tppTp8Y1S8i0uX2FnwN10414Z0+1kLKT70ZoX+1eN0gEjiDYul7
	09sUXXziTx8bo3iFl1I4kN7RXEk4qnPyCzzlmoIyrtFNJH6GedTOi8pqP++f7x0Yu7hragzmOAE
	q9fydDDkIf9jvgMOEzxq+jbF2TO28g42XvyWoaA8ZhZqktcEcf7j+EmVHLTwy67uxlZeuTMEAI6
	/wxsN47X8lJFfgmvppKcEzdV8qFYlGBjs11xnWFqMNzYs0hJ6iZynOjEGdit5h+2Fdh6bxphKIw
	mvSmNONugyy1O/cY7b5i6ePhBkxMhiRNHaJtpkAaBMAL0HFM+vMJA4ZfybfttlZWNrPgw7b0YiK
	2m9oRdjXbcuZtCjA3JBe9I3TaU9ls/zW4CTA3lzxXp3n2PHfbO3LLcMtrUoSjlkzVC15u6mrhsu
	ZKtyOjbk3KTWy7kaGiDXBHzE4FwVsHLGVkqI8n86Hj2m0QpV3tKw1+DrlhAlSmSPoSX8OtG+jxo
	nDOgXA0Qt7hyIPGClBNhGYq2O3Jqd2MkkgFj7gWYTje0xbnkn7JI2YW2qZOCD113foRzrdhUSGQ
	4gJFFLYAcisVygwse6aEim9IPVwdPwQOYbHOEwLNd0hHtpWa3EVeafcCQigo8RJP6CZa2xMpm07
	ILg0kxZ6TsksrQQ==
X-Received: by 2002:a05:600c:6296:b0:4a8:cb23:f71b with SMTP id 5b1f17b1804b1-4bc0ed24eeamr84000345e9.18.1796885888407;
        Wed, 09 Dec 2026 22:58:08 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm11172458f8f.44.2026.12.09.22.58.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 22:58:08 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v5 6/7] ksmbd: refuse session setup without encryption when it is mandatory
Date: Thu, 10 Dec 2026 07:58:00 +0100
Message-ID: <052e614da05853ef6f7bb9c213d2d47c72e5df61.1796885680.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796885680.git.research@rootsys.at>
References: <cover.1796885680.git.research@rootsys.at>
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
index 0f34033d4b0d..1502928bdde3 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1722,11 +1722,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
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
@@ -2416,6 +2418,12 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2700,6 +2708,16 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

