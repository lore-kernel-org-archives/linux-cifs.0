Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036330;
	b=2P1qB2E8FioLlNFNImWjERtX7mEcEf7kUUXiMskyzMGAhILxH4FOczpctJjepiO5gj6T
	 gT38CEuQWvddeQ8pfO0GLyhSVIE8USXt1hzdkCl6tUyY0G8zZ71Dn9cHjNct/Js41UYbI
	 YO3G82eqI+Zj6CCnwYzz8WIWKE9rhfkuyiMrZboLD8R1eNVsKU4O5KIXcf/vDKONFn5PK
	 29HDsrTW7J9X01CeqdDlmEj5emariJFemtIe2UfUDEGmc+HfFoGJzbDtzzud0EoeEAY8O
	 sKBz2baCO7EIU9j5+X+MQkFupm5LzQhBW/OUJXhHkAcbC/blaLc/74EpgcjBg0lvhIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036330;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+yHdVGcNaa22pH1H4dU275bKncmdPoQx5qZx0rforDo=;
	b=uwGcJrfi2WHp8B1Z+xdZkFeyhSuxslXN7fSkulGGf3btg9+PG7Iaj68yeTk38mbqh6Fq
	 MiDtKn2DR5AsUl93s/H0NNfwjMWirdTYOyaQhPgI5IhUpH9V8nR6IiaV6E4n/dGRZ3qGG
	 hicE3nT0Hz+NBOhd5Y2gVP6YNHw7+PZeAC4tshiCjAw46dv5rLTqfAopWPlBbhuJmhs9Q
	 z9mVJ5+ISp8HrjRl18oYl9k8QYJUsXv63oLf9inukEkPYF6lmIlOYT7U/m7xASBOOa/Zk
	 8saVnTKztuYj+l2LDAlYKanSMwOOlFi5Lkms0y9nFvtjZL/631/labIV8sxViMMkeew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2BugVPnY;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98A78606A320;
	Mon, 30 Nov 2026 10:58:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98A78606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=2BugVPnY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=+yHdVGcNaa22pH1H4dU275bKncmdPoQx5qZx0rforDo=; b=2BugVPnY3Ltg3knsO6x7r97nsV
	4vmj2r/2uR15nAt3glQKxXWoX12v8Nm7NNqDValLtAEoyZdN4FZNoaR6tiLOz0vn1m3jbJ3SRTsyq
	vdGbxwfqzQ7Rd9hHSkxY6QUSLP85ltdNkebcm6DcF54FaD/jRAxvFRVJ8Tx31NV3f0YTKjiMG4HZv
	coGMrpfaFY+3sH1UhBO9iuCRjQWm7KAbqhGzLQqxYvpby36ppdC5rlBLJkBS5PNI9uLcGj9GVbi6J
	0g3ebAB2rnSKnqyNUasOY9/gGqt0U9+dUh02A/6Vq0LEygtnw2VDM+RhR00z8G5by4Qc3+jxD8bTf
	wPzwDqteP9/zWxmgb0lZDwvOODow2Kj6yByL4gZjzcSQQycefZrLbj4Yw99Ak3AqjjU9A3qLoLD2E
	b/ZRGh/ec7+xFFZr5BNTXVbHJFdIPmIFa6baTYeiTYOLZUI8YGIz9yaF6Rl5zVcLnnI1X5OWZU5kK
	Rv8ABC1+mfrgcr9EWm/2x4d5;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXz5B-000000026M4-4BHd;
	Mon, 30 Nov 2026 10:58:10 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v4 12/19] smb: smbdirect: wake up the credit waiters after a failed send
Date: Mon, 30 Nov 2026 11:55:59 +0100
Message-ID: <180b7390276e8b85f3ee6556963de1ce0a4f3ef6.1796036054.git.metze@samba.org>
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

