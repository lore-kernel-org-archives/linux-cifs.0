Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416999;
	b=Vx3FgOg4lQP9SuHgtYAtFY3Y1k3+Qj51/gsWNlkbMuPeL4FOnS5gpkg24/R9jbfwevHo
	 0fqS7IDXXh/2bXjWq124y3Onxtixb83Np+vnSk2E8ZJSePSND/2e5mB1HVLTN3e1a/irp
	 Nj1bbv4XKu0iNXefXl+mP1Psp92zammY+hlv3FTA5XObl6Qz1pGZOfgDj4l9VOZfeCf0o
	 EodoXcBuwHRlwkZRlQ91w9pMLsMUTl1Fdvb3o+WtKJBiGD5/X2gTX8H2TK06sdU6ljIgb
	 LP/0Hd8GGzXSpgQnx/4J3y44Du8H6TJt2sFI2qL03LqS4KOqz86hDVntUO1WFL/8sOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416999;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=;
	b=CYmNkYA8OwyKs2OFmWjW6/Mg+oa0QnZihkhcoyqN+UXRJ2cNr+8VTTOowh6NhDq9WgOh
	 /i+HKekQeHa7v4hdHM7HWpX8XDbVOn/MzxpUrn/82k979+OPQ7o70mPOK2rrT1Fn/YWwz
	 cXPpBHRQ+Wmz+q+ZPQeuSRA7rIflbRH/Xv/1KYEDedo+U6M+oj4WsuNofQVXYAgIUPAiX
	 uwT0EArWjAJBTS3J4mInaidB5gI983Fl/sENlKJp9kzQdkhZiqV1sQ4J6eU+bV+dUOGOI
	 SyM8E0hTzDANkS7mGhW48jdWoHFxxXrl9XR5Gbr04OAKoywcbTlYu94bcJWgetr2V3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=4CmkBkis;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6386606A320;
	Wed, 16 Dec 2026 10:29:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6386606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=4CmkBkis
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=; b=4CmkBkissCzppmi6nnFWe0smxf
	YYcvQyDJWLSPcX8lM2YvsY5ZIZWAFfq/Tzc9OpWhCpXQuq/9ZT/+1dDJVj59Qj2JQ5eAH/BfTWadZ
	O+HmKtF3qFcaSHd7GZAPG56xi7v0X7N4/0cPMoL6ro0C1fPlo8lMpkz2xQyhO3oUDmgT4/yE1uzJk
	R3hxjwMMV6nbzdHPpNtW2e8h3dU+AsWsppYvrLGd3XgoqDA7GxriqPbpxDx0o4+HrnNE6Ehs5u4qb
	3XUTHXnavAek5lSlfKX6JXacSeV+4o+txzgxkcqjbkSv5aYyu4kREf6xYZpRwHRnXracowG+DPUx9
	01nJ+K32FV+hbWwY1FacdyFInmqbmgmWB24mAjoh0NtnH9wEGBJMuJKbvL9m2YA8uOuviceEyiKdp
	PakX7eZFT315J3rc/zqm2nEsRRtLR65YHe4mJC6tTGpGLe0EmZkstL/Q2iS5Wv5BWmF0VqpLKTSEn
	E83F1vUNfJx0mmV4Wh3oYIH3;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdmGg-00000003WYV-0a65;
	Wed, 16 Dec 2026 10:29:54 +0000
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
Subject: [PATCH v8 01/23] smb: client: don't add a decrypted mid back to an exiting server
Date: Wed, 16 Dec 2026 11:29:20 +0100
Message-ID: <5f9c84ca9a7578912247a9f6aa7e99d188d5e4e5.1797416283.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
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

