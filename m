Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782370;
	b=RPopj9MCczjm5fLQkNqA7nXI7JXvZFjPUwmm9/ve2aJ3We9/pxmLa0HF8kJE3C7Z7qZi
	 8HXkRsgl4/iuxjnh4ucI93lK+pb4CUGps73TDtc0Pi+qwib+VZXoxg2Jxi4EyZdMBbGHD
	 WPbjIBwOl0IWRCNcwnlJNTPz4V7Li2tfvYHIANedHBM/S6HMP+WCXct2mnYxAYeON4bkE
	 hQNkCEQHRVV0DR4SbT3q5CoX45FXG1HolVScWhqaFtzAaszNejEg6xEf4Aia4Q1roQFUY
	 70b9TnG3SFYS/9wT2ldxnIq0o0S1ihlPXY5GUzhss6bq0OjZkGujvHhLFxv9GI0RfsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782370;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jduxnUNLmYL31rjyYZjMCGFJr/dZBiCSEYlrrFahFsg=;
	b=dKYM3OoNhmL8J3QWAVN/Q5ePvie7m3ZZddlZLgtHBw0HGr+6F3T4jVvKhTGflwJiOWP4
	 cifbVkQ4QEFovi7rEYyQbO99S6w5qLEKWRaM2YM850pxeSwuIm1ITw9MjVv2qPf2qIMuU
	 VoFdWsDoLQe3Lp1U0dE1yilFvu8xk/DpWnheI5WGmcJ7dkRcw+ijRP2tzjh5WewsoFTA2
	 0bet9cg+E+cbyVDi84bT8aQoiqMT4MH5r7dXv5KPjVaJaxTYfOcgJce6TnXhx8gt27snE
	 W7LbwUAnp7f3YQ9EuGx1eeP/gwiMPvwoTT6PmaNi1pgZnu/wL/62xKD43viIeq+mmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RmWH+zfT;
	arc=none smtp.remote-ip=74.125.227.128
