Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367214;
	b=q701znt9zXzd+QUXBCqaSHTwtNIeU3x5/mw15EU0oH0/Sf76GvUwd+t3nwTpeHK4yBBn
	 lD9//YoulCI22jE97sF2bE6p/U1oUUz7FqQPMadlXGHe+ZoQjZwsfftlTxNBlb+Nfpm95
	 Uscrzy4ZoAHrDVIHhBzDQqAf6Q2tBPj/f48GpoI9/paAzE+Zpi1dvKbdjk2z6NEJxTFZV
	 nhmqe4n2ttPV3QY0OF08itlRkaNQrQZuA7A/sQI2Pjmxwnw/v4XJ6woSfIhp2CSi+Bu7p
	 mh8LFxC2A2knaXelkC9Ty5FlsbfOtUfLdhz7ook73Nqt7wk/c/D5fPZI64LY5MNJFtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367214;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=thnoRe/e3n5d8ZG5WnR+kIFGdqYmnuN4LilVjv82G7M=;
	b=ae6Bmdl6acqLJF4yU7FClcu3phKozegPBvkj30KOIGQPvCN69YeAFX+VLLTj8BYdPBkT
	 w5H470C1VR4A81Q4l7dZyp1fHsST4UlNhpOzxutIxnWbc50Zg+JXTkQyUpH6JxT7P6wk9
	 KVmqFGwQRO+uyijBF2PaKhqg2ItK+QfNC1xhs5etIdXLQFUffTIw/aIRgSBfeKE93Bgox
	 j8+oTEbqKU3vZ0V/mh0rt8VS069iMlo9CYn0OS8bjqohfnJeQ0OZkY5mWuvICk8ZvI1gc
	 kWCnGwci1+veeqaULMWGv/WXtqd2t4iGQICxubiAKnelugsyDfIAR18Ss9mu7GYpF2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=xKgl6sA5;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22EE7606A6A1
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 06:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22EE7606A6A1
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=xKgl6sA5
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a358881793so194369f8f.0
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 22:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796367212; x=1796972012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=thnoRe/e3n5d8ZG5WnR+kIFGdqYmnuN4LilVjv82G7M=;
        b=xKgl6sA5tEkP9kEb5mLuxOdNmjbzq/5X0PoVzMuNx+ygV5kV4hH6RowGKZsz952ws/
         Nr63YWjkTXCKQcGYFEQxloj3sbnTMkKsX8PwEirxW7CGGVwLq95Y7JGppjaC7VOkI2s4
         c2+1dil7AlPWVtIBMkJf2dQlUgoFyvaLn3UY0q5MrUscQ17gYy4Ti5BkBg2AMe2mz5m0
         vnhu7k5c7b0LgvREeRZyiErQHacMwaRlkIHlg2+cPuFVMRFR/CQzMAXfI2snjVlznmgS
         xahaM7LXJCHrhKPi/KiG8E3miqHN/Bus507gTHvm41vz/pcjxUvO27QLN9JgS8uPh9UL
         UHLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367212; x=1796972012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=thnoRe/e3n5d8ZG5WnR+kIFGdqYmnuN4LilVjv82G7M=;
        b=Jt0ZGpOkQFSJsuQGhwYqGt8Slq3BTmg5l0Mv8QFtejexI9nmxiXBDM1eugV8S1nuFJ
         4suLc28SpLeASoptjYzGmgAoge+/xldP8Csy6iDRzNo/bsZJ/AlYJ5nL36wpCmKSBLDz
         MUA3VGbsTVAURYZW5I7WrsQp+iS5mt5HZBqfnTtBcTI0WqhQzdsne8RnIl2eQWJZViK5
         Mu0TrjV/2QmkoJSsKnLUwcJH70A6c4ZhPNg4KMCsgV1V7EJsc8J51Qjw1RRMeEiP2/vL
         M1FFaNhRiqNB6EPZzpvuE5i4p2LE+5TRQxYEnMzWvbULERKDTSjgtauaYbFrzxKOJg8l
         87xw==
