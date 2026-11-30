Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077897;
	b=fDikuhcq48DZ6bfIID9qk0x3c4Z9RmV/ktqjjokqlMgvZBuvvO6/PYL6fySLJfXvsQcm
	 o9cw3dhiJpiI2tIWeGNFX0wkaNAndRoamc6EkwtZ8lRUOYsYoOXkVeJ8ozCrd531r+X5/
	 5iNEuvj+tbVsNJ8QxH3X1zoM2FUmqUm17aYhV5FG21RhWbPRR4HDt5gzYJeI4RqbSiwsJ
	 iKH1Yf409G4hw6Km42zDDa0khqowr+9lavxlW9LuK7oOCzEBGBESlvmvLQYti8aTm9sOL
	 JVEiF44xZtLLPDVXkXVF36xzzYRvnaxZB47U5/6XwwHWQ36wjTq1GZnRUZrWemjdKJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077897;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2LLpn1La1IUObH245A6KHr1V0tzD22sUxmIzoKGTHgo=;
	b=DP5rVXli+KvEnT17X56mqqyAVxOjiFihIGV4JJZ4SLWl8LI2QYdfiA9azZd2gCDVgs1m
	 rQi6ZqJV3IYpBXzDko8MdUte+SE5rgbUXnUsawztYlIWocXqjVbBrU/MWPSWEwFiHQJLd
	 BnYaZl+s7a8s6RAgK2qa3tCzB5CaUmOHtajn+52K9NKSYUwlj75+Rd8bewfoNZLsgRqb6
	 BqCj2lgsSna4JnPAhWCE0Xfd6hmFNwe9Bgjsv10HnAwBoD4XgL0SN2pqmwrlIdJ1O6ztY
	 omUWC6z7uRB+6vm8nSxf2ZzRDUBbHdelcY7JShaOQYf+VshSGDKQ861C0BHRITk/srw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=RkMl9oah;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4C76606A31A;
	Mon, 30 Nov 2026 22:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4C76606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=RkMl9oah
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=2LLpn1La1IUObH245A6KHr1V0tzD22sUxmIzoKGTHgo=; b=RkMl9oah7vaR5Q92+Ws4CAXU9z
	Z/kEEaaETbeT6lYe00bVuMAHWMaxnuqUjYDNtjjne2Bd3uK7aBd/3sCYsZG8FrJy+F9AxmkcrRtPZ
	ZCc799bFyZe5psE577QOehb922Cn8t1kbr6ZRJkVUdZeFuD4wSuZfGMGxj98JwX7rLlzVNeIqasTj
	/KunNwYruB59po0y+vWldUWmg7siMVUuVOtma02ATvvuEYBYKpYH1qANGCwkfjGoiRifx0qlPIChC
	+mUsj8PlrUsaYOmUXDNo0mFRJULmdiIUPIrkvdXY+mpTtHX6Ay/KU3Vjj9vIboKvPAzX1GjI7Sj6E
	EPCHwc4km6g2/ErbogfoKGTlgDtDu+0RsTnGw7G5MyAizJ4GOo8vIUMzOZF51OfAfREoRPuo//5Ce
	S0GVcdF5KFlO/2iLYGRklMOclbPHFFdZjGH9YAG/t0Q8y2WONDXQJqSF/loNBNPAGh8GSmZx9AjV9
	RWQ6FlzN22caBoKXw2VgfhWj;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9uF-000000006Zo-2L9r;
	Mon, 30 Nov 2026 22:31:32 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v5 16/20] smb: smbdirect: don't accept new connections on a listener being torn down
Date: Mon, 30 Nov 2026 23:29:13 +0100
Message-ID: <c75389ee156d109b9e109165082cc1c8fce3983d.1796077472.git.metze@samba.org>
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

smbdirect_listen_rdma_event_handler() checks first_error of the
listener and then warns if the status is not
SMBDIRECT_SOCKET_LISTENING, but a concurrent teardown of the listener
can change the status in between, so the warning is not unexpected.

The teardown also walks the pending list of the listener under
listen.lock without the handler lock of the listener, which is held
while smbdirect_listen_connect_request() adds a new socket to that
list. A socket added after the walk was still accepted with
rdma_accept(), although the listener was already shut down.

Use SMBDIRECT_CHECK_STATUS_WARN() for the status check, which handles
a concurrent teardown without a warning, and check first_error of the
listener under listen.lock before adding the new socket to the pending
list. The teardown sets first_error before it walks the list under the
same lock, so either it finds the new socket and cleans it up, or the
new socket is not added and the connect request is rejected.

A socket on the pending list that is cleaned up while
smbdirect_accept_connect_request() is still running is handled by
"smb: smbdirect: don't let the connection setup overwrite a teardown
status".

Fixes: dc691b91ad16 ("smb: smbdirect: introduce smbdirect_socket_{listen,accept}()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c32e9d93-62f2-4b1e-9c3a-5c3325ce1081
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/listen.c | 19 ++++++++++++++++++-
 1 file changed, 18 insertions(+), 1 deletion(-)

diff --git a/fs/smb/smbdirect/listen.c b/fs/smb/smbdirect/listen.c
index 56929202041f..e9c857edb4c5 100644
--- a/fs/smb/smbdirect/listen.c
+++ b/fs/smb/smbdirect/listen.c
@@ -271,7 +271,12 @@ static int smbdirect_listen_rdma_event_handler(struct rdma_cm_id *new_id,
 
 	switch (event->event) {
 	case RDMA_CM_EVENT_CONNECT_REQUEST:
-		WARN_ON_ONCE(lsc->status != SMBDIRECT_SOCKET_LISTENING);
+		/*
+		 * A concurrent teardown of the listener may have
+		 * changed the status since the first_error check above.
+		 */
+		if (SMBDIRECT_CHECK_STATUS_WARN(lsc, SMBDIRECT_SOCKET_LISTENING))
+			return -ECONNABORTED;
 
 		/*
 		 * In case of error return it and let the caller
@@ -395,6 +400,17 @@ static int smbdirect_listen_connect_request(struct smbdirect_socket *lsc,
 	 * releases it.
 	 */
 	spin_lock_irqsave(&lsc->listen.lock, flags);
+	/*
+	 * The teardown of the listener sets first_error before it
+	 * walks the pending list under listen.lock, so either it
+	 * finds nsc there and cleans it up, or we see first_error
+	 * and don't add nsc anymore.
+	 */
+	if (READ_ONCE(lsc->first_error)) {
+		spin_unlock_irqrestore(&lsc->listen.lock, flags);
+		ret = -ECONNABORTED;
+		goto listener_teardown;
+	}
 	list_add_tail(&nsc->accept.list, &lsc->listen.pending);
 	WRITE_ONCE(nsc->accept.listener, lsc);
 	spin_unlock_irqrestore(&lsc->listen.lock, flags);
@@ -425,6 +441,7 @@ static int smbdirect_listen_connect_request(struct smbdirect_socket *lsc,
 	 */
 	return 0;
 
+listener_teardown:
 set_settings_failed:
 set_params_failed:
 	/*
-- 
2.43.0

