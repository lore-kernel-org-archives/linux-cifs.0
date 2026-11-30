Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036330;
	b=jKVGAaNzTHV5A+MRI84254EldB0mO0BZqzgFM17FEkUQN15Qu3Ux5fYQ3Yw+k3SJzh/W
	 06sYjwik7ATK3bCsO/CQj1XtRd3RbYQ92XW0KG2izuXr7nfHyNDGKuuI6xSVCkFBI/OGF
	 PBIjk+6U/W9aqhS44717P2CQ/v1nXjRWJUAtNyMJrl0jhyBVyTSsN2BDyYdKoXUd1MVBd
	 C2GaLhJ1X47OBpUR7+987cCZ/GizRrja3vsKPtfDtd5BDsZ8exgE/i7AI1c43kIZOCuwM
	 S3nhzEHZ9rAzxWKQqI7txVGpSVIN+NzQIBH/0LFdn/U1WagaY+gBkl/T2lPpqvjrhHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036330;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PlML9uw6Fj5Gsw5X3A8beSvVPlZlRA0YO5mUaIX4dGg=;
	b=VcJy2mbNKhMRJSwLDxeM6bb1qWk17ppF/JMuu0fXOv7sRjzwkL4KGq5ni9RuVkQhZjmw
	 cJgM1YBUtulZs29vm/ZDNmookPGbi9o7xDMRs8I+GiWiHPnE4flqPg/IP/ebJDMwTNQ/G
	 zwI9MakLZSn2JUDSUyp2sJJcX7D3Hhg2D69ZFgvREqDcJF1Do/LR4jUdmRvd1fbX9IniO
	 I0BBIaW20HFnohPwS1PpxkM4VVKACtKyXy+cj8ke+IQc20JxTWOcptI8l4PhveVhPGcnP
	 uRpqdtJ3t3L+pSd+frRqxkJcu4CDb8X85htExbnmnrUxkrDqUT/BL0NdPY3OE8jb1sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=YGgFph5H;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A20606A31C;
	Mon, 30 Nov 2026 10:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A20606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=YGgFph5H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=PlML9uw6Fj5Gsw5X3A8beSvVPlZlRA0YO5mUaIX4dGg=; b=YGgFph5HtxWrlgVHz6dYuyWHS1
	3GGh/qSoAJgKhszs27X+hQ34ZgmCBOdl9yHvdXEq9NmeeLXWQJBECKjCq+h1t4yFWRHAkbKSbLVF7
	6g1D6tgsfmoSTkMtP+h9mIW28uwP8CtqX0GoSW/0y74IyGuU3Qrb9ovWv6fAmUoi7nMJBJzLqYaae
	8/Pc/YA4sGnxykiFAVs8ZRlhluAI5GZI50EwWlLnn4831wR4r1HPoJnqPUPKPpi3dz6MFcMq4kINA
	gD5wZuvt1/Km6J+5/NwGwkKLS+R/XOrHIrKe5kXqVjJz5Miuqu//vmfKNQuVKdRXl6LRen6u0Icto
	8W7bjvavb4xA9Sm269qEoasD9dE46m71mdYrFph3gvct1WGdAZ5gAfPlpu/1b7G4Pr0245YPAv9TY
	ms5DpXvOYNeZp0+k9dwkRXxO7+iCLLVG2RNbkcnd5kv4UwebE18PJYNV4DnS1/akDK9AAFMGK7IxA
	lkU8cHIA0Q2gQJYGZjNMb3bh;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXz5R-000000026N3-34CF;
	Mon, 30 Nov 2026 10:58:22 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v4 13/19] smb: smbdirect: give back granted receive credits if a send fails
Date: Mon, 30 Nov 2026 11:56:00 +0100
Message-ID: <7e6b0feb6d82c3517ed66110ce696a4242bc970f.1796036054.git.metze@samba.org>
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
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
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

