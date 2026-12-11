Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973443;
	b=PYiQxhLiv8hxKiFe9Dc5o1nVdh6W5KKepBjGX+CFXLkkyIko4JbxA3+aUP5pivv0JnbV
	 puQKs6nG8dxXxaruIv68rj1KHu7D5/a6F/XcWlswMAmcni9Dic12kYYCVVXqJAh0aZiR1
	 TOp2wrZe4fBkzzNISKa/0JS+KyBI9WgYm9iqtZfl4P2qXWzcgkQT2MYMySKOKFOu621Nw
	 bijt+ffFgEGzJ8ITShtatBpWUEV8lrakjZCuoqT4wrs+VXaj8olRsyeWVtwZpcBTiL/UU
	 fewaDxI9HniS1sQNpoSTgRPAeNE+fTMQ0PVE3BKUEmvR8ryzBtZch7SbLxgPYV6Ijsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gnd3J1GAPW4aTdT6D7deqvBK79C1za9L+xaDc2OuoXA=;
	b=ySHrflC1TC3n/jztnbe1a3Yb8iLHAM+GJ9WDo7C897okHKw7NDs9dLHAo+4aOvJhY9db
	 Wqo+CJSAsYtFKSDdmiw+Iihh6KGEiKQdPX7HS93L/3aHYxJD4+g2epFkDNVktwtsH2Jnz
	 1mxksPnteO95HTNEA2XrshNL9lvm3yqP23yW47kHVAXWnlPQ0o89p3ZpHIOSIHLmY0Jl4
	 jmzzuXCstYd90lDuqHPMQcZ8Elyyc4oxGS/ztjdA0VwQYRciwJ08EEgoPqk2aUuCRRU8i
	 ri3wynqmZrv7YsHd9qS9XX1q4Zxj1Kr0OdWAyL5L3iLuW2oRbwnVnIyFIB814Sb5YoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=WDWk2zXj;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6692F606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:17:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6692F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=WDWk2zXj
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4a42b34e930so223797f8f.2
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:17:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796973442; x=1797578242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gnd3J1GAPW4aTdT6D7deqvBK79C1za9L+xaDc2OuoXA=;
        b=WDWk2zXjX+fECd5QLlFFsJ4uXn+WJaJv7pYGRT+p69xfreCzlBCKUm45FavkDph8wg
         v8NIatEXer9q/uEohQFxP1wOeqqPDygN13E2Ui2Nucu3GwNUzOYj22pY21VKLYGLbVjv
         zL7XSCRtl8fM32Ej5Mqinsk7NFvgKWKYvHgtxehrWkCGPTFV8tfvVvsVQ1j19iQZS1uX
         ++FpSw56HG9zOwWmCLQXjR3m5I+X8+pOAUBgaAjYl/fO94ShcBduhLEIyr8uePs9iMht
         FWN/sarZ4LXHUuNKDxDgcv5Ilo6XxWNQvftz6/xOgWhwOowWUJ5mHq1AtKT0IFPE4aJB
         qQcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973442; x=1797578242;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gnd3J1GAPW4aTdT6D7deqvBK79C1za9L+xaDc2OuoXA=;
        b=Ym4FDysf0nHdLICX5YYA5uNuVI1zqQao3Ki8iCo5HB2VcoYtlpX6jWMiKfdu2u1Oua
         Nj859BQzUjbR1sTe592XNkfEnjD2jP1Gc4XOT2odgu3MymChd29JLkJeG9kuB2O8GQZD
         wneXIWrbsZiH/GoPJgKEGFhiJm8ZxtIFkxKyhs7RUz/Ih6Nh8NVmUA9SpmjvN0ZW+4oN
         nk0Tbc0JnCnwm2aA8Kw2MpYqPuSXcUxTWR1wXVj/D07LNKKPRy+ve5y3teI5F4gMW8eZ
         cmxFlQKSd4iTd4w8trt3SzXlEaHDz42OwI7C0ebb7Svx/uUS4ho62Trz8yB4G29StAQZ
         jSCA==
