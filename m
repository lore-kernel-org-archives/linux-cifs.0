Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592715;
	b=SPhpHb76vUwxpSoo74tQNdsTi0UVJQTTRrFOfxTHgHoXdx9pOgIDXeaCt6L8S4zIB9AH
	 M81IldZ3Vhxo1I7lDzJOPC2/ld4rr91MCPNGpkj3kmChaTz4zQNwbuiApkkSSAAuPGIV0
	 NyuhUo42l0ihbKOqNAGYfs9G+NUsqYPatrjr0fPUdz2ir955Un1SVoTpo8LeSv74dLnZ9
	 uRTqvKm5HIj7cY560byyme/KN0rTmTYQgHwA/zTdu3aO56ZcabyHthQG5t0Z/Z+OzBFsm
	 eH/p/+uru+7xVBMZOsXrwOrNT+j9/oxx80Yz/B0/dBk+9qapaz3yc36u6epUSfkewuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592715;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=;
	b=H26aqvoCYdOYmJJeNP4Hb4ZywjJnNS6pJj0RFt3J2xGmuGJedw/wzPa9eo7kZJr7Z6kQ
	 dv2OOIbFcRf1r/2VGrKcchLD4hbGsR3pEHF29lbkU2OwyIOhDWTBSxV5qb34+/aBtu+Qa
	 50SZ9a178pBspsYQZjRjKa+TKKAM0nPtqgi0DGc95QrMYLcLtIk7kK4UySbkUoe3h2ywi
	 QJXW4iQKD7uNSMorsdV2tba22zLYZRF1eZE9IPIdXpxVtZ8h41va/Lvcju1f/m711f8Sw
	 GwmpThlzZ0QeOtuYQvojClmfhT1ADr1a5g7X499WAFnjEZe9lgjIO8EeCusGFdCxiPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=PdmBruIt;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B2A606A321;
	Sun,  6 Dec 2026 21:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B2A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=PdmBruIt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=; b=PdmBruItKocDjOFip89I2546q2
	0rlPyMDYMO9bkWSwDZ9/ohaY3OeMhSy6yCp6HbqFBWy5glZsCW2Ip+jToJimL18nwIPGJDq8d8ZW3
	Vx3Ss58jHWnKfFdmEh0K3MR8lQi2XrbbG35QWfG8bti/o2YPoJdA0CGDbe4Ht8yxjmstxABKq9nbY
	hcbzHBTRLA76qRrZd7NXeKZ8yHXvL0RyT1346V/PIBR62Bp6SIuTUmm3cVrGKBmV5iWxpMwRSYgd9
	7SAj3y63fYLp3gURtvBUYFqcGAtkxYD1mddul9c05G9rsl6h7Lxuk3I6F0lmQyl0gDvoZTYgk7wq9
	sekj7vm6k47VRG4mfqB8ZI29czmEnfn9m5dyNmkp37Jj6v53B1TxvkgN11NMRsU2b6MGm+KBWMbCI
	dPjpAKKFaqmn0aHL+rZU53ofoqPkvh6S5yboZ/c1+XGeTmjItEL9ZnMkRAK3JVn+XcotVe8xqPNLT
	PAn1WZ3sc+s24kuasE1nnvGm;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xaJpm-00000000q68-2dJ5;
	Sun, 06 Dec 2026 21:31:50 +0000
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
Subject: [PATCH v3 01/14] smb: client: don't add a decrypted mid back to an exiting server
Date: Sun,  6 Dec 2026 22:31:20 +0100
Message-ID: <aa8f1fdcf20d7420de9c3ad7a9f54d611f98afb2.1796592506.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796592506.git.metze@samba.org>
References: <cover.1796592506.git.metze@samba.org>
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

