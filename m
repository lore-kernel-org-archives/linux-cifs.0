Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804858;
	b=TNVLMxj5OcqFLGbjDa6oecSrllCx5/Kw0QhfldPV8Or708oz4bPRh0AF216guBocENkj
	 W1/08ZIBTmDNHdPDnu9FIQzpVCkrzpjlZS51ZqnGkJRLofSDhJxNGjzXqD41krJ8XGDxu
	 pfQYc6T5h+vfyKPqq4XD0ebJ0FIUCU/ETJloWimsLNio49zglXs535hjOVVMUifq4gPgM
	 WT9tOG5JVRU0ZJIkjyZukFUDIsCuJgi1TjRdUP3ST2YXXqy4HTLMKdJ+rQQi4BnZpzCCA
	 6y4RqbECJi1VLndIpzgNHzqGzZZHqKlv2totPD9COkfa755qz44cbsWSYaRLnIFiv0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UM3RaNmfplY2vOoj1N8B7In7MuazmR17P/k/2hnEiLQ=;
	b=vB1X9B+KOhUjU5RLb3NU1/JrefqAR8r9W+44zF6cpRhSYhw8IT14FrOr8FlVLVmboDH5
	 djNBcH2wjHKG04gkLFwwVmT8j51upjuaUG8U940vjUpRFdLhfUPROUKGRcnPALo2D2Pgo
	 m5sgWt4BEVNmTn+cMEOZ5dARiXBxEoQHJUItDQUCrO0prKUzVLIhLfvENmzLf9Zx77MQ7
	 O5dejB7sNVzI4hRZdRjvAHeOpanwiEY6+aWFCSPBAmgt7p8wLAqBXSldaV8aqfgGdOtmC
	 ZOuOeK4rWYCx4YT5H6uruSJKH2JqdeW4YZJoQ21/NnHQePcMYMMcb5Z54RwVBgpxpjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=HVXGq8Bh;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EBDA606A336
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 08:27:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EBDA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=HVXGq8Bh
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48e3b22e971so324984f8f.0
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 00:27:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796804857; x=1797409657; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UM3RaNmfplY2vOoj1N8B7In7MuazmR17P/k/2hnEiLQ=;
        b=HVXGq8Bh2ZY6Y+CfmS1baMtqSuZhK9NhgkefrrSLqUp7qze7Y5Sts4V6QLEP17kCAm
         ZCuv7IUxgvMZF4DE2ApoSoHF+JLM03VESDw8jsRHu8JtfZVIcGbe86Ls1xmg2ErFqgRy
         +r+8v72wU/mSxa8FRlew9q8y7aYGRYrQwtzkiIr0ub2ZQ9q8b6Gs/pHJffS3ehnRf3BL
         UsPcdNdmKdF5uxf33O5u7LpJnVAwunYsPjLplU+eCbQiRO1FWV/dJnDGLxL5gwyM8x0S
         MG4kGPlu7nUjLqYVYegp5f4qGcZheViGzgSpu1ICtJ/Rm8vAz9Zyko3u14j9kP/Uk1DH
         AZZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804857; x=1797409657;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UM3RaNmfplY2vOoj1N8B7In7MuazmR17P/k/2hnEiLQ=;
        b=fgUZQHzWAl2zfhQHAs6MM720PzBpfaURLnsWCyLWqaLKtBgozx67eVPGGOMIld7Pyr
         773cfYt7THS1CoVgqUQ923KrGr/CVoEeMoCkl+VreKvqRHy2P1a3iRULQHG62gO68wEJ
         MUZBeIXRS2Mcx+5M4P4r9HjSF+yzV7EBrq2X+CArtFzGjZ11n4WxWE1ZXmfS3vRDybGW
         e1FG4+fcn9Jw8VDFranpXaJpZXrrGC+NXl9on5NIzTUlDy8KIF1mgQRobOox3rAOYa2j
         wOY/DB2v/YwfNxLZsh7A2jVkg3nHuM/N9s5kXy9CtRBPExND4g0/WaYxjunC9j9A1A+3
         4N5w==
X-Forwarded-Encrypted: i=1; AL+hErGsS2tuqI47nha2laOPzq364ETBzU1aFs/7rxVUj14pvHDv3C7BbBbF1/yTf/qy9KmoF5YSuA9vSdz4@vger.kernel.org
X-Gm-Message-State: AB4q+uEGCp1kurlWLt7H/2hAsDbHAbO8gHhqUfZqQoPyYEBlFWq+ewhe
	yEFNEPKx0nklq2x3FzCXf3c1EnfjHEiSRWS+Atp6i4/ZhDFummFmbhOCK+fY6RZiHKmFRVwPM5b
	D615bziSN
