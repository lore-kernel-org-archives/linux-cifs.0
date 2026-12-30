Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798622109;
	b=bp6JDEtyrXXc1K+/5edkLR+6nAoJDGOyhQqTPsiqF+ki+G3BxVDialQiMwT6NTaWWIkv
	 kZhaVCf2rqUSxsNeg1GRiJN+AhlLE3ce7ZO9A85hKXmsp1ndVyEFl89Y8RAaLHnvqZhK5
	 /Voc/GG92qYe3Y3JqZbh7xFg+r8vwHih2tnbcVwvP5KnXW2SFUfxUIi+bzEa9FuuUgPAu
	 b09CP9dOU5g1fBFFwrvmXh6TuMO4X4UG/RckivODR3rmLuIXJt0tNlTCzlSWpM1zad6oP
	 5HqTCTODC7PGvZmxDW4W6WkFm/X9e3gUoMFYEDYkZ28geTWEpPQymRVrNMHlAXSmosQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798622109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5c/w4ZG46VtvElgcptC1LNqMkZ7zlhucc7VrrKlHe5A=;
	b=f0v0Y9hV0JHYQyMUWScrNVyEt29jJ3t73Jrg6uy7PN00X5MjAFka/YknDRLtn6EnFWUO
	 1RM58plEvKOxabWuBr+4fR6tWTdgimn+/Aq4luQZcD5te6UFidZdAyJOfq2ovoynaHSSX
	 tWUIwP07cC3naZDDUjStKfuBXBUtRrrd4rxU5gR4kV9CbNtLvOBE1WjRMsMTMkkO9I/VR
	 BLsav4POCX9pxLy8NLOQkzRLOcXyVQlw9xqycFUxevANyhTm+q3CyjPGKLK0/olTybQhv
	 7hbrI4w7eoRFjkl2HKHe9ZOjiD3hm4Cv2wyKKFQVX1NoUiIZM4idgyXaYjccFuUmxnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DcVig4gB;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51DB9606A68F
	for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 09:15:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51DB9606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DcVig4gB
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38abd15807eso1606410eec.0
        for <linux-cifs@vger.kernel.org>; Wed, 30 Dec 2026 01:15:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798622107; x=1799226907; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5c/w4ZG46VtvElgcptC1LNqMkZ7zlhucc7VrrKlHe5A=;
        b=DcVig4gB2eByE1DvOaXdD8DeLzVNadk2Zmoc5FrtbErudKPVy593JmxicLohEI7TL0
         4rb++MPni2bsEYzADStuatb+QVv86H59wdM2rqOBfWMpGPh+fPnwmDjtg0nMNnIpfq7C
         iRcAqCXeA1x41xZUA8ZbdcuXqK0KvMeJVNggkMQMLI1iHFjALwAVEMTSI082gg/672zU
         DacaAJBWZV+nAQwcMA7F4E9Ch+WgW3nHcmdPZQkVlRrUQ4d7vI2drLddgi4K45UgS0Tm
         J0FqDxBeJkxAuJAjJhqIMyqj40icHIqvpp3qYHWa83ACoKroY2xUIivsaa8sR6vt27Y1
         X0wQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798622107; x=1799226907;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5c/w4ZG46VtvElgcptC1LNqMkZ7zlhucc7VrrKlHe5A=;
        b=CwSCqDAHA08A6rJqwKUovHFe1G8L4O316doYFsYKm9VuZO2IpMeD55SOmkTbWVcncK
         UAuv3vsMwDMaQtY/Oexvsv25V7lfr4M+/2tWkOVBsYUbBdbTf7POtb0ElYrYwbjbCEDH
         voeUYjX/yk1xEhuq2kK9UHbEcuAOJJ4f2Hu1aUyX5v1W56cTNmY4osu18AbWdgJJGbSu
         nGQA/Ml1bRVPtr1fQro0sp0pFl+nPtcVyw6Cp7Cx7T7ECf18sTeh511cVic+k+9bRNeB
         ybSg+NIx53REaqa8FMLIfoodLfhEcOEaIyzzna+5NEieZn8+ETiKy0/yIoN05UZ4QUR+
         O2Rg==
X-Forwarded-Encrypted: i=1; AL+hErH6UQ4FksAqA+neQlowTsK+aaV2iGer8Niwuy7ZeG9hUoj7X3Zaubo9KGKCiZ5MNhXq9rQeGp84MION@vger.kernel.org
X-Gm-Message-State: AB4q+uEofcIl+kaKSqzKLGxNORdjkbVhsYIWyNH+bjTIqjka9/lzDnnL
	MgiYRZ8O6MltN4Obc06McrinCHC0In/6JAzVJlJRR57kg8Rgs+EIZh8j
