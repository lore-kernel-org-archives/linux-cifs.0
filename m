Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367215;
	b=Ibs/dsNeTUSm+5CFfUWaqvZR+BZYwZHHHbkMBrtlvL7mOHK2eatkkkbZ0SI8h2DIAhyh
	 1NI04RDkAX1AuT7YA5KDNvs3QECzcx7lUZvRH/7N1XYNuauWf3Ht3uLYe1IhAI5dGZmg3
	 M31YPgRUUzhvPo9Pgr4ZOtGeEZHGhwpEGBX6GKqerw/8YbFljaJZNJ1FZ0tSgpckvm+Px
	 EakCgss+uJ/lXoYgN7N9vDInbmZOXH2dxNrQilH5AiYjYncuwytySS9dD524GmVi4iEaE
	 SjKIdzoFx9YWZNsI+OLoxu4IbCybcC2ZV4pkeS9IsV97gTaU76cltJhANSEttwYcRsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cFfsyT3Zw/abhlELEgMSK3wu28ipRGFyE2ncUfOuzS4=;
	b=GxWeOKm9C96Y7IUBN9LFIN/WTR7zomnzU2YykA1zhMR2xQUjFdoDV2yA30DrmPBPcWxh
	 o9tK3DSvgO0OFbpoCCZgslu42T4BmlySb5cpFAXYTnG00IHBNrD7+hS8gzS5p/yp/e9+N
	 OjZMtN+rccMAsksOLNCLm30kDHG1QLX5m+Rz2wnmAAThOJhCYUYGETeAnBsQjgAy5cXOm
	 A+2BwcEIxw//URYTn3aGiB7c/VU04XxLlMlRRMus1+/eGwUnOML78er0nJCm1XeXhcHGV
	 Bqfh3LUL4eeTdFJauKvjPgGEBziWToOatCjebTCqH632by/q+lLuMfDBPMyAIEVW9mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b="az/8XwuW";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10D25606A33D
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 06:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10D25606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=az/8XwuW
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so507566f8f.1
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 22:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796367213; x=1796972013; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cFfsyT3Zw/abhlELEgMSK3wu28ipRGFyE2ncUfOuzS4=;
        b=az/8XwuWDTVi/KNR7Q2yUNS5UPP0ukxU5tu3jGpjI35yV0W0wnocVvC0uXSrYDO3DI
         l/d8CNaUNPrWSjHTG0vRyptKwVjrx2tyVKBO4EV1EZcw6VrTSn/3ODpU35k4vmBVCdYI
         39IXb3iF7hgn0pxpVqrPCCmFkZ5+UPv+B4/clv8erBMYXXltxiXzkCY9gkqxXWHhgWoX
         XgN0j6IHxl7Wn1N0FDNOmEI+mk9c7VeTBPVqOjv4xyC5fuyAovS06HvMj4+wncby8w6h
         j1n0O3O0NoBLsKSXd4dy1soAESf1m2YtuwC8IChEq5iOxsEakYU5Qa1p2AIUrw6yJo4B
         lDEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367213; x=1796972013;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cFfsyT3Zw/abhlELEgMSK3wu28ipRGFyE2ncUfOuzS4=;
        b=tRjh2oSen8gbaZ+1B2S5Yjuf7J0RSe40EjHqKSKPdj8abjpIv9LUAcOoO6XlQAoOLr
         JnH1ZkAHV1Gkwg0EwvxmuFq/pmfB72yrX3QZzZHcbESibXLFoydDXXmQeiWQAVsjO91U
         GzPlSnlOURF0gd1efyozTR52hxhhA8wz8P8HD92/t8VPqU3b0K84W1IEpYw0ywYaU43x
         oOHpqp98lc91YBNNhhHVKXvogCuMYe3VsvT6tjP5Lz0r1zfFRV4vVlbK9kZujVrJZ9rQ
         HPWTKo6aG2I76aytmjSlhqLVO7S5dfrWo6avdx5OrtTxeUiQOkGSmJRWV4n2UPg/aDJg
         cB3Q==
