Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417261;
	b=lyJpDPSMNTzJgwFbN4dOyPF2XOun9VgPEMUBWySmFIjesmogCg5zIcafF/KyjXZU+t0W
	 nC+sOZjEhgoX6/pnqbNFS4PONfcJlQyjD7NuH5DPPLT2lDwJhLmjZYHT5TzojS9VhPZTC
	 HGF4MGykfcWbFXBZsdA6uqxjG7OUA2s9hp23Gzb+bgbIO3gaxCwCieKJTl8bR1mM7EW5g
	 s/qionTOL1RcRdn/uuHJEeiZX/f0FmhVuUtauZ7x15VOf9+a0n1hOmhgFyhQ5pZrTOADf
	 CTTy2S8sDDIp5ARWAOD8aX/eweghLMvxi1tlk9dsXRx5k9qpJ2/yL5zKyP2oQLQ2JoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417261;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bWiN+mR529kV5isZb4K9wWW1zXgvvDCBsX+DqNFbqeE=;
	b=bdJJMjP07D2JLj0uNnk+Qk/Pawla93Bfmvbi9d46ylegEQuT3crod09agGALYnkDU58e
	 Ewr/rRS0fIA6+5mbvByb+5V52IPZ4ZcjK4l2smzpZ3Q9Gb3uRXEBOOMptQL1oC4UEYiLe
	 kefnEBnbHHs+JnVy5a6vaDtTFy8eo7OfKwETu4eWb7IxSHrcCSbuSm2zOij2kFllPeC/y
	 04S/0iXyf6kPwAsk66cAO58UuNzx3jgNJP4HkpinFTjXIieaQEEI//PoL1Duh3N39tT3Z
	 XT9q95FwyrmVUXUyLZspg1QlKToaswo9PY87krs956j2bdkDbG8tpInVfXZucUGRK3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=yEP5taKK;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25106606A32C;
	Wed, 16 Dec 2026 10:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25106606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=yEP5taKK
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=bWiN+mR529kV5isZb4K9wWW1zXgvvDCBsX+DqNFbqeE=; b=yEP5taKK75lk92lVgtfNe7a5GE
	asTJggN8g8GyJaES8rLlPDCvNR82V1kgmrKwDlYP732c+KcR42vy1MhLSxgVfRzMLFv/sQixIquEm
	i506cgVT3CPCsaTrjNEXVKOKYet+VhOZsF5PXixob+RLdkunEWp+1rf9Z3gqu9N1DE0NJ60KgqByH
	EHUEM78mTCGT6LWCvSDiUq3PeGphnURTNWPzLov4KDapMPaSS2BlGrXVWaLkaUU9tBuj6THiEVEOY
	A5rlVNBj62GsgmOMYIfSYyx7ILxBVPE8pH9mSHdzM3dszt6ha0K0mTjMai36HvsEEMd5TXBjonF4r
	V7djuPei1eK7LOsG/HAvSthVIUjp/fecMCxyfN8DTTDHEKUFfQhuQSD3Fc4I8tQ8O2boHQMA+iR2I
	Z8QUxRBxIwHA9HYwHG8YTlpSfWpU+WcRSYdpQx/2lYlt03Fdan3sHbfbLZR5u7R0iIMVhJRez4V/h
	bGEJ4rxxlnBNfx1vUwuSx9mf;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdmJg-00000003Ww6-0kd6;
	Wed, 16 Dec 2026 10:33:01 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 20/23] smb: client: don't let compound_send_recv() clean up after a response
Date: Wed, 16 Dec 2026 11:29:39 +0100
Message-ID: <f9d17d6681e7f3e4900e54f9c4320ca86cff55cd.1797416283.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797416283.git.metze@samba.org>
References: <cover.1797416283.git.metze@samba.org>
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

Like cifs_call_async(), compound_send_recv() puts the mids on
pending_mid_q before it sends the requests, and the send can fail after
the requests reached the server, e.g. smbd_send() while it waits for
the send completions. Then the demultiplex thread may already have
found a mid of a response and called its callback, which adds the
credits granted by the server and decrements in_flight. The error path
then removes the mids and returns the credits of the requests again:

CPU0                              cifsd
compound_send_recv()
  smb_send_rqst()
                                  smb2_find_mid()
                                  cifs_compound_last_callback()
                                    add_credits()
  returns an error
  revert_current_mid()
  delete_mid()
  add_credits()                   <-- in_flight decremented twice

That decrements in_flight twice, which leaves it too low and warns about
a zero in_flight in smb2_add_credits() and underflows if nothing else
is in flight.

After a failed send only remove the mids, if none of them was found or
dequeued by someone else or got an interim response, everyone else
takes a reference or dequeues them under mid_queue_lock. Otherwise wait
for the responses like after a successful send and always ask for a
reconnect, which completes the remaining mids, like it does for a
connection that breaks after a successful send, as a failed send
doesn't always ask for it itself, e.g. not for -EAGAIN from smbd_send()
after the requests were posted. Responses that are lost to that
reconnect complete their mids with MID_RETRY_NEEDED, then the caller
replays the requests, as after a successful send.

