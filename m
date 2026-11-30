Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077873;
	b=I6Kkgx/FhooyzEt2c18pBYGqZOnhJFwaF1XD9NZmR95FAjlymuFwMx9O1z2rJM7TvnWo
	 FluZZvBhgygZC9+/wqd8Wo1s72Fq8El1Jg3AfMPkQCU7kDNQyLIRkBs0UeSpkGYnkWtVm
	 kWEXDlZwEVYobtphuiCW/i+9qQoX3re0zo/kXnCGloNu31QbRMYPzWIGE93HlntdZJQcC
	 m2BWqVwoLlW4LBRDuwv65KysOYszwuH1XwSw/YOmy3qHGgddDGxBltJKYXNsyM4h+Xbdp
	 G7rWuowwdn965t3neWryNi7DQUPzyWJ6IyNjwXzNOOAaJcQZDmEg1HM+ZUySarqP4FQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077873;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PlML9uw6Fj5Gsw5X3A8beSvVPlZlRA0YO5mUaIX4dGg=;
	b=ZYck0cs0v49/Ch9Rf3VFMzwMMtYnGinA3FSEyRdmz+6xe/sfCSfxdrTp3dLcLhqemYHP
	 +8JlPKXLRpP8Bh1XPULCyzwzQmjTE39hAv9y1qQSkgaTMoQKD/068Ingf2F05ZCNM/RnD
	 63yCz5jqI+CTnh+39EcWDoVmcpwjInX3eTi5VJ12H4YQkiTqXcaeMfsQMDddF4kBHrHiy
	 Q4HAyxoFNuIzh1UTB9O4ebEOfqBzI63tJuVFFQca7mAqfdSLSUjpTKID2UBE/KLuDLz2k
	 QcP3fIWBYKYYQ2kkuYOLCJ5Plv7OBh/1ABbu392DFk3NYeta95zqSOQXWHEFl7UE79w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=C6x1IGs2;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EC3606A31A;
	Mon, 30 Nov 2026 22:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61EC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=C6x1IGs2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=PlML9uw6Fj5Gsw5X3A8beSvVPlZlRA0YO5mUaIX4dGg=; b=C6x1IGs2h93zQ3tXaig7zL487c
	52FCe8cmpRK4uU08++FWKYdyUJqh0EePKax0pYygXRYkEk/lLFVZGVlRXI+S1WPf/ozmoTx1ZWoLd
	4FMlVbquBtVw33FmSVOebnwxMi62rSuxP2pM9Nx4KvUzYwNHQ6YtobYhhc8Ai6myj2R94zkujBx4h
	HzKxbZ33PORzl80N/iNYq4FpFru4pGbfPPVj+J4KtPvXWw9/lN7qN6BRpUQG4im+4Tq44jVc4uMOk
	/1KOaEhs1sxp0L5QNFr5lGfjih/6/LPVE75ZivrZ51O9xEPe4Z/h7WObTcy4ois73GZUC83up15e2
	j1jYDpxlK/N5gTVej54C+jR0L+sg6tDvmAIVkzrfTYzbHMD8KywuFs/RSZN7MTALMVdvq69JfMNOx
	9FuNXQJrJGKnMxzGHqfUb8W1aYHCvt2/Ce/xbw8oMtgBJRCDFhrvjadwwzZNoascskh4B95ZUGHNP
	wvSmKw3GQaxO1+5AtiyJnNZK;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9tq-000000006V0-1IQO;
	Mon, 30 Nov 2026 22:31:07 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v5 13/20] smb: smbdirect: give back granted receive credits if a send fails
Date: Mon, 30 Nov 2026 23:29:10 +0100
Message-ID: <473b33c4b1eb48143192a1ee450c192750408b5c.1796077472.git.metze@samba.org>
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