X-Forwarded-Encrypted: i=1; AL+hErE4P03LUrau1wTJo3+BEx0e8srOmpqNTf1HFhIf7HRJiM6KtqSxzqupoNR/nvNU2zg1sbozlCttnlsi@vger.kernel.org
X-Gm-Message-State: APuU4Z+4JCKTjlknqCl5TzIIEzh93NpXmvIXbtfYeeuiYq6vnWR0degJ
	6lo3MTZWAQcnqVGucSNeyUuahOuhyXQgYBIJvI7yNOqi5CG5rsFyUFOKBHv3fGnURoYL
X-Gm-Gg: AZFdTZeUVKy8cnKPiu0zvuCyuFurvoH8R4HW3EZ5YAA9gKhYNOL1GuF44az3fwHtVFi
	rHJt9kl81ShvFVoNHwYjzwvdveFSEujsVlsAT219c2JQI0WN4oDlSLaJbRZEu2OIj6oAYBKkc9E
	z3EBbYK2Vqm1pjoF34yqC6h3v6g/Mg9iyHKS0mNRrq8CO8RSNhjwqTvRf0P/aGS/KSvEEKinQTu
	0eEDRfFaIDjYkfWTcthK7FNsxbMX9ZNcpI0X7vLmDa0eyh05nX8S0WPIRwySYR6QZQN0FfAOz0/
	QserlnWOArVtMBZNr894RWNN5AGvjxeWl2XDg4GHoYcUZymROiGRbBOd/BMMn16rIUR0yKYnwsD
	fcZsI8ItC8Ks6djOHxFcIg68otguxfY4R3qTsoP9TBXrF8zI9C9p5IIHjI9yaj7cY74YlctEBoI
	b1ZUy6oi99+63E4lxuLBeWk6ez2jh9nMrm8dCrrn6rVBk+06H5CnOY2gSRWqrgzHhXW5K3DExJy
	nBirUVRW05xS4Ax8HrmZNrMU0faBEhvGcnoupMNtgYnEVAXMJK5s3ZsJvah2IKOmW19cziQZLzC
	L9w13GOPaO74Ebm3DN4MUlSIlXTVfJJPVJjZ/kYHaTCevXe6YcYNWCL+4GPtRHw=
X-Received: by 2002:a05:600c:3488:b0:4bb:6a5a:7839 with SMTP id 5b1f17b1804b1-4bbeb8f992emr16050815e9.34.1796367213477;
        Thu, 03 Dec 2026 22:53:33 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm3637349f8f.47.2026.12.03.22.53.32
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:53:33 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v3 4/5] ksmbd: reject plaintext requests on sessions that must be encrypted
Date: Fri,  4 Dec 2026 07:53:26 +0100
Message-ID: <918dd541b92c8d3fc1d80d77f5330ba7404c419a.1796365947.git.research@rootsys.at>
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

With "smb3 encryption = mandatory" ksmbd sets
SMB2_SESSION_FLAG_ENCRYPT_DATA in the SESSION_SETUP response of every
session that negotiated a cipher, so the client encrypts all further
requests. Nothing on the request path checks this, though: a plaintext
request on such a session is executed like an encrypted one. Since
sess->sign is cleared for these sessions, it does not even have to be
signed. The only encryption check on the request path is the one for
shares carrying KSMBD_SHARE_FLAG_ENCRYPT_DATA.

An attacker on the path can therefore inject plaintext, unsigned
requests into a session that both sides believe to be encrypted.
MS-SMB2 3.3.5.2.9 requires the server to fail such a request with
STATUS_ACCESS_DENIED.

Record in the session that it was told to encrypt and refuse
unencrypted requests on it with STATUS_ACCESS_DENIED where the session
is verified, before the tree connect is looked up, in the order of
MS-SMB2 3.3.5.2.9. SESSION_SETUP is left to smb2_sess_setup(), which
checks the session it reauthenticates, and an ECHO without a SessionId
is not verified (3.3.5.17). A plaintext SMB2 CANCEL on such a session
is dropped without a response: MS-SMB2 3.3.5.16 never answers a CANCEL
and verifies the session as in 3.3.5.2.9 only for a signed one.
A refused request is otherwise handled like one on a failed session in
__handle_ksmbd_work(): it is verified first, which consumes its
MessageId, and its credits are charged and new ones granted, so that
refused requests neither pin the command sequence window nor use up the
client's credits.

The response to a reauthentication did not carry
SMB2_SESSION_FLAG_ENCRYPT_DATA; set it there too, as 3.3.5.5.3
requires, so that a client that takes its session flags from that
response keeps encrypting.

