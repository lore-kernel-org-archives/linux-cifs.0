Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977259;
	b=pbtHKwi5siPAm1JekD3zLBHPAtBXUCZh3ID/d9ZU3SSAc9Pw6mQTmzMpo7zCW/UmDUKG
	 XnrLLuse4Tlq9tDAomOBBKgVfY6OapU44JG1CTmFYQhxGbpPvqQCfKCnuivKNNqNkW3Bw
	 TtlhoAlsAWSsU2ynxCvMHsBAFtISLhIW9MH0hY2F8AKvRmP2+SMcPAtuDhlBTo1HcppIO
	 mCev5pwNtPEBbrR+KHnm1/JJzTv6PSIbMkZqhKI28bfvM+bOC1Al+18Lq9VpSVMx3I7yH
	 QnxL8zfbXZECa4V85CqoMLwT24x6/ATCU8bEaagljGzF2/IFZ7dGIzz+Cd4h6MsLH5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8mOcBdhQjaxYtJt3W3Z2ft36qVgXzYdkf2B4q3qsVPw=;
	b=eh98LpNC2WQJ1suTM0hZQ43qa9+qoIT2b3ZZDzwBdfR9IKNOysX4SDhLGaL1Avdqh3pk
	 1X66whBAC4YnPqW62zcLU9UgfdrH8dUoSEAbB8RCMdwPgiVLkqasgaarvjnk4CyrHop+I
	 WaafeLOv3E8dkn1jGFxdjYSVxNVlqX/M+b2cVH0A/DTKTfJ5eeN+Q/VdgnvMlvMi+9XNz
	 REYUicp/dQ2I5U8Ye86kNkJFL3z5mCtJqEKZwCSw0MkYox/EHEGv7DBF17J9vV5gMR1Li
	 SZ/BNAnCo5Sz3Szqki13yw1KGfZb1da71ZHzZZkjxrI1avUvU4TgRgVz285ba2Njdfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=B9XMG237;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47BB6606A325
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47BB6606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=B9XMG237
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491846221ffso284260f8f.3
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 00:20:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796977258; x=1797582058; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8mOcBdhQjaxYtJt3W3Z2ft36qVgXzYdkf2B4q3qsVPw=;
        b=B9XMG237UUP91QmVn7kgVv4pg8NkpHTBmf/wbct8Dbf+37YgZtWojxPTPgPwlImf7C
         x13A8JfnZbC53MoxurXTk5kp5wWtun007nGeBK4FZ/aP0HGA+eqO2zGkYATY72LjUX65
         /5SXVmjeKBkUy4I2+JeTbQdJty+4LwnwmniXS2lt+I5R6Tn0f/Cm1K355KxSdflzODUG
         D2/YLZDXmnAuUpxm4fJoqTa/E0xFJFET/cEpGzVx29lkpE7KKHtgapl7XoEWnY1k24OR
         kMprP7IypUY3/rFD3HOr9C0f3u1G/ZKrjxI1YaQzyDjTK/yADqoZb3E3IqqnFPGwpgoZ
         09DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977258; x=1797582058;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8mOcBdhQjaxYtJt3W3Z2ft36qVgXzYdkf2B4q3qsVPw=;
        b=U67OnPnKowM4LKn1tc68PiWfp51IpcPZdgc8rUem3zf0clg1/VNWd6I5dGz1ySI/ug
         iCWUXnxy9h8N4+T3UBNAS6uk+xb061VF5XO0NDx2X0Iet71cG1zHRVi6Ji8T7tN+vNzt
         ab6eHl4xc9HcTjwZD11aj9PoA0YdZ9HQ9M8tCZPEROUdgnPQzwXt3NvR02uGKXXEr99a
         GnKaZZ93Fmff+yD23KVmUWuFkPYN5RNSzZBSGSMAapHYqHoSARzAaWUeZ4oncc6yJowA
         GHsIBPBZzlJkMDM8/neK+XZHW38NNwGVAGPYaeLtKkDi2OQJnHDivQkqj6IdofAEy7nF
         vm5A==
