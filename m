Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.205.221.190
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940057;
	b=U6vwSFq6o9JBHHrswHXSvnG7qUX0Kiv7kY1Atpi/7TDttq27B3YfLlHsgyZxnMIZ3Mt7
	 gB2CiMEOw06JUHoa+2lJ7oJrhcmpubt+T+ZOFt0RqjstV+RunBBmr+V1T4muuoMfguazG
	 12T0v4J3owhmA3d61YdBAeUm4ZJG6KICvub8NevjuB4HOi+kkjGWnJFcU+LRXKqgyyy4D
	 9f9cPlCXZ1p0iGXHIH0y8iyxn7KwTuWe47dewZseGgoT3YHGlWx0MMsyDuN0AQKweMc5P
	 o2CDNAyGyYwRpkS6BRzuf2a95bqu9eqerBL8fis8wi4OFOaXpQ/FYsaGZ3p/iRmUHtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940057;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=j7HhjXwz3b62CZcrq/+g+SBEKrIa7u2juVUZ/FqcrS4=;
	b=P+H3I9QLVc9dsEL63F/BOBJoKL4zP/SnS5ncyadzEewx1UpKJp3Evkg7gm17YAzxPlAO
	 ujEPCeIbiYYl1lMl0xeE+kVOg8ROtocxvG1OO9T+UKE4eN+eKrb++q9DNiz85dFM+Cvhk
	 q1hdBpTq/QTEcw0LKpnAYwQ9Ei43FSm3vkjvkBBUnbmzBAorSvD54nFDLFIRYcmtRr34G
	 uJA/IS5UNUw/rHIHPPhyXezZkJmk1q3OawwmarxKm/iRJImjUXpsz7XCwZf/57ujBqWvy
	 EJ5aOD5RDrVYO2bsSR4DCaONp1OIugQp+BI55c6ENLd0uY/V5pbypKYytsVNKFBNQ5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=oRcs6lvt;
	arc=none smtp.remote-ip=203.205.221.190
Received: from out203-205-221-190.mail.qq.com (out203-205-221-190.mail.qq.com [203.205.221.190])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2510606A689;
	Tue, 22 Dec 2026 11:47:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2510606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=oRcs6lvt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797940046; bh=j7HhjXwz3b62CZcrq/+g+SBEKrIa7u2juVUZ/FqcrS4=;
	h=From:To:Cc:Subject:Date;
	b=oRcs6lvtBcgSFcyBQUriAXaCLK5OHB0qFn3BLzRHCwoPE68JMMld2e0MxWx2lArsy
	 uPiRtz3QblH+FRmYuixw3YybzgNyy0PtSC1DUEbyTcOWgXpNZ93NmlzrlE/oSp8Jvt
	 mLNHWolzFRga/KTemrU3XRSluhxGEj7ZhTpa3iRY=
Received: from DESKTOP-6LNKCJL.localdomain ([111.199.66.152])
	by newxmesmtplogicsvrszb51-1.qq.com (NewEsmtp) with SMTP
	id BD3B3CFD; Tue, 22 Dec 2026 19:47:19 +0800