Found with AI-assisted code review and testing.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Cc: stable@vger.kernel.org # 7.3.x: ac68edfa99c7: ksmbd: consume the sequence number of a request on a failed session
Cc: stable@vger.kernel.org # 7.3.x: 332ac50e7533: ksmbd: account for the credits of a request on a failed session
Cc: stable@vger.kernel.org # 7.3.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/mgmt/user_session.h |  2 ++
 fs/smb/server/server.c            | 43 ++++++++++++++++++++++++++++++-
 fs/smb/server/smb2pdu.c           | 14 ++++++++--
 3 files changed, 56 insertions(+), 3 deletions(-)

diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_session.h
index e494da25da2c..f8e4ee501cb9 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -62,6 +62,8 @@ struct ksmbd_session {
 	/* signing was required at setup; sign is cleared with encryption */
 	bool				sign_required;
 	bool				enc;
+	/* the session was told to encrypt (SMB2_SESSION_FLAG_ENCRYPT_DATA) */
+	bool				enc_required;
 	bool				tearing_down;
 
 	int				state;
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 74851291b9b2..3f952baea1d4 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -245,6 +245,22 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	return SERVER_HANDLER_CONTINUE;
 }
 
+/*
+ * MS-SMB2 3.3.5.2.9: a session that must encrypt takes no plaintext request.
+ * SESSION_SETUP checks its own session in smb2_sess_setup(), and an ECHO
+ * without a SessionId is not verified (3.3.5.17).
+ */
+static bool ksmbd_plaintext_refused(struct ksmbd_work *work, u16 cmd)
+{
+	struct smb2_hdr *hdr = ksmbd_req_buf_next(work);
+
+	if (!work->sess || !work->sess->enc_required || work->encrypted)
+		return false;
+	if (cmd == SMB2_SESSION_SETUP_HE)
+		return false;
+	return cmd != SMB2_ECHO_HE || le64_to_cpu(hdr->SessionId);
+}
+
 static void __handle_ksmbd_work(struct ksmbd_work *work,
 				struct ksmbd_conn *conn)
 {
@@ -371,7 +387,32 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 						rsp_hdr->Flags |= SMB2_FLAGS_SIGNED;
 				}
 				goto send;
-			} else if (rc > 0) {
+			}
+			/*
+			 * Before the tree connect is looked up, so that a
+			 * plaintext request learns nothing about its TreeId.
+			 * As for a failed session above, consume the MessageId
+			 * and settle the credits. A CANCEL is never answered
+			 * (MS-SMB2 3.3.5.16).
+			 */
+			command = conn->ops->get_cmd_val(work);
+			if (ksmbd_plaintext_refused(work, command)) {
+				if (ksmbd_verify_smb_message(work)) {
+					conn->ops->set_rsp_status(work,
+						STATUS_INVALID_PARAMETER);
+					goto send;
+				}
+				if (command == SMB2_CANCEL_HE)
+					work->send_no_response = 1;
+				else
+					conn->ops->set_rsp_status(work,
+						STATUS_ACCESS_DENIED);
+				if (ksmbd_set_failed_rsp_credits(work))
+					conn->ops->set_rsp_status(work,
+						STATUS_INVALID_PARAMETER);
+				goto send;
+			}
+			if (rc > 0) {
 				rc = conn->ops->get_ksmbd_tcon(work);
 				if (rc < 0) {
 					if (rc == -EINVAL)
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 589155469134..02474030f211 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2418,8 +2418,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
-		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
+			sess->enc_required = true;
+		}
 		/*
 		 * signing is disable if encryption is enable
 		 * on this session
@@ -2523,8 +2525,10 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
-		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
+			sess->enc_required = true;
+		}
 		sess->sign = false;
 	}
 
@@ -3059,6 +3063,12 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	}
 
 	if (authenticated) {
+		/*
+		 * MS-SMB2 3.3.5.5.3: the response to a reauthentication tells
+		 * the client to keep encrypting, too.
+		 */
+		if (sess->enc_required && !work->session_setup_binding)
+			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
 		/*
 		 * Draining the previous session drops srv_mutex. Finish using the
 		 * connection's authentication state and free mechToken first, and
-- 
2.43.0

