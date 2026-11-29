Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943372;
	b=rLOnX3dgwZU5n7YOxRp3SeyZqD3qjITUXkkAg9e7omeI+pKeJ5BHjmQgBtSB8Z6nm4QE
	 9IuKPxpCBgmcjO491NiB5ZSDfZGOI+0OEik1fbcB/Qw2N30NDaLYs5Ggq1lDkpEyC/yJT
	 Iu7TONBGRewXB9JRnl1rsn5cUS2a0LTMYXp7cYXdzNkhPBgXtc5lReGt7nZH8p9KGfqaY
	 rOW2wz5vzwT7m80cquYV3jTO5HLszztd3/Jr/DGUq82WKBdTNpc7A9IlXifyYJ40A2JCz
	 1Pu7UdvZGe7k+4SS0qfjdIWjW5noyWMhlc9HPno6quWJi1myIFk3XXYbgW21amIR0Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943372;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lbl6J56X5eZ9l6y0UCXjQZc1hT7b7Ntw/7bb//y3pKs=;
	b=KKt6dK7reBwWx7g11TO6kgOUkHOCO+erjktTUCHavTYKHggmm98BwUKy30G50HeHG7cs
	 yDTw8QW4vg+0JkmMnFoDhZOEuRkAHXBnpZUHKk2Gcg69ZiQH49gfgTSLaF0vLBEa+OVZs
	 /rnMerWQP3lQOqryiCcy937VB/ApuS4Uv6/3poN3MrMKj20sSlBRdEetMxThJsJPCv5Yx
	 I02tqIRQRPgYv4TLI6uuzsOOxURzTMQ347eDvBTiQs/nxUISsdE60nWKE5JKx3ZqhDE3x
	 zfCa1XZ6FN9F+UoBDPApQdIhj3hqGlNv8797CxqTeCv9TXxoKWNv6xZVAP0230DAN2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=pcMuzXh3;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAB4A606A31C;
	Sun, 29 Nov 2026 09:09:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAB4A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=pcMuzXh3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=Lbl6J56X5eZ9l6y0UCXjQZc1hT7b7Ntw/7bb//y3pKs=; b=pcMuzXh3ee4aF80ZuoZTDHWV/k
	ZqjfwyxmXKBp02xxlysD3bCnTfpaC9nyI8CN4a780HXLott02kIYHZJz7vQzCQR7/XP9trXdzkg4a
	TB7p9oVZGtV9i2+CFpbLWg4/LiAysHV38FWgvj1bdMLOXrRR6RP1WtD6SxIkmC/v9zcuZgotCJGx3
	6eY+jJsUsJkR72ijnnp4pqkK/kvCPpumEFSffjTM4Hp2/v5IfI7r373FoODFynwFMfIweDlYx+ShT
	Vo6fWF/7IW0GhcaSuA16qFsyjeLyvx9UtTB/5yhiNOHVNYQVFLdxqaYdN8MXIEUEB/MZEsgmZiFBV
	uJML8BIR8C3F+BLr1vSNIWZRgKRpLCRz9YWVvLqTrvaflClA6p8qYZ+3exF9IJGzaVCD+Btvy3p2z
	14XxhZz31c1fAsAuB0aCev6X0zwz1C4UpdiNWDlDCJtdjvaEHa3TrcFyAWZwOfi8kOEgNHXUmnHmj
	Ajucq3yOrqHkgGnVp5Jn42BM;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXarU-00000001mjY-3w7o;
	Sun, 29 Nov 2026 09:06:22 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3 13/16] smb: smbdirect: give back granted receive credits if a send fails
Date: Sun, 29 Nov 2026 10:04:30 +0100
Message-ID: <66f1b8c6afe21d039f8fcdc54c52da3b1d817fae.1795891083.git.metze@samba.org>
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

smbdirect_connection_send_single_iter() moves the receive credits it
grants in the message from sc->recv_io.credits.available to
sc->recv_io.credits.count before the message is allocated, mapped and
posted. If that fails, the peer never gets the message, but the
credits stay accounted as granted, which permanently shrinks the
receive credit window of the connection.

Give them back to sc->recv_io.credits.available on the error paths.

Fixes: 54abc694ebb8 ("smb: smbdirect: introduce smbdirect_connection_send_iter() and related functions")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-27f04b17-0356-40b9-94be-b0b865fde826
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/connection.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index 475ec88c238b..40b45759ebb3 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -1370,6 +1370,13 @@ int smbdirect_connection_send_single_iter(struct smbdirect_socket *sc,
 	smbdirect_connection_free_send_io(msg);
 flush_failed:
 alloc_failed:
+	/*
+	 * The peer never got the credits we granted in this message.
+	 */
+	if (new_credits) {
+		atomic_sub(new_credits, &sc->recv_io.credits.count);
+		atomic_add(new_credits, &sc->recv_io.credits.available);
+	}
 	atomic_inc(&sc->send_io.credits.count);
 	wake_up(&sc->send_io.credits.wait_queue);
 credit_failed:
-- 
2.43.0

