Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077797;
	b=fskkhCR1rlA2IgIiZjBAc9Twgz6SDy+DksbqXwxaatJDJwfOZRL1zTAzIgiL1J9eyx19
	 b63ySvxYIl77/JnAtQqEj0xDycKZQvObLEUcMzHLdhnUTFBtoDdc4swswekj2M1wun89+
	 nG7l6ZsGV7PI6vRygE2OlyAKWlxYfYzuRMF7HSrSmhYsg7Fag4eRDE+gwjZnzbJjoieef
	 TKKJ5L58FG7THGgCPXv5b1Ay6fQF3Izlq6JQ+C6+V4rXMTNfin/Si3HYKF0jCeisu+Ws7
	 T9l0acnqXwQwJGx2ObbfF49hn+Jum/k3qWeO5HSU9/blazkvL7bGrLdSSml1sooVM1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077797;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/mlybLaYL2I68f44399EPDX3qGhkJz6M4SbK9iA2c+I=;
	b=zmg3f24IhN2OdRXmw1ECi8cZcZN+XyDyDilOIWGcjxpXAFa68llUDTvAYUpscyQWDGLb
	 5bvPEGjrQhOmcjNj0UT7EgWqskleEBH2y/Kke6jOkL0ksRzWKiXhBwgcPL+k4qrBlW72H
	 gwS2G4RzwmLR/+PpvCsmJqjhjI+g1Y0yvv1qSq5oeO00072W7nG+RynQiCQ0zaxn646sc
	 Ws8Zfkd77h7SBekqnvS5MwZda2Tiz+Y8SXEI+zV6XPxeEgibrRx3xdlyydB4bofpNjm/P
	 +/l1y73HCcIltYEf5qe3qqFE/ljOxjz6LWJq9iO2V36MT5E6t51RlHunqzp1WyVVUdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="2j/2St+C";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91D70606A68F;
	Mon, 30 Nov 2026 22:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91D70606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2j/2St+C
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=/mlybLaYL2I68f44399EPDX3qGhkJz6M4SbK9iA2c+I=; b=2j/2St+CPO+tW5VGbgEv+40XOs
	w2rtrRlf2k5+UmhsFDjm6N6aI89yxGCJJ5P1VWKby9f6heqJQf8HCaGEcfczoWpL8BcVIMerLIo9i
	EV8k3fnweoru8QpoZSRNQxAw/nJtSXCfYfcYotCqynIRB2+c7GJnO8FFCQMpXRh7juIRHkFXaG77J
	EUnwAqTe0funFF4sozd2T/acc7cBLZimwzDxwemIzQajqSSiZucpsy3nD5AvfBI/EopWHoBPTCmi4
	7ERRey5iGCJqQuQLYZ/i+mu4TViH8mgPm1vAJEKdBoWi8Seb0sCE0ZjcBj9ZH5HvFcBmGby6rgrS+
	nYFY15p+S0TaquTp903n+GZTF+zRH9hwxU5jsPMFok7qHnHfXbJEJOcWRcLe412amgnLMF9YeGZRa
	nVLlqIZtKYAG13SpeFffkwnARHhAPizqvpg7BxdG72H2ylo+ua0AKviin2Dok3Vm6yN8nQqMqbJBm
	l36cYEbJHsdOpBqN3dOqxDAW;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9sc-000000006Lw-1ryk;
	Mon, 30 Nov 2026 22:29:51 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>
Subject: [PATCH v5 04/20] smb: smbdirect: give back the send credit if waiting for a recv credit fails
Date: Mon, 30 Nov 2026 23:29:01 +0100
Message-ID: <839e327c75ba6659ac14a1428326bae493504924.1796077472.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796077472.git.metze@samba.org>
References: <cover.1796077472.git.metze@samba.org>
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

