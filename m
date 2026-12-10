Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890668;
	b=05cDtw8p8qWeGKvvDkTtWwd63YTrm54CIrbHoXG4uBS8JyMskVJM5SeSz4Fh0ekRcz3h
	 qW3GkMXYIF36XQcos/dcPLB0iLMxb4iWXv723lUAu4k07wUatvLODIA8cxLcFcfg2LezX
	 l6g62i9aLs9CpXxZARkaoQFWplZucWNHIFLRnx3tjoAPfxI0/QY7INq3xoQIVXOaYgTQe
	 kpdhe2Fx/FOVHSzlJ6V4WrnAfIQSHhLO1VQCnpqeclchaIUHVOwMLg7aYnejaK/5rpdtP
	 INjLDq6OvBqYFoP7XVosemp5xqL8NqTpyHSZWqzqSIQ4PMLJw7gWz+2bGWDPSZ/cnVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890668;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6fkdi34Mc6l4/V+rDf0PRtE5KXb7L41jkAtoPQZzOfs=;
	b=YxrDeyY2nXM2mCyqrMkApM7HGeQu8o6aAsRFwgGJZas+8t6vwYpfYrEDD9leFBsntoGG
	 aaT7MFEJShEc10StwE8owuGmp+bZ2Uhh4iWXTVJZZlfS8n3ZDCvPO2GboGabqYKykN9iD
	 NTp9KPVh0F29KtBvrm6yzabr7KGweHp/v6SgFpCB3ty3/wLg1TdeGBM/cgfYtgdsiOACZ
	 vU4RMi4WawaHH9/TnFUe7rNhmhAOC/9pzpI0+iYo7G3pgxuB1ZHbE2r79LuvDeKEZux7F
	 Dg2S6SKlM4+n+ik/fBMub4jHgI51CXvP/UtYTHoeLxUfW7SuocdtiNfayUfBjpoAJsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b="fF/PKPYg";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D8BD606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:17:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D8BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=fF/PKPYg
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so288326f8f.1
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796890667; x=1797495467; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fkdi34Mc6l4/V+rDf0PRtE5KXb7L41jkAtoPQZzOfs=;
        b=fF/PKPYg1S56lI0uCWmgs8nv/Cm/cHWPMTsuzPeX/BCCO66NY/eNvrxWo9p7XbFc3g
         xjB12pqW2pJrADLiuIYfymCNS2JB4Nw1apyjwnB9TvpPgCgJESk4S/z4c2rQBb7zSCqI
         hMFRM0lIxkF/EB0mEBkSsPtdJorp1lAdyw3kEFxthk4eIZLoiATRhZ0cF/JTPdxmhqrC
         SySsnnHdPtefsTXrfdGWkiiQMQ4HC8hmBMEP/7ObL/6VW2jEvktiEu2QSqF2PH4X0yNJ
         8vvLdf7g0rpZJuqMsGt5+vQVXLUQgj/tLWwXfvGX8cV1C27ekV0LIqGZYKT5eDL2wO1s
         MEpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890667; x=1797495467;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fkdi34Mc6l4/V+rDf0PRtE5KXb7L41jkAtoPQZzOfs=;
        b=kjXWBVbRlVyO25ERpbhW2K9AvronQktZ5Pwv1ZWEgvCpV4eT3niO2Hl0n/3d4qk8ZH
         IIHA9BNY2kdvfMYLz4Q4HVr7BArlzCLRFxkqR0ZG38kqTLer0hzk9YmwSi6O63lSuOyv
         ql1VxwCiRwLvSRXE16y9dVZV9U04Dj1XtuKuWFKOyoVOzwhN5MClYZ11GK8AHUc9IbzO
         4kY9H05qaPGQpSjCb/Ts7RnY08T3DvLZ13Tei8YSOahD7e+xscMpMnOL2YCd5SV57LV3
         zggOdm3u0eUKbJ52ir4j5pVIb5sfQ4sfajwrjPWnd1Yy4PDvSm1LcJ8qoJ3xQ6PF7JJI
         i63Q==
X-Forwarded-Encrypted: i=1; AL+hErHSrD/OTbm4geql5DuhM4BL9ydbsnxnWLkwMNmcg2XTxq4UJr7xDsH5N8ABo1QeE1WSqRC7xcgYKHOr@vger.kernel.org
X-Gm-Message-State: AB4q+uGG9C8q4tX+yeTww8gejdevAxcBXAtOxfwsCvjSTYLQWidkk6YD
	QfLUA2fAB3mndJtJzshHTffRSuK4OmcCaqoV3UNAOvibZMHfSa1SIzAnYgvVgwa978Ij
