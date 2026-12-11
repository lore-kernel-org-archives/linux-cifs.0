Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973440;
	b=kAT0Edr1OuM46CcLxKiI5LF0MFTjM9tp0jkj0bcX4p1Tkly5DrRB9qT6jNUXC1cT1UJB
	 SLQiwMqoiuQt3SnJN1UM68deDJwKrWOttmUP7ZzJcSVd9AfEZBlAQTrGr/xOOEOn0TtCT
	 /Do8wLCincdxej0oLPVC9xP2sucOuwiD+hT2/TkAO7ExlAMH5Bx+bs1PmSYGdVUby3MvP
	 NQ+mGg9Bn8DcNDbtJDFzldeLxfB3E5nDjZ2vjqirhUkAvtp9ibzwm2gn11XQTv/NKAtse
	 NwCddIsphE24TyAjuLR8xIYlgKytyGO013EdGTpZFNMA4/KYhHxRg5OweTiHzAmXT3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973440;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jka7kR8soo5LP66X+LUQDGBWQF9LlE0vlZkbvtnuzS0=;
	b=wRfVe3UI6nzxeAaDrifxn2Jh/Ot1pxnLE029entdZZawW7HVDpBBcNeKLbV8sZnYbskk
	 ODYD1EHJYrDW9thn7ypWfQlfl0qcqPAuVLpEWN92LHdSYN4mjLy951kpxKyAD9Eo7jiTR
	 ae8rRIvpHiE1hTGSO32CaczJYMYGb3cHO0kWHcBn0WeHiUxrAxVIYswxJELba93gAEPK3
	 tcX4unqVX4vkc2OHKt9RVTzfSjklAuDHtXVd6XPPI+qiqjmd4q/mmj/frCBf5PpF540v4
	 aRNefSQ2x9VboTNByLZMx4ciVgnpfCgY2BBQtA15a0wY+VBsZFIRuTOfM2XzaMpnezA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=KkgagccD;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF9F606A327
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 07:17:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF9F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=KkgagccD
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-490d59c3edaso160545f8f.1
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 23:17:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796973439; x=1797578239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jka7kR8soo5LP66X+LUQDGBWQF9LlE0vlZkbvtnuzS0=;
        b=KkgagccD57n15//dDD6MKJvVSVifdn6zS4nACINv1XGjUxjGmYcHxHjqj5qMvY7fKT
         afNtSDoDJOjqK0BflJInbuiLTf9elGXLovgf+3Qwj2bxPpmmTs8WQ0q8UKQFzkpGG+LU
         rpe1h0jy73Wbf+Oh57L0pumAkoYUfIRqR2epIZa36Td6ztH/ujWVXQ3LJFpYwyyyV7PV
         dcGkuyumhdtkZOEmh2WFsI4pPsvROuRRf0qxHcsrk+Y8wydmMZhbJ7dTYUxHn/FdMR9O
         6IhdKLsP0z4XBQ/h/pS7L8CmhioH62SgWRDfHz5FTIq0eeMUpW2g1LGcEZ4n6JyL2MHU
         rKPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973439; x=1797578239;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Jka7kR8soo5LP66X+LUQDGBWQF9LlE0vlZkbvtnuzS0=;
        b=w/8rHQh2ynsHKY1GvZQDqA1lQg8wgHD7piLpRmDL7/Fo/ZtzusNtGHPLnm2P3RS37c
         q6ldSV0K95xs5TgjqFcZ2lg+vPYxboUS6QCOFXckx9S/+kUzMHfyPq5Y68gj89edX0mM
         pglXBaBx/P5Hub/qOE66VEQUo8dSbJ3ihpyEnqvzBbTeen39wNtJlj/HAmlmrFpxw0Jz
         haUlvqH/8W6MaoKm0HFCEQTjMNb9e6S98cbCUCu+k6BptuqbImhfcsgUVG02cV2CZyrt
         EP++z4Tz3HaZkYxQkpKi2Ln/n6edrqi25S/pg4/D/6Xhiao3U9awIiD53Wz3FtprB9Vh
         g+oA==
X-Forwarded-Encrypted: i=1; AL+hErF62D5BD6iJeciwH+uSNjJnYQKP5NNkTMoHpytYQR80/ivS7Yo7beYH9sdukrf1u+zDzK7JT7+yRTmv@vger.kernel.org
X-Gm-Message-State: AB4q+uFRhGCGQeykztR4y70OZo4ISuGdjLCIbXUM6wlSfnzxwPoLjKAT
	l+xt/CiYCjTcHym0D4gAWOQVSq2GE5LIBDbebkduT6IVIR9Lh4vJETivPSygQTx9tLyT
