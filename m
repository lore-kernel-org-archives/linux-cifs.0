Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890666;
	b=rJ+NEHZkqgJWSuSBHd9484iwvdC2kYcRqJj6JEiNDnHB6qTKjdA4RVh04zq0nHK54JmB
	 nBM8FSjAYntOXV7zmftYmCVCpwNKoCTkW2dfycyABOVAI/zKqBqvSlrm73IZ6/phY6HtF
	 EOLf+xO76HzXY+FAbt1GJjgQ4JXRUXoMPvvEPonUrnWXQ3kMlWKdD3hDtZ4tkIY8UuTmR
	 0dqZESHT9SBLdD0vQeG8CJwipFHDTU/qYrRfI6ZwfSmS8GxR1FIxPNmb1Oc3N2QujajN4
	 tSyzAe68NcPqOCG74wcpaaWNGC29b+pTZ+NSjQ3CTlzJVWKFtei4o6osjUxZWBaup6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890666;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dmjQDlmkS0DKt6/Z+ad2XolIiicBHfD4MKKa7Od0zKw=;
	b=isFrm/ZXFh6+7i7AdqFwMkekl8hm+6OeZw5mI2fjXeS2sJvTzXY+w2mhN+LoYRQ3A8YB
	 5zmOY/AC3vt3XzGZLQvcWltGMOXnVBuJQ/91vIAUn2J3msxyc1+e/16vhVlf76EY1+Pl3
	 OsZ5nLyWBJ4klhwMTDb/t8yRoiz0TsIeX+gw02Uq6MUWTPZyUyS/yXgqf3UjIeAsUGomr
	 o5tiOGhWIDpxDXdRZeTuu87gcl/KnqeElr5qRNgllNRNzaGLcvT+IgmTVGDNSga0lZjni
	 y7mZYe42AgAUyLNGbdD8qf/5NAUFjqTW7b2Vxscu5SLhRWHjbtFwbKpTvBeqtKjh9bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=Ve6v9ntx;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB725606A323
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB725606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=Ve6v9ntx
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-48dee593f18so253480f8f.3
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:17:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796890664; x=1797495464; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dmjQDlmkS0DKt6/Z+ad2XolIiicBHfD4MKKa7Od0zKw=;
        b=Ve6v9ntxD02avAE8GqbGyRLeOJNgEA4TPquRO+YcX4yZt+TWarSb9n6yWaqRXfuFyi
         0rd3zRdkBx9bWIOF6Z3YJtQbUwAnQFnCnsrehbYaaQGngRL2OCqsNMB9sKo9lPAr0Rrh
         pESjOcpIzOFg4AJkygukhod8BYynoLDKqOULuloOdJ6zPB4Iy8mb6kPGe59/4OsJ2B5j
         X+mJ4H8ntCTtTUy0Vfz6YNre+TgJ8TkAjTUmbvGw8JCXwVmKmV1L4LcwyWLTs9q4WSVa
         hrSBlimR7Ppd3mct+OYIZ78gw7wues1UszlkDn6g4dO7Ck1byR+mcy1G6DQd1BOaHuex
         Wtnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890664; x=1797495464;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dmjQDlmkS0DKt6/Z+ad2XolIiicBHfD4MKKa7Od0zKw=;
        b=MiWbfIQO1ItGXGUI8/J8s6e9i/28/tmySrM6afvWaKFf+0CpWYOyBdoj1o2/z/0dKu
         Coeba73FEC+bnHuva42r0o2mG5CYN14Rm7oRSBYXiwQ5M9xCUabGwTGS8TEZ7p4MTic9
         6fTndUJ+8XdFSKEq/Y2pzZeekQRlXO95eAOSFuLhJUJEJu1ak7HBLs/Ey5vAIo1jotFu
         5pthVpG7V0a085Jen/HyDvckGZeJpi8ssgw9rccsCmz6fLinEm6GRXIyAmOqSjxRM92q
         HmSyOvSz8x6ZvVijQbITPXn9v44D5UR0n3Ex81GFLLmE/33I/h9RNGoihOkWnzCdKoh0
         iiBw==
X-Forwarded-Encrypted: i=1; AL+hErGtdcrkqar+923zWxoWvC3dZnCJK1nvp70ePosiyCNuc3km5XxjqJlbfOijprvGel41ZlwWVElFENKZ@vger.kernel.org
X-Gm-Message-State: AB4q+uEbf2ANXLKfBreRgCly26XoNqEjmWzdGyigbDjGCjf0KwdMu1Za
	difk4OksDro4nvIcKyCg9PcrarHb0xZut1eBwUMiZaErKPyGTy4xr+mLccAe5P2ES5hp
