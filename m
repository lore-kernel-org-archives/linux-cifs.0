Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890667;
	b=OBhL9zN0AaoQz4n4T4dY2Dgn+vW1aPOsQJjNlrNhqlHa8KvtDCUEGVSD6KzW/dYGwEeY
	 Iw1xRFWnFVnm0H3VP+nQoPH3xp1QgDQGXf5JIouQznxnDf5EzXI4U0wdxrpBTdqTd5HWw
	 5V8E+4i4ZS7sjYSEWZLR3/d1UU28gKxkRs8Q/SEJaIrbcSPe7xhKd7Xl96nL3EsrNzAO9
	 Zrcla8WmUvmdTQijRSoC2I1TyD8hekZiDsQYvmva2vhTZtcRYCgvEog8L0ryNS3TEu+tp
	 7Xq7IffeoyPnH5epT7s0sLFXPoRV4+YgXae3ZgmKxEe1Onzebf8uPUIijPwsrH7n3Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oZnbJtFh2k3g+y824aen3Dqj5LWW8L6uOIEikoh2O9I=;
	b=MebpWdZn5YhqEnop5fpXnNpvisnOCQS8ZeDGmyR4Bv/yCVuQT1zIYYd3yShzAjQdr8CC
	 MVcbAGFwqIpNqttu9681p+myWp2SHkRnS+1dU2eUe/w2AjMsm2VPWnvGSPvhxrzaWrven
	 IypeN4fOa/VGIveE+7NByjfpQ1E2G+WU7MmTFsOC3/kp5HBID71mrlblD2Yz3JOQqwdeh
	 8CuqTQS04StBcpYnr6rreQzpX8goAcoLiwK2pTeqqnBPLAhonZDmFTauH9HvrddiULKcF
	 mjW5Dq+mZOjeYXLddY4drSfuXcNGFixrYjr/F7zCSVq20mpWHW21JwkCAAuPZKTxurw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=b69QYC4K;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D151606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:17:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D151606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=b69QYC4K
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo470355f8f.0
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:17:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796890666; x=1797495466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oZnbJtFh2k3g+y824aen3Dqj5LWW8L6uOIEikoh2O9I=;
        b=b69QYC4K5fUGFcOec7uRkdU+GkiwcFUDqhHJPpoxgRr9l2yGjaiIlssSRucPyLlQHV
         DnySjmseCb/x/QBhluIWs01tGo2Z+DEb67EgtJ42m0aJmC+uc6wpE0ZJezXqbREcMDoF
         37iJ7Q2EuKFUZx29j6rG4D1bKfplsydCDBAGBZAA+pSnLGwD8xnYr7VtWGjxsRA9RBPj
         9DcpT34AinPFsE39+XMztYhtJ193YWlTgmyl21RcGK/JrTZmuZByl6jLOV/4tQP304GT
         fPH0BdffI9EMJi0DcdhucueURoCOdxjdQUXU1CZlv4mcVVfFU9LhWXvgZWU5c7S9GI/7
         OCeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890666; x=1797495466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oZnbJtFh2k3g+y824aen3Dqj5LWW8L6uOIEikoh2O9I=;
        b=YDeqH/7hhd2+brgSU4ivQWFiRlgBKwUfM7vfynYNahoM37BC0nJXX4aKm7bY0+Hudq
         Pbhb2PVLlqvYdnqNr5S62tyDRNCioly3hPL4TwgBn8TAv/QqZmKl3b6J0gzKxDW30caJ
         WkQZUT+FQvcDGr9H9tXhtgX+kpyGefodfBgZMd/GNhC0jqe1A+qtXzXg+6eCZKrjrYza
         FgywUBYRrpPuCtQLH/pqpQKFNv2DNl0RBoEjytONS+RUsaCz3KggFATLahOoUx1g/g40
         nd99NdAp1rCMrNU1IVCvZ0B2BRseTyEjUIAEGi+VXF4mmBpFcR/Ns/J56PWfADkZwMth
         GRUw==
X-Forwarded-Encrypted: i=1; AL+hErGif43dV2J0yGwhh39CYUnIxCVyHjcdiuNII6ntqqPEXTxYXJBiVBffdIiGExWNHyaogn0axwzRrgn1@vger.kernel.org
X-Gm-Message-State: AB4q+uGvJiGXIB/jPmb+DDJMPhDsPQ1C89HJnVv4GaGARqJjNZoWjbjx
	xcQ9jOobHVNdHLhflYzOd0lUyX0mm1DrS3HLVbMrX0tjkeG90SbO/BWJKZtje77uK3SV
X-Gm-Gg: AZFdTZdUz8MpycOjYupA+4oui5aldYMvLh/n/nyhkE3TeYzmJFmJJm/QyQexaq2dv4N
	0Qk6sNvdNEBFUfZuaOYGz2XfFPau409GYoCL/vMJP2GtZGlzjCtcFvzI9QEpghVyWLOB6JxSJ+a
	mB2vkcaB/5uMdprkO1LvvlwY5WBW5lzcxHcw74urgtPSFuNlIh29z7r/xDuf7aWGg9e2vGvymv0
	edRL1QX/NhhPg8nDgvsvMlzZtZ89kv59Zs0Azg2fFZSqBV1vLdXFRGVqFgOSvxv0dyDZleb2M7n
	8Pnh8iwIq1QpfPhTAgsj1HKTS3Ho5AISuxEbHSMSsZvgrBjPu4+DDj0ULhFXUqgZK4aIdc5qjdn
	mfNZ5fv//4o+Oi0rBouqAyvcEqcpUy6d9z08FhfVhl0sKHA890OKGD+kp2urnxQLnX0Lr4yBEAc
	DCAyw+VRD3AQxfjArFIOgMhMjYu0w36w+7Gcy/sEQVxHBKIIrtjMDqGCHN3TWKk9iVkHXAUZ+nT
	x6zD+eRjZRTzEAlA0QGzAY7qp3KvvAoVeQPtdxl8KWkiyiNopQlQWrXEMqC03b58uDIOu6zx0CS
	AHhJe1bV3usJga5Pnzfv2BKskie9m2qgEE7Fn/FfC3w373qx1fNWgrUh4ZehIWFn5dIQ
X-Received: by 2002:a05:6000:2489:b0:4ab:1d39:92c3 with SMTP id ffacd0b85a97d-4e1ba4619ecmr3110127f8f.20.1796890665889;
        Thu, 10 Dec 2026 00:17:45 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm6244001f8f.15.2026.12.10.00.17.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:17:45 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v6 6/7] ksmbd: refuse session setup without encryption when it is mandatory
Date: Thu, 10 Dec 2026 09:17:38 +0100
Message-ID: <24a714b8d2a3d0a19116d60ff0b68c332f17c5f7.1796889999.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796889999.git.research@rootsys.at>
References: <cover.1796889999.git.research@rootsys.at>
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
index c08e4ed0e3b0..78c36b323172 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1731,11 +1731,13 @@ bool smb3_encryption_negotiated(struct ksmbd_conn *conn)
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
@@ -2425,6 +2427,12 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2709,6 +2717,16 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

