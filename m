Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367213;
	b=GqzqBBAYsxS+OZ7ueTfth4/7W6eyJX3HkXfMJORSNcPx/ppPjbCHopV4elyZcaM2+neP
	 0jHxECUOMo5hWv45NdaoqbpHoAle7lID2ARUVWOHpjE8FAnHtVUz9bhekRhP0Pe7odrUx
	 pA80ex/24E2luz+M/9dykedzJTVS4U7rrpXFkVIGPftcOKTOpF57YKzyuZBhpAhuYylCd
	 fQ2vdJOIHuNg9ZikR7bxCZp8LsJ2TuV0p6Tk3/ppooE9pQVv6tRI0M1NELzGb2CNCUHNk
	 D4UtJdauxI/aFTHEmji6gUL+/4Nqv0/H6at70gNEb9y5YNIRqL4smg7fY9TnH+HZVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367213;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vgXsI5paflEbortSA9sEqIUJiCoN6YFqPAFXFH63k6Y=;
	b=jztNz1vg4iwqUOxCOK/jkDBPQHlulWG88V/ld2p356vfHFLyCXJnwvjxYlUdDBoUBDFU
	 UuopSqCtj6uLKN2KPs7hpQVIhyuaeTps68g4JgRSTLB5LlbmnJ3e+g5pLfDyFkAAexD+N
	 skOi/i4ds8kNflGv+prqqi/V2qSIfhb6FhJO7zcDF7fN2itAafrxTYtMHCHZ9ZvC2O8Tt
	 oVgGpayHIuPFF9e8DUUj+J9iwuVL8fT2PpbGbm5Yr+LCLLh019kP9ZaNBY9P2lqg1H5Nl
	 lQHIONzogVA67ttY3Loc2ghWuWTMs+zDn8N340zMjTNIwvFf43MvwEFPIjM+i2lhHrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=Z5GBTo6T;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B042606A699
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 06:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B042606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=Z5GBTo6T
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4a42b34e930so478340f8f.2
        for <linux-cifs@vger.kernel.org>; Thu, 03 Dec 2026 22:53:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796367212; x=1796972012; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vgXsI5paflEbortSA9sEqIUJiCoN6YFqPAFXFH63k6Y=;
        b=Z5GBTo6TrT8WDp9TgLXWGY52HVoowfk/F2Qbt7RfE71hfaBPfn9TPFMdHjiJDliRsX
         awbxsavtg+8U3I5jiXEghEl+cmyFqEilJ9e0j3qIWcfl0j8WE1QBqY1CpR7PA2me1xJZ
         qKFNcM8FUvTrFSNYlpi4gF2LSiWpKQaSedMEfG89pTcQdjO7fyw0KOJpxFe4gj5lhn+6
         l47fWJwLDEFb8zGGSmC7auJMgpEO8d7iqw+rGECj+2GklA8w5BdPsSjXmhhALKDXG/no
         LT8GYJiRBL8+PNkmk6AC381ktiNdHhLPwH1U3JUrGVQrxClBNphwSmQ5s0tanFbDGTwL
         1T4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796367212; x=1796972012;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vgXsI5paflEbortSA9sEqIUJiCoN6YFqPAFXFH63k6Y=;
        b=Ew9RWwZQ4XcQ3sCiDYCit8zc3hQtbEj9kwWvpS+zoN8DmsDO5y2gqoixfIeqEjioMS
         yMv48pSfyW5BNjLl9Y1vJFHqwPmjI7/9adUUKu6XMMEFJcSIc25xiwuQQnANESurS+pY
         oASbT0bILOrGYdFr+CAeNSpGwHbBLsoPtAQzcBGLiWM7VIsCCI8p/5CM6HB+JHukM7Om
         75CFJ5iZv6keYbnqN7f9WmF9mf0lhpQg9FoKWVz+/xU/rDqBh0EjV7TcPg684WRUtyFq
         0pJQUH61Ir3eKSGXLRUhBrkoCOXsS416nqJ709IAz14uqeoCz0wMiMhKmDwBwIshRxJr
         Lq+A==
