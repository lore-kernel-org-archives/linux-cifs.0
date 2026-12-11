Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996528;
	b=pLEhAONkXHQ1ZcIDQENp2o2k3z1l5lFnOWVnbSfBixymHf2DwOFH2kC6uJXqBGZ70/Hm
	 LrNyiP7CIV6pdQyl4FZq240gEpxrDpvptU3mWYOdGDUfmF3D28bboHG5iENdrVHluclFf
	 ZMNsJI+8pSo+Rl3cl67npmbA4sJ8vIK3PHog2nwkc3XTOQiDA1GFpLsUEYgT4r4WN6f3x
	 Upfpzf15pFjGhmzsr39bh8wdWeJSYtUVWT42b1o5uqxf5MznCJqP3gAY5YTLVZ/IO16Wq
	 Fh9DsYEHZA3T2h3qrsPFtkpFtJ1rY/4Q7pyWNwiiI3IXFLEWw/x/VfpGTuVfczRH8Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996528;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/Y3oBnkqM4X9tilqWXew4SIMtPlCdNyJUNQsWMva/64=;
	b=wAZUVdBI6+R0IgEWyNVLXo90X/5ZZjJnNl/zrFi6KUzNiPseaI1BEbzOOvG7fpStr46m
	 HFGq8czxkB8aZ2ogo3TBozVqfLZo1yi29k+NWZiNy4py8zvcDUJxzAr/mUfykdTKLvqLq
	 ih29HTaBYH6Ijbc+G5KNQbupnxx77ftjRzwtxyK9na0nR3p+OKWtXrc3PXbvwT6dpV++s
	 fwj8JL2lmpX3bOrPELHAiKs70U73va/KCLb648iOSVKE+lG4nwse8T9WAuq5xNF64J9Y1
	 sf0qPDzVTyMrSc8Cg1yMmI157MLxktYnlfz2kT0lDBQzzvJQOulxxEEMeYkO3F040Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=aD7DFsGV;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6888606A325;
	Fri, 11 Dec 2026 13:42:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6888606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=aD7DFsGV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=/Y3oBnkqM4X9tilqWXew4SIMtPlCdNyJUNQsWMva/64=; b=aD7DFsGVVp11huolZch8M7Y9ny
	N3BgkLaTpKbqUUK4w2LGlcHDllTSNsc92KOgJkN7I23n7OUXXEJczBbv6i+qNvCo3srFqq6HMqMyK
	75FAQXGxh62ZiGZD8l185CpOoyt3rVV+Y4K259f19KpaDek25K6Jiot1DLmXJDBql4AyKVSe39rUO
	Zr5zGXvtZBi/bIonMhmbtQd/SiJqIne8GcVeHhhhwGU0jTi2HOUDqBEALk67VXQMmqhtOmF9AowQP
	zgrxHv71arHaoTOnE4Dkv+1j/c0VEmXH9WYzAfiDbODdI1y/EkKdC6FD6feNFTRK4Ddd9Aecdo4iK
	9/QDozol4+mqpfs6l1IbadZxQaW4T1xBwCaDGKJAi+z5RJ6UH6KGneh6mjVgErpj7YldmCr0+bI3d
	kJa54KoqGFDz8dWZqjVxztDhHkjNhR3iC8LBqqEZQi4yLtX0dXV02y9gw8iYOjIdLKTgrDBC8cQLG
	V9CjdtEkYsyb1+cemFbTPBWL;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc0st-00000002Df6-0QfU;
	Fri, 11 Dec 2026 13:42:03 +0000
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
Subject: [PATCH v6 17/18] smb: client: don't let compound_send_recv() clean up after a response
Date: Fri, 11 Dec 2026 14:39:53 +0100
Message-ID: <6835f5eb463474b4312d2c1b372dac9fe86992c1.1796995435.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796995434.git.metze@samba.org>
References: <cover.1796995434.git.metze@samba.org>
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

That warns about a zero in_flight in smb2_add_credits(), lets
in_flight underflow and returns -EAGAIN for requests the server
already executed, so the caller replays e.g. a CREATE or a rename.

After a failed send only remove the mids, if none of them was found or
dequeued by someone else, everyone else takes a reference or dequeues
them under mid_queue_lock. Otherwise wait for the responses like after
a successful send, the reconnect that follows the failed send completes
the remaining mids, like it does for a connection that breaks after a
successful send.
For a request without a response (CIFS_NO_SRV_RSP) the credits aren't
returned then either: the demultiplex thread calls the callback of a
mid it found, also if it was removed meanwhile. Only if it found it for
a stray response and then lost the connection before calling the
callback, they would be missing, which is far less likely than a
failed send in the first place.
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
 fs/smb/client/transport.c | 45 +++++++++++++++++++++++++++++++++------
 1 file changed, 39 insertions(+), 6 deletions(-)

diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index b00ba8857585..cc7cdc86ba58 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -1069,6 +1069,7 @@ __compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 		{ .value = 0, .instance = 0 }
 	};
 	unsigned int instance;
+	bool handed_over = false;
 	char *buf;
 
 	optype = flags & CIFS_OP_MASK;
@@ -1161,11 +1162,40 @@ __compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 		cifs_save_when_sent(mid[i]);
 
 	if (rc < 0) {
-		revert_current_mid(server, num_rqst);
-		server->sequence_number -= 2;
+		/*
+		 * Like in __cifs_call_async(), the send may fail after
+		 * the requests reached the server, then the demultiplex
+		 * thread may already have found or dequeued a mid and
+		 * called its callback, which returns the credits of the
+		 * response. Only if that didn't happen for any of them,
+		 * we remove them and return the credits below. Otherwise
+		 * we wait for the responses like after a successful send,
+		 * the reconnect that follows the failed send completes
+		 * the remaining mids.
+		 */
+		spin_lock(&server->mid_queue_lock);
 		for (i = 0; i < num_rqst; i++) {
-			delete_mid(server, mid[i]);
-			cancelled_mid[i] = true;
+			/* only the reference of the request */
+			if (cifs_mid_handed_over_locked(server, mid[i], 1))
+				handed_over = true;
+		}
+		if (!handed_over) {
+			for (i = 0; i < num_rqst; i++)
+				__delete_mid_locked(server, mid[i]);
+		}
+		spin_unlock(&server->mid_queue_lock);
+
+		if (handed_over) {
+			cifs_server_dbg(FYI, "send failed with %d, but a mid was already handed over\n",
+					rc);
+			rc = 0;
+		} else {
+			revert_current_mid(server, num_rqst);
+			server->sequence_number -= 2;
+			for (i = 0; i < num_rqst; i++) {
+				release_mid(server, mid[i]);
+				cancelled_mid[i] = true;
+			}
 		}
 		cond_sock_shutdown(server);
 	}
@@ -1177,8 +1207,11 @@ __compound_send_recv(const unsigned int xid, struct cifs_ses *ses,
 	 * will not receive a response to - return credits back
 	 */
 	if (rc < 0 || (flags & CIFS_NO_SRV_RSP)) {
-		for (i = 0; i < num_rqst; i++)
-			add_credits(server, &credits[i], optype);
+		/* the callbacks of handed over mids already returned them */
+		if (!handed_over) {
+			for (i = 0; i < num_rqst; i++)
+				add_credits(server, &credits[i], optype);
+		}
 		goto out;
 	}
 
-- 
2.43.0

