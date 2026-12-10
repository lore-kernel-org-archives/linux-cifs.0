Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796885889;
	b=oZGJGKpQV5c9OityonGE9nDSIQXCPdLo5Bop4KILwxsY7jAhr0hy+xh4Wl5Kxq86SUVs
	 jHiF1pLhQ9hXXgtdLYHu6gtFM9LI8NjjWuoveanFBHgxIaJLCnH7RAYgJCPGDP9bl3HCU
	 25m1Q8ZFAE1F2NKGABP8fhg/cZDvhXKkVtGG9QesDFiJ0QEmP7QB0C2wHGLUzqNGwBnXd
	 wZKEN7Z345pAS/IUhSic/D1h5JK2aKbKhDCeupMeib9LUZfzJ9AP3W5c0bIeS7ZkDI0py
	 /woktGGzg2qrMBw0D0Velx2iMKA91VI1AOVz06/YuuwbTodMj0jXaZBPZXF5mnPYAUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796885889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Hcb81CHy3Sgv1aU8peCwtuT2oVYQBJ6HdFGbQrVC2Ag=;
	b=VXsohkpIFCVDb5cGAI6d3Cgb89OKQ3pBGjyOuRHPzs54NYOv/7+nJpXyzUKqSGmSjim+
	 zZACp6FiINVxvIvEX64SMC14s3XMHy9H6c2i08VQxixAWdzz9gheDhmh2PdrMMkvsmwrW
	 0qeYVFD0BKCgoLaFE/91HIrzmL45Dvau0avGMf9xgplDCwWJAY64GPdyNakRdW/jGrzsb
	 VKqa3i6BetLR3PY4FCWjIpcznH80RLLP39oIKbvKJ46JNELY0k2qJtXgYhv7HGaHZvq71
	 PA2b/8nAnE4SuGVZA2PeGhb/sBEzZgYlgsPYrTlR7jKD07QVUJrs1sSJ3Nd3gL7EB3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=kkqAJks5;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F9E606A329
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 06:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F9E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=kkqAJks5
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dee593f18so198323f8f.3
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 22:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796885887; x=1797490687; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hcb81CHy3Sgv1aU8peCwtuT2oVYQBJ6HdFGbQrVC2Ag=;
        b=kkqAJks5Y2xm2grN1WVTAusUUidtO6Gtrpzh6WWxwSPksMrqawmbBGh8hv6yKFLxML
         13/45aoLkAtCXWOqMlLxvDfObic+gxHEyzTpXCAxG0dJZq8+0b16xL9mU+UpbAtC98fE
         EaVJGliDCvz2sHksxBwD3cGkno5C3l//a1X6iRRQmWb5MWgw1UjXSweGDnW4z2QXHZPD
         v12KIqTBN0/uGeKDyWSxZUDTSjyLNpi5MspDaGef/qUW3/LjdRSz3iFJxACTnH/HCgSt
         BC/aQbnkPcxdOiXBSoPl/Z+hhnOMRzg5BSLvmishHmhzsWXW/ccLXHlO758f2nSwHFy3
         BY1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796885887; x=1797490687;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hcb81CHy3Sgv1aU8peCwtuT2oVYQBJ6HdFGbQrVC2Ag=;
        b=AjPhyVaK8i3zaG6UgRZR55vV5GyXGM8KwDMghSwgbl3G3GILiQUhUk1qZtJnHbuKKB
         hAVT0t7VDjYMn2dlnp38FMIkCkTmDyYuRwu8Ll7gmx1+9KrQkqjoKcdc+x1N2YRaKZWQ
         CU/WbslKdXYzfsiuHR2jnrjV8uiHgfow84aTAYmPtzVG8a/ZU4lbLRPnifLQsr/XX5rZ
         1fomB29AdRDaDnb4q1AHJVXZ7kPkmuhej+0ISXuIeRU6BEoC5JNEiJFs/QK9p/rzpKIL
         LYDAo/wgJjL+3XTjdVqo1oF0DvwGp1/tH/ac7JBJ7BTuK2hPTmGMhQv9rm2F0rLdYa56
         LElQ==