X-Forwarded-Encrypted: i=1; AL+hErGBSZ6bOsTgdvri6c7IxPxdmh82JtWWQY+idBCVjU7VgiUqNMjIV/dWgMMYrJ6FQsXZL4C2oRArKhsQ@vger.kernel.org
X-Gm-Message-State: APuU4Z8NSs3useROjDrs9J+eyT/QyUeAi+vcwZurAlIWsB0krrXbSNVr
	rWucy4F3MfJ0LujRb+wi3sZ1V3jviHF2m1PkWMlaY/9ZlObGXKBhpoU+otHTCsh+5Tlv
X-Gm-Gg: AZFdTZeooRq0g+JlGPOYSbnM75+KEJf8v5H6fUU8ZWtStYLSl/Cb0bzmXXS4AgkWcFS
	2s1Kv87zNEVoIUZsMSnQic6sfjQ6DNXaD1j1Ftc6I2RYEy9BH7EFDLrNH6AVi1cxej5xvmUaBSC
	aIhAPATBq/0pIu3hAqk5QVrtl1Lda9PX27l39u90Ne6FanI92gkbZWaS0MdqK6CKobyb6/47YLH
	la+M9r1INFlU899On3OKnKOywbprboqhDlPNWTgidpvD3Q+1zljQfuNR8vqjvRROVcTVVur2Ekf
	4YCtgnF4ENoOjVeadm18wzxyKP4R1qjrjesTHk7eXUX4NmYG/tM2fQXssgi24rW12arSjzvshBs
	MDS+ek+KAfzOMuv9YZDU7U8WTs6O0OvoyZUnEUONnqIyuCWYU7D3hPnlLHnXEzk7FI66HJW6X/T
	VLjlObIWbbq/uwLq1sNVuad+Z0LHv89OitBIHquVJY2NsbHMAJbTfmceVTqTPw/dut1I/pxBsVE
	Yvn2zutBze4hcWQen/nnQwHvNWHFBn54NbF9joN6QBmERds+x1pNy8i94HbV+yY4S4rI/XylbTV
	AtymGj/7Z1Ka3yWPLOyV9ax5T0tEkHwmfDDuNjcmdVIJLM0YBxyVJ11vZgh208Q=
X-Received: by 2002:a05:6000:240e:b0:490:9fe2:6a39 with SMTP id ffacd0b85a97d-4d1e89e58b3mr2018226f8f.20.1796367211855;
        Thu, 03 Dec 2026 22:53:31 -0800 (PST)
Received: from rootsys.at (clnet-p094-053.ikbnet.co.at. [83.175.94.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435dbccsm3637349f8f.47.2026.12.03.22.53.31
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 22:53:31 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	RootSys GmbH Research <research@rootsys.at>
Subject: [PATCH v3 2/5] ksmbd: require signing on sessions that negotiated encryption
Date: Fri,  4 Dec 2026 07:53:24 +0100
Message-ID: <155c09e9bfa1f637b1e804340e08438b8b5cf82d.1796365947.git.research@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796365947.git.research@rootsys.at>
References: <cover.1796365947.git.research@rootsys.at>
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

Found with AI-assisted code review and testing.

Fixes: 2bebf2470af1 ("ksmbd: enforce signing required by the session")
Cc: stable@vger.kernel.org # 7.2.x: e1b357794105: ksmbd: verify the signature of session binding requests
Cc: stable@vger.kernel.org # 7.2.x: 9834c8c44feb: ksmbd: sign with the negotiated SMB 3.1.1 signing algorithm
Cc: stable@vger.kernel.org # 7.2.x: 4e23a40e3e69: ksmbd: use the channel signing key for session setup on a bound channel
Cc: stable@vger.kernel.org # 7.2.x
Tested-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Signed-off-by: RootSys GmbH Research <research@rootsys.at>
---
 fs/smb/server/server.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index a376e2bed59b..74851291b9b2 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -203,8 +203,12 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
 	}
 
 	signed_req = conn->ops->is_sign_req && conn->ops->is_sign_req(work, command);
-	if (work->sess && work->sess->sign && !work->encrypted &&
-	    !signed_req) {
+	/*
+	 * sess->sign is cleared once encryption is negotiated, even when the
+	 * client does not encrypt, so check sess->sign_required as well.
+	 */
+	if (work->sess && (work->sess->sign || work->sess->sign_required) &&
+	    !work->encrypted && !signed_req) {
 		conn->ops->set_rsp_status(work, STATUS_ACCESS_DENIED);
 		return SERVER_HANDLER_ABORT;
 	}
-- 
2.43.0

