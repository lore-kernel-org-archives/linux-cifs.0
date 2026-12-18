Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594981;
	b=F6Lai1+WRHw5Z0yeUJoJebOTy19/rcxOXpi+2r+0/2KZNwCsR2x/wVgT8wdtuoPrEqAk
	 GLwoM1vbm1uGefQ8kMGLQvupRUnkb/yVYt/zBwQn7j5ehb6uFUh56Hz3Es+5m7RRD/XEH
	 aGyFIShEciGVYqGvjLooRscJe7m1pPWWynMUbf/j9lzCncUj7NYbIRqg8aI49lwn2iY51
	 x1x76GsrRBZHECCAxnxLIIbETPWerX9PvzLzLRn7eB7Tf9Jiwcr9XJtZKaQepM2lFLo8h
	 Nm6iaGCJCHRrBkOjxcIf9SeJK7WOSi63x6FyungAHnV47yKNxLF6lg8Z9ShotX0pUAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594981;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AShquFWCOWXVJW8Wiy4T/yYMs9NikDfpSagQ5IAeZbA=;
	b=rnNgydyoOgbhM5UyqGhoDEBdqE/nLQII+30RhKhWgCCLc7DhPrtsKdTzpvFTtXa36fxY
	 chJPmEIU845j7alg2qF7ZCOM6ok+ateMqeAcFMerKft/1AxC5Yjfjb8ODHxuo0NMfK0uY
	 rgOKYNHe8CuociqefKg80E6I8DU8huhuuBYjdXbmLJHJapwXe4Nc7ZlwNpQdq+i89iQMo
	 vFXrir5dHbuLB9fh0KcBktmVGmRCV4bNqNL+oJlkUamF9PmWrxBE5IGRswqp+LKWUJ/O9
	 jFmWbEx5l/aNUuB2k+yXpbpJkLzWkCYxbmMmHZ5p17zlApJzN/ZdYhtoFrZn8xDMglA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ENZ1RN/R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC3CE606A336;
	Fri, 18 Dec 2026 11:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ENZ1RN/R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75FA51F000D9;
	Fri, 18 Dec 2026 11:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594981;
	bh=AShquFWCOWXVJW8Wiy4T/yYMs9NikDfpSagQ5IAeZbA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ENZ1RN/RiQV5YLrbaGB/k9ZS2PnVWKhAb/prIHSdn7fzYxhrFHjMLa9X62z/36Hvx
	 yiPxoBXHcVAERXw1Gt++bd0lHR23sPyv+b/oEFw9ze7a8rOf9xDtnWlRAn5Alt4b3S
	 wXW4NixnvpHXHErNaByg4iECTFIIcWqMoeDJfibBTKYa23FaFBqkjjg5tpF0dHw4V8
	 PchuyTaP7wvuCLuaenJcxbT43MbL6lyWktSZngAVKRMetw/11cLDaRkMyUg83teJ4G
	 AGxmvtQj1CBl/0HB07WvCEKnxQa1FsDcT4jbnNEqls++Zmxbh4TnA2tJsp91mNlaNa
	 Tazowm6y7md4A==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Stefan Metzmacher <metze@samba.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18.y] smb: smbdirect: give back the send credit if waiting for a recv credit fails
Date: Fri, 18 Dec 2026 06:56:19 -0500
Message-ID: <20261218115558.2621618-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <2026121623-worried-hertz-2dc1@gregkh>
References: <2026121623-worried-hertz-2dc1@gregkh>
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

From: Stefan Metzmacher <metze@samba.org>

[ Upstream commit c432ba0c7cfc60f36d26cb1740158b309b73ce0a ]

If smbdirect_connection_send_single_iter() got the last send credit
and has no recv credits to grant, it waits for the refill work or for
the peer to grant new credits. If that wait failed, it jumped to
credit_failed, which only gives back the local credit, so the send
credit it already took was lost.

As it was the last send credit, sc->send_io.credits.count stays at 0,
so every following send waits until the connection is torn down,
e.g. by the keepalive timeout.

Jump to alloc_failed instead, which also gives back the send credit.

The error paths of smbdirect_connection_send_single_iter() also don't
wake up the credit waiters and don't give back granted receive
credits, that is fixed by "smb: smbdirect: wake up the credit waiters
after a failed send" and "smb: smbdirect: give back granted receive
credits if a send fails".

Fixes: 8cf2bbac6281 ("smb: server: fix last send credit problem causing disconnects")
Fixes: 54abc694ebb8 ("smb: smbdirect: introduce smbdirect_connection_send_iter() and related functions")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reviewed-by: Paulo Alcantara <pc@manguebit.org>
Signed-off-by: Stefan Metzmacher <metze@samba.org>
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ sashal: Adapted the shared SMB Direct change to separate client and server implementations using their existing cleanup labels. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/smb/client/smbdirect.c      | 3 ++-
 fs/smb/server/transport_rdma.c | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smbdirect.c b/fs/smb/client/smbdirect.c
index e2b20219ba2c7..5acbf17157545 100644
--- a/fs/smb/client/smbdirect.c
+++ b/fs/smb/client/smbdirect.c
@@ -1438,10 +1438,11 @@ static int smbd_post_send_iter(struct smbdirect_socket *sc,
 					      sc->status != SMBDIRECT_SOCKET_CONNECTED);
 		if (sc->status != SMBDIRECT_SOCKET_CONNECTED)
 			rc = -ENOTCONN;
+		/* we already have a send credit to give back */
 		if (rc < 0) {
 			log_outgoing(ERR, "disconnected not sending on last credit\n");
 			rc = -EAGAIN;
-			goto err_wait_credit;
+			goto err_alloc;
 		}
 
 		new_credits = manage_credits_prior_sending(sc);
diff --git a/fs/smb/server/transport_rdma.c b/fs/smb/server/transport_rdma.c
index fed0c7db224f1..9875bc9cdbda2 100644
--- a/fs/smb/server/transport_rdma.c
+++ b/fs/smb/server/transport_rdma.c
@@ -1423,8 +1423,9 @@ static int smb_direct_post_send_data(struct smbdirect_socket *sc,
 					       sc->status != SMBDIRECT_SOCKET_CONNECTED);
 		if (sc->status != SMBDIRECT_SOCKET_CONNECTED)
 			ret = -ENOTCONN;
+		/* we already have a send credit to give back */
 		if (ret < 0)
-			goto credit_failed;
+			goto header_failed;
 
 		new_credits = manage_credits_prior_sending(sc);
 	}
-- 
2.53.0