X-Forwarded-Encrypted: i=1; AL+hErHsNarzqvtQQ3e2ptgLsI1ulXp6p0I3xxOtF4QCouOe9/ZMT1gATxZVOgwnDcEHUQO4BqyQv1Ip3udb@vger.kernel.org
X-Gm-Message-State: AB4q+uGPV0Vb4E8zWWaBO/1+J7LCXzZ+jxnUwjIpiFUYjMd/q58Ti8WZ
	eYv5Q9JePLaop2xS89ANyKvRVWSOHFHKsrlyarb1HzboikYgfeG2b/csx/Rvgr6dEvw8
X-Gm-Gg: AZFdTZdd3HeWjB8tbO60bhdmkVflKyZhCoxKC9IFzCLee5zUA4FQTanWbGHocWTOik3
	yvRQtVZ6VlmZvXqISkcYIF/in6yihf8kjNzpirwZLLEf30h386uHvU+KBsAonztnnuk4dN29sRR
	csJNAiM0fxBeWOt1DKqlyCaf7Yd07JxY1qt2YfAPlf4skbYrCBL6Oeq0QtrojmyBIV0Hm7TTG6c
	Y7LNSBWFOqlrpF5lQcms2nRglxy2gABiv3h2zx1G/+7eHhM2pjQGNZJOtqPqmy/RwOkqs/7dBkU
	fih+i0S/v/sYZAn44JP10jcBsdNX44EDIvyQjxcx6UgbEZoKQ4y6a2Fd5o13/m+3Ig46Cz5Ch2u
	pArd3EueHMj3bZ4Kyt1WgLEwAgBgEkqvYGF/Di2w042QuBTdBtlHP3KEfbDJWvpiXER84nxxz+X
	Jd5V4StrsK38Vi2pTt1QDokPF1OSwzbGxQisFz+JOonWdymXQTg6MFdHu6mDRC92uJMGaQ9RRNa
	OMI4pD/CA+R6AILUHwzL6f4EpEQD1/Z5sPPvAIkVEgakQispZYaoWQ661MZU7kp2Esw7m868HXe
	vFEmT9sw1OVGkf57aQh0RND5UOIV2OYpeGgCflI3gxYvN6p42wuBqeXV/YV3KdDeNRaJjTPsY+O
	jrEn/zMsdidP7zUA=
X-Received: by 2002:a05:6000:4711:b0:48e:2108:4d28 with SMTP id ffacd0b85a97d-4e33cc9ca87mr2898212f8f.13.1796977257617;
        Fri, 11 Dec 2026 00:20:57 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm5301578f8f.39.2026.12.11.00.20.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 00:20:57 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v8 4/7] ksmbd: require signing on sessions that negotiated encryption
Date: Fri, 11 Dec 2026 09:20:49 +0100
Message-ID: <73ed3d7267132df24b53a57ee9cda8ec18c94c38.1796976892.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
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

ntlm_authenticate() and krb5_authenticate() clear sess->sign whenever
smb3_encryption_negotiated() is true, that is whenever the client
offered a cipher in NEGOTIATE. Offering a cipher does not mean the
client will encrypt: unless the server sets
SMB2_SESSION_FLAG_ENCRYPT_DATA, the client keeps sending plaintext
requests and signs them because signing is required.

__process_request() only refuses an unsigned plaintext request when
sess->sign is set, so on a server with "server signing = mandatory",
or for a client that sent SMB2_NEGOTIATE_SIGNING_REQUIRED, unsigned
plaintext requests are executed as soon as the client offered a
cipher. The Linux client always offers one, and so do current Windows
clients. An attacker on the path between client and server can then
inject requests that run with the victim's session and tree
connections, which mandatory signing is meant to prevent; commit
2bebf2470af1 ("ksmbd: enforce signing required by the session") closed
this only for sessions that did not negotiate encryption.

sess->sign_required already records that signing was required when
the session was set up. Use it in the request gate too.

A guest or anonymous session got sess->sign and sess->sign_required
whenever the client sent SMB2_NEGOTIATE_SIGNING_REQUIRED, although it
has no key the client could sign with; the Linux client sends the bit
for a guest mount when the server requires signing, and does not sign
on a guest session. On SMB 3.x this was hidden by the cleared
sess->sign and would now refuse every request of such a guest session.
Set neither for a guest or anonymous session, whatever the client
sends, as Samba does. A guest then gets an unsigned session under
"server signing = mandatory", as before, whether or not it sent the
bit.

