Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804857;
	b=vKlpDX/OWyxOXFNY+NIcHI7E0CQAVeXpUI7iabQ6kXmPBdWci4BsxUtJD9hkklzQLgkl
	 0Q1UNOL7fMCaX1R/mJ8tDAjUJfyZds9E2lcFla9BUCk+3j0Z7WauyYh+u3igqcgRSWMK4
	 pmszQl+MY+UYwkfv6v8WcNFfHcHmKflqnqHazbCWbZGCtCEexjI8M2WKckOcpHS1GoQ8Q
	 h2UyJu5eyjgYEJw0aceVsqEwLg3/JixUPBtgaRHpPRP5y2pC9dgPj4XCk7QcbWSFberzg
	 l+BIHKykt2ZMWyizouIIY+atfiO1CTmilNddAeH8x+0lyfxQDCMIRkfXGFnZ2OFIYFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KnyU86RZ2CnL3gqMMZqo3Y/KKAOfDUyIX2L0AsNq7Ts=;
	b=xEu2APgdUbTQRV02nMAa4qVqkLR8qR0oeqmYAkvM17JTverJk+9StkwhYtEoygRvkyAO
	 YVAmAO9ZERDqcDJe9IqnlmAxQroCCpzrq5OqjiH/7AsR4zL8LrfbqDbQ5adYZYBB6zGc4
	 1vuDrHLA0FYuNCYuPROOLXZNQyAHcdqWuh4Llf7jxY39uEs87yONjRAVf2IFtoDLZ1Xk0
	 rXthAj4RpjgOX4IXWJbRyHoU/CZivBDryYO9Pcu4Jm6mLXwV1lZwuT4/zRvcKw3iK2pyC
	 WM6SrRO/SdXa2PEqEDUvQGnhDJbe4eDQcBOmn8/vwvFL0ognl987YzBDo/j0YW93unw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=uEVIspo2;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC6A9606A339
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 08:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC6A9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=uEVIspo2
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-491846221ffso628998f8f.3
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 00:27:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796804855; x=1797409655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KnyU86RZ2CnL3gqMMZqo3Y/KKAOfDUyIX2L0AsNq7Ts=;
        b=uEVIspo2bPMkDvmM9W9uDPflNrgCXRA479HvBZKv69hx9bxZiVQvJ9R3zb+Yt0uzVT
         rbEs6bKaz0dfc9bojWFnf9AB6elhYN3Ge5xSqZKtEqaE7dka886lQHYIr+A1+hFg/0Gy
         tTOwd0uBoRY10o8w5HgoYrQUmDZW4bIYdrFhUFB2KIByYho3gTkXLKJkJ/aKqd+hNl3F
         1gnqoxSu81piRYWTTZFbO/b9H0T1rr0rfVsv57MSE00NUtY+7a5ekDjPNRiGLTKwHGrM
         qxDdu+Fe0ETzLcb+PAvMw7Oo3smfuZReozz9QRVmfiFZkQ3Wm+DmY/YAd4y/Z+mR0l+9
         pKUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804855; x=1797409655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KnyU86RZ2CnL3gqMMZqo3Y/KKAOfDUyIX2L0AsNq7Ts=;
        b=IObK5k1569w7OvFPYkEo6OwUGYgTt1hVmrHS5NXhPGIlM7ZGSUKjRALQ7SHVB69aH7
         fSLLDZva7XHEuFxfDhhi4QHhy7eupP63TNspLmkm+toyHDPhDamxlG9IwzOh69gTwhva
         yOJGXlAYA2Ue5FgTM+iB0B88dWkl6xwALYIGx+rTR9fOhaNOCxT4ax1owgyyUK5aby5p
         oTYXuwnWpnJZd7c+UrQRhDgngOsgulD3fQdI4RSpk3sTXaZTpnumFOXGHcOQrjMPciP4
         oDDFdUf8f98PWM5tJ2lOfv58VGUpxus5e+ZkEcBbbqYFHx3oXqWRtTyQt3m6sMLm0gJq
         eJuA==
X-Forwarded-Encrypted: i=1; AL+hErG67r88qTM9z+ddtPhxyzeysxeth4xC3HHwm7BS0gMj/qpxuQiJR+JAts95UOTGWfWZbe59Ex7t3GCn@vger.kernel.org
X-Gm-Message-State: AB4q+uEppOk4LzpmHx8hW6efKfOAcxcyAyx6XUyWkjUBFvh9aC93cN/q
	tI8vLYtAfXz2F2Rop3QcgrXWbYBFDm5bg566u5F0GhlfwTy3v1axWL5C4uYNU1yE67v7