X-Forwarded-Encrypted: i=1; AL+hErFOlkIx+MvuqvR7KwT4TFZ2fuVz1NdbnSNSzkD+mMZPmLyF4BB/Kf9auafy4k5Mh0iiHm26W7rJ5q+U@vger.kernel.org
X-Gm-Message-State: APuU4Z/LDzMeNTZy3MAuPj1Ovib97fc7KPsq7AUKsie4nKPK2aK3jxW/
	sQU2M5ZfMDnE3MaE/jrx9SadhG+Bd6nBQPKnNRJfmJjzVmRrnX/S3v+fWyr24VdVfL25
X-Gm-Gg: AZFdTZdwSZ9ArqwejDebH03cjg1rhbDm0jzCN5rPUHE2sRTp1Q3l4lRpFTdcXioF9Cp
	yMgOJOUFJvLJIZwv1pSzZxWT8G6GmTlB+gvyara7qL14W776CI2/taNQXJB8WDm0cyNP2ji7z+G
	JigcZdCrDEH5Pfwtip80g+0xcJxAphNZYgsMuxmPSFwXqLXYehUmGtPVqTFTkiHhy0xN/5CPVec
	2ce11zg7RS/Ikm/3YGs2OvEJRlJGNAFedKT6fwegnJLog06MMjyhRRBRml1aBIxaWyaciMZYX53
	IrItYBTiOpNENrepZsq08qJwM64r8fzoa2FwglO0vydqKA/ZKfFWozbQeSi3BU8obcaoUkaOfBt
	Sz+noN3L60mHDXQ/unUVkWZGb6mHLwTUqf23zQ2tjitR8jA+cAGqeM5gtu0lcXmbUSV73s5LX5j
	347FGm4caE36LKtrRYmJ35MyTps6pnEtyTGEaenEKPQeZNWZEd/WdaWLar6udhR2bU/TZH2uwxt
	5Py7rBo+T5Hp0f9+R8GHYjAGma0l3VszuJ55wGA7jRH6WTnAtmOIOyErxbVdYIZJWst0trdo6sh
	CZRnSzmTHPhHPE1Oej4xoKtUCicS2NmOtEz+c5ih5XvyvRczcbabpf+K22px5fy5bXo5fjhHQs2
	qpUE/SSTy
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id ffacd0b85a97d-4d1ecced498mr2003423f8f.53.1796367212668;
        Thu, 03 Dec 2026 22:53:32 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm3637349f8f.47.2026.12.03.22.53.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:53:32 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v3 3/5] ksmbd: refuse a binding request without a SessionId
Date: Fri,  4 Dec 2026 07:53:25 +0100
Message-ID: <e853b0e818c6de49b43b5febbce6094ed3c35022.1796365947.git.research@rootsys.at>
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

smb2_sess_setup() handles a SESSION_SETUP with SessionId 0 as the start
of a new session and clears conn->binding, whatever its Flags say. The
authentication paths, though, decide whether to derive encryption keys
from the request's SMB2_SESSION_REQ_FLAG_BINDING bit. A request with
SessionId 0 and that bit set therefore sets up a new session without
encryption keys: sess->enc stays false, and with "smb3 encryption =
mandatory" the response does not carry SMB2_SESSION_FLAG_ENCRYPT_DATA.
A client, or an attacker relaying a client's NTLM authentication, gets
a plaintext session from a server that requires encryption.

A binding request always names the session it binds to (MS-SMB2
3.2.4.2.3, 3.3.5.5). Fail one without a SessionId with
STATUS_INVALID_PARAMETER, as Samba does, and use conn->binding in
ntlm_authenticate() and krb5_authenticate(), which is what the rest of
both functions already looks at.

Found with AI-assisted code review and testing.

Fixes: f5a544e3bab7 ("ksmbd: add support for SMB3 multichannel")
Cc: stable@vger.kernel.org
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/smb2pdu.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 0e0946bd5684..589155469134 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2415,8 +2415,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2521,8 +2520,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2654,6 +2652,15 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * A binding request names the session it binds to. Without one, the
+	 * request would set up a new session as if it were binding, skipping
+	 * the encryption setup.
+	 */
+	if (!req->hdr.SessionId && req->Flags & SMB2_SESSION_REQ_FLAG_BINDING) {
+		rc = -EINVAL;
+		goto out_err;
+	}
 	if (!req->hdr.SessionId) {
 		/* Bound abandoned SessionId-zero authentication exchanges. */
 		if (ksmbd_too_many_session_setups(conn)) {
-- 
2.43.0

