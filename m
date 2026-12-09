Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782381;
	b=YIf5m0n3dDkqqVtkn827NNYxHXYT6l32jzpybkgHUVQ/Dn7cQwnVsYS4r8Df4IIcKXwY
	 BM7wa8RXpMqYTAKcH+KZlV1Pd45e/Ggj9vV+uZQWAjPNqWopatAFLmvsaMPwivzFqGR37
	 lhRICKCa5ICqkxoT8jr0mWw/XgRuKahYqLDhLv0me/XY7nNzA8TeDXu3bj2F31k9xoxWY
	 wzWdd03HZdk2y0siTOOqOWc7DBjJby61VJw9xVjjfbH6W/E4N9qQ4kg0HvdrGgmDsSI0O
	 4jA6etL/f9VOgJhJoJ/vWNHHZtJUplQ8tCmpsuFoqBUSI9Ld1ejMImbhVJvM4jsAVrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gIfEEeiFj3vi61iVY1mKanucu4xi60bn5CyORIDsf8c=;
	b=3NmXSgySw3yPOtGEw9OeA+fNXAAlSG1e47iqjAkpHomTkzrXup5yr+zM4CA7unW5jNz7
	 wePrDdqk1L2Hz15jxr23PoV8S503fcDfTsLEXE+G6Uy7YCam4bcRPLcqpziVc0PWjU/lF
	 SeW9APLP6hxvM2jb6HrSui7Danp2w820o70cSjPPkXB2op3xO0J1kTo4lAG12poTnAiyO
	 ZCb39EYdvnbUqjc6PrydH9fBiW+Srhx4HRI81Ry57LLh4SZXtzU4oLDYswmqtR+VYxsYX
	 IfGNO+5jBmgonR1UvpEGZvyUp0oW/0iDtvIblQbw/O+zJpKPMLRZCESyKjrycLY6tmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Os1PGtw4;
	arc=none smtp.remote-ip=74.125.227.200
