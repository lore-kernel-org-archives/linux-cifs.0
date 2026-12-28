Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480279;
	b=YeYdF4EDeZR4E8VlfvY0Xhx7INSKV+P+hbQkQJZBnbE1b2talHfh/0Mzdv+f9PwYmObj
	 FdRrl1rWPOC6RoiTf9Bow6+UyqE/EOBZ8BV9/iPKiQC1lAiSOpDkY04QB6+lIUr+dxFS+
	 QsDRUGKfvmzsbCC+CXTgvbRgROQIIav3Xjt/7yACvIE/uxKEJ/lvJMamlOMzsLmu1XMr1
	 7SYWoxvrAjYITa3JNtX4/AQd4wwszXDVDRKiEr25Lh+3dZdveSalFboSjvSbC7Yo3A4OM
	 DltaQvZ8NA3eunqeHeHh77Ggif3dGJZuDLWtd6kSmzemoOA4EFi1pUu5xhBq9+3lcOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480279;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2m/pQJVIcJwm2rhnhYtCUSltrEEbGrVuJNTx+zhyZDE=;
	b=OHnq5S8JfaOXJGAZ3IpzpnqeRppdw80dqVZC4oOT/ngC6+eZi/T3PaX8MCg7EWg161Ia
	 xf1esk0++opXodBZoP9HP+2Ep8xGYYfvSfxu3SxVx0kIge3p4n92UqLByom7IcEfNHXqC
	 zh6wcZMi8eSwFCOA3qR8pjRn11+VpTNPM5jrggcvkMavgvoikXv5yr0hc+xeo/X7873Eg
	 KeYWX8eevEwRgy1t2Dte5428zYOkKfRjOBpZKGJdB6Ec0ldtG0zguOsZtQzcCxxaQaX7F
	 cjFUTAmE1yKq+AR5yqwFtZd3DlNi7F2uv7F8XFNbepIt5GTh8sLo7c+48d+TfWsrs1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="qXjyE/tR";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D00A606A686
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 17:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D00A606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=qXjyE/tR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=2m/pQJVIcJwm2rhnhYtCUSltrEEbGrVuJNTx+zhyZDE=; b=qXjyE/tRQPy1iswAJs70u9IPSL
	2T2mCGFpnVD6amixmtANLPD72bg6k/OAs0nXgH8LQSqI1+jKobLZo4Q2++umkKMJG4kdKMtx4sN7U
	bh9/Q6GyN6OVRSa14gaQEujJpS1Pp5UpNoIsQmhoiTUgWH1KGRkqUMtGtIjIsv8EKWavQ5SIXjBlf
	JSG/1r4jSrSgn9mZO1Z981lgyqi0D+Ec/VA5+vILADlwTZhTY3h7xguN+jGfS5C00AG+g5CBQPHe7
	lz9jxZFsMejJ51zUPQvjTqWMoSPUJ3GjWDiHtUmTXAycGJwIoWQjdhvoi2Juddt1Y2wjHKnbI94nL
	sMlMIq9VsG9cQzzXe8AtWmiQCMb3xTa89HSUA5DB5WH5FNQLJmriZb9HTTuizElpxpOht+VorfVk/
	7C3Zwrj+qTkRn5Wfm9f4TxX94mnwiRpFuYSmIB3ojiklGjWTeMpKz0OMAOtJugpp+OSawfqBTMYke
	F74ODQ6fiM1iZGBZZqyJw1c6;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xiEsH-00000000Otz-0K34;
	Mon, 28 Dec 2026 17:51:09 +0000
From: Ralph Boehme <slow@samba.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ralph Boehme <slow@samba.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH] ksmbd: accept POSIX negotiate contexts longer than 16 bytes
Date: Mon, 28 Dec 2026 18:50:56 +0100
Message-ID: <20261228175059.1632491-1-slow@samba.org>
X-Mailer: git-send-email 2.55.0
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

Since commit 33bcc30505fb ("ksmbd: validate POSIX negotiate contexts")
ksmbd fails an SMB2 NEGOTIATE with STATUS_INVALID_PARAMETER if the
SMB2_POSIX_EXTENSIONS_AVAILABLE context is not exactly 16 bytes long. A
proposed revision of the SMB3 POSIX extensions adds an optional
capabilities field after the 16 byte tag, so a client that offers
capabilities sends a 32 byte context and can no longer connect.

Accept any multiple of 16 bytes, like Samba does, and keep checking the
tag in the first 16 bytes. ksmbd ignores the extra bytes and answers
with the 16 byte tag, which tells the client that the server supports
no capabilities.

Fixes: 33bcc30505fb ("ksmbd: validate POSIX negotiate contexts")
Cc: stable@vger.kernel.org
Signed-off-by: Ralph Boehme <slow@samba.org>
---
Hi Namjae,

we'd like to add an optional capabilities field to the SMB3 POSIX
extensions: 8 bytes of flags plus 8 reserved bytes after the 16 byte
tag in the POSIX negotiate context. The first flag will allow xattr
names from namespaces other than "user." on the wire.

Samba and ksmbd before 7.4 accept the longer context and answer with
just the tag. This patch keeps your validation and only allows the
extra bytes, so clients don't have to reconnect without capabilities
when talking to 7.4.

Comments on the capabilities idea are very welcome too.

Thanks!
Ralph

 fs/smb/server/smb2pdu.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index da42fab68feb..de354592080b 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -2058,7 +2058,12 @@ static __le32 deassemble_neg_contexts(struct ksmbd_conn *conn,
 		} else if (pctx->ContextType == SMB2_POSIX_EXTENSIONS_AVAILABLE) {
 			ksmbd_debug(SMB,
 				    "deassemble SMB2_POSIX_EXTENSIONS_AVAILABLE context\n");
-			if (posix_ctxt_seen || clen != POSIX_CTXT_DATA_LEN) {
+			/*
+			 * The tag can be followed by more data in 16 byte
+			 * units, like the optional capabilities.
+			 */
+			if (posix_ctxt_seen || clen < POSIX_CTXT_DATA_LEN ||
+			    clen % POSIX_CTXT_DATA_LEN) {
 				status = STATUS_INVALID_PARAMETER;
 				break;
 			}
-- 
2.55.0

