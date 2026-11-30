Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077928;
	b=sb5cs8Y2E65RZIK4cCKrWzBxr25NSPLIk5XsApxBxqcdStGWAv40M+x6xrlzyZgF6Sm4
	 kV0zdY/FNH6/n1N38Z0jV/xybbsTGHxJAUDP6SIQjIGuyARI4ghmOxX+rJjJbr3i160OY
	 z49GFXETH9ZmSl/0PVo9rvz1ZBCLOVbvB77mexcewYB0a2QN/Tci4HZUA1mMVNHDgigfN
	 BW87Y0wLhOS+ItMeEtfgknVd4tRz6S5bL6BjaTyMiodcT2kkpPHphuzsAT8OIfZ4QdXUe
	 FzX4MAapNSd6vRWRYrfQYj9v0miDnzl9Q9yApN6n1pEwd8UWX4VyCV6wgmWuw8BQenA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077928;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jcq/vtbJjVo6tmXvZ7mJYxmffgZwqjB243rFjbKRCNo=;
	b=DIaZ87zT3YQ439SO42/CUlu8Xu/UPYXHoFijSVaN7wojHwaRBzd0F+WlTtIdu3FdjIof
	 wP+0/Ete5pQ35tS3ASNBpTmhvMdruPy70V5o00gkyqgMAWJZZbXjA0wY0O93jnG84sdgq
	 6yS9JCEBsKUkHoE+zGIHPalQFg6OxjSz0SdjlISjR+oAYULWNdBu3SEVhvXmszuUqIxMz
	 lHcIFhhU8YL2BA42Nwz7XCS1waB08IkUSU9v9g+h/H9uqiNv2yDbougklDDlcL0U1Wjvz
	 3Cj6RyRZxZi8bS48xmWK/CMP3Io9HL/2VvpC5FZOd3EjNuvqW9vqbIPrKQ2m06/+STQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=3sz953tW;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F72A606A31A;
	Mon, 30 Nov 2026 22:32:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F72A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=3sz953tW
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=jcq/vtbJjVo6tmXvZ7mJYxmffgZwqjB243rFjbKRCNo=; b=3sz953tWTf0dXgjnzUOhFLFHeY
	v5U/7u89GC18Q7gdADOOdTr7iJM+cpa7jotMzglsyO8JOCxS9VOxUWoWAhv0sqF+HOEKeWWDF+Frc
	CjUIdNocerW8RuSys3DAVHP/iC5Vm3oBr27bCyK1sH+vsq904uzpdPBqpzkb/p9jrEV/jHs6VarY/
	itEG5IXTLY7XWjQOrmoyktoa4TrcAZEd40+bXMqgRhFoPDDt9lS/5kA7ggd3IT3CNH/vpLtFgydvv
	8tOheQ6EqXJLlIEKFY0DJYIs5tNLck47gVhHMQuR9LrEzF10lPzFo8dv51R8fAupjltkufY5WlvDV
	CvvJSgEyuK6zsuC1geVeFvxHCngPTzTNawOuhgcUiDvIFDsnT3RXhJaabI955/vbSCii9d+zT62cu
	/XbReu2IuhSNB6bKs+dR6wNcEvKQkixDbSskqfbYTRtuFyWCXNA9joKrXiTVawkn98/G8yznOL6Sv
	WGwSBCbhgSoAVyUitG5+4qg9;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9uj-000000006fu-2JXd;
	Mon, 30 Nov 2026 22:32:02 +0000
From: Stefan Metzmacher <metze@samba.org>
To: linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org
Cc: metze@samba.org,
	stable@vger.kernel.org,
	Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH v5 20/20] smb: smbdirect: don't warn if a teardown races with the connection setup
Date: Mon, 30 Nov 2026 23:29:17 +0100
Message-ID: <3d6bbf64f27df8403b2ea2ecf168bfec90d0291b.1796077472.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796077472.git.metze@samba.org>
References: <cover.1796077472.git.metze@samba.org>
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