X-QQ-mid: xmsmtpt1797940039trw5jdzkd
Message-ID: <tencent_D8E9BD7BB3AE4345B35010BC38DA510BEA06@qq.com>
X-QQ-XMAILINFO: NuBH63TBO+hChyw4BMnCWwdPgcVUksAWkcGPdCjJGDcBnpSPdY0zaVEq11ZWB1
	 ND0bcd8Wzd31wvCeCWOB2wsOznlas/BdvA7IuhVkHR85FAE3prRWB5r0Vv9BC+PISyYrmmCOLAKc
	 41MBN95U8wFbZF9FqdIasqoCXgl7/vAAbh6SikF25Mubg9EW8FONLS5qt/+0esOdF41sYK1/8Caw
	 nOv1BDN0ChOxwco9wK3n4kBUTretJyW7PoRwmtQKFqfWnE9PU7yZik4PlZQU2KcUht5+e/TiQYZv
	 IEQbRZrhZkg3DLUzXCZIFiqzUyxBMqtndsSCLo5Rio0PVuCQ4iEZjhvS4OmedDmVdD3NO8EtMg8J
	 tHNHTZLIUTTR+IP082SXkhaQf2BdNwVUf2UeZF2+3htp1rYSDBegwCcu052t9XmlE+dsNUIuTeHC
	 3QNGB9oiRlAcwt4spuufaGpBciXGUaL/XGk5cuzOl5xizpTJ7WFKAD07HeA2FXufCmutRtZjqzNS
	 c/XWC1zgeU9zYwQ9eCqneGWd3nF44xewlXdrJI62CxTr517Ly2+VCD2Wu3Zw96R3L2CFykHP1T3I
	 QxOE4rT8uLxXu5oGTsMWOtu4J0sHRkYo7ffL/sfDHwVua+fR6u0LH2bw7yo6Yrd0TRdaZiexmzLF
	 3XLSnwKowIJKotLFJushIE0gPaCBcbwnYKMk4bmwFeNpy/u3EneoAysZ2l10ef8hVFkUy+s3iDKd
	 2KhTpHhIi0E4VNW6JC4sxiWcnC+5hZ/kviLsFARuDAZY2l8ZndoXPjeAhOZYQ7D/ZXocJexyFruR
	 EmgUE4jYeUqfxecgo/YZECYM885cLNa1PSlnkHlGIUDWGDRgdypnr8Krgyqla2MC7Ue7f03zzLKU
	 6JR9Auc3R4joZFySytjitul4ybYjZuwqScAL3mgVJp63FjADBVeWGgG3PRyeSm+AR8P8NKvaFcX7
	 38/lcI2Ttth9DRlhQaO4efLbxzmAjl9qK2z02Judt7p6PGZzas9YR8l+kipfHzMzRysARUz0eUbX
	 4hfePwtUQXlQB64BHOnjq8EDleR70D3Ft9WLIYHSAgnu4IHyGGjNKne7RYnyYBkDerWL9dDqfJKg
	 dk+bG/0JeLK8vDHWRwDEpBcwXFiQ==
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Jingyi Sun <1045704958@qq.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Jingyi Sun <1045704958@qq.com>,
	stable@vger.kernel.org
Subject: [PATCH] smb: client: avoid 32-bit overflow in smb3_receive_transform()
Date: Tue, 22 Dec 2026 19:47:18 +0800
X-OQ-MSGID: <20261222114718.47408-1-1045704958@qq.com>
X-Mailer: git-send-email 2.43.0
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

In smb3_receive_transform(), orig_len is a 32-bit unsigned value read
directly from tr_hdr->OriginalMessageSize and validated via:

    if (pdu_length < orig_len + sizeof(struct smb2_transform_hdr))

On 32-bit architectures where size_t is 32 bits, adding
sizeof(struct smb2_transform_hdr) (52 bytes) to orig_len wraps modulo
2^32 whenever orig_len >= 0xffffffcc.  A malicious server can send an
OriginalMessageSize near UINT_MAX so that the wrapped sum is smaller
than pdu_length, bypassing this check and passing the malformed
OriginalMessageSize into receive_encrypted_read() (where
round_up(dw->len, PAGE_SIZE) can subsequently wrap to 0).

Because the immediately preceding check guarantees that pdu_length is at
least sizeof(struct smb2_transform_hdr) + sizeof(struct smb2_hdr),
subtract sizeof(struct smb2_transform_hdr) from pdu_length instead of
adding it to orig_len.

Fixes: 4326ed2f6a16 ("CIFS: Decrypt and process small encrypted packets")
Cc: stable@vger.kernel.org
Signed-off-by: Jingyi Sun <1045704958@qq.com>
---
 fs/smb/client/smb2ops.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 298f549bd7ed..34888543dd33 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5578,7 +5578,7 @@ smb3_receive_transform(struct TCP_Server_Info *server,
 		return -ECONNABORTED;
 	}
 
-	if (pdu_length < orig_len + sizeof(struct smb2_transform_hdr)) {
+	if (pdu_length - sizeof(struct smb2_transform_hdr) < orig_len) {
 		cifs_server_dbg(VFS, "Transform message is broken\n");
 		cifs_reconnect(server, true);
 		return -ECONNABORTED;
-- 
2.43.0

