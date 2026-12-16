Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453665;
	b=KWuGLAQu+7/aAPukowo4ZB/K4LoPCvjcgkiG6wRZkABdgKChUZz2HciuphG9iA7bWDHz
	 9RYCj2z2H4OrcJOB4G02Rdf1gPUTlEKmM/Cii4Rqy61treVybJvz63L/gCQANKKEm5P+B
	 7p/+ueB7AGv0NM+Boj0fKiQ0lWlSufVYNlIrB3RvmsG+5OMHSbT5H32v0XWJ4VVHfRb9Z
	 CkYbvtMWhYa0F9CPxGkYR723iJ0aZMK1pBn0bj9rrABTFielEZ7kgqlj3wNopGWtPuEwM
	 6Dk6wYi5hld6tO/v/zhVKyjxnjA9drpONHAxinc8TrOg/DnW5cy8Xl2gPE58fRuOgxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453665;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=mNXqMgTuEFLgiTPQl32WDHGUFN5wk5+dXwMi0LWZWc4=;
	b=ImvMsYPHMH2lA+qtzcyUqdH+LXQadGAgezDTUZToj930n0KV1B1R++GtaWmsWQQYFAPt
	 3ax6Aa2K7sxNrfKZ0O8rGDk2uHBqG3i/93jBPFJcNXBd0JR4wnJl1cRUy4OiMw/dN15Hg
	 fL3gUlPxymayQ+p97z1yzo5O9yElECfxzz2ZXhfU9iGpTZlQaCHWqUBg5bAjDPGjStdh1
	 k+Q3SfnZQLT8Q6xBhWM0YJGbNN7b2I8lKnDX7zOedfHl/u/FyRuXFRY2wJKFNmvg2++5n
	 OYpWWLFa11pmPuJubRx0yOR+irUM8yla7VHoKeFZlqblwyr6PKxwrEc+kksX0VnHYlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=zYoqgQ9i;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30C5260A2611;
	Wed, 16 Dec 2026 20:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30C5260A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=zYoqgQ9i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=mNXqMgTuEFLgiTPQl32WDHGUFN5wk5+dXwMi0LWZWc4=; b=zYoqgQ9i4LFwtluhW1rVreBX1q
	0ruEUiX31O1Lf3/ElYfFKcY54kflP+2neiOH11CKDcQUsJd0+SRPwddmqubmqvRBlqja1e6UxsfUW
	1cXcWUqFWgmDC3OdF2q/GrMC3PioigRgHCRPQuyvSCjm8/yTj6f5w7LT1wTdGPusEghApr1YfD8kW
	5HfAKiHIXVDV0Z8U4IX7uLovfO0tALHP3iBKbeVmYml50JOZtKCmXl8BSndDH08dn0u6RcY8wUI1m
	PsFN/sS0l+q3n+ZmJft0cV/a9WioB9pEeFU5MXhHl7XMdGHJ8JrrXLqBbBBKX7o3PF+1WjXVRROWV
	VxCwpih24GEKFIQz8ocOVEgT3ayBuD+c/WandeYuQjs2XTDp6/azNslY1emRq3jKnxkPH5d7UEgx+
	qvCAmEsYylrTDR4x8q5oDzycOQIbkhbQiRgSQTQ7b9dSC9OzUaHvFjqHhewIQK1gVUvC/Qaoy5Qfp
	z/0LT1Nd5oaL5E6U/vbDh+rq;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdvo0-00000003ogp-0eiT;
	Wed, 16 Dec 2026 20:40:56 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Eduard Zateev <hackerowskiy@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH v9 06/24] smb: client: let channels hold a reference of the primary server struct
Date: Wed, 16 Dec 2026 21:39:37 +0100
Message-ID: <c8f0c4c2e1c5fa8b0b79282f3a8c9f2da0c57167.1797453367.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797453367.git.metze@samba.org>
References: <cover.1797453367.git.metze@samba.org>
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

A secondary channel holds a srv_count reference of its primary server,
which cifs_put_tcp_session() drops as soon as the channel's srv_count
reaches 0. But the channel struct lives longer: its cifsd thread keeps
running until it notices the signal and clean_demultiplex_info() is
done, and in-flight requests on the channel now also hold struct
references. These paths use server->primary_server, e.g.
smb2_is_valid_lease_break() walking pserver->smb_ses_list, the signing
key lookup in smb2transport.c or smb2_set_credits().

If the primary server's last references go away at the same time, the
channel dereferences freed memory.

Let the channel also hold a struct reference of the primary server,
taken in cifs_get_tcp_session() and dropped when the channel struct is
released.

Fixes: 482c117c6dbe ("smb: client: hold server info until cifsd exits")
Fixes: 0f2b305af944 ("cifs: connect individual channel servers to primary channel server")
Cc: stable@vger.kernel.org
Cc: Eduard Zateev <hackerowskiy@gmail.com>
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
 fs/smb/client/connect.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index 3766f486727a..97b06d24dfa5 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1094,6 +1094,9 @@ static void cifs_tcp_server_release(struct kref *kref)
 	put_net(cifs_net_ns(server));
 	kfree(server->leaf_fullpath);
 	kfree(server->hostname);
+	/* taken in cifs_get_tcp_session() */
+	if (SERVER_IS_CHAN(server))
+		cifs_tcp_server_put(server->primary_server);
 	kfree_sensitive(server);
 }
 
@@ -1853,6 +1856,13 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 		spin_lock(&cifs_tcp_ses_lock);
 		++primary_server->srv_count;
 		spin_unlock(&cifs_tcp_ses_lock);
+		/*
+		 * The channel struct can outlive its srv_count reference
+		 * of the primary server (cifsd and in-flight requests),
+		 * so also keep the primary struct alive until our own
+		 * struct is released.
+		 */
+		cifs_tcp_server_get(primary_server);
 		tcp_ses->primary_server = primary_server;
 	}
 	init_waitqueue_head(&tcp_ses->response_q);
@@ -1980,8 +1990,10 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 
 out_err:
 	if (tcp_ses) {
-		if (SERVER_IS_CHAN(tcp_ses))
+		if (SERVER_IS_CHAN(tcp_ses)) {
 			cifs_put_tcp_session(tcp_ses->primary_server, false);
+			cifs_tcp_server_put(tcp_ses->primary_server);
+		}
 		kfree(tcp_ses->hostname);
 		kfree(tcp_ses->leaf_fullpath);
 		if (tcp_ses->ssocket)
-- 
2.43.0

