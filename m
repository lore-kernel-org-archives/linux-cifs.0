Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036206;
	b=EpqwmUvt7UaJQ2UIaZsykJuMRCIP8XQqRTfvY+MUFsj/XL5jmZ7EDsIHfahXdAX6SFI5
	 aKwoAdzCW9Le4kCkDkxYG7/KHkEhiF31p5158YTBKWuXORs1P4gM7D66mMG3ceM4DsMOQ
	 OpXXMz8w83UFGG5b8nSaDNcN9sm6+vfTSy0nDKS8TH9Uf/WcpyPNrCsaG6dX7gnNg4hnw
	 2Sy4LXw9qESlWDvfMZTvfril/2LYEGwyXr7yntJB0zfd5MITevb4uqnxElgm+4gTosRot
	 uzEHZYmN+bVBM3RIMfyd88VFHvxfvBURnTwzF6JEQysRXVYF2+v64xK9D7gBdbA86yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036206;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/mlybLaYL2I68f44399EPDX3qGhkJz6M4SbK9iA2c+I=;
	b=bc+UxiezHid4PZAN6VrD7DCxHdshIsAJt3aqJZq+bT8beOA/rMszm42kSppGp3Kz9U5h
	 hUY96C9p/OqNKlWTjGATaXfWZJLNnKv/c4SIrnRWExTpMSX3gI7XJIpGaRnaDDdKrG4Rl
	 ueGJ6FMra3YUxnqMo8KGBNiKSZTUD4+ubgusYBsz5CCM95L2/iC1WGpv53a8915FCChFY
	 WhVTj4ILChwZyAYTLSyKtpNBvRDLozw780zD1XEPaTlC/Xm71OCag9E0/w8ZHFhGp3zhv
	 lEfAF69rq8p3u7xXkf4tgzw+VJ2CET8gsy1wz2HuLn5vqOJl2KdF6EpZCfx8VKiP86A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="deWL/CHo";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8A64606A325;
	Mon, 30 Nov 2026 10:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8A64606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=deWL/CHo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=/mlybLaYL2I68f44399EPDX3qGhkJz6M4SbK9iA2c+I=; b=deWL/CHoiEbhMHSpULUQqsw+B1
	Q7FoOiacWWMOuH0CkqkRLrzs/QU6clfBEnll8sZGpfyv2GMw1UI0kL3NNF+0EZKi9H5Fk9ZeUoeVT
	7cdf5nXGjbB8Vdieg+Sl9/M8uD25axjlcnd0rBdIE0EHt3gmAPSry/C/BKG3leBMyXFgSFFcDsFU9
	pYbZXx/KQEVJN3JMLiyp1443ZUrcPoqpjG6jRsWkNUffIovZ3jPkt0KuWcRocDqjwqalu9YTp6Mc7
	BmPRy9ZEvUwxwDxmiXKFg0xEGvciBYVtKCkntpZ/xf8XDsuLsD2U4Hu0Vd9qKdB3pJwpLtji+IUVx
	RMiJZiP/gEycizv0rrjp6OmLl5+OjVUgYxntzcB+Bd2pMLn427Mxj/tvT6HVaEwU+EtVkx1nxuNEj
	jRXb/tX6Dj/9FbIsrVaPm5TKQYJH9+j6vqJ071wAexDJB4YuLhiCdroLpFT61VL8FfjFbmHb6IkuW
	lZ2Nn5fek7MPLwzRuPzpuwGV;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXz3q-000000026BD-2DGt;
	Mon, 30 Nov 2026 10:56:42 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>
Subject: [PATCH v4 04/19] smb: smbdirect: give back the send credit if waiting for a recv credit fails
Date: Mon, 30 Nov 2026 11:55:51 +0100
Message-ID: <5e661b11cb94e2bd82931c51686f69c72fecae60.1796036054.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796036054.git.metze@samba.org>
References: <cover.1796036054.git.metze@samba.org>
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

Fixes: 8cf2bbac6281 ("smb: server: fix last send credit problem causing disconnects")
Fixes: 54abc694ebb8 ("smb: smbdirect: introduce smbdirect_connection_send_iter() and related functions")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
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