smbdirect_connect_negotiate_start() and smbdirect_accept_connect_request()
create the memory pools and the QP, which may sleep, and then take a
recv_io from the pool, with a WARN_ON_ONCE() if that fails. But a
concurrent teardown can set first_error in the meantime, e.g. when the
waiter of a connect times out or is interrupted or the listener is
torn down, and then smbdirect_connection_get_recv_io() returns NULL
although the pool was just filled:

CPU0                                  CPU1
smbdirect_connect_negotiate_start()
  smbdirect_connection_create_mem_pools()
                                      schedule_cleanup(sc)
                                        first_error = ...
  smbdirect_connection_get_recv_io()
    returns NULL as first_error is set
  WARN_ON_ONCE(!recv_io)

That's not a bug, so only warn if first_error is not set, and return
first_error instead of -EINVAL.

Fixes: d1f187656797 ("smb: smbdirect: introduce smbdirect_connect[_sync]()")
Fixes: eb3ed1e9048c ("smb: smbdirect: introduce smbdirect_accept_connect_request()")
Cc: stable@vger.kernel.org
Cc: Namjae Jeon <linkinjeon@kernel.org>
Cc: Paulo Alcantara <pc@manguebit.org>
Cc: Tom Talpey <tom@talpey.com>
Cc: linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-eb934b08-9b80-4e13-a535-6332a3d53abb
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 fs/smb/smbdirect/accept.c  | 11 +++++++++--
 fs/smb/smbdirect/connect.c | 11 +++++++++--
 2 files changed, 18 insertions(+), 4 deletions(-)

diff --git a/fs/smb/smbdirect/accept.c b/fs/smb/smbdirect/accept.c
index 6ba1f8d8e2e0..d9e2fea73e38 100644
--- a/fs/smb/smbdirect/accept.c
+++ b/fs/smb/smbdirect/accept.c
@@ -87,8 +87,15 @@ int smbdirect_accept_connect_request(struct smbdirect_socket *sc,
 	}
 
 	recv_io = smbdirect_connection_get_recv_io(sc);
-	if (WARN_ON_ONCE(!recv_io)) {
-		ret = -EINVAL;
+	if (!recv_io) {
+		/*
+		 * The pool was just filled, so only a concurrent
+		 * teardown, which sets first_error, makes
+		 * smbdirect_connection_get_recv_io() fail here.
+		 */
+		ret = READ_ONCE(sc->first_error);
+		if (WARN_ON_ONCE(!ret))
+			ret = -EINVAL;
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR,
 			"smbdirect_connection_get_recv_io() failed %1pe\n",
 			SMBDIRECT_DEBUG_ERR_PTR(ret));
diff --git a/fs/smb/smbdirect/connect.c b/fs/smb/smbdirect/connect.c
index 6c5504c0b0fc..98ee25c0c334 100644
--- a/fs/smb/smbdirect/connect.c
+++ b/fs/smb/smbdirect/connect.c
@@ -430,8 +430,15 @@ static int smbdirect_connect_negotiate_start(struct smbdirect_socket *sc)
 	atomic_set(&sc->send_io.lcredits.count, sp->send_credit_target);
 
 	recv_io = smbdirect_connection_get_recv_io(sc);
-	if (WARN_ON_ONCE(!recv_io)) {
-		ret = -EINVAL;
+	if (!recv_io) {
+		/*
+		 * The pool was just filled, so only a concurrent
+		 * teardown, which sets first_error, makes
+		 * smbdirect_connection_get_recv_io() fail here.
+		 */
+		ret = READ_ONCE(sc->first_error);
+		if (WARN_ON_ONCE(!ret))
+			ret = -EINVAL;
 		smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_ERR,
 			"smbdirect_connection_get_recv_io() failed %1pe\n",
 			SMBDIRECT_DEBUG_ERR_PTR(ret));
-- 
2.43.0

