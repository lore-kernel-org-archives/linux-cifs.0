Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391230;
	b=xQndi3dyvPD5avlkzrGdqRpFXBGQaD6nr6hrxNtMONtbK+m+Nex/XACM4iN93/cVzntY
	 JT744R8faS2C2bi5Tk/V45Yem8IqNQT+1KUHHsuHbB3mboOSGCJLrB3p245Mbn1XLLa1Y
	 +UB7n5908tcNYQDyQUsozT8sM8kv4hQFJ6nZnbHG4JCOmyjTtENGla82ehuqdkhI6aAhT
	 wFxIx3kyGYvo2WHmf8IBNxLwujcZLBClt8otQ4nnrUubWTMhbdDrsLSnF888LgLdYjk3Z
	 LvwHe1IEyQa8KSChfYOujCnkehFtQIWCkYpCr0lQYON0yrByLsYgxh+IEHI2cpt0BVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391230;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=;
	b=ocsSwUhbLFH1uLyPNaVQFO+x26pn5wGi5+aCW551J3tr4XIeHn/a5a5LjETtpzE2WFk/
	 HA2Agw4th3e4/coqjXWwofHcpfQq/EjOLTeuNkENXjBxWWoRsNyIXOHwfDWGNXUEFoDbc
	 hD+hA12PIS6eZQ8OfMgMB9NaVUuXAoxsrF71TjQLME3YOM/Al6w7xG0Zo9JEZFohI6xiU
	 xRlwXgVWBkKKGcHxtSVLap5oEe7gWi9D4IwoeEKdC0y9CJ4/5Ye7gjS3snw6WgD+JZ/fp
	 x86gMAM0ks4VjgN1C+YqdEoxw8Q3mLgput3QQxihgETQMaCwwh7WAXF6SutUx/efZLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=hYN50QDA;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF2CD606A335;
	Fri,  4 Dec 2026 13:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF2CD606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=hYN50QDA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=; b=hYN50QDARyhEbFtneWxnynQo8u
	KCHlfbGv+L7Gsys04f5KcW/YIPU+8ceAU6MXBeiZVvnte9EdPlPZjZFoJXKGPsyppqMYKY4kt0AJF
	Lcsq6/nJS+mQ8zq7qSF+yIQkdCeVFtf9jJpvigCP90LhU3PsaREH9cDEgPcsE86Lh+HqNEp+gyqW+
	UkDnLLSALkdIc8QATlKsa4AmvVYFbTEEXdzv8/aBbOWgdyT0fBqAamcWjKmom5lbG3psv//5UNaNe
	1DCxs4rOKJrFbjbGez4F8RQj1CdJ2EpJYhaG+XPIJhaDyBtT0RWsESZXOsvlay594KVvxNeEv3vxq
	RIBHFXJ1eVNcNkcO5+9Smx8HLGA4lmgKy9tXjq4JOt+1yEeg/r025JqcEmoH8RPCyHXgju+Zwmd+C
	il6wF4HL2J8HZdKtjZSnGd+xFe6ALZC4BJbRRc01uHJZFAVevDw8VSc01NZ0Pkt+5fwi5iQmRxsfg
	zxhDBIdwnCUQ2n2BKy1VPYSg;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xZTQ3-00000000I8E-1cwo;
	Fri, 04 Dec 2026 13:33:47 +0000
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
Subject: [PATCH v2 01/12] smb: client: don't add a decrypted mid back to an exiting server
Date: Fri,  4 Dec 2026 14:33:26 +0100
Message-ID: <aa8f1fdcf20d7420de9c3ad7a9f54d611f98afb2.1796391093.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796391093.git.metze@samba.org>
References: <cover.1796391093.git.metze@samba.org>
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

