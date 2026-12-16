Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417417;
	b=SZG7kukGBNVt4RU9QL3+A06lgld9nRhG8AFkQggt+1YiMLd22k8QGNbFCYPA8riRz2q0
	 5MV9tqGbkT7P1672E2GtqAdeJ/55iSrsGkSoOnUO9s4f86MaHVoU//DotBIqjtJ5FeTux
	 I8nT4992C5i8qAU6Pvon/CDKHJtxtYqu8/Ac8UnrOVL7Tf+MYaYhul7PYMfai/V1Kq9GJ
	 mTrbsTEBRxvKsPA/s0LdC0TvUtgm0EiV/m2PbSxgXAql13Je6Gf1cRFdgVgO1JSOOFi9y
	 M5TUETlwzJw826csSqoqo1Y4VeY3T9kPoXbbPafYVG79cOVvqTMQyY+zLaV6YgOOiBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417417;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=z6Plb9fvPw+DWvkuQQP742r7Nil1vC3xs919LOC00Gs=;
	b=CWujmGJazNa7E8ZAc7qF0Ukexml3ZSq+TOZpt6TsqPGui4Fb3gH3Z+rb+ecKvYaaHb9I
	 sVZi0NDPn3NxOkXfU1JMKmatXWsmEiKNdMawLK+nU1FfZjwBZ1TTLTcGKV1e0pAdZAC2W
	 X2d80vm3yLB6SMaoL2MNrfbSEW1BDSfy/n27UuvheanYcMA9Sza1Uf9NhyY2POdF8deDM
	 BRAQSnI3U8G2Osx1agA6YO3U47Dyj5mX1uBIKELg+EU6X9w2pqGtu5y4kWtRwu7zKae8P
	 mDNtlIMLkwhkzyCqPV4S+uWf83D99gYWLMwHv0RKytJtyD+2mvWz0Su7yeAxYpc8IEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Tz6e5cSv;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA2AA606A320;
	Wed, 16 Dec 2026 10:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA2AA606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Tz6e5cSv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=z6Plb9fvPw+DWvkuQQP742r7Nil1vC3xs919LOC00Gs=; b=Tz6e5cSvqK7G0hkHhVuFi8lIVe
	LQ+rLBh4ur/BFugtZv4iQ/8N0KpNJPY1RjlFM8PTDNz2jN7QOx8noM0oFMEdbwH4gFUaAfZLDKWe4
	ZJAbil+Gdho1BmNEpKxMY3l83z/0VyQNCy1lf3mh8ztRcI5CiG5guc1eR01Xa1OQXqqDias4yLApZ
	XYNFVvlQglkmUvi+123gdJAUjZytzwd+DfWJc5YkNl260OhogWXjioW/wT2Z+nkNllZAWaocE1mgv
	ngck3il8UIdVwKH4AfYW5TGNn3qrDZqiFdssH45KkkasGB41qfeHS3JrpBYsctnBoXWxQpFk6Qx7b
	MXS5f7kB0oXMY5sWpjHav3RT7LgeeLrkV7Mph/Cj+iwTHFTEC5rmA2+FLukSO/gAZhCOB/BZivKRC
	igseRPEAReA11Sw44xACeS1uzkAi1+iD4CVZfZAvxjNdZvK0hgJt2TctdFOGUZ2zJM/h9x9OhxnVx
	ME0Kak40gvfO75+moX5T4E5E;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdmKA-00000003Wwu-2qbv;
	Wed, 16 Dec 2026 10:33:34 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Jeff Layton <jlayton@kernel.org>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 23/23] smb: client: pass MSG_WAITALL in cifs_readv_from_socket()
Date: Wed, 16 Dec 2026 11:29:42 +0100
Message-ID: <07e28305135c7c16c5be2dcac6da5a2971d443f7.1797416283.git.metze@samba.org>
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

The callers want the whole msg_data_left(), so let the socket wait
for it instead of looping over short reads, e.g. when a large
response arrives in many TCP segments.

The loop is still needed, as a short read is still possible on
timeout or signal, or if the peer closes or resets the connection,
which is when server_unresponsive() and the reconnect conditions are
checked.

Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: Jeff Layton <jlayton@kernel.org>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/connect.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 4b5d9b553044..5a6641966421 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1068,10 +1068,17 @@ cifs_readv_from_socket(struct TCP_Server_Info *server, struct msghdr *smb_msg)
 			return -ECONNABORTED;
 		}
 
-		if (cifs_rdma_enabled(server))
+		if (cifs_rdma_enabled(server)) {
 			length = smbd_recv(server->smbd_conn, smb_msg);
-		else
-			length = sock_recvmsg(server->ssocket, smb_msg, 0);
+		} else {
+			/*
+			 * MSG_WAITALL avoids extra rounds of this loop, a
+			 * short read is still possible on timeout or signal,
+			 * or if the peer closes or resets the connection.
+			 */
+			length = sock_recvmsg(server->ssocket, smb_msg,
+					      MSG_WAITALL);
+		}
 
 		spin_lock(&server->srv_lock);
 		if (server->tcpStatus == CifsExiting) {
-- 
2.43.0