Leave an unsigned SMB2 CANCEL to smb2_cancel(): MS-SMB2 3.3.5.16
verifies the session of a CANCEL only when it is signed, and a CANCEL
is never answered, so refusing it would send a response that the
client does not expect and leave the request it cancels pending. This
also applies to sessions that keep sess->sign, which so far refused an
unsigned CANCEL as well.

smb2_check_user_session() does not look up the session of a NEGOTIATE
or a SESSION_SETUP, so one later in a compound still has the session of
the operation before it; leave them out of the check, as when they come
first. smb2_sess_setup() checks the session it reauthenticates itself.
Make it also drop the session of the operation before it, unless it
names that session, so that a SESSION_SETUP that fails later in a
compound is not answered with a response signed with another session's
key, and drop the tree connect of that operation along with it: until
now, after a SESSION_SETUP that named a second session of the
connection, the next command of the compound ran in that session on the
first session's tree connect, on a share the second session's user may
not be allowed to connect to.

Nor does smb2_check_user_session() look up the session of an ECHO later
in a compound, which runs in the session of the compound. An unrelated
ECHO with SessionId 0 names no session (MS-SMB2 3.3.5.17), and neither
does a related ECHO after it, which has the SessionId of the command
before it: leave them out of the check, as when they come first, and do
not sign their responses with the key of the compound's session. Refuse
a later ECHO that names another session, as any other command later in a
compound. An unsigned plaintext ECHO that names a session which requires
signing is still refused, as 3.3.5.17 and 3.3.5.2.4 require.

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Cc: stable@vger.kernel.org # 7.2.x: e1b357794105: ksmbd: verify the signature of session binding requests
Cc: stable@vger.kernel.org # 7.2.x: 9834c8c44feb: ksmbd: sign with the negotiated SMB 3.1.1 signing algorithm
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/server.c  | 47 +++++++++++++++++++++++++++++++++++++++--
 fs/smb/server/smb2pdu.c | 47 +++++++++++++++++++++++++++++++----------
 2 files changed, 81 insertions(+), 13 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index fe85dc5e7fd6..4c79daae0dd0 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -170,6 +170,44 @@ static int ksmbd_set_failed_rsp_credits(struct ksmbd_work *work)
 #define SERVER_HANDLER_CONTINUE		0
 #define SERVER_HANDLER_ABORT		1
 
+/*
+ * An ECHO with SessionId 0 names no session (MS-SMB2 3.3.5.17). A related
+ * one in a compound has the SessionId of the command before it, which is
+ * work->compound_sid. smb2_check_user_session() refuses a later ECHO in a
+ * compound that names another session than work->sess.
+ */
+static bool ksmbd_echo_without_sess(struct ksmbd_work *work)
+{
+	struct smb2_hdr *hdr = ksmbd_req_buf_next(work);
+
+	if (hdr->Command != SMB2_ECHO)
+		return false;
+	if (work->next_smb2_rcv_hdr_off &&
+	    (hdr->Flags & SMB2_FLAGS_RELATED_OPERATIONS))
+		return !work->compound_sid;
+	return !hdr->SessionId;
+}
+
+/*
+ * smb2_check_user_session() does not look up the session of a NEGOTIATE
+ * or a SESSION_SETUP, so one later in a compound still has the session of
+ * the operation before it; smb2_sess_setup() checks the session it sets up
+ * itself. A CANCEL is not verified unless it is signed (MS-SMB2 3.3.5.16).
+ */
+static bool ksmbd_req_in_sess(struct ksmbd_work *work, u16 cmd)
+{
+	switch (cmd) {
+	case SMB2_NEGOTIATE_HE:
+	case SMB2_SESSION_SETUP_HE:
+	case SMB2_CANCEL_HE:
+		return false;
+	case SMB2_ECHO_HE:
+		return !ksmbd_echo_without_sess(work);
+	default:
+		return true;
+	}
+}
+
 static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 			     u16 *cmd)
 {
@@ -203,7 +241,12 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	}
 
 	signed_req = conn->ops->is_sign_req && conn->ops->is_sign_req(work, command);
