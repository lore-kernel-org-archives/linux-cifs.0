Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436446;
	b=2sNzHjtwwF4VFDPx/a4WeQYHv0Ig7MZWoQGX9miDONR4peK0AFeagZItafjWXAkakEfG
	 t/eQ6uzAfzsRXMXokXjlHhT561ylY2If7AcQGZw+t8iUVNUyKunWx4jX/ur7VXSIqSpcf
	 dE8D8+BQ41yhsPraqb+1hrsnlG5va4Idk8SOJhxOhe02TfjH5qB8r8z6l8YATb3oaikAL
	 Uo8mAVhjGfM3VIx8m2bipsS4Hss2ZvQ09d80KTXbj0XOhFK2n+EIo1vg+3Si09/OdlOUf
	 4YcWEzSLzPcY14T8/Ooc6ot6SOzD3vMRdNWGeZGkWfGmvkTj0jK13TvW6w87Amj7+eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436446;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X+CzivbN05w9JdNOp91pOGx4cgGSFygas2cpe2mXeg0=;
	b=bH1W6rY6G1aGSw85F4HeFK5QpRd19rvyOpSgl7lXYOAuJBkDAF/YxzzbYY914l1Nt+Xz
	 qxTcmUiO73Vxp8IC8iJzbXBePuNTMcLJHaTb1AbcJd8I1DCCnp8qlXfKIi0y3H5biJoEH
	 x4Ams6GVpFD7m6rWEJVj75QpFWmm2Nikwlkg093fumSBhj6FfuMg84WOWZ5YtfxJbT0AQ
	 F8SSrTwpdfQ6z9PDED6gj558dPNpCdFl0ufihD9HMiHs8zDAfSxv2yVeQegIv/xJz3Shv
	 g4+N7paSpqX5uRLFfOaz/QFohzmjfTJDE2U3iT/lLFBISJgXPvGewDlj7J1T888DOnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQGdWM9P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6494A606A33A
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 15:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQGdWM9P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 817EF1F01562;
	Wed, 16 Dec 2026 15:54:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797436446;
	bh=X+CzivbN05w9JdNOp91pOGx4cgGSFygas2cpe2mXeg0=;
	h=From:To:Cc:Subject:Date;
	b=CQGdWM9PjHdvKLBv6dcUhGwT2tDhktQdVD594Smz+1Tti3vCXnJIgBdn3+3Tj9NmT
	 UTkvD/9p+P4P77KDlM+yb0ftrVGGtXvW5puUl8/xXFX9T6Ig6Qec7PAtOlqjBhkeb4
	 L+Ec+eEGgmBjzbY8i2J+ph2ZwPzB6pNwPXRy+z4/hbqFyY6MVaxl3QO1uIfkXIGE8L
	 2CydPZq9Mti7hOqZjY8WYqJndU5gpz/XOVlM95DO5x0/VmAUBVwhuAyBdNIaEFIs4A
	 aRhmC5XuFoG6CaeB1sWmRW2LxV7Gq10ynUQysavCWP2s2Y+01Lexfj3H6uPvUPOk16
	 OKhGsot40fu+A==
From: Sasha Levin <sashal@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Hyunchul Lee <hyc.lee@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: [PATCH 1/2] ksmbd: destroy the request workqueues after the transports are stopped
Date: Wed, 16 Dec 2026 10:54:03 -0500
Message-ID: <20261216155404.897670-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

ksmbd_server_shutdown() calls ksmbd_workqueue_destroy() before
ksmbd_conn_transport_destroy() stops the listeners and the connection
threads. ksmbd_workqueue_destroy() sets ksmbd_req_wq to NULL and
destroys ksmbd_unbound_wq, ksmbd_wq and ksmbd_break_wq. A connection
thread that reads a request in that window passes it to
ksmbd_queue_request(), which calls queue_work() on the NULL ksmbd_req_wq
and oopses. rmmod then waits forever in stop_sessions() for the
connection that thread never releases.

Each connection thread holds a module reference, so rmmod is refused
while clients are connected, but that reference does not stop an unload
that has already started: a connection thread that was created just
before the unload and takes its reference after it is not waited for.
Unloading the module needs CAP_SYS_MODULE; the client needs no
privileges.

Destroy the request workqueues after the transports are stopped and the
procfs entries are removed. The listeners can also come back up during
the unload when a daemon startup races with it; the next patch deals
with that.

Found while reading the code around a lockdep report from slockdep.

Fixes: 0626e6641f6b ("cifsd: add server handler for central processing and tranport layers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Patch 2 relies on "ksmbd: register the netlink family last in module
init", which is already in ksmbd-for-next.

 fs/smb/server/server.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index b3d22883d8396..b55fe69177f78 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -791,7 +791,6 @@ static int ksmbd_server_shutdown(void)
 	WRITE_ONCE(server_conf.state, SERVER_STATE_SHUTTING_DOWN);
 
 	class_unregister(&ksmbd_control_class);
-	ksmbd_workqueue_destroy();
 	ksmbd_ipc_release();
 	ksmbd_conn_transport_destroy();
 	/*
@@ -800,6 +799,7 @@ static int ksmbd_server_shutdown(void)
 	 * Keep the procfs tree alive until these entries have been removed.
 	 */
 	ksmbd_proc_cleanup();
+	ksmbd_workqueue_destroy();
 	ksmbd_crypto_destroy();
 	ksmbd_free_global_file_table();
 	destroy_lease_table();
-- 
2.53.0

