Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796241367;
	b=w/dMrs5M+CGcPAiDUno1Y9jPVXoLcf4SKti0pkkLJmzKWKXHQnrHKNiw+38a6oPQIfmY
	 3B7kjmlOEA9qypffRJ7ss689FcMeruR4hXloviJnijhFFenX/hISggC2UYfIB22CN+SvG
	 XxvrkNR4J/1GU/RGkTlrunSbMI7RILQD3+/WUoNTS68IRUDamatfNVyL6OS9oT6Ryvx28
	 8AJUVqrBJEOlLpoDM7QK0l1idCZmdHXGGa9Zs4ueb7wrQK2fZvbnXuNcIi7VjPXnX0h1f
	 MQ2kcodaHivlMb8zLoY69Mc1xB/RaHinpWabKbinggKbFYo2kjA7xHZw0GebHqH4Kuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796241367;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xVT59QWoq6UF2aPTWrOHWx5ZRYS+Qy/07pmCPaSjSR8=;
	b=UwS5B5dR8fPYL9w0nYBZmcvB47ploz/zJT4OyyQuF3BJpri2vZjpgMO5aR0YOvxJpyxM
	 1KU6l+IzcwN5Kan+5vNbCm5a70hIV4zZg8Bfhu4oMMFtypqzqSJ6aMgqCcOoHyntvqQtv
	 FgQtETm0qdmddneZwpGK3NQYELxbILFA2SdEzcdtT3StAMYbX7ZbKcczvrzXVOUPrNj4D
	 ptvTHOUuhy6rUv3d69ZJnnMh12J7fIC0HwA5X7Ei8b47jWHW5J9JIe0DMkjYvExhqM8dz
	 bc51tzZcF2GVi0xWb6ShbbaGHgzGyzd2VWrVs4BGMKBP0XS0VAB9d01sgnOMGgw3QzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DV4IHz/v";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B672606A322
	for <linux-cifs@vger.kernel.org>; Wed,  2 Dec 2026 19:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DV4IHz/v
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796241367;
	b=DXQTk3U0aph68lvF0Y8Z7GrMVsKnlpf5jDwIMAovTJe4snweuOIfaQYzwSDFdJ3wmZls
	 Zk0LP31Tijx/Tt6fc+x4O7Bg79fbZEPfpSpjyxZgprCXHWaJsAn9scVGv4LXeHDbtByIy
	 p4bP2Bd/+Em2DIGZ2PE1l1TG8gOS8UaH+GjwIIkqc14+8yph0TLs+2LYFHY541GPET+Ou
	 a2nKfMPCtSi4Vb8GbWVS6whxNnv59elvd5tgoITdottgPWIJc3xbpXif8YZLXRwOvY3Dm
	 ZIdDb1pBVuwvbNK7latxtti47iNF6vafSSCFJxbMk5ZBpcxyxnwVJbk03H6asFCvQRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796241367;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=xVT59QWoq6UF2aPTWrOHWx5ZRYS+Qy/07pmCPaSjSR8=;
	b=lTZV17BDgfcHcTwh4P6s8pX3GSK+IZ6lvOkpTnUomy5QMdecegPfzP/fgcsHdWxIanLe
	 N78Ap7C+1IrjNPNYUondgDXDabQgIMUCxmPkaVSUCWJa07foki904NDTsIXNzVUIhWzv7
	 gDJozjfdvOdmdk50moZxTla2yKKO+QGLv1cqoniFRkMjm4+/PEzHybjJhKv54nF5umEVk
	 GozubXkKiyKZP4rcSwyki3YD9/kdySthwevyCZKmlJ7wXwAK7pSKDT2dYZG/7Urf+0s+D
	 Y0l5NowbBgedggPOUDhehTkWvZuhcjkaE/89Y0Q48QyNcDSxr999PGzAUHf8k9odjtA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6DA4B1F000C1;
	Wed,  2 Dec 2026 19:55:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796241367;
	bh=xVT59QWoq6UF2aPTWrOHWx5ZRYS+Qy/07pmCPaSjSR8=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DV4IHz/v8mnIre42SWcPaPvVTUWLckmTIqtPfqfH0lfxs2NNYI2UuNZcPCoYN99lX
	 Jyzy2RcL8H8LjAnPxauPaamONd3pKamhPOGnQXmk2JQ4lictA+cc+0rtiG8+62SyOT
	 LhvNG1M0e78EDhtNnjMqgshXEn+zbC/o29uvkQcBu6AUIig2tipZ24PMaiwscsYwDY
	 EdgOtrWk3rf2L8wA3Uc6Eqdbq6EQdXgDe3jMzRKkkDqRVPK6dKkyFeuJe4nfKY2iQq
	 mpSJCq65l9UPK4jnektN1JA8uqU1z+8+hYPw0w3gwHeVktsHbm2EEZzo1sMKXHxx/D
	 Xe+KoMv7uoXPA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EDD514F61B;
	Wed,  2 Dec 2026 19:55:58 +0000 (UTC)
From: bob via B4 Relay <devnull+bobmcd.tuta.io@kernel.org>
Date: Thu, 03 Dec 2026 01:25:58 +0530
Subject: [PATCH] ksmbd: update fp->conn under fp->f_lock in the durable
 unbind and rebind paths
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-fix-k1-ksmbd-fp-conn-flock-v1-1-8b9a9957e6c1@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yXM3QrCMAxA4VcZuTbQZDB/XkW8cGmqsdqOVmUw9
 u5WvfzgcBaoWkwrHLoFir6tWk4NtOlArud0UTTfDOx4IHY9BpsxEsb6GD2GCSWnhOGeJWLY73o
 h2rJ3DG0wFW31b348/V1f403l+T3Cun4APa8PP34AAAA=
