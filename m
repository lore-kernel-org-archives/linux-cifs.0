Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943163;
	b=FrzzsGjbCFrM1mKi11H1N8axKo+4CISFKPEh1GZEf19qU9qPeJ88ptPIJCxSY0IImUp7
	 w59NODbbBTDKUqv8dQs2wGhsHh7DLBwhonUzEa3WZdvMJZ1NqEfYqBoNAY3zSMCd07X3M
	 jgMe4U2HyllaFPVcO3RDmpFQulgZUbegCl8t4MMuu9GdFH+jo4TZgS+MsZfGFGM4oDT9n
	 +5lAC5AMdDpWHpCa5JAPk6vepSJzOo3RBB/Jrgn9ASs4K145uqv7IL10+12QdWCZctVU+
	 +XPnKSfRR1ynLATSAHlH7AqKXXCS0baPq/yh1bzfkERil6M9dBIp7eT776fkUJcGY2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943163;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n+cznVKVeK5eBOmjTtcLtZhhSRsczIsKfVh7hQ3kG4Q=;
	b=oZcsRwOlAUiI1qQBQ2a72hBqAjv+J6e0bzJxv8XpZ6GUe1Nxf7VKSpGGVnvXmQyPR0XN
	 GrOAJ7Smp6myiPeupD7mvleAoYtpSk1wcEp1myfoxpdgpJFsGTK4iEiZ/pT2A3v8x5Rpn
	 or3dyxf35IKCMznSG/PaMycpcAQboYPBgjWMwX56KolB9F4mnpzzAJm4TzP2nemVn2jeR
	 E8cm2Y3b2sWHbptrPnG5gyKxPRrr86PlyudCSuPqoeSsrfS0BtsXqwDmFSGp0qDTD64xp
	 6Di6rJljOxDQjs3Kkx8SR95cV3dYw5QY9oudzXKcUgNa0iXtYSNi2ndeh5dCGmzA74w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=kl69e4Pa;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB21D606A327;
	Sun, 29 Nov 2026 09:06:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB21D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=kl69e4Pa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=n+cznVKVeK5eBOmjTtcLtZhhSRsczIsKfVh7hQ3kG4Q=; b=kl69e4PabYj1T0cEznHOYMYq8a
	ecla0R2WBQT4LsR5SO3mi6+yG8AowQIcvwTDTKLfL2x825Lygl4AcyvOFp9CN/C915s+lL/XX3BJW
	chX9i4y0qICVcdU2hUY1sJNJLtmmpQkNtBa2JijWCaNyWEEIJqKvbVc0IhnAOo/9iYT3GAdKehR7a
	ujHJ8h9dhzGQJIAtV1VZX4JkVFwpffVdrqzsvo31X0rKnkY1iogNrirT1SEuFSLn7A+6OEuIieHKL
	hECVY4zpd1vjxmcTiCvFfgENWxyJuiervUov0zJ6S7e9Hwr2rnwU3MwOMV57cGZTBkr96WIL9+NMU
	+y3IbtXTQ3D1YcowJmu1a1EmARc8LP7CfTRKQFEL0GdIt6peiEilMyPdJ4/svYkKLVC977rrU2Iuk
	ti0fLRICIV/KyP8DS3BM00a6LOB2NfZfP7hEW/mp+1KlWWiwONlx8+DF40UTJrwYyqwVvfpkBqUBJ
	rT7RWyVebPwTa4v8xg1wDpeG;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXaqL-00000001mg9-1vDD;
	Sun, 29 Nov 2026 09:05:09 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>
Subject: [PATCH v3 04/16] smb: smbdirect: give back the send credit if waiting for a recv credit fails
Date: Sun, 29 Nov 2026 10:04:21 +0100
Message-ID: <005269c5e46f312705c7fba42fa862b06b96b6c2.1795891083.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1795891083.git.metze@samba.org>
References: <cover.1795891083.git.metze@samba.org>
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

If smbdirect_connection_send_single_iter() got the last send credit
and has no recv credits to grant, it waits for the refill work or for
the peer to grant new credits. If that wait failed, it jumped to
credit_failed, which only gives back the local credit, so the send
credit it already took was lost.

As it was the last send credit, sc->send_io.credits.count stays at 0,
so every following send waits until the connection is torn down,
e.g. by the keepalive timeout.

Jump to alloc_failed instead, which also gives back the send credit.

The error paths of smbdirect_connection_send_single_iter() also don't
wake up the credit waiters and don't give back granted receive
credits, that is fixed by "smb: smbdirect: wake up the credit waiters
after a failed send" and "smb: smbdirect: give back granted receive
credits if a send fails".

Fixes: 93ac432274e1 ("smb: client: fix last send credit problem causing disconnects")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/connection.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index e375584ab447..c50096e605ee 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -1184,8 +1184,9 @@ int smbdirect_connection_send_single_iter(struct smbdirect_socket *sc,
 					       sc->status != SMBDIRECT_SOCKET_CONNECTED);
 		if (sc->status != SMBDIRECT_SOCKET_CONNECTED)
 			ret = -ENOTCONN;
+		/* we already have a send credit to give back */
 		if (ret < 0)
-			goto credit_failed;
+			goto alloc_failed;
 
 		new_credits = smbdirect_connection_grant_recv_credits(sc);
 	}
-- 
2.43.0