Received: from mail-pi2-f8.google.com (mail-pi2-f8.google.com [74.125.227.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DBFA606A32D
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 02:13:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DBFA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Os1PGtw4
Received: by mail-pi2-f8.google.com with SMTP id 41be03b00d2f7-ce15b1436b3so55575a12.1
        for <linux-cifs@vger.kernel.org>; Tue, 08 Dec 2026 18:13:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796782380; x=1797387180; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gIfEEeiFj3vi61iVY1mKanucu4xi60bn5CyORIDsf8c=;
        b=Os1PGtw4jXq5GZc4I1A2s5BFiJb9UbcVfcnhhWBbIgIYV6Jk+bHIeFi5mOC5nA5Gxm
         UZA8BscnLFi04fjrkPW2Zzj3r2rMbEDVsIe7H4CRQXS+G5WrZjO7rZgABDIeF7JlF0Wv
         HMAx+kljQvIYzMZ+3/i2BxBTkvRZQ0cd282VjrSY39OLHm9ZMrzz7yLewKbNjOIuXdhV
         F7RmSrtqaPY2SZdvsQZ9Nn2qrGE4NyUNQ35Rpjo7mHR+vBdz/aH9D2m1mOAYTDoZNpeL
         lN5X7cpqhX0eiFrfNVg5ph6/RhQkG4coZ5n7EaZtQHjZd8k/qq3c6GFd3/O5iLjAvd9r
         azWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796782380; x=1797387180;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gIfEEeiFj3vi61iVY1mKanucu4xi60bn5CyORIDsf8c=;
        b=QhSoPFP/hfx4DPkRmYH+/2rd+WcaDkjzgp01W/kFWUqn4cMednwxkwn1vJhivmgijN
         nUdbVupI0BvQIuT5pHZ1cxxJQSLKOqDHEPD/Xxs80TpgtcT0gyqYlTlY8VmTaBI5cxEe
         2Vj70a1xEmH7btPFwohLSDczcn3YReobAwtbA/Wl4CtN4q/qx/4wfxbRmIdFkiRBUvNn
         9LRDeHs1ADHdE6wCKcll7b4AoZSSh+key6wWK7vHjmFdH0f1WRwc5VFz57qXBH5Ylx4f
         5c0+vpdFik2w6rv/Zwx+QDLuz8jcwgTFqRvCdAhSOdiK6EZ8DFw2hracuPah8yqf5QNl
         daNA==
X-Forwarded-Encrypted: i=1; AL+hErHQXJr+aBB7HWqQwn1PrTOJO2gMKLfbAVgfbDOvhEZNHN5cJD26H2j7UdiMVirZFKKZz7UBvMrihXPa@vger.kernel.org
X-Gm-Message-State: APuU4Z8pV3p0K6CknccB61ZaACXKwhIXlmt6esJugzhvzapagKi6q1vN
	VsCKfMlkwQTcHQMo9tZlEbAeKbp5oL7h7gPj6T33cfS2PuopxaSKyxC+
X-Gm-Gg: AZFdTZcw36Jz635bFcsXYF02flch/iwUDFgSGbdVsOxQCcnWk4fQnYXpLoF/gCggQsE
	GMDRgabwj4cnQqNMYFEgW6j6fvjlLxIBCcqAx0/fbttkIHDCgRnHlwqP9Q/ACABDsyWW3FsXrSB
	xKUgS+RPnwKc0mD8aVVJ8N2eXFE1lGd8UuEgyD76mZurQfiWxkaB+CaxrEb7HtIAh6EJz1Q0R3w
	scJlljSSY7MjReClhDopAW/u0lU4gHEgJob/dTmoTtsmjcixb0knkBfhb6nrIQrchpK3CbLR1F4
	H+LceZbDnjEmh7VQTN6x5QAfs5x5L0E6paGEMoB28KGzPcM9916C5w9IGs2yhcoJGOxSS52Qrgq
	eELNZVAmvnW8ZaUS3hO2CIoW8Nh4ew7VYIipl0hoxCuBkXxEX7y3hcNGCXMd7ryrhdgsTdlTqjG
	HXLo+9Z9HaPJJiGDmynarRy3J1gncZD84H/viUQ0R+WJvGB6l/QEe2TjWsXjq6hoTUbz2iPvOh6
	qnVOYlSG4zo1ZUjRHf4A3RwP1YFFS9bIWfL88sCfzs3qApsfE+IckjCLrU8GLcbX/IA2tJh1aVK
	VOBSSmUl+ccBdgSDnGAHoCnAwzF7H8msjG5ynnQ=
X-Received: by 2002:a05:6372:45b3:b0:3e2:5d77:4bf3 with SMTP id adf61e73a8af0-41c53bdb8e0mr1677603637.0.1796782380554;
        Tue, 08 Dec 2026 18:13:00 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.72])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce174719609sm436646a12.16.2026.12.08.18.12.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 18:13:00 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Steve French <stfrench@microsoft.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Stefan Metzmacher <metze@samba.org>,
	ChenXiaoSong <chenxiaosong@kylinos.cn>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 3/4] ksmbd: do not derive encryption keys for guest sessions
Date: Wed,  9 Dec 2026 10:12:31 +0800
Message-ID: <20261209021232.197402-4-nanx95726@gmail.com>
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

A guest session has no session key: ntlm_authenticate() skips the
credential exchange for user_guest(), leaving sess->sess_key zeroed.
The session setup path nevertheless derived SMB3 encryption and
decryption keys from that all-zero key and advertised
SMB2_SESSION_FLAG_ENCRYPT_DATA when the global flag was set.

The derived key is computable by anyone who observed the negotiate
messages (the preauth hash) and the session id in the transform header,
so "encrypted" guest traffic was not confidential.  It also does not
match the key a real client derives, which breaks interoperable
use of encryption with guest access.

Only derive encryption keys for non-guest sessions, as MS-SMB2
3.3.5.5.3 requires.  Do not set the signing requirement for guest
sessions either, since they cannot sign, and refuse guest sessions
outright when encryption is mandatory instead of silently downgrading
them.  A share with encrypt-data now requires a session that actually
has encryption keys.

