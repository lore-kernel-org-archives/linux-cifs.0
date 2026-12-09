Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796804856;
	b=wMfFEuaFOyGdMUvpjkW5E63LnQK7iDW80J6cs8Ewy4iOfkHUbLrkpw5DwAt0vUQeq5Mr
	 +2WefsXK9+OHbvja8992BljnUKR6Ou8h/v4wI7GLyKdkJp07CHIz7yrYIxuNzCo2FNxz8
	 5JEpgD8J2hd/ZT2vK5t7G2K4p8VWVQBJexWQY53y+1dRxCQNR8mReX5WKVho7fDYOdYfW
	 78ATjS/+oSyp3TAY1Dza2q/pLm+5z9AUaOwjYgVPbevBxXD8+rrgQlDi3uwskkePFgI6n
	 YMeQusTFfbsU3EZdyTl89ApNuoC7mVuP8lFGDhS/3IOKAKwbGVsz2uaqh7AQy++tVRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796804856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LAgUkt0ZBkWSAoNiv8v1Aq2qXG2Ir+TNI9nUUj3xJkA=;
	b=zUh6vRPFgRZTpfl7gh0fhlRtSZYoorL58RItx11HxUNFhd4LAsLUQQuvhWowqnKN4/2w
	 9NGWHbru3Een03COayYNCY7nCh+HedWjU8Xn2PvVjws8dpAX656/KHNprCD97cI3NWmyz
	 sIYhru63DYY1eAVp71qxDVlofx3ovGaJ6xGTcCYy0Ymtz8g8EFHXhKCMIBwzqKP3l1seq
	 38pgTHxbXxEb/ZmV9BUYYew4gZzQ0cwhsCTec6/y2NlXBRBPfmZ44bpgGDOEal84YIWTf
	 0yPNGLMqi3QX0pmBLrt6EjE+0d0jkeL0y8tdGYxbxOapyS4WZKrZLgY4HnOXvb0u5UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=nhn7T6RG;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7650606A33F
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 08:27:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7650606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=nhn7T6RG
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so2836175e9.3
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 00:27:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796804854; x=1797409654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LAgUkt0ZBkWSAoNiv8v1Aq2qXG2Ir+TNI9nUUj3xJkA=;
        b=nhn7T6RGAvTx+ueypwlYqpqXwuK09supMMj0e6W/KVGIc0TVAC/tvnxxLUfS5b5uoM
         m3airKTf10Ojoe0h+RlkoKge6cCD7fhsqVBZN5ixHvOF3uHXr1K17ALfW+Nz4f/RT+Kr
         n0poevBU6MFhg+og1Lr8KzMPz0oFYQsR6GkjSaUA5hW0x9JBC4RAhHECGnDFHrYFACJs
         6d7RQBVSkOCRPWoPMQQz/5rzykMmlb3JlP12lhg+5PbDwYK74kLZ645s8KKhT79LDJ6x
         ZiZwEh/SxAPXcT4IFeqqHKPPa//Jv3Pm1YSTh/c3N7D2S4dk83yadauTIdZAk55rUq37
         Vs2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796804854; x=1797409654;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LAgUkt0ZBkWSAoNiv8v1Aq2qXG2Ir+TNI9nUUj3xJkA=;
        b=b4zaCH9RXToQHguCE5s7kxPOpDvOv5cHWN9KGD0kpclcNCr4i+doNHDd/7UeS6HX8V
         8va9wSQxbFuP0T6YkNS4k450KDnjfM8Ruguv8KVfOhPlgNODXaK07wsqNoFR6DTJVi8m
         UsBcVT2hb+udntHSFC1C2jHOQwV+qEV0kMJR9HGyXAN7Zk+fWe2aQSRLB/2Kdh5ciy8w
         CXErbWiTTR4N/ljAYq7Z4NO424xUoKbZnxI29Gh/PPm4oxzFm1WVrtbL/Et9sKepUS7z
         JZFgWZ2ofiVZkb9iJrrG9EJPDFgs9Y+jRp56YKUpnUlRZnR8FwqITh5PjwZdVQ1P5JpY
         fgOA==
