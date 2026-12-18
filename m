Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612444;
	b=dzyRjReXdvlh1zU2xNWw49xy82mZbmPXy08xDD9z/LAsI01uMe9jSZ6eP5DuPIcHfFKu
	 zuJBkb4mNLef2fZLmlPyNPAd80nItzzwoDLtWjiThNi46xqVQ+KjRuNgNcb7dE3HDTL/f
	 Vuga0PQw/XQS0bElnK8Vi0ectTI08NqJ/A8CLDEDPYJ1DANF2h3GZRepBDM2ETV14afjZ
	 5VjmMwaTRVEqyhrmAJmm9N1tiDGVc/ST/c8aXTU9yvoGomM6JrdPx+SC2jBMIddg0Y1Sz
	 DXAMHcPzQ+SN10npdgyPkGJ0L8ud2YowQE+3sn5gDIocNsI6ldQDzCwKw8W2XP3krqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=/nv0hJNJLLwxuIlFWmGd4QLv2U9cJoAoKLZlfSX/KmE=;
	b=w6IpAXRn1ewZcqEaTYlPw2tr8vSVTJsjOq3+El61ZOa5+aNZmz8xJ4arE1a27GsaLHNS
	 xlVNuCBaXBWIL4IjIFQl5ry9DTxaxVuSLN6EbvJCl/kAPO24RNPWcDGNkho39DuWC+ZYN
	 109wK/Pkdsd/OIK9LroOhdycdeNNl/mvtcBK+sWnQncsXo5g/0SLAzjhQ07IMg8EKSdWO
	 yNbyy00jmCebqnKUWBYxi+u5kPU7PsleBU9cUW2H6g55wiom3kGxq5iIh5ve9z8eFZKSn
	 +YCcbs6q3jXFpKlZtIvLZ3Z8LZ+6E/n9fRCB1Co7Uh4eUeR9ElkQpi8E87C0lQoQD8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8zTVaFb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED6A606A69A
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 16:47:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N8zTVaFb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8D31F000DB;
	Fri, 18 Dec 2026 16:47:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612444;
	bh=/nv0hJNJLLwxuIlFWmGd4QLv2U9cJoAoKLZlfSX/KmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=N8zTVaFbo/i3/MGZRZc7A5byV54OnFAA7FuixpI2dsny77CZz0hO4X/jRRue0s2Xy
	 slGTQoe/ip67vMjIAc5m9ceoVoQjkgC4Ia1pacMkFgeLe7ZIz8h3ZKKM2OrrVmcoNS
	 iU1p91/h+t6rYF+j2h05JFc8efl1VKRu4TeThqU9wvl6u8pC3qPRkcBwna1U5Rlksi
	 Dc7pwQd7Me9+Ug6bNmy4jTraAc425N0/lWzCIx5lJvji4+6+ofHycJtfqVERA5aEbC
	 pCIouKzDtkKBwB6r+32FOEEAqzyiyFAlTSqwLPG4DXK/3i9f2KrR+dqlGwga7aHcm9
	 la3LmS5vnqfnA==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v3 3/3] ksmbd: keep the server state at shutting down for the rest of the unload
Date: Fri, 18 Dec 2026 11:47:20 -0500
Message-ID: <20261218164720.3543720-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218164720.3543720-1-sashal@kernel.org>
References: <20261218164720.3543720-1-sashal@kernel.org>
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

ksmbd_server_shutdown() stores SERVER_STATE_SHUTTING_DOWN when it
starts, but control work can change the state until the control
workqueue is drained: an INIT work that passed its check sets
SERVER_STATE_RUNNING, and a RESET sets SERVER_STATE_STARTING_UP. The
rest of the unload then runs with that state. With
SERVER_STATE_RUNNING, connection threads keep serving requests until
stop_sessions() shuts their sockets down.

Nothing writes the state once the control workqueue is destroyed, so
store SERVER_STATE_SHUTTING_DOWN again there.

Found while reading the code around a lockdep report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
v3: shorter message, no code change
v2: new (review)
v2: https://lore.kernel.org/all/20261217130357.2740874-3-sashal@kernel.org/

 fs/smb/server/server.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index 33ab8bab18cb5..f1e15ce803462 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -803,6 +803,8 @@ static int ksmbd_server_shutdown(void)
 	ksmbd_ipc_release();
 	/* Run the control work queued before the heartbeat was cancelled. */
 	destroy_workqueue(ksmbd_ctrl_wq);
+	/* That work can have changed the state; nothing else can any more. */
+	WRITE_ONCE(server_conf.state, SERVER_STATE_SHUTTING_DOWN);
 	ksmbd_conn_transport_destroy();
 	/*
 	 * ksmbd_conn_transport_destroy() calls delete_proc_clients() and destroys
-- 
2.53.0