Signed-off-by: Hang Nan <nanx95726@gmail.com>
---
 fs/smb/server/smb2pdu.c | 47 ++++++++++++++++++++++++++++++++---------
 1 file changed, 37 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 6a2bd76b6..0640e0897 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2354,6 +2354,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 	char channel_key[CIFS_KEY_SIZE] = {};
 	char *auth_key = conn->binding ? channel_key : sess->sess_key;
 	bool binding = conn->binding;
+	bool guest;
 	int sz, rc;
 
 	ksmbd_debug(SMB, "authenticate phase\n");
@@ -2428,6 +2429,18 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		}
 	}
 
+	/*
+	 * Guest and anonymous sessions have no session key, so they can
+	 * neither sign nor encrypt.  Refuse them when encryption is
+	 * mandatory instead of silently downgrading the session.
+	 */
+	guest = (rsp->SessionFlags == SMB2_SESSION_FLAG_IS_GUEST_LE) ||
+		ksmbd_anonymous_user(sess->user);
+	if (guest && (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)) {
+		rc = -EKEYREJECTED;
+		goto out;
+	}
+
 	*previous_session_id = le64_to_cpu(req->PreviousSessionId);
 
 	/*
@@ -2441,14 +2454,15 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		return 0;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	     (conn->sign || server_conf.enforced_signing)) ||
-	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
+	if (!guest &&
+	    ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
+	      (conn->sign || server_conf.enforced_signing)) ||
+	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
 		sess->sign = true;
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
+	if (!guest && smb3_encryption_negotiated(conn) &&
 			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
@@ -2505,6 +2519,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 	char *auth_key = conn->binding ? channel_key :
 		(work->session_setup_reauth ? reauth_key : sess->sess_key);
 	bool binding = conn->binding;
+	bool guest;
 	int in_len, out_len;
 	int retval;
 
@@ -2529,6 +2544,17 @@ static int krb5_authenticate(struct ksmbd_work *work,
 
 	rsp->SecurityBufferLength = cpu_to_le16(out_len);
 
+	/*
+	 * Guest and anonymous sessions have no session key, so they can
+	 * neither sign nor encrypt.  Refuse them when encryption is
+	 * mandatory instead of silently downgrading the session.
+	 */
+	guest = user_guest(sess->user) || ksmbd_anonymous_user(sess->user);
+	if (guest && (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)) {
+		retval = -EKEYREJECTED;
+		goto out;
+	}
+
 	/*
 	 * If session state is SMB2_SESSION_VALID, We can assume
 	 * that it is reauthentication. And the user/password
@@ -2549,14 +2575,15 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		goto out;
 	}
 
-	if ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
-	    (conn->sign || server_conf.enforced_signing)) ||
-	    (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED)) {
+	if (!guest &&
+	    ((rsp->SessionFlags != SMB2_SESSION_FLAG_IS_GUEST_LE &&
+	      (conn->sign || server_conf.enforced_signing)) ||
+	     (req->SecurityMode & SMB2_NEGOTIATE_SIGNING_REQUIRED))) {
 		sess->sign = true;
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
+	if (!guest && smb3_encryption_negotiated(conn) &&
 	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
@@ -3187,9 +3214,9 @@ int smb2_tree_connect(struct ksmbd_work *work)
 		rsp->hdr.Id.SyncId.TreeId = cpu_to_le32(status.tree_conn->id);
 		share = status.tree_conn->share_conf;
 
-		/* A share that requires encryption needs a negotiated SMB3 cipher. */
+		/* A share that requires encryption needs a session that can encrypt. */
 		if (test_share_config_flag(share, KSMBD_SHARE_FLAG_ENCRYPT_DATA) &&
-		    !smb3_encryption_negotiated(conn)) {
+		    (!smb3_encryption_negotiated(conn) || !sess->enc)) {
 			ksmbd_tree_conn_disconnect(sess, status.tree_conn);
 			status.tree_conn = NULL;
 			share = NULL;
-- 
2.56.1

