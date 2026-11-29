Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795943368;
	b=EzYFuIIQ1oVyOHNuO/kzWy0ZrrL8ihO2Qb1M9xHoiLDaEbTKFR5nJtVn2r5gRpqnOSag
	 gHB3+M7jcY/wggaGyPimP4JcCl3MBZ1wAiOLNH2Gq9FqmLf84XwLy5An/rAu47XeFSuWB
	 iSOUh3lniMI7OOc/kbu8S3DXEUXOnE6d9luYf4f/WOfmW3SXlQVo5TSLdGlR9H/phYWN5
	 zC70ui3a+FUU7CdY29Tyu0ttaFMs4h5v1oTfXom7At3VrL6MXMTqRm3EdDLCHjDW8Bzgw
	 keBA0bL3UIvgxL/OhxsuaL7UYG0tbmwH9T6s6zSZnKQ5Qgot12MkaAvvnqYPQbVHmqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795943368;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3L83qenS33Xr2lxP/QZx0MZe9kqdFQ2oPi9yiyYjFHo=;
	b=kPvR5FpPF/Vwpqfbzu257I4Ci43j8A4s4wkTLE51cgLMW8+PCt69Du6RDwG9T7Q2q8vB
	 u/IJIwO00hqrxx2/LCXWev0mptKrLRs3Z+FbqSHbqhzQgZxm3w3sHerulFbX6Bxunh6R+
	 hshqXpk84XOr+x97h9FXV3rfDeY3xQLz7fkpgs8WnHyoowNLtM3ZTpC9nZTFNZ58HAAP7
	 ABQ9mKpreKmelLGrWamDz76syE/JbzszNJ+gIemh7grQwz8lnL4fvYRHLiV53kilXCJQe
	 e1vDdJCnLZ3jurkvgls7LsZCVdZ0MOw5fWGpsQXMfCaLc7SCYHKVJ1P/nHnSItMGGqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=LZtUjw9g;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DAFC606A31C;
	Sun, 29 Nov 2026 09:09:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DAFC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=LZtUjw9g
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=3L83qenS33Xr2lxP/QZx0MZe9kqdFQ2oPi9yiyYjFHo=; b=LZtUjw9goK5hkgPPFhptFiw6Fx
	z9K0piatvgHYBqjhjAnMJFzN+8oyYZK8xc1nBA3dgRGuCtxrtVe3JCA8Buysj/Bcpm8iDUletKo4y
	aXIN5lnEF8YMLCZwgQ76DEp4uOf8ch4E34/cyFWX/QbIzoQZNBMJg5wX0jKJpiPCtLI31VYqeeRjc
	1RMeCNVTn2OY+WPgk96psQkyi6O17om2Sm8QWgRg+wvrXu7U7CV9coTBIMIRvTxxyLX6IVAjkE+HK
	Gk+QEcO47SrPhAinxzTSTvvlRapqaM+31CR4D21alEwwvgubkevZx8czyh35NffbRnMIrd+NiZP+M
	vyWT9ep1GJ2+gSvq66DSliLudlSxRPwTFSpJkIXTxKsHQp/wa79koEo9Jdudk9B1oURoFrmFPVM0w
	YAqDY2p/PCHJperUA7NRQlQy6Xw2Onz0e6mPdLP+NYB93txBsamw7CasH4q34HgpEf0Fc+CIdNTL/
	0/I3qoDJJ5fEsrUTOvDpKnPE;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXarF-00000001miw-1lHV;
	Sun, 29 Nov 2026 09:06:13 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v3 12/16] smb: smbdirect: wake up the credit waiters after a failed send
Date: Sun, 29 Nov 2026 10:04:29 +0100
Message-ID: <e868c7b117dc578014d3cbeb1bfbeb1c6800fabf.1795891083.git.metze@samba.org>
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

