Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885891;
	b=TB432CzaUT/iF3PZzdw+LhNT6Ll9ft/dGIWdDetMLl5KHrAEt49xb1wHAPkj46le4QXa
	 q0Ug8GRAPxh2b98yV9g908ERqs8lYAHhfdsoYRrZ53ujYymMR0SBe9yj5VTqw7u4YdS8b
	 l05tyT5OxKja/VEd/FxLTMdMoShextirZMHxkijd0cdJzC3XIkijxN5L9PshNm64CZjLu
	 SrK9hLIg42MCl1U5VKLuSoGI0N3cnciVJZo0kARsHFfM30uXhe2OSQzrYbIWk7ZDiykAz
	 f0AovFD4Kr2zXk+Lb426vBs64DOe0fEJSNuEmxGVPgR9DJtmgZMFaFRgfD9xmRBpNaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oR7Y0ufsqPOsqTntL9VNsv5XhQwNL/7w7EZEn/AKIaA=;
	b=LABMDA3bwBZ5ZPvCIx24dlBZwcFzt9V6LL3DQKG1lJOn5wH8TJszhlg9O+980qCxLPEF
	 kZyEJaPSPutKgc5bhggDbB27zDArSLidfjF/9abxD+OmaWKMjdhp++1kSamgg+JlNORmx
	 TTZ/ZecYqD6+7D9b4d+0m++5SQv2ikg1RB+E/noHfnxQ7Sjw1p04g1t3j3pA/A9/CVaor
	 CwNGo+xapPBDwx7Z2J+inSEOaRvq4OFUJcOvTUlpBMKezsm9yndpTAkZVsVI6QJVFTuXN
	 dkFmCp7e3qEKAxCbPM2NqMSnEcbXx8Dj3wFJ3akaq/jG8EONwJan8ZCOheg5ulhqCpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=xeJPR4UM;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96B7A606A329
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 06:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96B7A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=xeJPR4UM
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c84abcb549so1432020f8f.1
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 22:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796885889; x=1797490689; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oR7Y0ufsqPOsqTntL9VNsv5XhQwNL/7w7EZEn/AKIaA=;
        b=xeJPR4UMri5iwtU530dkikyKcyxZK1BLTatWGSVtfRB3MnzvIlw7BZH2bZmkIRVVYB
         I9NxuLvGZozLRzdo9uViI4eo8GscMASN8/PS1FU+g9RrQtDMDGRbTniSesZVnCJx1Zco
         J8h3ytlNSFoZNCDAMdM0yHJwx25DO3QrsZQXLh5agXCf3Lj7AJPzwN12l1QBko2WEIS9
         ZrHmyAmp/JLWLFlFxpbgBioMx/DZMnRFzSVTj/Ub8zVC8zKMLXcxOy93uZDBOosxOZ/E
         3AKfE93Cbdq1k2al8EXVHNXqhBV/9j9yQwD7KJW+gfaCAdKopZLHSfe9Ijh0FkgT4aTE
         Guig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885889; x=1797490689;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oR7Y0ufsqPOsqTntL9VNsv5XhQwNL/7w7EZEn/AKIaA=;
        b=o/xfq8pmr0DskJ756Ni8I4oW3MhoSSe7KsEWD5QxEQ1a814/meiTF9JLbDl38dwTqb
         i6YeDq23ig/8LJfUsAYq6+PDqeQTb6F6TUq31M09X3jwgEeS5fTO3djPs75M2eH8ZS/k
         CzVt4pKcab5MbMjoZxBF2CZ+jO254Ezs5KShHN8t0mU3YHBBuZsnEgCl4ksb5pJNPpqH
         06zAkeOynQgVE+FC1+zHL3Yo1aNzir/U8aBjCTPmOaR5K+jpNVq+ZAeBtxkB+da4V0tQ
         KIv4tnfhQCE2k/h5VgkM7UzxC+pCWieb+yfHAVmwM4Z6Ro03vggCi3SkSLvWVTp1o5cK
         PGbw==