A request without a response (CIFS_NO_SRV_RSP), the SMB1 oplock
release, has the same problem also after a successful send: it returned
the credits right away and only removed the mid at the end, without
cifs_server_lock(), so a reconnect or the exit that dequeued the mid in
between called the callback, which returned the credits a second time
and let in_flight underflow. Check it in the same way under
cifs_server_lock() right after the send, so that a reconnect can't
dequeue it in between anymore, and wait for the callback of a mid that
was handed over nevertheless, e.g. by the exit, which returns the
credits, instead of removing the mid under the demultiplex thread. The
oplock release then returns the result of the callback, e.g. -EAGAIN or
-EHOSTDOWN instead of 0, which cifs_oplock_break() only logs.

This uses the helpers from "smb: client: don't let cifs_call_async()
clean up after a handled response" and logs the case at FYI level.

Fixes: ee258d79159a ("CIFS: Move credit processing to mid callbacks for SMB3")
Cc: stable@vger.kernel.org
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>
Cc: Shyam Prasad N <sprasad@microsoft.com>
Cc: Tom Talpey <tom@talpey.com>
Cc: Bharath SM <bharathsm@microsoft.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Cc: linux-kernel@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/client/transport.c | 62 +++++++++++++++++++++++++++++++++------
 1 file changed, 53 insertions(+), 9 deletions(-)

diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index 157b8caa4696..f6ed7bdbd55a 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -1094,6 +1094,7 @@ __compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 		{ .value = 0, .instance = 0 }
 	};
 	unsigned int instance;
+	bool handed_over = false;
 	char *buf;
 
 	optype = flags & CIFS_OP_MASK;
@@ -1185,23 +1186,66 @@ __compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 	for (i = 0; i < num_rqst; i++)
 		cifs_save_when_sent(mid[i]);
 
-	if (rc < 0) {
-		revert_current_mid(server, num_rqst);
-		server->sequence_number -= 2;
+	if (rc < 0 || (flags & CIFS_NO_SRV_RSP)) {
+		bool send_failed = rc < 0;
+
+		/*
+		 * Like in __cifs_call_async(), the send may fail after
+		 * the requests reached the server, e.g. -EAGAIN from
+		 * smbd_send() after they were posted, then the
+		 * demultiplex thread may already have found or dequeued
+		 * a mid and called its callback, which returns the
+		 * credits of the response, or got an interim response.
+		 * The same can happen to an oplock release without a
+		 * response (CIFS_NO_SRV_RSP, only used by SMB1, where
+		 * the demultiplex thread always dequeues a mid it found
+		 * or reconnects) after a successful send. Only if that
+		 * didn't happen for any of them, we remove them and
+		 * return the credits below. Otherwise we wait for the
+		 * callbacks, which return them, like after a successful
+		 * send, after a failed send the reconnect we ask for
+		 * completes the remaining mids.
+		 */
+		spin_lock(&server->mid_queue_lock);
 		for (i = 0; i < num_rqst; i++) {
-			delete_mid(server, mid[i]);
-			cancelled_mid[i] = true;
+			/* only the reference of the request */
+			if (cifs_mid_handed_over_locked(server, mid[i], 1))
+				handed_over = true;
 		}
-		cond_sock_shutdown(server);
+		if (!handed_over) {
+			for (i = 0; i < num_rqst; i++)
+				__delete_mid_locked(server, mid[i]);
+		}
+		spin_unlock(&server->mid_queue_lock);
+
+		if (handed_over) {
+			cifs_server_dbg(FYI, "send returned %d, but a mid was already handed over\n",
+					rc);
+			if (send_failed)
+				cifs_signal_cifsd_for_reconnect(server, false);
+			rc = 0;
+		} else {
+			if (send_failed) {
+				revert_current_mid(server, num_rqst);
+				server->sequence_number -= 2;
+			}
+			for (i = 0; i < num_rqst; i++) {
+				release_mid(server, mid[i]);
+				cancelled_mid[i] = true;
+			}
+		}
+		if (send_failed)
+			cond_sock_shutdown(server);
 	}
 
 	cifs_server_unlock(server);
 
 	/*
-	 * If sending failed for some reason or it is an oplock break that we
-	 * will not receive a response to - return credits back
+	 * Return the credits of the removed mids, after a failed send or
+	 * for an oplock release that we will not receive a response to,
+	 * the callbacks of handed over mids return them.
 	 */
-	if (rc < 0 || (flags & CIFS_NO_SRV_RSP)) {
+	if (rc < 0 || (!handed_over && (flags & CIFS_NO_SRV_RSP))) {
 		for (i = 0; i < num_rqst; i++)
 			add_credits(server, &credits[i], optype);
 		goto out;
-- 
2.43.0