X-Gm-Gg: AZFdTZcDFAN/bN/vKhAFsrfEmEP86IGvaTCAjX8d2+fEjt635JRkseCNMRMESPrDKDh
	1G7QvKmUsSVUrXxcreA245t6cabRU2U3AK6/CBfd5w1X/SulTLig/f5J/aqcGsEcYC6X/b6r065
	yqotiiGL/7/h5mIQAMcRPHZdGCQly0op8M6n82HCavCtG9ICgV0PyRa+nYi4KE1UHXAkHoPzVFM
	PpPjdIVjNpsHcaKddjur9BwfRoJqoIe8QKwtnH5xqV709spo4RvGB5Y9Y4su/YO3YGwTLIF+sUG
	MMvQjCeXRNnMYibHFFmJIOZWEjxIbTSe7PRoy+ITHKZr8TXV9AmGiUxCnZxmY8+LvSFNDK8ZLjE
	nBVpjDWD9V9N6ueFUWsx/GTwldSoSMbypCFcTqbP6iD9CcLPpsV4MKwMUod3WH1YvtE0UEb5YIw
	2iHHmSQn3yLqip2E2uD/fVKU6WCIS713+nT6qfpE2kxLHfM44G7DFc+RY378uS/AglgxqhnHdV3
	FvfpZQQPRrioM5+K88uJuaZ5ruq5p3cqda14VOpFKIdXdc8Tkk6+lItttda11DXj4a49BHueZ3i
	HJdwvsbihiZXIZqtmaG2hNuuTBo3REZAxNKG7+4Kowx9N+zcsN/CNf0IsSE96pUIQZ3A
X-Received: by 2002:a5d:5955:0:b0:48e:5cd4:aa60 with SMTP id ffacd0b85a97d-4e04a07f26emr6229680f8f.42.1796890664340;
        Thu, 10 Dec 2026 00:17:44 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm6244001f8f.15.2026.12.10.00.17.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:17:44 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v6 4/7] ksmbd: require signing on sessions that negotiated encryption
Date: Thu, 10 Dec 2026 09:17:36 +0100
Message-ID: <183ba3f2d512a724c11eba9b7d3c66faaa2676ed.1796889999.git.research@rootsys.at>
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

Nor did it look up the session of an ECHO later in a compound, which
then ran in the session of the operation before it: an unrelated ECHO
with SessionId 0 after a signed request was refused under that session.
Unless such an ECHO is related, look up the session it names, as for
one that comes first (MS-SMB2 3.3.5.17). An unsigned plaintext ECHO
that names a session which requires signing is still refused, as
3.3.5.17 and 3.3.5.2.4 require.

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Cc: stable@vger.kernel.org # 7.2.x: e1b357794105: ksmbd: verify the signature of session binding requests
Cc: stable@vger.kernel.org # 7.2.x: 9834c8c44feb: ksmbd: sign with the negotiated SMB 3.1.1 signing algorithm
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/server.c  | 25 ++++++++++++++++++++++++-
 fs/smb/server/smb2pdu.c | 31 ++++++++++++++++++++++++-------
 2 files changed, 48 insertions(+), 8 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 9ebb1202e0c7..08604ddcef5e 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -170,6 +170,24 @@ static int ksmbd_set_failed_rsp_credits(struct ksmbd_work *work)
 #define SERVER_HANDLER_CONTINUE		0
 #define SERVER_HANDLER_ABORT		1
 
+/*
+ * smb2_check_user_session() does not look up the session of a NEGOTIATE
+ * or a SESSION_SETUP, so one later in a compound still has the session of
+ * the operation before it; smb2_sess_setup() checks the session it sets up
+ * itself. A CANCEL is not verified unless it is signed (MS-SMB2 3.3.5.16).
+ */
+static bool ksmbd_req_in_sess(u16 cmd)
+{
+	switch (cmd) {
+	case SMB2_NEGOTIATE_HE:
+	case SMB2_SESSION_SETUP_HE:
+	case SMB2_CANCEL_HE:
+		return false;
+	default:
+		return true;
+	}
+}
+
 static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 			     u16 *cmd)
 {
@@ -203,7 +221,12 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	}
 
 	signed_req = conn->ops->is_sign_req && conn->ops->is_sign_req(work, command);
-	if (work->sess && work->sess->sign &&
+	/*
+	 * sess->sign is cleared once encryption is negotiated, even when the
+	 * client does not encrypt, so check sess->sign_required as well.
+	 */
+	if (work->sess && (work->sess->sign || work->sess->sign_required) &&
+	    ksmbd_req_in_sess(command) &&
 	    !smb2_sess_encrypted_req(work, work->sess) && !signed_req) {
 		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
 		return SERVER_HANDLER_ABORT;
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 5b2bdab10983..ed303529116c 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1101,12 +1101,21 @@ int smb2_check_user_session(struct ksmbd_work *work)
 
 	sess_id = le64_to_cpu(req_hdr->SessionId);
 	if (cmd == SMB2_ECHO_HE) {
+		bool related = work->next_smb2_rcv_hdr_off &&
+			       (req_hdr->Flags & SMB2_FLAGS_RELATED_OPERATIONS);
+
 		/*
 		 * ECHO remains valid without a live session, including after
 		 * LOGOFF. Attach an existing session only to authenticate a signed
 		 * ECHO and sign its response; a stale SessionId is not an error.
+		 * Unless it is related, an ECHO later in a compound names its own
+		 * session, not the one of the operation before it.
 		 */
-		if (!work->next_smb2_rcv_hdr_off && sess_id)
+		if (!related && work->sess && work->sess->id != sess_id) {
+			ksmbd_user_session_put(work->sess);
+			work->sess = NULL;
+		}
+		if (!related && !work->sess && sess_id)
 			work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
 		if (work->sess && !smb2_session_kerberos_expired(work->sess)) {
 			/* Pairs with smp_store_release() in smb2_sess_setup(). */
@@ -2448,9 +2457,13 @@ static int ntlm_authenticate(struct ksmbd_work *work,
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
@@ -2554,9 +2567,13 @@ static int krb5_authenticate(struct ksmbd_work *work,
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
-- 
2.43.0

