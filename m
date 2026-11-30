Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036458;
	b=TsJ46XD8hWdkqQthbrgYiLP9LOIhPQD2zA0twVikn4GDFoj+t4ohvW42DV3m1tfzreTV
	 QT0WYETuxuTrkYpEeC7SrdX/ENW9Ohy60OMza2B7hyizcHZhfMshWLHv1fLxdl/LivTfK
	 ROoLHxK/IVw98RlSj6aQz9k/NDkX9P6KaBdTUDVaCmiFWDMK+QrJ05g1i83cyHkiVchSF
	 CQIBRbDcP4Kgg//Atj43bgceIpSO9OBUAwm6I2pRq+XzaJB56ExIw3oeH2oL8n5SQoT2y
	 cg/aWNIWzRCRvJrqJ2ES3hTGGxrhYHU+tMOgGdM9tRztug0wkAV0RfS0Ioqdm/K813A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036458;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2LLpn1La1IUObH245A6KHr1V0tzD22sUxmIzoKGTHgo=;
	b=r+bDoc1vZ53JHdJo1bMEm710ElJSYVVtG8RIFH3Gy18GDw+PvrG8icW2qqkZ1H7o52e8
	 kZqvqODgTnxWjMwu+cTNIzyex7kM7HK/tmNtKS082MlmM6P30tUVz1+00/aGYlFxcRIje
	 gs0OnWuX5a205NMsNLCpnHPMomTMyWgEincBftQPwXFQRxBoEQwhPL+h1xe0kSDOGwTkI
	 KroN2d45T9cBnfkwzk7eIObjI/uqLtS6r2K82DDFVTWJW1RmUIXSCL/VQAjpiXxAjx+QE
	 WdozuUV9dOqGzh+NeyOtWNMZDWQ16yBAHnjztvJ9IcuBYtxmz5yg4VZiuy0dcobWOMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Vbo16Ifk;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 994B4606A33A;
	Mon, 30 Nov 2026 11:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 994B4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=Vbo16Ifk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=2LLpn1La1IUObH245A6KHr1V0tzD22sUxmIzoKGTHgo=; b=Vbo16IfkUri/z9onEYxCX4GPTY
	PFW3BEwIwSi2OrPnph6dMwikXx7MeySwF5rVeIJM4zeqz2W5QxOlFgErcs0FFPtuLI7DA7vKZUiN3
	Xu6aQDr0nXH8QZoOmeH00jNMZQ6lNTgPCg3UWEJ4nusY2g9zLdmX4KvBRSSU8us2Bdyl++XBo3H2j
	C21+BmVinKsh+u7vhLfbBiqEzhTgnRH1TEyJNuPeEG1WuycQfSq77qFKXYbjXuE52YxYRouCFHFyj
	YEqtcCUthj255TaDxYRdXjnapsvfPKSAYkbrPOwuRQXCbw6uIJKQfydOFIzr9zFIACpFl1aOD0mv/
	faBAEiHvyJ1dV6owvAg8r+DXyAUXdzq/dSJ2PaLVkTsfdsDurNpZTuR8YtUEBb1mjgJ6vBqYvEU9P
	7MrVmefNo8QVPxasoiZMuSy2Lbth6SaQ3Cq8LB40IBA9rRb1DETD5JmOLUO1nmmo97RXBB/AM/C45
	A3Gb4pHGZhOPPeknnzm2VWWS;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXz5y-000000026Ry-0TpO;
	Mon, 30 Nov 2026 10:58:55 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v4 16/19] smb: smbdirect: don't accept new connections on a listener being torn down
Date: Mon, 30 Nov 2026 11:56:03 +0100
Message-ID: <a313635ac6df59744586c26a8af9acaf5679de69.1796036054.git.metze@samba.org>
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