X-Gm-Gg: AZFdTZfKFg4BNMBCjgkeadkgie5G4V0oB1BlFNBFRt1GwdKwL6vhK2d4TVpwmI3SG10
	zKivA/0ZVTYmgzg1fAA90p8QJiqsIawbgPkjML9xHa3pcYpeXDbSQKQYaqGrsexyaIWPC2CF5De
	e27+qkejGs5IpMoj6B/vhyv+ClsBb/MTvksqUMxr159rWLSJKS0UjM/tSbPJDff3SIhnUSAyNUE
	1ZzS2qKKPcSYYTHUIoqkoFKvUQRpEqNdjASn1vuSwhjGgCKJ13pM3Ojvcf1ONcaoNO4IrYVvt+9
	xyYK5wCxGAjl3mqXAFkdP1bhB+c+gx17a2iDGD5YOai5fec37LaFmKGLmD8I1mZulZNIP4iaD+9
	VpJeulLWzRwgxFssykMSVh/hm0uDKi+QsMnNrwr/6z06njgxlC4qLN6/fBdU4V1uSBwxc5VWBrf
	CRQBX0ZOOh3K36H8dpg5bWoV4R7lPKOaAJLl5iOApojyT9b/e17ol5mRhMqeb2SW1XbxbWtKPgW
	98Uey6UHMevuLoj9b/ql/WPMrbm3DuWPFSavCRVab3ByVnpnfEzpqTYXaj6xEtXusXj2E9k/60A
	Rs15GUlA3hSdUey8vv+426fGHuCm9AZKIL50PvtwdvTxKPV5ewqFzSJuqw2bH+5hXMee4/KjGL7
	mpp2Rbgji4fzGzz+4Sgbi6pb5Nm0A2ACRh9jvoFDC8FIc3Ko=
X-Received: by 2002:a05:7300:7486:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38b182d1fc9mr36384512eec.6.1798622107022;
        Wed, 30 Dec 2026 01:15:07 -0800 (PST)
Received: from localhost.localdomain (ec2-13-214-34-247.ap-southeast-1.compute.amazonaws.com. [13.214.34.247])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm51803170eec.13.2026.12.30.01.14.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 01:15:06 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 1/4] ksmbd: enforce mandatory encryption and keep required signing
Date: Wed, 30 Dec 2026 17:14:35 +0800
Message-ID: <20261230091438.302297-2-nanx95726@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261230091438.302297-1-nanx95726@gmail.com>
References: <20261230091438.302297-1-nanx95726@gmail.com>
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
checked in smb2_sess_setup() before its state is changed, and the check
verifies that the transform belongs to that session.

The second NTLM reauthentication round arrives encrypted after the first
round has moved the session to SMB2_SESSION_IN_PROGRESS.  Keep decrypting
with the established keys in that state, otherwise the check leaves no
way to complete such a reauthentication.  A concurrent encrypted or
signed request on an IN_PROGRESS session keeps the session reference so
the response is protected instead of being sent in plaintext.

Track an expired-session reauthentication on the session as well as the
work item: NTLM reauthentication uses two SESSION_SETUP requests and the
second one is a new ksmbd_work that only sees SMB2_SESSION_IN_PROGRESS.
Clear the work flag at the start of each SESSION_SETUP so a rejected
command in a compound cannot leak it into a chained setup, reject a
second setup while an initial authentication is already in progress,
and do not let a failed reauthentication unregister the live session.

Serialize session setup/reauthentication with sess->auth_lock and
revalidate the setup mode after taking it.  This closes the race where a
second initial SESSION_SETUP that saw sess->user unset before the first
one authenticated would later expire or unregister the live session.
The Kerberos expiry transition also uses the lock (trylock) so it cannot
race with a reauthentication that is refreshing the ticket.

CANCEL carries no file data but smb2_cancel() does not verify session
ownership.  Do not let a CANCEL that failed the encryption or signing
check reach that handler; suppress its response instead.  ECHO is a
keepalive with no payload, so allow it without a signature when the
session has one, and keep it out of the plaintext encryption rejection.

Do not expire a session while its Kerberos authentication exchange is
in SMB2_SESSION_IN_PROGRESS: krb5_authenticate() has not published the
new policy flags and keys yet, and callers use the true result from
smb2_session_kerberos_expired() to skip the state check.

An NTLM reauthentication of a Kerberos-expired session keeps the
established signing/encryption policy and keys.  Return after the
credentials are verified instead of falling through into initial key
derivation, and clear the stale kerberos_expiry.

Fixes: 37ba7b005a7a ("ksmbd: set SMB2_SESSION_FLAG_ENCRYPT_DATA when enforcing data encryption for this share")
Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/auth.c              |  26 ++-
 fs/smb/server/mgmt/user_session.c |  21 +-
 fs/smb/server/mgmt/user_session.h |   4 +
 fs/smb/server/server.c            |  36 ++-
 fs/smb/server/smb2pdu.c           | 357 +++++++++++++++++++++++++-----
 5 files changed, 373 insertions(+), 71 deletions(-)