X-Gm-Gg: AZFdTZdnokQEoaX8cCUNjzYOHKpBomssfnUQeBrl7EG0VSaqbT7Tdqo+ageIoL8Bl/C
	lbGgwf361+sYh56TCbcGxJpTsgsoTXfJxiMFMNXCozWI7m8OTv+0CJQW3qD7j86SHez/ghMPhdY
	+T3aypnXB0k+vSVTx1V1+lyYFW37Iz2geIFZdtu9FQBZXX57DUxNofOI06vaF4zg+kaGJZYIQab
	JwGSZVF/WvnkI0BWsYP4oH3Sbj33MKOhAZp2iJT838WmvmPycnsbIFAmv026IcWtDB6wwN1hqob
	38JXqFkWi12xdsoRq50PCcISvSgeHqqZpUyadq0YMrev/HyY25rtLVDQH3M1tnaqVRvvkSUBXT3
	aQ+GTi2ERFU1YCIZybqaez85K9QPBieYdc8rjVS8kqe0c3tMXOvhlGXkAqVpWYeUC9dvqT63Y6t
	mSV8c5R1C3+lBfOJXF13z/o/UV+i17teLkYY7W/B95Yk5fytX+Q3Wv97zwBT+h4NqEXVK1wONwh
	NQnDiq9NzqgRRLGHrgLi1aAbMj3lh08KKlAi61lF7F0J3ig+7vV+xM+Are8RQZR2kvjF+TJcf0/
	i77y5x4GiZDLOlAzaD+ytyAK+NUtfR6f0g3TO/+Ro3V4awonrXst9gHSp0J4MzlW76Uh018KoQw
	FIdMbq9u0etVaisM=
X-Received: by 2002:a05:6000:1884:b0:4ce:4963:cbdd with SMTP id ffacd0b85a97d-4e398e8e08fmr1393391f8f.5.1796973438927;
        Thu, 10 Dec 2026 23:17:18 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e3418b1e7bsm3553941f8f.10.2026.12.10.23.17.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 23:17:18 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v7 4/7] ksmbd: require signing on sessions that negotiated encryption
Date: Fri, 11 Dec 2026 08:17:10 +0100
Message-ID: <5b85b2cef2b30926fd5cb2f89c64cbad3c13dd19.1796893705.git.research@rootsys.at>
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
ECHO with SessionId 0 names no session (MS-SMB2 3.3.5.17): leave it out
of the check, as when it comes first, and do not sign its response with
the key of the compound's session. Refuse a later ECHO that names
another session, as any other command later in a compound. An unsigned
plaintext ECHO that names a session which requires signing is still
refused, as 3.3.5.17 and 3.3.5.2.4 require.

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Cc: stable@vger.kernel.org # 7.2.x: e1b357794105: ksmbd: verify the signature of session binding requests
Cc: stable@vger.kernel.org # 7.2.x: 9834c8c44feb: ksmbd: sign with the negotiated SMB 3.1.1 signing algorithm
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/server.c  | 44 ++++++++++++++++++++++++++++++++++++--
 fs/smb/server/smb2pdu.c | 47 +++++++++++++++++++++++++++++++----------
 2 files changed, 78 insertions(+), 13 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 659d7f00fdf4..975cad65a1c9 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -170,6 +170,41 @@ static int ksmbd_set_failed_rsp_credits(struct ksmbd_work *work)
 #define SERVER_HANDLER_CONTINUE		0
 #define SERVER_HANDLER_ABORT		1
 
+/*
+ * An ECHO with SessionId 0 names no session (MS-SMB2 3.3.5.17), unless it
+ * is related to the command before it in a compound, whose session
+ * work->sess then is. smb2_check_user_session() refuses a later ECHO in a
+ * compound that names another session.
+ */
+static bool ksmbd_echo_without_sess(struct ksmbd_work *work)
+{
+	struct smb2_hdr *hdr = ksmbd_req_buf_next(work);
+
+	return hdr->Command == SMB2_ECHO && !hdr->SessionId &&
+	       !(work->next_smb2_rcv_hdr_off &&
+		 (hdr->Flags & SMB2_FLAGS_RELATED_OPERATIONS));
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
@@ -203,7 +238,12 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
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
@@ -421,7 +461,7 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		 * that command. The response is still signed afterwards, once
 		 * its NextCommand and padding are final.
 		 */
-		sign_rsp = work->sess &&
+		sign_rsp = work->sess && !ksmbd_echo_without_sess(work) &&
 			   (work->sess->sign ||
 			    smb3_11_final_sess_setup_resp(work) ||
 			    conn->ops->is_sign_req(work, command));
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 5b2bdab10983..a35f68d9361e 100644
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
@@ -2448,9 +2456,13 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2554,9 +2566,13 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
@@ -3114,11 +3130,20 @@ int smb2_sess_setup(struct ksmbd_work *work)
 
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

