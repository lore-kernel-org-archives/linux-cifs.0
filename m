Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036456;
	b=zdB2bHFbjYC1SEkADmUwOc9yXY9pyO8orgDwYHS9Nqi2O3ql4iONFYqPZk/uTLb2KatX
	 GrMbdzU8stHpYeog9v7vUCTZGh4Nb9EcDq60uk2NwixneFosZMTAbU/WyqDcdT3Nzsivo
	 kR9/Oj4tyEvwPoEPP49HXfQFu7ajujE6enc8wEj6CHfAR8TI2EIYPg+VrVxr5BRRy2aGx
	 i0OlT3eyMmfT306ltx7TuAcdWZJCm8AOAaE2T8rCJmMt5VenPnkJ30qMEv+kqI/ExWVDZ
	 wuARSccu/81BtW+37YXNpSzIm64ztcFLCeLsxjU+WFM1NIQ0RWR41ZQWLOxa0h/MTSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036456;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Dx758kp8u4cAHSo8hwz59Jz3IBBkh+Y5VD1XpWxkJSo=;
	b=fR3blf7IXx5T9re00YQy95gmS/4ncglt5q9JbsNh8XncYxxzbAvPVeP6BbwfCaZAkWMQ
	 b2wNqb9IgsUsezBJBkCiRba4GLWP1J4oqO2j8aiemRLFONhrGTv6G+iPDcjj7257oMCic
	 xi7Sqg9W4riN0DqJaejTkZHU9t8KxT+ZflN0lVumBYKYOpqDOOYB86rrIYrZdIftcPosx
	 QkguWAz1vEKgpeQnDbnSxNgR9+h59st0c4+mvagTD/S1oZaREs5SWI6Exyv+iMegOBu8e
	 9DZMEM6SiQdfcGjLq7+MtgBmsShgrNULLs8q/qjyc8sqrpbS6skHKrGZBUdU/dRUEBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=zdnxCj15;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B48606A33E;
	Mon, 30 Nov 2026 11:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B48606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=zdnxCj15
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=Dx758kp8u4cAHSo8hwz59Jz3IBBkh+Y5VD1XpWxkJSo=; b=zdnxCj15LyKnuhoNpkT9adjqLf
	YEks3ZO4xE1bX9/NUhK9XIeNmmZ1HB1fKlneUoVR6/74wRFJN94rcqMrXnD2n7+kkHlU0kIv/O1AB
	Kg9RbyQ1gtWEPVmhNLMJUFSlhGKA7Q902cH3MTPo9MasOcHWtkIs9Au9UfepqU4U+Ey/M87ghcpTb
	hCguraR9Ey+nQ10cu+NtWTKOotfpkZe8x4W6JpCHoExA2doEDNivEc8knrYIgXAqLZeJPOcg3cDM6
	Jo1gpDUBEqQKKGDdHR4pSxlPIszePr5R8uREEM6XDrkeeePwNUKir9zKRCnVgGpYzYoXFqgxWpd1Q
	HJluYyN+vDTIJ8X6vjXv2uwHhd1nAyqpsPJNAVIq/nPzjWW8cUgmwPVksB0dAru8kBCp6zbRKggg2
	isMbZLDO218/JK6lC49ssTr1iRdm62L65JrNqi/RNuMWBDacBzyQZWZIGMkmNP7hGnRZyDoHTXUsy
	SRZ0Y1YJJxh9f+s56TyYzjuF;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXz67-000000026Tj-3EQk;
	Mon, 30 Nov 2026 10:59:05 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v4 17/19] smb: smbdirect: don't deregister an MR before its registration completed
Date: Mon, 30 Nov 2026 11:56:04 +0100
Message-ID: <a756c76bbf56d4e5bd7bd3d667ea6d0d089daab3.1796036054.git.metze@samba.org>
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

If the connection is no longer connected,
smbdirect_connection_deregister_mr_io() disables the mr right away,
which deregisters mr->mr and unmaps its pages. But the QP is only
drained later by smbdirect_socket_destroy(), so the IB_WR_REG_MR that
smbdirect_connection_register_mr_io() posted for it may still be
pending:

CPU0                                  CPU1
smbdirect_connection_register_mr_io()
  ib_post_send(IB_WR_REG_MR)
                                      smbdirect_socket_schedule_cleanup()
                                        sc->status = SMBDIRECT_SOCKET_ERROR
smbdirect_connection_deregister_mr_io()
  smbdirect_mr_io_disable_locked()
    ib_dereg_mr(mr->mr)
    ib_dma_unmap_sg()
                                      the device processes or flushes
                                      the IB_WR_REG_MR of the freed mr

E.g. the cifs client deregisters the mr of a read or write that failed
to send its request because the connection is being torn down, before
smbd_destroy() drained the QP. Providers like rxe keep the ib_mr
pointer of a pending IB_WR_REG_MR and use it when processing it.

The same happens if posting the IB_WR_LOCAL_INV fails.

As the IB_WR_REG_MR is signaled, let
smbdirect_connection_mr_io_register_done() complete mr->reg_done and
wait for it without holding mr->mutex before the mr is disabled. The
completion comes from the device or from the drain in
smbdirect_socket_destroy(), which can take mr->mutex while we wait.
For a failed IB_WR_LOCAL_INV post, schedule the cleanup and go through
the same path.

Also read mr->socket only under mr->mutex, after checking that the mr
is not disabled, as smbdirect_connection_destroy_mr_list() clears it.

