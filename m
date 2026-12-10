Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899647;
	b=fyIBFsPegazrmZwJnL7z5EvFwE++7gTXz+7j9jpxk4RmCPYA22ECQ2cdViRnK0nFsfag
	 XO5B+aSwwl6vTzpCcyrBZwtw9EIsyiAMh69NMgAwAIAKiKgHwnGYKyiUk66SYXLauId8B
	 DhSRSEO7SeVA7l0H1zjwz7nv03D8vITu8Zyl2KTDemhSIyN2uJ/w03OoB+xTiaPyY2bQj
	 ZWerccFKZ4sS5kMOVIq4ck0fu7B2ga6OBfdXMoI/boKRfntADuBMiG6v+CzEM90RqvF+V
	 4jbYtAdPlCu0W4seI6SuML9ZeCbBX+O9iFMbxjC40xxgN8SLNhKnImhe+6rZbRQl/KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899647;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=;
	b=DYFLdOoIbgzm+y3abO82SUO92xVNtToquWe2Gn8MGTRpxhC5CuP4l/6TcamK6CEnDBMp
	 qW7mtRZleM92I/VreumB/sRUMk8301iF30Gi9T80fpifbqp7nktJqVP14RYNTTNMpxZX2
	 4SdolTd8+dHCk/JguiJUibehBmiHSRZFkmQG/4z93FwgtkaHAmZAd5YaiE8B0UVzXpGe/
	 /TLSy614p3wqWclVDHsv0q+A1U4gTwRQEVwIaKv9MpsJBdrnZlfC7efA3rXqcCn0mJmxa
	 Ownid+gtIWYakvXJ3LV4zZC1M/TkaUjHdah7eMN26YAcWrke6xwdvXpF/iYb+oO8hig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=15+n9t9N;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC40606A32E;
	Thu, 10 Dec 2026 10:47:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC40606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=15+n9t9N
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=HkaIbfx7ZVSzG6WjU0AcbVaNbcWWn0VfEvPX/zfPFLE=; b=15+n9t9NrfTai+qx3ea2koRadr
	6vVkJxX+kyYBVdokoNtW5JCdvddt2Zi5qiue6eJhLZoV3WteYKDV3QsY5naww9Ye4HkWHBraRGVtJ
	3YZ8SP/I5NZb81j/x+/tSR0xPu5d6oo4WWCynBQvPCmN9vjQ5T4s2Yevo+OEBylUjeTeqsxgu+zI0
	eDwVv5sKB5Jy0ELJe/bxCai0fyYpNmP6JORCp54qYAo+EzWfrUUW+d+CpwjQbz18/GKAKu/thRx4r
	1Lc9F+JjV5SxyK/ep1drAU5Fy4k4VVMy5dnWzliTiRNsFW3e9IfsJQSdHD6bt17tu+sRKBDwUShWl
	lDjADxvC1NFRzPoROhK47LzYLD+CulYD7cTQ7Q7Vf6/u0Zp59z8pwQr+t1jgI+HyEDDpn404Bw5cu
	3+rXv3FwIrkWpuEKpCG9vHypvQcXMztuv0YKj8wkFf46bYWP2HbegPt3lHb7GkYlraZUIHWGNZxJJ
	o+UlyjqC7TRioBx6Ws1Kissy;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbbgJ-00000001qHy-1243;
	Thu, 10 Dec 2026 10:47:23 +0000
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
Subject: [PATCH v5 01/14] smb: client: don't add a decrypted mid back to an exiting server
Date: Thu, 10 Dec 2026 11:46:59 +0100
Message-ID: <5f9c84ca9a7578912247a9f6aa7e99d188d5e4e5.1796897634.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796897634.git.metze@samba.org>
References: <cover.1796897634.git.metze@samba.org>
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

