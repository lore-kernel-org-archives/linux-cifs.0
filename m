Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797512641;
	b=zzvxKuyArac5nat13jZwErKz3K6gW7A6YcY+vonOtUk6JyOnpw2f7trkSo4w+eZAVWbh
	 8trHrx+e4ES312iAO8nDZDAdlWzm/DfKIosgX4is4fJTC5/tInaHQOBNE7LyZy8ZuysH9
	 PqL4Jgiv32SWACmnno1ow8OK3EF3eqqdZnRBeIhTJSdCm/97OCPJxSuqYq0ZXBuFU75sR
	 iwAIUgjS/x2cpjcjUvCtx6XHK3+EEzyyCfOOanvLYeEeV4qUAt42F/NTSBs/mgtH3Atgs
	 ODccWWHxxvmYvBCUvadBcHqlO54pAZrPkwyofD0Gc1rp/JFIgPrAQQNItCsFj/Le9Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797512641;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1i9Yt6ZnvxLPCPUiciidnvHclD0gZGsdbDgFr+FQX9w=;
	b=i5eG4C+qQcT1Xrsz6S9W0ok2W+XZk+jmBLvPwT9i0Ftpqb8NCUVxrQ+BybDdGooMEo9L
	 n87c7zbTlf77wng10gHL43Ujear8V07rfeyakW0jOFEIH3GWeg6nS2GYSS1fVEJWGlo1k
	 fBAJ+Gl9JcfR0wNJKYThCgtSY22wizdzJuai8c9bm6qLeHAmhR8FCX4MHYwF5Du5TDBQj
	 iz9JDGWDd+98jMvimxuVkp6WPNAyLxIKvwvslLeX0pM7Kb+xa5FynRbp++R2rFKsdie6K
	 D7QmtUcOxIW5n4Q77nUfuTBMkwx4AHwZrbVU8dWJLxe344+W4Y1PdzC71SGbZogI89w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlS43YGM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7233F606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 13:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UlS43YGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CF541F01566;
	Thu, 17 Dec 2026 13:04:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797512641;
	bh=1i9Yt6ZnvxLPCPUiciidnvHclD0gZGsdbDgFr+FQX9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UlS43YGMaHaLcWV5jylDlth9GmtHxBqP1odWqh4Dxmqy5Lk3ucQKI/mqJnrrIkyyc
	 epY0Ru42OuHQsW4t+mPhwB9A+dKnKN+RpiI/SCUpJyopIe/Ri1Yp9cQQWG3GQvEJYD
	 A/qxgapbFQT6IGGDOC1GbxgqH3WZ6N1lYgwURu7e06K0Yo8/2ny0vNPBLW0SwpOvGy
	 fW2iH4J3yGnczfMpwQWROgoPZBG+9J84QaRPfzolO+3jOpGzjFQcAFXcRvbvYIa243
	 muchunL38Q+6L0lOYHVWNEz4nb02QkcWw2xgye9IEjS27g2qJAAiBlsv5PoeGyKt90
	 VX1ebqMm9d8NA==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH v2 3/3] ksmbd: keep the server state at shutting down for the rest of the unload
Date: Thu, 17 Dec 2026 08:03:57 -0500
Message-ID: <20261217130357.2740874-3-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217130357.2740874-1-sashal@kernel.org>
References: <20261217130357.2740874-1-sashal@kernel.org>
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

ksmbd_server_shutdown() stores SERVER_STATE_SHUTTING_DOWN without a lock
when it starts, and control work can change the state after that store
until the control workqueue has been drained. An INIT work whose state
check ran before the store sets SERVER_STATE_RUNNING once it has started
the listeners; this is the race with a daemon startup that the drain was
added for. A RESET, queued by the heartbeat or run by a "hard" write to
kill_server, sets SERVER_STATE_STARTING_UP.

The rest of the unload then runs with that state. With
SERVER_STATE_RUNNING, ksmbd_conn_alive() keeps the connection threads
serving requests until stop_sessions() shuts their sockets down, and the
session expiration work keeps scanning the sessions and connections
until ksmbd_conn_wq_destroy() stops it, where it would only reschedule
itself while the server is shutting down.

Once the control workqueue is destroyed nothing writes the state any
more: the control class is unregistered, the netlink family is gone and
the heartbeat is cancelled. Store SERVER_STATE_SHUTTING_DOWN again
there.

Found while reading the code around a lockdep report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
New in v2 (review feedback).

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