diff --git a/fs/smb/server/auth.c b/fs/smb/server/auth.c
index 9c143ac43..eb152edcf 100644
--- a/fs/smb/server/auth.c
+++ b/fs/smb/server/auth.c
@@ -480,8 +480,9 @@ int ksmbd_krb5_authenticate(struct ksmbd_session *sess, char *in_blob,
 	memcpy(out_blob, resp->payload + resp->session_key_len,
 	       resp->spnego_blob_len);
 	*out_len = resp->spnego_blob_len;
-	sess->kerberos_expiry = (u64)resp->login_response.session_expiry_hi << 32 |
-				resp->login_response.session_expiry_lo;
+	WRITE_ONCE(sess->kerberos_expiry,
+		   (u64)resp->login_response.session_expiry_hi << 32 |
+		   resp->login_response.session_expiry_lo);
 	retval = 0;
 out:
 	kvfree_sensitive(resp, sizeof(*resp) + resp->session_key_len +
@@ -802,12 +803,23 @@ static int ksmbd_get_encryption_key(struct ksmbd_work *work, __u64 ses_id,
 		 * buffers.  Anyone can encrypt with those, and a decrypted request
 		 * skips the signing checks, so never decrypt with them.
 		 */
+		/*
+		 * A reauthentication keeps the established keys, so all
+		 * session states are valid here.  The acquire load pairs
+		 * with smp_store_release(&sess->enc, true) in the
+		 * authentication path: a reader that sees enc set must also
+		 * see the key buffers it published.
+		 */
 		sess = ksmbd_session_lookup_all_states(work->conn, ses_id);
-		if (sess && (!sess->enc ||
-			     (sess->state != SMB2_SESSION_VALID &&
-			      sess->state != SMB2_SESSION_EXPIRED))) {
-			ksmbd_user_session_put(sess);
-			sess = NULL;
+		if (sess) {
+			bool enc_ready;
+
+			/* Pairs with smp_store_release(&sess->enc, true). */
+			enc_ready = smp_load_acquire(&sess->enc);
+			if (!enc_ready) {
+				ksmbd_user_session_put(sess);
+				sess = NULL;
+			}
 		}
 	}
 	if (!sess)
diff --git a/fs/smb/server/mgmt/user_session.c b/fs/smb/server/mgmt/user_session.c
index 4146d00e8..30d7d3f23 100644
--- a/fs/smb/server/mgmt/user_session.c
+++ b/fs/smb/server/mgmt/user_session.c
@@ -483,6 +483,7 @@ void ksmbd_session_destroy(struct ksmbd_session *sess)
 	kfree_sensitive(sess->Preauth_HashValue);
 	if (sess->id)
 		ksmbd_release_id(&session_ida, sess->id);
+	mutex_destroy(&sess->auth_lock);
 	ida_destroy(&sess->tree_conn_ida);
 	kfree_sensitive(sess);
 	if (setup_conn) {
@@ -710,12 +711,25 @@ void ksmbd_expire_sessions(void)
 	down_read(&sessions_table_lock);
 	hash_for_each(sessions_table, bkt, sess, hlist) {
 		if (READ_ONCE(sess->state) != SMB2_SESSION_VALID ||
-		    !sess->kerberos_expiry || now < sess->kerberos_expiry)
+		    !READ_ONCE(sess->kerberos_expiry) ||
+		    now < READ_ONCE(sess->kerberos_expiry))
 			continue;
 
-		if (cmpxchg(&sess->state, SMB2_SESSION_VALID,
+		/*
+		 * Do not race with a reauthentication that is refreshing the
+		 * ticket before publishing state.  auth_lock may be taken
+		 * while waiting for sessions_table_lock on the authentication
+		 * error path, so only use trylock while holding this lock.
+		 */
+		if (!mutex_trylock(&sess->auth_lock))
+			continue;
+		if (READ_ONCE(sess->state) == SMB2_SESSION_VALID &&
+		    READ_ONCE(sess->kerberos_expiry) &&
+		    ktime_get_real_seconds() >= READ_ONCE(sess->kerberos_expiry) &&
+		    cmpxchg(&sess->state, SMB2_SESSION_VALID,
 			    SMB2_SESSION_EXPIRED) == SMB2_SESSION_VALID)
 			ksmbd_counter_inc(KSMBD_COUNTER_SESSION_TIMEOUTS);
+		mutex_unlock(&sess->auth_lock);
 	}
 	up_read(&sessions_table_lock);
 }
@@ -986,7 +1000,7 @@ void destroy_previous_session(struct ksmbd_conn *conn,
 	}
 
 	ksmbd_destroy_file_table(prev_sess);
-	prev_sess->kerberos_expiry = 0;
+	WRITE_ONCE(prev_sess->kerberos_expiry, 0);
 	prev_sess->state = SMB2_SESSION_EXPIRED;
 	ksmbd_all_conn_set_status(prev_sess, KSMBD_SESS_NEED_SETUP);
 	ksmbd_launch_ksmbd_durable_scavenger();
@@ -1057,6 +1071,7 @@ static struct ksmbd_session *__session_create(struct ksmbd_conn *conn, int proto
 	init_rwsem(&sess->tree_conns_lock);
 	init_rwsem(&sess->rpc_lock);
 	init_rwsem(&sess->chann_lock);
+	mutex_init(&sess->auth_lock);
 
 	if (ksmbd_init_file_table(&sess->file_table))
 		goto error;
diff --git a/fs/smb/server/mgmt/user_session.h b/fs/smb/server/mgmt/user_session.h
index e494da25d..c098ca467 100644
--- a/fs/smb/server/mgmt/user_session.h
+++ b/fs/smb/server/mgmt/user_session.h
@@ -62,7 +62,11 @@ struct ksmbd_session {
 	/* signing was required at setup; sign is cleared with encryption */
 	bool				sign_required;
 	bool				enc;
+	bool				enc_required;
+	bool				reauth;
 	bool				tearing_down;
+	/* Serializes session setup/reauthentication on the session. */
+	struct mutex			auth_lock;
 
 	int				state;
 	__u8				*Preauth_HashValue;
diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index a376e2bed..a90515fb2 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -203,10 +203,36 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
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
+		if (work->sess->enc_required &&
+		    command != SMB2_SESSION_SETUP_HE &&
+		    command != SMB2_ECHO_HE) {
+			if (command == SMB2_CANCEL_HE)
+				work->send_no_response = 1;
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
+		/*
+		 * CANCEL must not reach smb2_cancel() unless it passed the
+		 * protection checks: smb2_cancel() does not verify session
+		 * ownership.  Suppress the response instead of producing the
+		 * unsolicited reply the protocol forbids.  ECHO is a
+		 * control request with no payload, so it remains usable as a
+		 * keepalive without a signature.
+		 */
+		if (work->sess->sign && !signed_req &&
+		    command != SMB2_ECHO_HE) {
+			if (command == SMB2_CANCEL_HE)
+				work->send_no_response = 1;
+			conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
+			return SERVER_HANDLER_ABORT;
+		}
 	}
 
 	if (work->sess && signed_req) {
@@ -421,7 +447,7 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		 * that command. The response is still signed afterwards, once
 		 * its NextCommand and padding are final.
 		 */
-		sign_rsp = work->sess &&
+		sign_rsp = work->sess && !work->encrypted &&
 			   (work->sess->sign ||
 			    smb3_11_final_sess_setup_resp(work) ||
 			    conn->ops->is_sign_req(work, command));
diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 44b4f4b27..4fb529600 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -1065,16 +1065,70 @@ static bool smb2_session_expired_cmd_allowed(unsigned int cmd)
 	       cmd == SMB2_LOGOFF_HE || cmd == SMB2_LOCK_HE;
 }
 
+static int smb2_session_state(struct ksmbd_session *sess)
+{
+	/*
+	 * Pairs with smp_store_release() in smb2_sess_setup(): the
+	 * encryption requirement and keys must be visible to a reader
+	 * that observes SMB2_SESSION_VALID.
+	 */
+	return smp_load_acquire(&sess->state);
+}
+
 static bool smb2_session_kerberos_expired(struct ksmbd_session *sess)
 {
-	if (!sess->kerberos_expiry ||
-	    ktime_get_real_seconds() < sess->kerberos_expiry)
+	int state;
+	u64 expiry;
+	bool expired = true;
+
+	/*
+	 * Load the state before the expiry so that a reauthentication that
+	 * clears kerberos_expiry and publishes VALID with release semantics
+	 * is ordered before the expiry read.
+	 */
+	state = smb2_session_state(sess);
+	expiry = READ_ONCE(sess->kerberos_expiry);
+	if (!expiry || ktime_get_real_seconds() < expiry)
 		return false;
 
-	if (cmpxchg(&sess->state, SMB2_SESSION_VALID,
-		    SMB2_SESSION_EXPIRED) == SMB2_SESSION_VALID)
-		ksmbd_counter_inc(KSMBD_COUNTER_SESSION_TIMEOUTS);
-	return true;
+	/*
+	 * A reauthentication of an expired session keeps its old keys while
+	 * IN_PROGRESS; report it as expired so callers keep the old-session
+	 * command rules and error paths instead of dropping the session.
+	 * A new session still being authenticated has no stale ticket.
+	 */
+	if (state == SMB2_SESSION_IN_PROGRESS)
+		return READ_ONCE(sess->reauth);
+
+	if (state != SMB2_SESSION_VALID)
+		return true;
+
+	/*
+	 * Serialize the VALID -> EXPIRED transition with authentication.
+	 * If a reauthentication is running, report the session as expired
+	 * without touching its state: the authentication path owns it and
+	 * will either refresh the ticket or expire it on failure.  Taking
+	 * the mutex also prevents expiring a session after a successful
+	 * reauthentication cleared kerberos_expiry.
+	 */
+	if (!mutex_trylock(&sess->auth_lock))
+		return true;
+
+	state = smb2_session_state(sess);
+	expiry = READ_ONCE(sess->kerberos_expiry);
+	if (state == SMB2_SESSION_IN_PROGRESS) {
+		expired = READ_ONCE(sess->reauth);
+	} else if (state == SMB2_SESSION_VALID) {
+		if (!expiry || ktime_get_real_seconds() < expiry) {
+			expired = false;
+		} else if (cmpxchg(&sess->state, SMB2_SESSION_VALID,
+				   SMB2_SESSION_EXPIRED) ==
+			   SMB2_SESSION_VALID) {
+			ksmbd_counter_inc(KSMBD_COUNTER_SESSION_TIMEOUTS);
+		}
+	}
+	mutex_unlock(&sess->auth_lock);
+	return expired;
 }
 
 /**
@@ -1109,8 +1163,17 @@ int smb2_check_user_session(struct ksmbd_work *work)
 		if (!work->next_smb2_rcv_hdr_off && sess_id)
 			work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
 		if (work->sess) {
+			bool keys_ready;
+			int state = smb2_session_state(work->sess);
+
+			/* Pairs with smp_store_release(&sess->enc, true). */
+			keys_ready = smp_load_acquire(&work->sess->enc);
+			if (READ_ONCE(work->sess->reauth))
+				keys_ready = true;
 			if (!smb2_session_kerberos_expired(work->sess) &&
-			    work->sess->state != SMB2_SESSION_VALID) {
+			    state != SMB2_SESSION_VALID &&
+			    !(state == SMB2_SESSION_IN_PROGRESS &&
+			      keys_ready)) {
 				ksmbd_user_session_put(work->sess);
 				work->sess = NULL;
 			}
@@ -1136,7 +1199,7 @@ int smb2_check_user_session(struct ksmbd_work *work)
 			return -EINVAL;
 		}
 		smb2_session_kerberos_expired(work->sess);
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		if (smb2_session_state(work->sess) != SMB2_SESSION_VALID) {
 			pr_err("compound request on a non-valid session (state %d)\n",
 					work->sess->state);
 			if (smb2_session_kerberos_expired(work->sess) &&
@@ -1151,19 +1214,33 @@ int smb2_check_user_session(struct ksmbd_work *work)
 	/* Check for validity of user session */
 	work->sess = ksmbd_session_lookup_all_states(conn, sess_id);
 	if (work->sess) {
-		if (smb2_session_kerberos_expired(work->sess)) {
+		int state;
+		bool enc_ready, sign_required;
+
+		if (smb2_session_kerberos_expired(work->sess))
 			return smb2_session_expired_cmd_allowed(cmd) ?
 				1 : -EKEYEXPIRED;
-		}
-		if (work->sess->state != SMB2_SESSION_VALID) {
+		state = smb2_session_state(work->sess);
+		if (state != SMB2_SESSION_VALID) {
+			/* Pairs with smp_store_release(&sess->enc, true). */
+			enc_ready = smp_load_acquire(&work->sess->enc);
+			/* Pairs with smp_store_release(&sess->sign, true). */
+			sign_required = smp_load_acquire(&work->sess->sign);
 			/*
 			 * Keep the reference for an encrypted request so the caller can
-			 * return STATUS_USER_SESSION_DELETED encrypted with the old key.
+			 * return the error encrypted with the old key.  During an NTLM
+			 * reauthentication the session is IN_PROGRESS and its old keys
+			 * remain valid.
 			 */
-			if (work->encrypted &&
-			    work->sess->state == SMB2_SESSION_EXPIRED &&
-			    work->sess->enc)
-				return -ENOENT;
+			if (work->encrypted && enc_ready &&
+			    (state == SMB2_SESSION_EXPIRED ||
+			     state == SMB2_SESSION_IN_PROGRESS))
+				return state == SMB2_SESSION_EXPIRED ?
+					-ENOENT : -EKEYEXPIRED;
+			if (state == SMB2_SESSION_IN_PROGRESS &&
+			    sign_required &&
+			    (req_hdr->Flags & SMB2_FLAGS_SIGNED))
+				return -EKEYEXPIRED;
 			ksmbd_user_session_put(work->sess);
 			work->sess = NULL;
 			return -ENOENT;
@@ -2352,10 +2429,18 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	struct ksmbd_session *sess = work->sess;
 	struct ksmbd_user *user;
 	char channel_key[CIFS_KEY_SIZE] = {};
-	char *auth_key = conn->binding ? channel_key : sess->sess_key;
+	char reauth_key[CIFS_KEY_SIZE] = {};
+	char *auth_key;
 	bool binding = conn->binding;
+	bool reauth;
+	bool sign_session;
 	int sz, rc;
 
+	reauth = !binding &&
+		(work->session_setup_reauth ||
+		 sess->state == SMB2_SESSION_VALID);
+	auth_key = binding ? channel_key : (reauth ? reauth_key : sess->sess_key);
+
 	ksmbd_debug(SMB, "authenticate phase\n");
 	if (conn->use_spnego) {
 		unsigned char *spnego_blob;
@@ -2383,9 +2468,12 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		 * Reuse session if anonymous try to connect
 		 * on reauthetication.
 		 */
-		if (conn->binding == false && ksmbd_anonymous_user(user)) {
+		if (conn->binding == false &&
+		    ksmbd_anonymous_user(user) &&
+		    ksmbd_anonymous_user(sess->user)) {
 			ksmbd_free_user(user);
-			return 0;
+			rc = 0;
+			goto out;
 		}
 
 		if (!ksmbd_compare_user(sess->user, user)) {
@@ -2430,6 +2518,24 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 
 	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
+	/*
+	 * A reauthentication keeps the established signing and encryption
+	 * policy and keys.  The new credentials have been verified above;
+	 * do not re-run key derivation.  A Kerberos-expired session also
+	 * clears its stale expiry so the next request does not expire it
+	 * again.
+	 */
+	if (reauth) {
+		if (sess->enc_required)
+			rsp->SessionFlags |= SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
+		if (work->session_setup_reauth ||
+		    (READ_ONCE(sess->kerberos_expiry) &&
+		     ktime_get_real_seconds() >= READ_ONCE(sess->kerberos_expiry)))
+			WRITE_ONCE(sess->kerberos_expiry, 0);
+		rc = 0;
+		goto out;
+	}
+
 	/*
 	 * If session state is SMB2_SESSION_VALID, We can assume
 	 * that it is reauthentication. And the user/password
@@ -2438,27 +2544,28 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	if (sess->state == SMB2_SESSION_VALID) {
 		if (conn->binding)
 			goto binding_session;
-		return 0;
+		rc = 0;
+		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	     (conn->sign || server_conf.enforced_signing)) ||
-	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
-		sess->sign = true;
+	sign_session = (rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
+			(conn->sign || server_conf.enforced_signing)) ||
+		       (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED);
+	if (sign_session)
 		sess->sign_required = true;
-	}
 
 	if (smb3_encryption_negotiated(conn) &&
 			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
-		sess->enc = true;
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
+			sign_session = false;
+		}
 	}
 
 binding_session:
@@ -2477,6 +2584,22 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		}
 	}
 
+	/*
+	 * Publish encryption and signing only after the channel and its
+	 * signing key exist.  A pipelined request keeps an IN_PROGRESS
+	 * session only when sess->enc is set, and must not observe key
+	 * material or channel signing keys that are still being derived.
+	 */
+	if (smb3_encryption_negotiated(conn) &&
+	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+		/* Pairs with smp_load_acquire(&sess->enc). */
+		smp_store_release(&sess->enc, true);
+	}
+	if (sign_session) {
+		/* Pairs with smp_load_acquire() of sess->sign. */
+		smp_store_release(&sess->sign, true);
+	}
+
 	if (!ksmbd_conn_lookup_dialect(conn)) {
 		pr_err("fail to verify the dialect\n");
 		rc = -ENOENT;
@@ -2484,6 +2607,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	}
 	rc = 0;
 out:
+	memzero_explicit(reauth_key, sizeof(reauth_key));
 	if (binding)
 		memzero_explicit(channel_key, sizeof(channel_key));
 	return rc;
@@ -2500,12 +2624,18 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *in_blob, *out_blob;
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char reauth_key[CIFS_KEY_SIZE] = {};
-	char *auth_key = conn->binding ? channel_key :
-		(work->session_setup_reauth ? reauth_key : sess->sess_key);
+	char *auth_key;
 	bool binding = conn->binding;
+	bool reauth;
+	bool sign_session;
 	int in_len, out_len;
 	int retval;
 
+	reauth = !binding &&
+		(work->session_setup_reauth ||
+		 sess->state == SMB2_SESSION_VALID);
+	auth_key = binding ? channel_key : (reauth ? reauth_key : sess->sess_key);
+
 	in_blob = (char *)&req->hdr.ProtocolId +
 		le16_to_cpu(req->SecurityBufferOffset);
 	in_len = le16_to_cpu(req->SecurityBufferLength);
@@ -2528,39 +2658,43 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	rsp->SecurityBufferLength = cpu_to_le16(out_len);
 
 	/*
+	if (reauth && sess->enc_required)
+		rsp->SessionFlags |= SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
+
 	 * If session state is SMB2_SESSION_VALID, We can assume
 	 * that it is reauthentication. And the user/password
 	 * has been verified, so return it here.
 	 */
-	if (sess->state == SMB2_SESSION_VALID && !work->session_setup_reauth) {
+	if (sess->state == SMB2_SESSION_VALID) {
 		if (conn->binding)
 			goto binding_session;
-		return 0;
+		retval = 0;
+		goto out;
 	}
 
 	/*
 	 * Reauthentication verifies the new Kerberos credentials but keeps
 	 * the established SMB session keys.
 	 */
-	if (work->session_setup_reauth) {
+	if (reauth) {
 		retval = 0;
 		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	    (conn->sign || server_conf.enforced_signing)) ||
-	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
-		sess->sign = true;
+	sign_session = (rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
+			(conn->sign || server_conf.enforced_signing)) ||
+		       (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED);
+	if (sign_session)
 		sess->sign_required = true;
-	}
 
 	if (smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
-		sess->enc = true;
-		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
+		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION) {
 			rsp->SessionFlags = SMB2_SESSION_FLAG_ENCRYPT_DATA_LE;
-		sess->sign = false;
+			sess->enc_required = true;
+			sign_session = false;
+		}
 	}
 
 binding_session:
@@ -2579,6 +2713,20 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		}
 	}
 
+	/*
+	 * Publish encryption and signing only after the channel and its
+	 * signing key exist.
+	 */
+	if (smb3_encryption_negotiated(conn) &&
+	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+		/* Pairs with smp_load_acquire(&sess->enc). */
+		smp_store_release(&sess->enc, true);
+	}
+	if (sign_session) {
+		/* Pairs with smp_load_acquire() of sess->sign. */
+		smp_store_release(&sess->sign, true);
+	}
+
 	if (!ksmbd_conn_lookup_dialect(conn)) {
 		pr_err("fail to verify the dialect\n");
 		retval = -ENOENT;
@@ -2639,7 +2787,7 @@ static bool smb2_sess_needs_protection(struct ksmbd_session *sess)
 		return true;
 	if (!sess->enc)
 		return false;
-	return sess->sign_required ||
+	return sess->sign_required || sess->enc_required ||
 	       (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION);
 }
 
@@ -2666,6 +2814,10 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	struct ksmbd_session *sess = NULL;
 	struct ksmbd_session *prev_sess = work->sess;
 	bool installed = false;
+	bool starting_reauth = false;
+	bool auth_locked = false;
+	bool initial_setup = false;
+	bool valid_reauth = false;
 	struct negotiate_message *negblob;
 	unsigned int negblob_len, negblob_off;
 	u64 previous_session_id = 0;
@@ -2674,6 +2826,13 @@ int smb2_sess_setup(struct ksmbd_work *work)
 
 	ksmbd_debug(SMB, "Received smb2 session setup request\n");
 
+	/*
+	 * A previous command in a compound may have left this set.  It
+	 * belongs to one SESSION_SETUP request; derive it again for this
+	 * request from the session state below.
+	 */
+	work->session_setup_reauth = false;
+
 	if (!ksmbd_conn_need_setup(conn) && !ksmbd_conn_good(conn)) {
 		work->send_no_response = 1;
 		return rc;
@@ -2830,6 +2989,8 @@ int smb2_sess_setup(struct ksmbd_work *work)
 		rc = -EACCES;
 		goto out_err;
 	} else {
+		int state;
+
 		sess = ksmbd_session_lookup(conn,
 					    le64_to_cpu(req->hdr.SessionId));
 		if (!sess) {
@@ -2844,14 +3005,35 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			goto out_err;
 		}
 
-		if (sess->state == SMB2_SESSION_EXPIRED) {
-			if (sess->kerberos_expiry &&
-			    ktime_get_real_seconds() >= sess->kerberos_expiry) {
+		state = smb2_session_state(sess);
+		if (state == SMB2_SESSION_EXPIRED) {
+			if (READ_ONCE(sess->kerberos_expiry) &&
+			    ktime_get_real_seconds() >= READ_ONCE(sess->kerberos_expiry)) {
 				work->session_setup_reauth = true;
+				starting_reauth = true;
 			} else {
 				rc = -EFAULT;
 				goto out_err;
 			}
+		} else if (state == SMB2_SESSION_IN_PROGRESS) {
+			if (READ_ONCE(sess->reauth)) {
+				work->session_setup_reauth = true;
+			} else if (sess->user) {
+				/*
+				 * Another request already authenticated this
+				 * new session and is about to publish it
+				 * VALID.  Do not run a second authentication
+				 * or let out_err() unregister that session.
+				 */
+				rc = -EACCES;
+				ksmbd_user_session_put(sess);
+				sess = NULL;
+				goto out_err;
+			} else {
+				initial_setup = true;
+			}
+		} else if (state == SMB2_SESSION_VALID) {
+			valid_reauth = true;
 		}
 
 		if (ksmbd_conn_need_reconnect(conn)) {
@@ -2888,14 +3070,52 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			goto out_err;
 		}
 
-		if (work->session_setup_reauth)
-			WRITE_ONCE(sess->state, SMB2_SESSION_IN_PROGRESS);
+		/*
+		 * A reauthentication must not travel in plaintext once the
+		 * session requires encryption.  Check before changing the
+		 * session state or installing it into the work: rejecting a
+		 * request after that would make out_err() unregister a live
+		 * session.  smb2_sess_encrypted_req() also verifies that the
+		 * transform belongs to this session, so a related compound
+		 * cannot borrow another session's encryption.
+		 */
+		if (sess->enc_required &&
+		    !smb2_sess_encrypted_req(work, sess)) {
+			rc = -EKEYREJECTED;
+			ksmbd_user_session_put(sess);
+			sess = NULL;
+			goto out_err;
+		}
 
 		conn->binding = false;
 	}
 	work->sess = sess;
 	installed = true;
 
+	mutex_lock(&sess->auth_lock);
+	auth_locked = true;
+	if ((starting_reauth &&
+	     (READ_ONCE(sess->state) != SMB2_SESSION_EXPIRED ||
+	      cmpxchg(&sess->reauth, false, true))) ||
+	    (work->session_setup_reauth && !starting_reauth &&
+	     !(READ_ONCE(sess->state) == SMB2_SESSION_IN_PROGRESS &&
+	       READ_ONCE(sess->reauth))) ||
+	    (initial_setup &&
+	     (READ_ONCE(sess->state) != SMB2_SESSION_IN_PROGRESS ||
+	      sess->user)) ||
+	    (valid_reauth &&
+	     READ_ONCE(sess->state) != SMB2_SESSION_VALID)) {
+		mutex_unlock(&sess->auth_lock);
+		auth_locked = false;
+		work->sess = NULL;
+		ksmbd_user_session_put(sess);
+		sess = NULL;
+		rc = -EACCES;
+		goto out_err;
+	}
+	if (work->session_setup_reauth)
+		WRITE_ONCE(sess->state, SMB2_SESSION_IN_PROGRESS);
+
 	negblob_off = le16_to_cpu(req->SecurityBufferOffset);
 	negblob_len = le16_to_cpu(req->SecurityBufferLength);
 	if (negblob_off < offsetof(struct smb2_sess_setup_req, Buffer)) {
@@ -3008,11 +3228,19 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	if (rc < 0) {
 		bool setup_in_progress = sess &&
 			READ_ONCE(sess->state) == SMB2_SESSION_IN_PROGRESS &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING);
+			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING) &&
+			!work->session_setup_reauth;
 
 		/* Authentication errors must not leave the new session published. */
-		if (setup_in_progress)
+		if (setup_in_progress) {
+			/*
+			 * Let a concurrent setup waiting on auth_lock observe
+			 * that this session failed instead of authenticating
+			 * an unregistered session.
+			 */
+			WRITE_ONCE(sess->state, SMB2_SESSION_EXPIRED);
 			ksmbd_session_unregister(conn, sess);
+		}
 
 		if (sess && conn->dialect == SMB311_PROT_ID &&
 		    (req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
@@ -3034,6 +3262,8 @@ int smb2_sess_setup(struct ksmbd_work *work)
 		if (sess) {
 			bool try_delay = false;
 
+			if (!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING))
+				WRITE_ONCE(sess->reauth, false);
 			/*
 			 * To avoid dictionary attacks (repeated session setups rapidly sent) to
 			 * connect to server, ksmbd make a delay of a 5 seconds on session setup
@@ -3050,14 +3280,18 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			if (!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING) &&
 			    !setup_in_progress) {
 				sess->last_active = jiffies;
-				sess->kerberos_expiry = 0;
-				sess->state = SMB2_SESSION_EXPIRED;
+				WRITE_ONCE(sess->kerberos_expiry, 0);
+				WRITE_ONCE(sess->state, SMB2_SESSION_EXPIRED);
 			}
 			/*
 			 * Keep the binding session reference until the response is
 			 * signed and sent.  Error responses for a signed binding
 			 * request are signed with the existing session signing key.
 			 */
+			if (auth_locked) {
+				mutex_unlock(&sess->auth_lock);
+				auth_locked = false;
+			}
 			if (!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING) ||
 			    work->sess != sess) {
 				ksmbd_user_session_put(sess);
@@ -3084,6 +3318,13 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			rsp->hdr.Status = STATUS_INSUFFICIENT_RESOURCES;
 	}
 
+	if (authenticated && work->session_setup_reauth)
+		WRITE_ONCE(sess->reauth, false);
+	if (auth_locked) {
+		mutex_unlock(&sess->auth_lock);
+		auth_locked = false;
+	}
+
 	if (authenticated) {
 		/*
 		 * Draining the previous session drops srv_mutex. Finish using the
@@ -3094,12 +3335,16 @@ int smb2_sess_setup(struct ksmbd_work *work)
 			destroy_previous_session(conn, sess->user, previous_session_id);
 		if (!ksmbd_conn_need_reconnect(conn)) {
 			ksmbd_conn_set_good(conn);
+			WRITE_ONCE(sess->reauth, false);
 			/*
 			 * The session's keys are generated by now. Pairs with
 			 * smp_load_acquire() where a binding request is
 			 * verified with them.
 			 */
 			smp_store_release(&sess->state, SMB2_SESSION_VALID);
+		} else {
+			WRITE_ONCE(sess->reauth, false);
+			WRITE_ONCE(sess->state, SMB2_SESSION_EXPIRED);
 		}
 	}
 
@@ -3471,7 +3716,7 @@ int smb2_session_logoff(struct ksmbd_work *work)
 	}
 
 	down_write(&conn->session_lock);
-	sess->kerberos_expiry = 0;
+	WRITE_ONCE(sess->kerberos_expiry, 0);
 	sess->state = SMB2_SESSION_EXPIRED;
 	up_write(&conn->session_lock);
 
-- 
2.98.0