-	if (work->sess && work->sess->sign &&
+	/*
+	 * sess->sign is cleared once encryption is negotiated, even when the
+	 * client does not encrypt, so check sess->sign_required as well.
+	 */
+	if (work->sess && ksmbd_req_in_sess(work, command) &&
+	    (work->sess->sign || work->sess->sign_required) &&
 	    !smb2_sess_encrypted_req(work, work->sess) && !signed_req) {
 		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
 		return SERVER_HANDLER_ABORT;
@@ -421,7 +464,7 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		 * that command. The response is still signed afterwards, once
 		 * its NextCommand and padding are final.
 		 */
-		sign_rsp = work->sess &&
+		sign_rsp = work->sess && !ksmbd_echo_without_sess(work) &&
 			   (work->sess->sign ||
 			    smb3_11_final_sess_setup_resp(work) ||
 			    conn->ops->is_sign_req(work, command));
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 151b3832e9a4..0d8387c6727f 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1105,9 +1105,17 @@ int smb2_check_user_session(struct ksmbd_work *work)
 		 * ECHO remains valid without a live session, including after
 		 * LOGOFF. Attach an existing session only to authenticate a signed
 		 * ECHO and sign its response; a stale SessionId is not an error.
+		 * An ECHO later in a compound runs in the session of the compound,
+		 * as any other command, or with SessionId 0 in none.
 		 */
-		if (!work->next_smb2_rcv_hdr_off && sess_id)
-			work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
+		if (!work->next_smb2_rcv_hdr_off) {
+			if (sess_id)
+				work->sess = ksmbd_session_lookup_all_states(conn,
+									     sess_id);
+		} else if (sess_id && sess_id != ULLONG_MAX &&
+			   (!work->sess || work->sess->id != sess_id)) {
+			return -EINVAL;
+		}
 		if (work->sess && !smb2_session_kerberos_expired(work->sess)) {
 			/* Pairs with smp_store_release() in smb2_sess_setup(). */
 			if (smp_load_acquire(&work->sess->state) !=
@@ -2447,9 +2455,13 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		return 0;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	     (conn->sign || server_conf.enforced_signing)) ||
-	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
+	/*
+	 * A guest or anonymous session has no key that the client could sign
+	 * with, so it is never required to sign, whatever the client asks for.
+	 */
+	if (ksmbd_user_authenticated(sess->user) &&
+	    (conn->sign || server_conf.enforced_signing ||
+	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
 		sess->sign = true;
 		sess->sign_required = true;
 	}
@@ -2553,9 +2565,13 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	    (conn->sign || server_conf.enforced_signing)) ||
-	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
+	/*
+	 * A guest or anonymous session has no key that the client could sign
+	 * with, so it is never required to sign, whatever the client asks for.
+	 */
+	if (ksmbd_user_authenticated(sess->user) &&
+	    (conn->sign || server_conf.enforced_signing ||
+	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
 		sess->sign = true;
 		sess->sign_required = true;
 	}
@@ -3113,11 +3129,20 @@ int smb2_sess_setup(struct ksmbd_work *work)
 
 	/*
 	 * Later in a compound, work->sess holds the reference that an
-	 * earlier command took. Drop it once this request has installed
-	 * its own session there or cleared it.
+	 * earlier command took, and work->tcon its tree connect. Unless this
+	 * request names that session, it does not run in it: a failed request
+	 * must not leave it to sign the response, and the commands after it
+	 * must not use the tree connect of another session.
 	 */
-	if (prev_sess && (installed || !work->sess))
+	if (prev_sess) {
+		if (work->sess == prev_sess && !installed && sess != prev_sess)
+			work->sess = NULL;
+		if (work->sess != prev_sess && work->tcon) {
+			ksmbd_tree_connect_put(work->tcon);
+			work->tcon = NULL;
+		}
 		ksmbd_user_session_put(prev_sess);
+	}
 	return rc;
 }
 
-- 
2.43.0

