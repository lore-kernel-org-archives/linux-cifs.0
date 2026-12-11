Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796977261;
	b=1Rsqlnc+uD8Wj2oN4XNuwgwc4hYZMut2Fu9Z5fS5uvXnOBUwxW0NZalJ4Xk2AQAaxIqX
	 kSvZB3XH1rZxErr19uZZYxiRkl43TIaBsoXdILoVIU3k0BFRFgVIHFl6u+z09sXBDs7vl
	 3TyvoScLbu5/GpvyrR7A3dn5OPa5Sf9/QjBfHGf0921Dvah2SHgRfXzexe5lz7QBWVee2
	 bjnVyCj2hts2hKF3Itzk4EuCf8FXRTPmDp/UeBhb9YqW7VnKsYcHF6rcgj5+QvsqyR7Nx
	 bR0rmQOo6mt9Ua1rPIPukvn35gbTtfTVZxlOOxMZVEsawlxs8N4JvguB9O3S8B9ZZ6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8D118/CcVW8G4pXDqtziCZxosOcoQ4qnaN7m8dd0yC4=;
	b=YZegf+J5/GZ1vkVb/ZYVlcbQNiQaPptZb/yJXArQxskawimyUqKrJYiBVrTGXAH7G047
	 RiBckcAHPnW2oPI26iA+xWJGI5kd4WvNW43BTgDTvSPUTY83bpSBehnl+nlQSpDATTgw4
	 com2bBxTgGAOxtuvRMi4vrueB8i5IIOTPKZr63XmRPgt0LhsESdNKpFLf0EaWwCFxEUlE
	 jZyNE2jrSx77yqCn5u2n3O/TAup7KhxyLkokrbRKmWmYv9KdY2dvu72fzaqRRnxqPLK0/
	 Yk5k+2sZhOWOr/yNdEL9IpSMxmWJGXp1lePjM4MiCi/jXQq3oRp+2YrXTv0laosWZ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=dAg7bUuU;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D857606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D857606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=dAg7bUuU
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so480812f8f.1
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 00:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796977260; x=1797582060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8D118/CcVW8G4pXDqtziCZxosOcoQ4qnaN7m8dd0yC4=;
        b=dAg7bUuUMO9g1saDO1RgkJmfxwj95ZMcApLlYHY4GRCl1YwyjKSJh24GR/aE1Eveuy
         zr8Bz96AAUQ/24hAtmk+1uyPblTf/1HeXcuu19+3hlVTcGk1OLrUdUq8qPaI7SqX/xlv
         XjS7lPufPKLdbn6Jgj1A2T3SmVpGmKb22mUBvbfstnZQsotbGcZ1XBGY0jyU2QlhFgIA
         jA6FgtZLjehqVXRPMgXw74No9onzqL34wFkRMMw43fafIIOReYuErdwafReiDSpMynpi
         hTui41aZKIGcENaiCIvzgVhAzyHQkyQlQ5xqvaOKBQ4meBmrx6Xu9Wo4aKC78Ekn1viG
         66mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977260; x=1797582060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8D118/CcVW8G4pXDqtziCZxosOcoQ4qnaN7m8dd0yC4=;
        b=w1Z6TcD1IOtpk3rjtAkIaB1B9T9rFmoaRJHYfpFb9hnNR0EBa8jllveco78iVI/LE/
         CKc7OIJkC6dtxLb8SOFw7BkTjfGTUdfLgHPn4VVOKvc2C71vZ4jcIXe13X+dY79duEYC
         RU3/WVr6ykwn1Bx+UrxZqw45q87B2rDSuk3QWqwtcgLSwQyz8cg2SVTF5rcWi4Y8fmD3
         hHpPrNnL9F7AU0LPTkeTyd+WeJ8m/e29tUvtv0sZhdMEYeW7BGuiPAUGmZyzn5vDhUm4
         aGhqsfMYGVCovPOPYeWegh5MhoHH8GlG4Ojog1zN2P29PWQ3+CLDBgPp5t3laMqvJgmL
         IE2g==
X-Forwarded-Encrypted: i=1; AL+hErF0pCdFdb2t/gSC7TrhtOBaq9ToRL+P2pylKWBH8ewUdvr0nIHMsVw+6cY8qdpWa38wGEtlDJO0FSVU@vger.kernel.org
X-Gm-Message-State: AB4q+uFees5REBI5todOxF6BULFwg191L2tNCvtO6vAFmT21X0SE/ERT
	LsygfqDJ1h9EaYR+E3+ZtCLmG3XKcY9MVbWWNbvb4ftER5ct/0N5sCBFu0l6y84c099H
X-Gm-Gg: AZFdTZcKpqfmh4mtKuhwWAhHXl5Txyx6O18nFGO7D5oQ7zUXsVdcRUYr1WMEsHVsH47
	VKD2tScNJmie50fk+7/WhIj8l3bZ3uyKJKUy4qJFOsZpsxo6cnT3XQrcAluLRHAXnOrqx2prjAK
	XNuFWDp22v21Ma1ajnO5dZNG+/d2CYB2tmCuFhdK8rT5Q9R3OWwPCEVk0acIqHaqTIDYnhyTaOj
	5DDARXzBtfu0mCc8suRGYGbf3dB0BbcDA5G2V6Q3voBpIcvoDtNkC2pjMFBJAG0MPUlAheBPGBE
	dBCA2WvA03QVOA5X1E6qDIQH0wNCdpB6ZQWpJ70yL8WLk0ZWJ/GeaJ/XxQCnfiGeqzmNIUsOuxV
	fILnTGOXmnr+pwT6skK0CKSC5lAw6ii8T0H3r42ZLTwXuv2DN4nIVDLwCDNlPL42FvtwI4l/DsC
	Nr1y5ag0LeE89mM23FOfBepvPKcnwyrcdVtobMZ908/L3iZ7g48risdRItI8cUjliFa/MOAxOWN
	ae9DC6L1ZJF8pxTzkF7gq6CUy4Fb2jxERyvPZvxdT4lfG6b3O0Fw4+NNXm+/tboR3Z5qx7xKnVs
	63Ci/7vz5/sKQa0ZJ6yO4Vxm5I4R2FcKTm+zusXBsr3Q4y21SkIAn/tP+w+h1Dzzq67zxyZfYD9
	l/ApV3z8ABgTt+Q==
X-Received: by 2002:a05:6000:4508:b0:4a6:67e2:5c6d with SMTP id ffacd0b85a97d-4e33d82bc82mr1994924f8f.13.1796977260053;
        Fri, 11 Dec 2026 00:21:00 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e34243ce3esm5301578f8f.39.2026.12.11.00.20.59
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 00:20:59 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v8 7/7] ksmbd: reject plaintext requests on sessions that must be encrypted
Date: Fri, 11 Dec 2026 09:20:52 +0100
Message-ID: <795f249d31b605409ee4fc8811e80f3c64b7db0a.1796976892.git.research@rootsys.at>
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
index 4c79daae0dd0..ae2c61684a35 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -284,6 +284,18 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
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
@@ -410,7 +422,31 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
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
index 0741d54e0816..50e301282f17 100644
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