X-Gm-Gg: AZFdTZfgthIdYjYQNQpoxFAqqTTPx8tw87P1v9gs7comqE12xyk4V0+4d/cZfvfwG22
	+wNFyhfmAh3weryiBbaWU0QQnshqONOsoKGlurlhAMOYcunXoYJM2DgAf/1wWenhGQCrRNakLD0
	VS3l8YW2gQc41vPi+lSym5MciaAsIz3D9krsLHLR0OO2A1aj1tWbq+yI7ZfoWl9s3yaedecqjc1
	zwZ6WHJ0nIN/9mNjSMQd/z/cRLsiHYqhX758GmD9L2nxAHbbGtoC6KdgwsLWdDlmUDY6eZzPW5c
	TdVrvqQBNyCDX/TNn/CMsyEcy+gkDkQpMPokduA/KwJLG54CUKVsT6e6aQnTkmslRTXfFlwoQWL
	gHaicu0Of5YznwLihrUeSfplXIzdU2FyjbICO2ogjd6+ebfxOQyIlZpVQSCTYnThnuhP3dwSloe
	LLC+bxsqMCeXy1j48K1dL8919pIo0f5Nid308pF7iCkj1DuETLFm6VzJhWo2JItO7Hj/5+wMFRy
	SN7dFavjYjKhW9fp2Q77GXKLgdI69okTBGYEm3bgkQZRJaI3y+y1/FtDi1v9zLZcZvQfDKEnm2U
	PNQQsrONjoyjFz83Ubj7C5d/jC04V6KuI6IR5wrAzlIA2TD9cxjYkO3I0lOojr9WI0ugMYlxpte
	rCYMp5Z4MaOKPxA==
X-Received: by 2002:a05:6000:2c13:b0:493:d5f0:4e68 with SMTP id ffacd0b85a97d-4e04c20ac0cmr3363959f8f.36.1796804855208;
        Wed, 09 Dec 2026 00:27:35 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4416037f8f.21.2026.12.09.00.27.34
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:27:34 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v4 5/7] ksmbd: refuse a binding request without a SessionId
Date: Wed,  9 Dec 2026 09:27:27 +0100
Message-ID: <8a76aff57afa1a5ee474d063e7a43f21c28656ae.1796796235.git.research@rootsys.at>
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

smb2_sess_setup() handles a SESSION_SETUP with SessionId 0 as the start
of a new session and clears conn->binding, whatever its Flags say. The
authentication paths, though, decide whether to derive encryption keys
from the request's SMB2_SESSION_REQ_FLAG_BINDING bit. A request with
SessionId 0 and that bit set therefore sets up a new session without
encryption keys: sess->enc stays false, and with "smb3 encryption =
mandatory" the response does not carry SMB2_SESSION_FLAG_ENCRYPT_DATA.
A client, or an attacker relaying a client's NTLM authentication, gets
a plaintext session from a server that requires encryption.

A binding request always names the session it binds to (MS-SMB2
3.2.4.2.3, 3.3.5.5). Fail one without a SessionId with
STATUS_INVALID_PARAMETER, as Samba does, and use conn->binding in
ntlm_authenticate() and krb5_authenticate(), which is what the rest of
both functions already looks at. A request with a SessionId and the
bit set either binds, with conn->binding set, or is refused before it
reaches them, with multichannel off too, by the binding checks in
smb2_sess_setup(); for those the switch changes nothing.

Found with AI-assisted code review and testing.

Fixes: f5a544e3bab7 ("ksmbd: add support for SMB3 multichannel")
Cc: stable@vger.kernel.org
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/smb2pdu.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 14cf17385afd..7f3997e61e52 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2455,8 +2455,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2561,8 +2560,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2695,6 +2693,15 @@ int smb2_sess_setup(struct ksmbd_work *work)
 	rsp->SecurityBufferLength = 0;
 
 	ksmbd_conn_lock(conn);
+	/*
+	 * A binding request names the session it binds to. Without one, the
+	 * request would set up a new session as if it were binding, skipping
+	 * the encryption setup.
+	 */
+	if (!req->hdr.SessionId && req->Flags & SMB2_SESSION_REQ_FLAG_BINDING) {
+		rc = -EINVAL;
+		goto out_err;
+	}
 	if (!req->hdr.SessionId) {
 		/* Bound abandoned SessionId-zero authentication exchanges. */
 		if (ksmbd_too_many_session_setups(conn)) {
-- 
2.43.0