X-Forwarded-Encrypted: i=1; AL+hErFGA+D93ux1rINU+IM6fOfgPOej9WJhDhamjRlFyHxQKhueLOBfz6QcUiEhthbGntgD1zdlzAof7i52@vger.kernel.org
X-Gm-Message-State: APuU4Z8J5BY424cl3N7hQVj6R7UzSQMjMeirs9eXiSVN6fGVFR+yIN1G
	xa9cJeFIrAy2DjAIj8/xQL5WWwaXGhSBk/yM1mEWSCWg7gaitTzgAhWg246jgnPdW05V
X-Gm-Gg: AZFdTZfFUVOoCRFNFVOpujTk5cW7AdbPqNj1EcEVph90/hb4y8fzPVOkpGMW0xnte4k
	8+e7MG3rgYJt+hSd+KTo8iBvKksW5//brNRTAY3kD0qrfp7FGKsSuwrmHty4qzuoI5/8v6jeJ14
	WF+VrOS1qqMAwTLIVUUPnYVgPanufji93fMCScj6Y+eXsAqMRJnmJK1E2DrXxgT33VD2IFll0+R
	UbOMM/tqWS377kOJ3W/dzYB5dBonVv0OSY3nCW5ntsR8bOY1nTZGKYaHgOQldSTUVRZjZKTWgdI
	5TaeJJ6fd6eWQP2n8gSOXm5bYhRbaCIL4PmQB24X0jngi+Z4srTRymyY63X3dYcrpXPfMGO/QMX
	2DHDvcKISjhkbfL4hdrAKMgot9JoBn+ZcZFe2+InV7HAQ84qtzOciK4OWMgXK/MdW3dwELnRyPI
	c8K+Qz8bx1A3VHlN291yc3M+TagK5KGDrxYMWlxrtT8D2cy4FebCt6uFSvy2SA2OfyWzpDrpbFg
	3mDH4iu/uH/OJetRoO5JsowLLBFfxQ7a6jtI6m4ntyILKrCxNWLwfyl650nkVRPauJm7ccN87xR
	24/1lJKoexy9Sc0AipIpSTa/9tpaav5Gs/LexXWzASNE9ocD/X7AKCglON47pOG1sxd/MfeY0kV
	LFpW0/CaNOQYmaw==
X-Received: by 2002:a05:600c:354c:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bc0ed1dec9mr42278535e9.12.1796804854432;
        Wed, 09 Dec 2026 00:27:34 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e031b150adsm4416037f8f.21.2026.12.09.00.27.33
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
Subject: [PATCH v4 4/7] ksmbd: require signing on sessions that negotiated encryption
Date: Wed,  9 Dec 2026 09:27:26 +0100
Message-ID: <e7df3b4e2940149cc9a6713e83c906b91346b0c6.1796796235.git.research@rootsys.at>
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

Leave an unsigned SMB2 CANCEL to smb2_cancel(): MS-SMB2 3.3.5.16
verifies the session of a CANCEL only when it is signed, and a CANCEL
is never answered, so refusing it would send a response that the
client does not expect and leave the request it cancels pending. This
also applies to sessions that keep sess->sign, which so far refused an
unsigned CANCEL as well.

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Cc: stable@vger.kernel.org # 7.2.x: e1b357794105: ksmbd: verify the signature of session binding requests
Cc: stable@vger.kernel.org # 7.2.x: 9834c8c44feb: ksmbd: sign with the negotiated SMB 3.1.1 signing algorithm
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/server.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index f3eb275b38f6..776880597cf3 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -203,7 +203,13 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	}
 
 	signed_req = conn->ops->is_sign_req && conn->ops->is_sign_req(work, command);
-	if (work->sess && work->sess->sign &&
+	/*
+	 * sess->sign is cleared once encryption is negotiated, even when the
+	 * client does not encrypt, so check sess->sign_required as well. A
+	 * CANCEL is not verified unless it is signed (MS-SMB2 3.3.5.16).
+	 */
+	if (work->sess && (work->sess->sign || work->sess->sign_required) &&
+	    command != SMB2_CANCEL_HE &&
 	    !smb2_sess_encrypted_req(work, work->sess) && !signed_req) {
 		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
 		return SERVER_HANDLER_ABORT;
-- 
2.43.0