X-Gm-Gg: AZFdTZdC9+2wPzvzlH6+Wr2eZqZ+vQt4PndsHtZX5nSiIA1MyUVsj33pCEXLAPsAWfR
	yqog0qU1EqC3HD1V8lomXhRmCudSv2YVEB1C0lnCBUKYck9d18zLXeDRdsz952W3JGkESNJ7i2W
	JGofLKUSSdZjpJNF+YNH3RWmX+7yvk3qeOD0CSrg7QjkeqLjTwxONJ28kdFxqJYBR8DHW8T1iNF
	UvRCTFPwG63ObaqsaW9NW7SYZZu45Yja1unBK7AP6ss2zPIUqBdR5tmxTW2Pap3Wu8Zo6wys+mp
	APcBxssr9trcg+Y4Dm+XNyFvlWNx5Lmw1tcEVE5zF6n/uqOp8jdNCdqGc1WTbJeEMUPZbXwmyvQ
	a5p8bdSxpkkGuOKvxAtSUX20HQkbhZ9g1DoAlC3wJ4IvEDkRWawPKUD4CyeBQ3iqHcB6kgn4MNe
	fM+mYSuRDHvyxHNub03tAdezlT5QSh2oGTxrpWU6RxJC2ODxWa06NSLx+UxwnOJWOBeM9LPlY+X
	drF1x/zYNyA/8bOLbB5f/ufNF3kHbyXIcP0u5ueZD6EY6BHa2QPgPMMpluyjqVeWg389CF1TR6W
	92oHWnxZ4gkufIpSNuJyWcT4NtNATS5AapwH1MIqsg1rrTuccxeY5UFskHc2G2i0kqfP
X-Received: by 2002:adf:e5c8:0:b0:4bc:9b4e:62ac with SMTP id ffacd0b85a97d-4e04a734ed5mr7079647f8f.49.1796890666695;
        Thu, 10 Dec 2026 00:17:46 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm6244001f8f.15.2026.12.10.00.17.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:17:46 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v6 7/7] ksmbd: reject plaintext requests on sessions that must be encrypted
Date: Thu, 10 Dec 2026 09:17:39 +0100
Message-ID: <c8c165ba700b3528618545a884dd591b676c0a34.1796889999.git.research@rootsys.at>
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

Record in the session that it was told to encrypt and refuse requests
on it that were not encrypted with its key with STATUS_ACCESS_DENIED
where the session is verified, before the tree connect is looked up, in
the order of MS-SMB2 3.3.5.2.9. A request encrypted with the key of
another session in the same compound counts as unencrypted, as in
"ksmbd: treat a request as encrypted only for the session that
encrypted it". NEGOTIATE and SESSION_SETUP are left out, as for
signing, and smb2_sess_setup() checks the session it reauthenticates.
An SMB2 CANCEL is left to smb2_cancel(), as for signing too: MS-SMB2
3.3.5.16 verifies its session only when it is signed and never answers
it.

A refused request is otherwise handled like one on a failed session in
__handle_ksmbd_work(): it is verified first, which consumes its
MessageId, and its credits are charged and new ones granted before its
status is set, so that refused requests neither pin the command
sequence window nor use up the client's credits, and the error response
is added once.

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
 fs/smb/server/server.c            | 38 ++++++++++++++++++++++++++++++-
 fs/smb/server/smb2pdu.c           | 14 ++++++++++--
 3 files changed, 51 insertions(+), 3 deletions(-)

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
index 08604ddcef5e..b97e54a09d6b 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -264,6 +264,18 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	return SERVER_HANDLER_CONTINUE;
 }
 
+/*
+ * MS-SMB2 3.3.5.2.9: a session that must encrypt takes no request that was
+ * not encrypted with its key. ksmbd_req_in_sess() leaves out the requests
+ * that work->sess does not stand for.
+ */
+static bool ksmbd_plaintext_refused(struct ksmbd_work *work, u16 cmd)
+{
+	return work->sess && work->sess->enc_required &&
+	       !smb2_sess_encrypted_req(work, work->sess) &&
+	       ksmbd_req_in_sess(cmd);
+}
+
 static void __handle_ksmbd_work(struct ksmbd_work *work,
 				struct ksmbd_conn *conn)
 {
@@ -390,7 +402,31 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 						rsp_hdr->Flags |= SMB2_FLAGS_SIGNED;
 				}
 				goto send;
-			} else if (rc > 0) {
+			}
+			/*
+			 * Before the tree connect is looked up, so that a
+			 * plaintext request learns nothing about its TreeId.
+			 * As for a failed session above, consume the MessageId
+			 * and settle the credits, but settle them first: the
+			 * status of the response depends on it and is set
+			 * only once.
+			 */
+			command = conn->ops->get_cmd_val(work);
+			if (ksmbd_plaintext_refused(work, command)) {
+				if (ksmbd_verify_smb_message(work)) {
+					conn->ops->set_rsp_status(work,
+						STATUS_INVALID_PARAMETER);
+					goto send;
+				}
+				if (ksmbd_set_failed_rsp_credits(work))
+					conn->ops->set_rsp_status(work,
+						STATUS_INVALID_PARAMETER);
+				else
+					conn->ops->set_rsp_status(work,
+						STATUS_ACCESS_DENIED);
+				goto send;
+			}
+			if (rc > 0) {
 				rc = conn->ops->get_ksmbd_tcon(work);
 				if (rc < 0) {
 					if (rc == -EINVAL)
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 78c36b323172..dc36b788e955 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2479,8 +2479,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2588,8 +2590,10 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
 
@@ -3134,6 +3138,12 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