Received: from mail-pj2-f0.google.com (mail-pj2-f0.google.com [74.125.227.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F5E0606A31D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 02:12:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F5E0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RmWH+zfT
Received: by mail-pj2-f0.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so75296a91.0
        for <linux-cifs@vger.kernel.org>; Tue, 08 Dec 2026 18:12:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782369; x=1797387169; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jduxnUNLmYL31rjyYZjMCGFJr/dZBiCSEYlrrFahFsg=;
        b=RmWH+zfTDGeL5aPDDhDoktUYHHzLjx+76WVgWijebUNc5aN13+QI/UE3Uf2x1PMfOY
         7XvAW+4cx9lrMzgdlrRASSd5qLxJ7NclPC5K2Kj6PywYJMsXgFSdzHLCVGmaHXKWG0Ml
         NpZ3a4dBd/UhKCx+wLyY84WQc8M1hTvu3/nP3Kvy1Ox1VOA3iZeyKSH0EDpe5Dh01i5s
         1t88q7l9QuEy92mgXAJtZYhyLZqVN1d17MO3g9PmFRCbBrDZQSSSY+esUGe9N8o/Jj/9
         NsKcM/KU/M4SxQXYvXQIuAzaN9YvzsSEb6qNTYEylAt7H8kCCl79ZIEUFMcN9aMBslHc
         +iWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782369; x=1797387169;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jduxnUNLmYL31rjyYZjMCGFJr/dZBiCSEYlrrFahFsg=;
        b=FAPLr4Dy46M9UBR9umkNWkDHQ8I58I99+XrkGDSX7cELw84WelY0PSAmwSQejm5j21
         WMQJFdMwv3EL+w9rEL2ciuG1sKS4FjnqhXjk7zjoQ2IPlzYL+r4RsLMHAYEF6PP19U62
         JhakxDIhLWp3Mnhvcr3/AM+N35lIMgw/phBIeBG3FN+2nXTK17D8ofcGwolcyduQcNDv
         cET7V4Vlb1x/jqfdBHFzuxoaW9gcFg+cMp2w8JvMHIDIqjPCb1UZxSd9TVz0mr5IvEm+
         3lRh9Z4s7akhECPEe65JaoR+OhgZWAi7Ye8iFlCjlOK871ZU9GEls4atMH4ZYvXvTLpc
         H1Zg==
X-Forwarded-Encrypted: i=1; AL+hErF/i6aVQG8gCpwB0/LVAFQzTjk85OWRoCpVLd4meXDhLExDi627sdj6YanWg9xMOK3EAmHbIeI/VGxt@vger.kernel.org
X-Gm-Message-State: AB4q+uHdxRV7wZ8GjFBDonrnR0Q6+n/vt5zwTPnNdU2yV2wxYQw/7BEm
	BSdDZtL0uz1ldDJbBDMXvFmFB69fgKZ91ZpqZGSX5OWiGWbvGy22hVcc
X-Gm-Gg: AZFdTZfpc2LrOZdWF9KYwQCLEDTGiMe9lzQ1Z2AKVXJARNp2q9DYOWpDdqD5X/Iapnx
	ccDfKTHr289gfT6G/iKDMRP7vv7v0va+k/UR8PNb1ZsN6kae62qOMMwNq8kdVvTUI0cDIIiCWWG
	4sz8u/XfQWMxLDXJMoD1pX2sKq92co4vqrYscZKxVNT73ihXPe8wvrWuU4RNZG2/7wL64x7oYkk
	6GgOxYHSt1C5DD/fg1hey4EF4oMF3gY/Prz1PB67c7eC2S92J02eiiMfnIhMlatVmpW26W+sgr+
	pLYeIUxLbDHhMpumAQBP5D/dvtGWEflTOYJfixVJsH0wiJXDIj1QSRqMKtaVCIhrCeXzwRTZN02
	/ZUyYMwbS8eJjMXD0EIkyDvfWjLcXLShDJYsfoJtWgvRqtA489cnhcpxbgcShruISxEuPywFlvy
	v9P6UNSRxBY0A9k155wh4SFBC7OciBeqoSzvEgwvc4LJYvQv4ZivRbZqYQhS+Xlappjq9d7356G
	SeejDnFrx2EMGoFTFT8PQKpVHZ9yTtvC1AZKqnM8umWqV3blpcRKd26rpJ68Wm+J9pUgkZkvnOC
	oDNURwcPH8ukxtHcRySMXUgDUtoOGcQB6hiTjg6G
X-Received: by 2002:a17:90b:548c:b0:3ab:1b1c:8a70 with SMTP id 98e67ed59e1d1-3b86f3337bcmr1632867a91.38.1796782369269;
        Tue, 08 Dec 2026 18:12:49 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174719609sm436646a12.16.2026.12.08.18.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:12:48 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 1/4] ksmbd: enforce mandatory encryption and keep required signing
Date: Wed,  9 Dec 2026 10:12:29 +0800
Message-ID: <20261209021232.197402-2-nanx95726@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209021232.197402-1-nanx95726@gmail.com>
References: <20261209021232.197402-1-nanx95726@gmail.com>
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

smb3_encryption_negotiated() only reports whether a cipher was
negotiated.  It does not mean that this session must be encrypted, but
the session setup code treated it that way: whenever it was true,
sess->sign was cleared, and SMB2_SESSION_FLAG_ENCRYPT_DATA was only
written into the response when the global encryption flag was set.

The mandatory state was never recorded, so the receive path only
enforced signing when sess->sign was true and never enforced session
encryption at all.  A client that requested signing (or an
administrator using "server signing = mandatory") therefore ended up
with a session that neither required signatures nor rejected plaintext
requests, even with "smb3 encryption = mandatory".  An on-path attacker
could strip SMB2_FLAGS_SIGNED and modify a request, or inject plaintext
requests into a session that was supposed to be encrypted.

Track the mandatory state in sess->enc_required, keep the negotiated
signing requirement when encryption is not mandatory, and reject
plaintext requests for an encryption-required session.  Binding
SESSION_SETUP is exempt from the encryption check because it is signed
but not encrypted; a non-binding SESSION_SETUP (reauthentication) is
checked in smb2_sess_setup().

Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/mgmt/user_session.h |  1 +
 fs/smb/server/server.c            | 19 ++++++++++++++----
 fs/smb/server/smb2pdu.c           | 33 ++++++++++++++++++++++---------
 3 files changed, 40 insertions(+), 13 deletions(-)

diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_session.h
index e494da25d..c32dbc60c 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -62,6 +62,7 @@ struct ksmbd_session {
 	/* signing was required at setup; sign is cleared with encryption */
 	bool				sign_required;
 	bool				enc;
+	bool				enc_required;
 	bool				tearing_down;
 
 	int				state;
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index a376e2bed..9b0dd3947 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -203,10 +203,21 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	}
 
 	signed_req = conn->ops->is_sign_req && conn->ops->is_sign_req(work, command);
-	if (work->sess && work->sess->sign && !work->encrypted &&
-	    !signed_req) {
-		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
-		return SERVER_HANDLER_ABORT;
+	if (work->sess && !work->encrypted) {
+		/*
+		 * A session established with mandatory encryption must not
+		 * accept plaintext requests.  SESSION_SETUP is exempt here:
+		 * a binding request is signed but not encrypted, and a
+		 * reauthentication request is checked in smb2_sess_setup().
+		 */
+		if (work->sess->enc_required && command != SMB2_SESSION_SETUP_HE) {
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
+		if (work->sess->sign && !signed_req) {
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
 	}
 
 	if (work->sess && signed_req) {
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 44b4f4b27..f9c242caf 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2452,13 +2452,15 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
-		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
-		/*
-		 * signing is disable if encryption is enable
-		 * on this session
-		 */
-		sess->sign = false;
+			sess->enc_required = true;
+			/*
+			 * Encryption covers every request of this session,
+			 * so signing is redundant.
+			 */
+			sess->sign = false;
+		}
 	}
 
 binding_session:
@@ -2558,9 +2560,11 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
-		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
-		sess->sign = false;
+			sess->enc_required = true;
+			sess->sign = false;
+		}
 	}
 
 binding_session:
@@ -2639,7 +2643,7 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 		return true;
 	if (!sess->enc)
 		return false;
-	return sess->sign_required ||
+	return sess->sign_required || sess->enc_required ||
 	       (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION);
 }
 
@@ -2896,6 +2900,17 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	work->sess = sess;
 	installed = true;
 
+	/*
+	 * A non-binding SESSION_SETUP (reauthentication) must not travel in
+	 * plaintext once the session requires encryption.  Binding requests
+	 * are signed but not encrypted and are handled above.
+	 */
+	if (sess->enc_required && !work->encrypted &&
+	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+		rc = -EKEYREJECTED;
+		goto out_err;
+	}
+
 	negblob_off = le16_to_cpu(req->SecurityBufferOffset);
 	negblob_len = le16_to_cpu(req->SecurityBufferLength);
 	if (negblob_off < offsetof(struct smb2_sess_setup_req, Buffer)) {
-- 
2.56.1