X-Forwarded-Encrypted: i=1; AL+hErG6DyGrcDDl1qY+9WY+Q+tSUyX8yfRLF8OZfdyTSAmsiE1LfSGTn22ZWVEWgYLLPYdXXFo6EHXhfoeG@vger.kernel.org
X-Gm-Message-State: AB4q+uGngWl0E8+ElSJGHm0nawyWKUXDiSoimUaCtMnDs6awjdpJSD6Y
	mRQMmFQc6cYnWowRVv5F3URlhUEXCV/mQCRF7hQMfT5nA+wemx6XX9+tXVQ6vC+9kmVD
X-Gm-Gg: AZFdTZcjKHbHhIeTL9Y4tN7k21p1ei9Vo5Uv6VE/YHZvJAFJ3s2/k6ri19jq5JJUopq
	ekBVTTrbBQ4ZSZ6C4TF4UR7OzlYP7r+Ik4pHkLD6sohQdOCBTyizruiguVHGFtwV8LlOMxOxWYJ
	NlRY6xw1xJVdxHjgoRCNYM4KhFvOAejQUbzDnkPWRF+06u/BF1K3naJIFCERO8vCegIpaGDv0t9
	I/+8qD7cWoncFXaha+naXUDpSPZ5Kh9cSxb8hSsaRDZ2NIZDoMdm/4x3KZUuDQBxUqH5T+AKp+L
	fwP1SMegG1yQ9JQVYI9nthI9Nv83h1dD8IRv/1sjZIiCIrkQ+7m5avoXeAjsCGEyRFUafcpGNyf
	KxcQiHEQgS0eq7ZUaU1ot0PEZReQKjSvSg56o8chIR1YLkodaI0u7kvvYRLL51RQbT/RyGIKk8G
	JpxLGHzh7vFdL2xsTWkwDa2/Qkrx+bGFgUY7xZ9IP5OpI9FDPSQIQ1r1dOoUHHPC0hCACmv65bN
	5k5WH4BxYE6G+7n9n5xq885YQI2At//gvaedS06sJ7uIgFiPX9g+ktAbvVbRAvqTSQvnlb/GshH
	zdz+xw/wtqN0e30gaIx8TSsaJCVdElERATQOiXD6O6URA6Tcc22VS0+5jxW/bDqlLQCI
X-Received: by 2002:a05:6000:2309:b0:48d:f99d:a0d2 with SMTP id ffacd0b85a97d-4e047ef890amr8267618f8f.15.1796885887522;
        Wed, 09 Dec 2026 22:58:07 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e0298aa4cfsm11172458f8f.44.2026.12.09.22.58.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 22:58:07 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v5 5/7] ksmbd: refuse a binding request without a SessionId
Date: Thu, 10 Dec 2026 07:57:59 +0100
Message-ID: <5555def5c03219c62d81dc7988a0d174454db209.1796885680.git.research@rootsys.at>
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
index d15fe71b1905..0f34033d4b0d 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2459,8 +2459,7 @@ static int ntlm_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-			!(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2569,8 +2568,7 @@ static int krb5_authenticate(struct ksmbd_work *work,
 		sess->sign_required = true;
 	}
 
-	if (smb3_encryption_negotiated(conn) &&
-	    !(req->Flags & SMB2_SESSION_REQ_FLAG_BINDING)) {
+	if (smb3_encryption_negotiated(conn) && !conn->binding) {
 		conn->ops->generate_encryptionkey(conn, sess);
 		sess->enc = true;
 		if (server_conf.flags & KSMBD_GLOBAL_FLAG_SMB2_ENCRYPTION)
@@ -2702,6 +2700,15 @@ int smb2_sess_setup(struct ksmbd_work *work)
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

