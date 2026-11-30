Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077864;
	b=XaNy4roUG6qrNmPmrThrxSXEr1BvpRV9KafiuKzH/pjF77irMrrsc7iJyRe0PJScEdTO
	 48XdN5LLQ87EpgVawR0qGkgWHrx3aYjUBqgpUd+I308Kf4t4HZ1FbGCHZGiFhHwI9gCkp
	 3joTWnt9Wk8UeL/T+h09I2FIY1BO1uO34ryT7YLNGpbEG0StRdewegp1rd8qiIVBdDgAM
	 zAjvo8Zp80dN+jSAYAyQ4bHYrHXBhLo+5Yg+F6jF4D/7LmKRxbWk07ar8izCGvr4zz1pv
	 6xZplXI8inLB9GbovbeoxgBDuxNyeZvpCv4tsQhbawGlSQZ58tnzptIPxdBbKOSzHcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077864;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+yHdVGcNaa22pH1H4dU275bKncmdPoQx5qZx0rforDo=;
	b=cqdsmLFNhg8xlatMWyZWmeOB2Hro6Akfjs/b4I2+zPvB3hK/WLPIXWKnJSQGjOyhNBAi
	 Z00QaxYs4WkKGPs2pP6GHAMqNMi1j+zSJnuDqA9JpcgrYlvnVPGHdyTEyUs69d5vpQrh6
	 WvN0963YAqDnamQ4wRoUOlWsl8HNMyIB4DkdPA/G9IBrQhkgXRUvvUtioJ1mAboKKU+dy
	 Px2RIb0se/V4+gEKCutVuBFxq4gsvq8UwM+nPSOncw93MW8Za/M3NEB29M4Xmv8vy8azu
	 MCKTOAo0AJSWvp66I1ZsAQgFKZ+FcGryfc5P5kijafhX5tKKL5btTgiZeGW8VFIn59A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=lq0olzR6;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20509606A31A;
	Mon, 30 Nov 2026 22:31:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20509606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=lq0olzR6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=+yHdVGcNaa22pH1H4dU275bKncmdPoQx5qZx0rforDo=; b=lq0olzR61YmfcMl8RinGwtLWBm
	pIR9IPtBENtPZReBm5KuZB4NWXJxLKi0jJ/vZQSXcmZ6p5YB9XqWUcmZP5u6X5X+l++DEQcFDb+Sh
	+L6aQ14lDuKuMkfX/eY/9fVqdTe49pmDAKRZ8xim9ae9NucYCLM2W6YBsCj1Kt5Hy7oMHG8f1CdW3
	r+y3z4EyD8lhZiW7OnWV2+KgBVSyEbyoiW1Cgiy5i8DGqDK8zKb+OopYTpw7Bmmp7AF7w7XoOJuCf
	FQiYdOtXUeDVSSjiqXvIt5Hpz55EBBB0annC7Z9BUQYAHZHOe3NksLf2broBuhsBxI7MNp/+OxNwB
	uFB8HTjFMe33Z9TRHZgrPPjlM+KfJc2UU2+Y+H23dIE4ZZOiQ5Wr5anyUv6WIKweVdWHvHurJboSw
	qHTpcdriSutVLI3eDVlVWH7pcJ7CYbATRnftSH6TbXmnTz1VNuyoJzPC1YTzNsTX6tmB7W6p5wF1Y
	n27s33eSoCdrL7eHwmYI2Fo3;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9tj-000000006Tn-1cD8;
	Mon, 30 Nov 2026 22:30:59 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v5 12/20] smb: smbdirect: wake up the credit waiters after a failed send
Date: Mon, 30 Nov 2026 23:29:09 +0100
Message-ID: <1f5243e69d7c300463287c100d3661f873c8be64.1796077472.git.metze@samba.org>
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

The error paths of smbdirect_connection_send_single_iter() give back
the send, local and batch credits without waking up the waiters on
sc->send_io.{credits,lcredits,bcredits}.wait_queue, so other senders
and the immediate send work can sleep while credits are available,
until something else wakes them up.

It also gives back the batch credit of a batch of the caller and
clears batch->credit, so smbdirect_connection_send_batch_abort()
doesn't see it and doesn't wake up the waiters either, and the credit
can be used for another PDU while the aborted one is still in the
batch.

Wake up the waiters, like smbdirect_connection_send_batch_abort()
does, and leave the batch credit of a batch of the caller to
smbdirect_connection_send_batch_abort() or
smbdirect_connection_send_batch_flush().

Fixes: 54abc694ebb8 ("smb: smbdirect: introduce smbdirect_connection_send_iter() and related functions")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-a2180487-c0d3-4f9a-92d7-208e032dd966
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/connection.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/fs/smb/smbdirect/connection.c b/fs/smb/smbdirect/connection.c
index 0e5bf32d70a6..475ec88c238b 100644
--- a/fs/smb/smbdirect/connection.c
+++ b/fs/smb/smbdirect/connection.c
@@ -1371,11 +1371,21 @@ int smbdirect_connection_send_single_iter(struct smbdirect_socket *sc,
 flush_failed:
 alloc_failed:
 	atomic_inc(&sc->send_io.credits.count);
+	wake_up(&sc->send_io.credits.wait_queue);
 credit_failed:
 	atomic_inc(&sc->send_io.lcredits.count);
+	wake_up(&sc->send_io.lcredits.wait_queue);
 lcredit_failed:
-	atomic_add(batch->credit, &sc->send_io.bcredits.count);
-	batch->credit = 0;
+	/*
+	 * The batch credit of a batch of the caller is given back by
+	 * smbdirect_connection_send_batch_abort() or
+	 * smbdirect_connection_send_batch_flush().
+	 */
+	if (batch == &_batch && batch->credit) {
+		atomic_add(batch->credit, &sc->send_io.bcredits.count);
+		batch->credit = 0;
+		wake_up(&sc->send_io.bcredits.wait_queue);
+	}
 bcredit_failed:
 	return ret;
 }
-- 
2.43.0