X-Gm-Gg: AZFdTZe1w0uenrsjuGdgGePCp0HPJsnD9ZvJJcYVfj/C/KpkofYR8rBQZEYe2CMyBl8
	U86Nw+TdtvYMa8pAJp7B108bKI9So2Cr14/0BnJmdaboM6AwlJ8ZKaNqYRBfdvQsQe53zII0KQU
	lTuZI8ZBOeQBDDKEwjHEvJJe/FzLa72/D6mqUwhBN+YZ2wLWiE1rgFdy5k1VmMMjc6ABuspGq+h
	a6QMAyX8/TP4uAJw4VWRUzm3IjhzCnXJgnCJ/vKHc/+JWjj9Tj2tmhGFRpnyD3O+1myXEUucMd4
	rb46C3F2F/4usiRna/IgvFTTvFw6nrgtDoLYofK6nBxYpHdkTKTI6y3zA8CbdfAS0ETXEKeFteO
	NaJzT3k90Q7CXFJA85elf3/3d43DcLKC8DjpLSB4/kLrWqGT2jDgFkPT42aPqLblKjBUwkBKzEa
	nukPGgZvMgpesnOmDRdw57A80O7uc2im4tUVhcPMifPYXnOsklsNvnhEsvu2drlGAC6LEfvxOMF
	B2NdYxuiAG9Z1Zn0FZlVoW5h2GUqpya11r3WVgkoksbicQjHKZLswPI5KhVLymCz+fGJ1jsgTo+
	F7n3nH/ybGI8PCYAZ+2lzGd+pecpmusptSF0xY2Twj971pdQJJ/+XGFGzBvX4R0fL/UO
X-Received: by 2002:a05:6000:29d0:b0:48d:f95e:6e8 with SMTP id ffacd0b85a97d-4e040bf75c5mr2517956f8f.1.1796804856797;
        Wed, 09 Dec 2026 00:27:36 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4416037f8f.21.2026.12.09.00.27.36
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:27:36 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v4 7/7] ksmbd: reject plaintext requests on sessions that must be encrypted
Date: Wed,  9 Dec 2026 09:27:29 +0100
Message-ID: <34ef2909d69d266c73e2f2d0eb85df7a2b2c644e.1796796235.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796796235.git.research@rootsys.at>
References: <cover.1796796235.git.research@rootsys.at>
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
encrypted it". SESSION_SETUP is left to smb2_sess_setup(), which checks
the session it reauthenticates. An SMB2 CANCEL is left to smb2_cancel(),
as for signing: MS-SMB2 3.3.5.16 verifies its session only when it is
signed and never answers it. An ECHO is checked only against a session
it names, in its own SessionId or as a related operation;
smb2_check_user_session() does not look up the session of a later ECHO
in a compound, so work->sess can belong to another operation.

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
 fs/smb/server/server.c            | 55 ++++++++++++++++++++++++++++++-
 fs/smb/server/smb2pdu.c           | 14 ++++++--
 3 files changed, 68 insertions(+), 3 deletions(-)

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
index 776880597cf3..1bf17dffb10f 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -247,6 +247,35 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	return SERVER_HANDLER_CONTINUE;
 }
 
+/*
+ * MS-SMB2 3.3.5.2.9: a session that must encrypt takes no request that was
+ * not encrypted with its key. SESSION_SETUP checks its own session in
+ * smb2_sess_setup(), and a CANCEL is not verified unless it is signed
+ * (3.3.5.16). An ECHO is verified only against a session it names, in its
+ * own SessionId or, when it is related, as the previous operation's
+ * (3.3.5.2.7.2): smb2_check_user_session() does not look up the session of
+ * a later ECHO in a compound, so work->sess may be another one.
+ */
+static bool ksmbd_plaintext_refused(struct ksmbd_work *work, u16 cmd)
+{
+	struct smb2_hdr *hdr = ksmbd_req_buf_next(work);
+
+	if (!work->sess || !work->sess->enc_required ||
+	    smb2_sess_encrypted_req(work, work->sess))
+		return false;
+
+	switch (cmd) {
+	case SMB2_SESSION_SETUP_HE:
+	case SMB2_CANCEL_HE:
+		return false;
+	case SMB2_ECHO_HE:
+		return (hdr->Flags & SMB2_FLAGS_RELATED_OPERATIONS) ||
+		       le64_to_cpu(hdr->SessionId) == work->sess->id;
+	default:
+		return true;
+	}
+}
+
 static void __handle_ksmbd_work(struct ksmbd_work *work,
 				struct ksmbd_conn *conn)
 {
@@ -373,7 +402,31 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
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
index e8d6570dcc16..8debbcef6f48 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2466,8 +2466,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2571,8 +2573,10 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
 
@@ -3118,6 +3122,12 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