X-Forwarded-Encrypted: i=1; AL+hErF+o7p2enzbbPOVWihOhWzrVI7KRmnGOE2JdaEr4+tiJLRML4PXZi1R8vr6GBuPusJuv8mLnbkp8fmf@vger.kernel.org
X-Gm-Message-State: AB4q+uEebRZD5ufmK3zINvV5lAYo/lcSi+hKuaJm+eUcWqHwsuQPXr96
	zgBjGDRBJtBKxLh0gyBGM4AlKueMN3ItAhmJDSDeIVtpuQ6VRkFGN7vryBzRTxzW4WzX
X-Gm-Gg: AZFdTZeHMvfGvvOieBiirrNuSbl3mQjT+0GWWrngZA27NXuk9ISyu/f9muDVqAZu6gU
	2FHAuOt/HIUFkvjlZI+tPd0+6JV5F8q6PJzuFTaPhH0JI0jHv2ffq0tAEliTVxIUenmIgfezTlB
	qVpHd6LfibadILOgKIN7v/J/r5PguqjlMpU0+raINIfO0acKrr/bJRvoBxktn1ag0nI98wgYm62
	Ek7Nw1SaLhWKlY5qY5N1FnPLQ5KMmct/v4wPm9i96qE/VI3/bB1XJr41RM+iRglvU8hRTbrsyq1
	wlbRVQ5PsW5SZFmPhFSoRbtD5b2dLHRBUeNwGX2zXt03C+YjhIphHAhsCeDVSPssaB8KM3srZbm
	kfeNblIayegQWQ3vXKkpb/yJ9FXIBXEAIo/pGcMtgE1E9U/o1pCj7k6YmbGd0lAmkPI3iS9W4vU
	c80fTAOH264/ZmLKcnXcYJf4xYcnRweFuiEpCwbeyGLLZLEYY89UHvUx1JTMxgQr9EZUSy0GGsE
	4fCktiYtt+wtoVwVc7B/2dEpC2hd5hF+OFFAK+e3Q+DeBYvoq0I0JZjHeBIH0RKiPWD0AjbAiSq
	y/c9Kf5d4/F6NF2iHyUk47pr/A22lRObJZQLWZmRozUX5FuoHdO0bIxe8PeipOoV64ZL
X-Received: by 2002:a05:6000:2c13:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4e04c20ac0cmr8561056f8f.36.1796885889149;
        Wed, 09 Dec 2026 22:58:09 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm11172458f8f.44.2026.12.09.22.58.08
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
Subject: [PATCH v5 7/7] ksmbd: reject plaintext requests on sessions that must be encrypted
Date: Thu, 10 Dec 2026 07:58:01 +0100
Message-ID: <fa57cadbe10264d9a2ee43f4a7cc87adb3293f1f.1796885680.git.research@rootsys.at>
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
 fs/smb/server/server.c            | 49 ++++++++++++++++++++++++++++++-
 fs/smb/server/smb2pdu.c           | 14 +++++++--
 3 files changed, 62 insertions(+), 3 deletions(-)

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
index 25a8c051de0c..9ce12a7b2a4a 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -263,6 +263,29 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	return SERVER_HANDLER_CONTINUE;
 }
 
+/*
+ * MS-SMB2 3.3.5.2.9: a session that must encrypt takes no request that was
+ * not encrypted with its key. SESSION_SETUP checks its own session in
+ * smb2_sess_setup(), a CANCEL is not verified unless it is signed
+ * (3.3.5.16), and an ECHO only if it names the session.
+ */
+static bool ksmbd_plaintext_refused(struct ksmbd_work *work, u16 cmd)
+{
+	if (!work->sess || !work->sess->enc_required ||
+	    smb2_sess_encrypted_req(work, work->sess))
+		return false;
+
+	switch (cmd) {
+	case SMB2_SESSION_SETUP_HE:
+	case SMB2_CANCEL_HE:
+		return false;
+	case SMB2_ECHO_HE:
+		return ksmbd_echo_names_sess(work);
+	default:
+		return true;
+	}
+}
+
 static void __handle_ksmbd_work(struct ksmbd_work *work,
 				struct ksmbd_conn *conn)
 {
@@ -389,7 +412,31 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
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
index 1502928bdde3..a941c158d57d 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2470,8 +2470,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2579,8 +2581,10 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
 
@@ -3125,6 +3129,12 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

