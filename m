Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017914;
	b=nSng8ALeC52htIW/ZAj7f28T+hFlHDwARRCGl+HenRtTPCAJFbFwyGyxLJAvSt3gduii
	 8C8zMiFAJNxParnmq4vMcUPXd765IL2Ptpmd7qRtLxqREDuB+B93/Bi5kNYo8K0343crf
	 zdpf5QS+H4lgmaz/yJIIJyRZCCJDL3THYqrzLYBMqZ6EiX4Th+hVLr5ZEWDZT3vjzkYxb
	 xE2LtZ6KsUHMv7M+559GPuEcC9D+cAEXYBOOwq50CoQna7BsQE4MtEh8DhJ36x88npfQQ
	 92GVnDTkVZvsDVzK90VMZPdd+Qgw5tSgRjDObIJGPOjNkrel1NGDUlAdPrx5e7ARuzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017914;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=;
	b=D5P7FAJwWNets7Vz/94TNp6mGxPk7pKweTDMbJTvUVIKRALtdtstgNoXaXX0rxRoQ3HN
	 qnZno9SHtfTBfVt8RNuvdGmd3J6XspWcHjNphZjYtCboW6E2S7DvBOmv9iu/ubSAE3bUX
	 1gIpqYdoBu8CyFGkigODXPJg4Iqx+hH4EDBe4G0EbDTMyyVLw/2rS0XD0mnYPhdN/bmZf
	 K2kTvdDnlaUDmPTdlEoveo6iwWwDtkCHhdCg/C2rykmjocLePHRs98sNdSaHsL6Ar/d1Z
	 LofrM5lhn/nGEqJ5iuGyNyRfyDQ146gBfV4E9AYHrEhEekwhcDFDp/dOqmEszW6CMBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=sQRjk2cq;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B4B0606A32D;
	Fri, 11 Dec 2026 19:38:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B4B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=sQRjk2cq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=; b=sQRjk2cq69GfO8t2ZqMuzSyCnM
	9FkIeF9S0DmeMwCzmbYob/Yh3Ie9L465bR95GFiEc6YnTQAjJvMNUh2G6VMtPvXfWvaqQi2Mx9b2n
	sVZwt+Gq2NPEMFMe7Rv7YIgX/jUSkBssgfRA7OOp3VPsrCBJxLxSCne5Q1LD8wfY14HI+JwJpx3NC
	bRd1jw81gZcn98bu3SzhnHLkKJ63QjmvIAyUd9ja8gamQwukFUyr5mBmuFFQYGSXK9O14MFaC+Pup
	iUHUSvAMD4XoyhysntlbHG6y3XjzqCsdKGE+h88lYApe2IYDo71ZfYjKlZZQ6DoW4ubDkqMY9HmMK
	xbLahOgSfMV+cM5AwgOdE7M0kUXCKYaTnetA7qUDpBSvMsp0wPdA2WnZNzIsym4UhLP5HtLW20H86
	5UD9Pt4Hd9cbU6T/i5O1auexr2FaS/0YbVrSHIi7HsaPHMvD4gIkYhmm8OFhBxf1XzhuNS73t9AMK
	yLv9HFlFij58IeTHT8zMTYZr;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc6Rr-00000002Hfb-014l;
	Fri, 11 Dec 2026 19:38:31 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v7 01/19] smb: client: don't add a decrypted mid back to an exiting server
Date: Fri, 11 Dec 2026 20:37:59 +0100
Message-ID: <5f9c84ca9a7578912247a9f6aa7e99d188d5e4e5.1797017646.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797017646.git.metze@samba.org>
References: <cover.1797017646.git.metze@samba.org>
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

If handle_read_data() fails in smb2_decrypt_offload(), e.g. for a
STATUS_PENDING interim response, the mid is added back to
pending_mid_q, unless the server needs a reconnect. The decrypt
offload work runs on decrypt_wq, so this can happen after
clean_demultiplex_info() completed all pending mids with
MID_SHUTDOWN. Nobody completes the mid added back then, so the
request waits forever, and the mid keeps pointing to the server,
which clean_demultiplex_info() frees after its 46 second wait.

While the server is exiting, complete the mid with MID_SHUTDOWN, as
clean_demultiplex_info() does, instead of adding it back. The status
is checked under srv_lock, and cifs_put_tcp_session() sets
CifsExiting under srv_lock before cifsd exits, so a mid added back
before that is still completed by clean_demultiplex_info().

Fixes: 1254100030b3 ("smb3: Handle error case during offload read path")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/smb2ops.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 8783738a31ad..91a32920aeab 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5384,6 +5384,18 @@ static void smb2_decrypt_offload(struct work_struct *work)
 				spin_unlock(&dw->server->mid_queue_lock);
 				spin_unlock(&dw->server->srv_lock);
 				mid_execute_callback(dw->server, mid);
+			} else if (dw->server->tcpStatus == CifsExiting) {
+				/*
+				 * clean_demultiplex_info() may already have
+				 * completed the pending mids, so a mid added
+				 * back now would never complete, finish it
+				 * like clean_demultiplex_info() does.
+				 */
+				spin_lock(&dw->server->mid_queue_lock);
+				mid->mid_state = MID_SHUTDOWN;
+				spin_unlock(&dw->server->mid_queue_lock);
+				spin_unlock(&dw->server->srv_lock);
+				mid_execute_callback(dw->server, mid);
 			} else {
 				spin_lock(&dw->server->mid_queue_lock);
 				mid->mid_state = MID_REQUEST_SUBMITTED;
-- 
2.43.0