X-Change-ID: 20261203-fix-k1-ksmbd-fp-conn-flock-f983c1172d02
To: Namjae Jeon <linkinjeon@kernel.org>, 
 Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
 ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linux-cifs@vger.kernel.org, bob <bobmcd@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796241358; l=3561;
 i=bobmcd@tuta.io; s=bobkernel; h=from:subject:message-id;
 bh=39YSVyhXqGDi5o2XK1KM/cXToGYz3FOqxqDOwq8EN4U=;
 b=F6GIE5rapCWtsu8M0JQ+xUcrpLnj0ojQ7i1rZOGHVXzfJ+mFX8xiUj/6af3aD1jetrn+AdPxi
 oKmywI1PchXB6Z1JeiSM1ouf4c8ChLYVD9c57SmmUVYLUrxjn5pdsmM
X-Developer-Key: i=bobmcd@tuta.io; a=ed25519;
 pk=1I3MOmmgXLU7ne0uZsAkBoECke8R/Utq8jOgu673kT8=
X-Endpoint-Received: by B4 Relay for bobmcd@tuta.io/bobkernel with
 auth_id=1726
X-Original-From: bob <bobmcd@tuta.io>
Reply-To: bobmcd@tuta.io
Content-Transfer-Encoding: 7bit

From: bob <bobmcd@tuta.io>

ksmbd_app_instance_id_matches() dereferences fp->conn twice while
holding only fp->f_lock and a reference on fp:

	spin_lock(&fp->f_lock);
	matches = ... && fp->conn && ... &&
		  memcmp(fp->conn->ClientGUID, ...);
	spin_unlock(&fp->f_lock);

It relies on fp->conn being stable (and the connection alive) while
f_lock is held, which is how ksmbd_reopen_durable_fd() already updates
the field (global_ft.lock plus f_lock).

Commit 864bbcd5dc5e ("ksmbd: rebind completed CREATE replays without
draining the old channel") dropped f_lock around the "fp->conn = NULL"
store in session_fd_check(), and added ksmbd_rebind_replay_fd() which
replaces fp->conn under global_ft.lock only. Both then drop the old
connection reference. If the last reference goes,
__ksmbd_conn_release_work() frees the connection with kfree_sensitive()
(not RCU-deferred), so the matcher can read freed memory in memcmp(),
or see fp->conn become NULL between its two loads.

Scenario: durable handles and multichannel enabled. A client opens a file
with an AppInstanceId on channel C1, then C1 drops while the session and
handle stay alive (fp->conn still holds the last reference to C1). The
client logs off on another channel, or replays the CREATE, which makes
session_fd_check() or ksmbd_rebind_replay_fd() put the last reference
to C1, while a second client sends a CREATE with the same AppInstanceId
and ksmbd_app_instance_id_matches() runs on the same fp.

Take fp->f_lock around the stores of fp->conn in both functions, nested
inside global_ft.lock as in ksmbd_reopen_durable_fd(), so that the
reader sees either the old connection, which stays alive until the
writer has dropped f_lock and puts its reference, or NULL. The old
reference is still put after all locks are released. No f_lock holder
takes global_ft.lock, so the lock order is unchanged.

This issue was found by manual code review with the help of an AI coding
assistant (Claude Opus 5.5), which also drafted this patch. It has been
compile-tested with W=1 and smatch on x86_64 allmodconfig (no new
warnings). It has not been runtime-tested (no KASAN run) and no
reproducer was built.

Fixes: 864bbcd5dc5e ("ksmbd: rebind completed CREATE replays without draining the old channel")
Signed-off-by: bob <bobmcd@tuta.io>
---
ksmbd: update fp->conn under fp->f_lock in the durable unbind and rebind paths
---
 fs/smb/server/vfs_cache.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index c846023e5ada..ed9b20a4f49a 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -2082,9 +2082,11 @@ static bool session_fd_check(struct ksmbd_tree_connect *tcon,
 		op->session_id = 0;
 	}
 	write_lock(&global_ft.lock);
+	spin_lock(&fp->f_lock);
 	fp->conn = NULL;
 	fp->tcon = NULL;
 	fp->volatile_id = KSMBD_NO_FID;
+	spin_unlock(&fp->f_lock);
 
 	if (fp->durable_timeout)
 		fp->durable_scavenger_timeout =
@@ -2308,8 +2310,10 @@ int ksmbd_rebind_replay_fd(struct ksmbd_work *work, struct ksmbd_file *fp)
 		goto out;
 
 	write_lock(&global_ft.lock);
+	spin_lock(&fp->f_lock);
 	old_conn = fp->conn;
 	fp->conn = ksmbd_conn_get(work->conn);
+	spin_unlock(&fp->f_lock);
 	atomic_inc(&fp->conn->stats.open_files_count);
 	atomic_dec(&old_conn->stats.open_files_count);
 	write_unlock(&global_ft.lock);

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261203-fix-k1-ksmbd-fp-conn-flock-f983c1172d02

Best regards,
--  
bob <bobmcd@tuta.io>