X-Forwarded-Encrypted: i=1; AL+hErEAK4uI7IOgsOEXUFz1CTVjxITievQpy95HguRJlZt/ktUBLyYxURHD37EHMFYKQbZNxptWQ94R8JD1@vger.kernel.org
X-Gm-Message-State: AB4q+uGV+U4nneYQ0LnD5s/1SIi0E+VOeueJcXoFZTWIKK9eLp5j+mHn
	xUE4VKpf8MeRLSVqKRYXHHH6EuPdPTuGxxqTw9W8p5kA85fjHwpaHw//+Yj5QnsW1jHD
X-Gm-Gg: AZFdTZdI2twvNShMhHC/XRnF2D6BTOEVlVc1KdZ7xCbMtqZxTUzV8VRqKRVuOZZ2PY6
	ZzL2bBpMFKpbPppGrxfw0s823sYge/we1/0rhRXspGIsM8XcsH8lTQIJ5lGJnEu+Gts9W2J2ERp
	dI4lfVF40uO3S6vMd3wVj5IqFFe6bs5NfG/ESg2aanO7ttb+foCRR6DJljGZ6yRTVjCB5k3G1wd
	SvjrCH3GktcmOO6K565j5jcsBL6KQaUJ7EXpX7h1SkGY7xPi8VOAQ7RPULg9j5ye5XhDhgIOY9H
	v8ZikbfvBrmuW1oDwetoaCyCUCaFlUFkWYa/9khWhs4mWXzsEJZ7v6t54Y09DgAw+qAx+tCMdZM
	HuIt1W/WSkjktzKU3WDky2jWJO4TplLPQHN6l6jRejAb0eU4vIfdf5aWuSQ3LdGbDqczbUQgCPB
	cRy/fZcujYvzXNNSTCwcp2Xp4tPyxBZwSJHzjXAMVwCxtOgsWFylcacZxNkJERjugDTWloIiY8b
	YRmIA5SO8uJaRHolUlZzG3uaRIaKr7mbWGotXD1LevmdBq98KhNlXJoeoiiJExAB7wB2z4TPvbi
	STIBbnS8LRMKEWK4xLe3DQ49w+dr4L3NnnZjbiAt+sqqOGyU3P8CxqcB0YTNVYGycM9MCv0UPQn
	WfGAw2hBAnDbMdwNFkSuGzUVPaRoOH3UpPKE=
X-Received: by 2002:a05:6000:1e4e:b0:4aa:f8a3:3cf6 with SMTP id ffacd0b85a97d-4e33d35b3e5mr2039379f8f.30.1796973441468;
        Thu, 10 Dec 2026 23:17:21 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm3553941f8f.10.2026.12.10.23.17.20
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:17:21 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v7 7/7] ksmbd: reject plaintext requests on sessions that must be encrypted
Date: Fri, 11 Dec 2026 08:17:13 +0100
Message-ID: <5942353ccc4bc731fdf9354d4717b061a92c8e39.1796893705.git.research@rootsys.at>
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
index 975cad65a1c9..8e6f6aed3ae3 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -281,6 +281,18 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	return SERVER_HANDLER_CONTINUE;
 }
 
+/*
+ * MS-SMB2 3.3.5.2.9: a session that must encrypt takes no request that was
+ * not encrypted with its key. ksmbd_req_in_sess() leaves out the requests
+ * that work->sess does not stand for.
+ */
+static bool ksmbd_plaintext_refused(struct ksmbd_work *work, u16 cmd)
+{
+	return work->sess && ksmbd_req_in_sess(work, cmd) &&
+	       work->sess->enc_required &&
+	       !smb2_sess_encrypted_req(work, work->sess);
+}
+
 static void __handle_ksmbd_work(struct ksmbd_work *work,
 				struct ksmbd_conn *conn)
 {
@@ -407,7 +419,31 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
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
index b31df6eba03f..8edcd52aceb2 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2478,8 +2478,10 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2587,8 +2589,10 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
 
@@ -3133,6 +3137,12 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