Fixes: b0432201a11b ("smb: client: let destroy_mr_list() keep smbdirect_mr_io memory if registered")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-200f771b-df1a-475d-9279-29e23b8f6c3e
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/mr.c     | 41 +++++++++++++++++++++++++++++++++++----
 fs/smb/smbdirect/socket.h |  1 +
 2 files changed, 38 insertions(+), 4 deletions(-)

diff --git a/fs/smb/smbdirect/mr.c b/fs/smb/smbdirect/mr.c
index c839bae0d81b..0d11bcbe0b94 100644
--- a/fs/smb/smbdirect/mr.c
+++ b/fs/smb/smbdirect/mr.c
@@ -37,6 +37,7 @@ int smbdirect_connection_create_mr_list(struct smbdirect_socket *sc)
 
 		kref_init(&mr->kref);
 		mutex_init(&mr->mutex);
+		init_completion(&mr->reg_done);
 
 		mr->mr = ib_alloc_mr(sc->ib.pd,
 				     sc->mr_io.type,
@@ -279,6 +280,7 @@ static void smbdirect_connection_mr_io_register_done(struct ib_cq *cq, struct ib
 			ib_wc_status_msg(wc->status), wc->opcode);
 		smbdirect_socket_schedule_cleanup(sc, -ECONNABORTED);
 	}
+	complete(&mr->reg_done);
 }
 
 static void smbdirect_connection_mr_io_local_inv_done(struct ib_cq *cq, struct ib_wc *wc)
@@ -470,6 +472,7 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	mr->need_invalidate = true;
 	spin_unlock_irqrestore(&sc->mr_io.all.lock, flags);
 
+	reinit_completion(&mr->reg_done);
 	/*
 	 * There is no need for waiting for complemtion on ib_post_send
 	 * on IB_WR_REG_MR. Hardware enforces a barrier and order of execution
@@ -490,6 +493,7 @@ smbdirect_connection_register_mr_io(struct smbdirect_socket *sc,
 	spin_lock_irqsave(&sc->mr_io.all.lock, flags);
 	mr->need_invalidate = false;
 	spin_unlock_irqrestore(&sc->mr_io.all.lock, flags);
+	complete(&mr->reg_done);
 
 	smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_ERR,
 		"ib_post_send failed ret=%d (%1pe) reg_wr->key=0x%x\n",
@@ -553,7 +557,7 @@ EXPORT_SYMBOL_GPL(smbdirect_mr_io_fill_buffer_descriptor);
  */
 void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 {
-	struct smbdirect_socket *sc = mr->socket;
+	struct smbdirect_socket *sc;
 	bool need_invalidate;
 	unsigned long flags;
 	int ret = 0;
@@ -563,7 +567,32 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 	if (mr->state == SMBDIRECT_MR_DISABLED)
 		goto put_kref;
 
+	/*
+	 * Only valid while the mr is not disabled,
+	 * smbdirect_connection_destroy_mr_list()
+	 * clears it under mr->mutex.
+	 */
+	sc = mr->socket;
+
 	if (sc->status != SMBDIRECT_SOCKET_CONNECTED) {
+		/*
+		 * The QP is only drained by smbdirect_socket_destroy(),
+		 * so our IB_WR_REG_MR may still be pending and the
+		 * device may still use mr->mr and the mapped pages.
+		 * Wait for its completion before
+		 * smbdirect_mr_io_disable_locked()
+		 * deregisters mr->mr and unmaps the pages.
+		 *
+		 * We still hold the reference to mr
+		 * so we can unlock while waiting,
+		 * smbdirect_socket_destroy() waits for mr->mutex
+		 * before it drains the QP, which completes it.
+		 */
+		if (!completion_done(&mr->reg_done)) {
+			mutex_unlock(&mr->mutex);
+			wait_for_completion(&mr->reg_done);
+			goto lock_again;
+		}
 		smbdirect_mr_io_disable_locked(mr);
 		goto put_kref;
 	}
@@ -590,9 +619,14 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 			smbdirect_log_rdma_mr(sc, SMBDIRECT_LOG_ERR,
 				"ib_post_send failed ret=%d (%1pe)\n",
 				ret, SMBDIRECT_DEBUG_ERR_PTR(ret));
-			smbdirect_mr_io_disable_locked(mr);
+			/*
+			 * This changes the status, so we disable
+			 * the mr above once our IB_WR_REG_MR
+			 * completed.
+			 */
 			smbdirect_socket_schedule_cleanup(sc, ret);
-			goto done;
+			mutex_unlock(&mr->mutex);
+			goto lock_again;
 		}
 
 		/*
@@ -621,7 +655,6 @@ void smbdirect_connection_deregister_mr_io(struct smbdirect_mr_io *mr)
 	if (atomic_inc_return(&sc->mr_io.ready.count) == 1)
 		wake_up(&sc->mr_io.ready.wait_queue);
 
-done:
 	atomic_dec(&sc->mr_io.used.count);
 
 put_kref:
diff --git a/fs/smb/smbdirect/socket.h b/fs/smb/smbdirect/socket.h
index a0f8c6a2d57e..ae1a4a978460 100644
--- a/fs/smb/smbdirect/socket.h
+++ b/fs/smb/smbdirect/socket.h
@@ -878,6 +878,7 @@ struct smbdirect_mr_io {
 	};
 
 	bool need_invalidate;
+	struct completion reg_done;
 	struct completion invalidate_done;
 };
 
-- 
2.43.0

