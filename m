Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796278610;
	b=z4ccMspRKUQJqwn45rA8/mkab6wgWJKU7dQsUuPOKhOt6nUDipec7yTx/mPT6FsZqpZr
	 GEeqAtCFMz/JBKyAVXhwDmBnZAXsAT5sj4c60MPcPzM10kOLqjymvoRdEn0T8PzDeeZuk
	 tqng4bgWSEcjH23WqMWlrRPlxeDRrl697U/JC5bQGkQnNCbA59oID0aJteF9t/Csqb8Rb
	 0wbD3p1670UkZr18hyVy0nL2KdXE0zGVDuKBW5aFkKpS7t67SUq80anpOjo9Sd7hvuyG2
	 Fb0H2IWkl/TyXo4QsWowPohL9dHBgy/3TS6gzJd1AJ2z0omr1grpD82cWpK0jjJwwyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796278610;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ot02C+xm0HVt7vnuYPcZDlhjBH6tY/jnf/RI2+ACEaY=;
	b=3DYHG0gO3psjwHH5e/o1XdJzT9g2KwVx4L+pCePHZX4WjanSefRtjX/IUek78YWE9OA9
	 SWkzXI++dz3FDtuapB6/JKDFhRGE52JyhUjd9tGG1RJHzUhRZjYsHY3hvAc2uMIbpKldw
	 71OVxMC7KoJtnIVt1qvYNuOJQTmLt8orkccGxaKucxA1zG+j1i8UBvi8YlS5G8xeuGsiG
	 9ePnoz4NXQtfBRWra3R5zr7ICxaKZXX/fxYlbtP0SAJAN+EiiitmgneCpORbEJAHY6mK4
	 /mkUljkw+qG/QrHqjOWguE29K1KVfEVm52C7CEiQzB6+sPbAaGgowH9xApyEffprf0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b="OLrSRnl/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=5GCK5y8K;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45514606A322
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 06:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45514606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=OLrSRnl/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=5GCK5y8K
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 42086140016D
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 01:16:48 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Thu, 03 Dec 2026 01:16:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796278608; x=1796365008; bh=ot02C+xm0HVt7vnuYPcZD
	lhjBH6tY/jnf/RI2+ACEaY=; b=OLrSRnl/AR+OaBcixwihhBvg62aQxcq+r9RB5
	K1KHdYo8WGPZVgJa4vPqQElj5UApLX/ixw1S7+vzsxPCzTEBhUaWKn0NSrv31B5A
	6SrbXFqo+D3qx8erhY5W69hx6tPJYgAsQ1zoffIpGroaMHNJnJTV/yEIsnvUgg5o
	MNB0c6J33qKAXtbWvmCih1TE6MLk4N2Myg+O1nF9MAD1ultoVIhjxhkOWDpJ2zqc
	Abck2xFWj2PqEcxwKXK226kJVwMcFN1M2p/yecD0Dc1eZrGKwxoc7ZqMt8do9W9R
	KW2iIIFgP4945L8IKrfn0sDFnJWhl5bJKcikPMOIoKMHjbXdQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796278608; x=1796365008; bh=ot02C+xm0HVt7vnuYPcZDlhjBH6tY/jnf/R
	I2+ACEaY=; b=5GCK5y8K8nx5DFMimVPN61/fcBhWMEtSwn1y1x+Iwk8MOqCHZ1j
	mtnfhspExynVYe81Q88Tet4VcwOFy39pIHf+z93NZrchW/ewKENWeKcTkLzwHWN9
	TisqwK29fuO9KfEIFr1mYVIXb9mHr1zU5RfTVL6ZdILMdYVrK6LOUuFYi9fPu02/
	Dw8JyirJgj3n+xPzyvoGiS+qxyzcn2Ih69A4W/SbT1ll26P2nBL1NnyRNjYeZ1K0
	ACPhOfpJyOPKt9p3E8m9jG4MEiW+s7rDIutCqa4qkp49PUSc9pigaBH8vd79f8/E
	hSETJNo0exrhbhplg2Gf9lHSCCknlLxbxLA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796278608; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:kJjM4gFc0qKH2rKu5M9Ht5QZgG7XYsgWeAPA2Kr5FYU8U52
	slEf2N8wJJr2pLA/dU7j2M/wmMfT1uDEj7GI2PWGRiP+xc/veS8n4/yesxbVj7em
	aoBUS5HDuxhvaTZpfp8vqVSdsWlF+SLCvf7QExjMSTYBwbZ32ovC/uZVZA4r53Rw
	JMZfWINix4w1GJuiX3LAJHxecuVVClfSGHJ03bGBt8kGqvyZOkiN+IVWom6FruSe
	Bv6wiPxStAFNlU2nORDxpYlLO6JS8JSpXB1JAD7OGjz3qg6lY/GAQiDD09rXKBZr
	1JA8mQwZeo9+3tKPY53tu55/SWO8A0Nrs8UBFqA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:nPJiN7Ugakjhnz3cOD5ihrz02brcGhDAW5qrOOO17/M=:683BzjReP566Pr3GgQRwuUzqa/SyVSjrXc4w1kx3MpI=;
X-ME-Sender: <xms:TwkRa6U-bsLhjNn7WKwDZOvf6rpu_OVLj814ptky1TcfHoK5Jrd5_Q>
    <xme:TwkRa3RYBDp5iD5zf8C2LqJpMQrKGgyEAXhelgyiJiJBh43TO94ScSa4PhdNrN0O2
    Y3HwS7g2m68jaXsCdVpv4jeaALV8oEdiCtzrWta5GdmBIxeokGxY0mzpw>
X-ME-Received: <xmr:TwkRa8m19gUGLw7ZzYgCNp9enGgEqJtyNzJXxDXtr4dpifqI3dMv2JQHWezi7qS6>
X-ME-Proxy-Cause: dmFkZTGl2XMVflgap77JxhuGYiihEgXS8kXKO7x0nJMrdgSeOuEoq3GE9S4yHH/EJiemQI
    0mnZQrqEVckKUGjBcSgoRIs1+v4nu0i2/s3HKwdWr7Bg1IfgkaVZFVaa+cwmyT96i0HF14
    U3j55U2UihA9x6xQw/gqBuVwZJgJ8ITFnT7YEJHfBP5Bq/gd0dxMMxAFsY3usv/dcDsGC1
    3juvdtB6dZ19OO/0KHEROqo43e+oQiKvH6Kq4a0gHIWKFQEzoJIjVLc6WH0unxLbcnu1aZ
    EPB3nsT2N15b6f/uYwyO1lSWI4tGxDZRzhAyeAZ8gz7Zp44WkQ/eLBzQlzbbXx0lcEMebq
    suIk7aYX7ONNtf34MMUWHk9ujB/V372v2tGN+/NwLKII+bjUWv/3EfyLxDIqLn/+1T56na
    pcnEH6yZBIpWqUnh79O9bXXsEb0oBHM97KnHVNZLsK92rSE79P/GqMzDou4va7o1IaWZo/
    Lw4jdTo9IqSPD2oSEsxl25kFdk0ChqA2l/ThKra5d6bYz3Q4xQOPjNw7MShOeXoqkcJQMk
    SWIMvYGI4aTX5J4mUwbyiNCM5UuK1Jxuomf1SzLgLJroZ6pz+pvoPcxkcZpi16G+lhdJXG
    +e2XuTnvqLXyPVZWzSVqBygviIv+lZ7b8LR21CQ64JpzYB/L/RjG3EPPy07g
X-ME-Proxy: <xmx:TwkRa15c92a59Jee34zULJNfnXyL5kJCBeWeIdDNmQOc-b_1msLSSQ>
    <xmx:TwkRa6gj0TJb_d1khmA51mo0P_IRhhfAGdlid9lkjy8IWoag3WUMfw>
    <xmx:TwkRa6EZXqaj9BSgPFczPZba9carTTmk30LhKWR2uulCYp3rbFi3KQ>
    <xmx:TwkRa4RNEDMsPutFFmWZxmRnfnmqSGJXaVxxV3T2LC4KEXJDN8F3yA>
    <xmx:UAkRaxKCy6i-Ak9w0nIZ7mCMnMTOsHRthBbY_4dI-2Vz1BP2j8_E5avN>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 01:16:46 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH] ksmbd: use wrap-safe durable handle deadlines
Date: Thu,  3 Dec 2026 00:16:36 -0600
Message-ID: <20261203061636.3016138-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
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

Durable handle deadlines are stored as 32-bit millisecond counts
and compared with ordinary integer comparisons. If a timeout crosses
the counter wrap, the handle appears expired immediately. Reconnect
then fails with STATUS_OBJECT_NAME_NOT_FOUND, and the scavenger can
close the handle before its timeout expires.

With HZ of 100, 250 or 1000, the millisecond count first wraps five
minutes after boot because of the initial jiffies value, and then
every 49.7 days.

Store the deadline in jiffies and use wrap-safe time comparisons.
Use durable_timeout to identify timed handles, since zero is a valid
deadline.

Fixes: 520da3c488c5 ("ksmbd: avoid reclaiming expired durable opens by the client")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
Tested on ksmbd-for-next 030c481c019b, on x86_64 with KASAN, in freshly
booted guests. On the base, a durable handle whose timeout ran past the
first wrap after boot could not be reconnected. With the patch, the
same reconnect succeeded, and a reconnect after the wrap succeeded too.
Before the wrap, the durable handle tests now give the results that the
base gives after the wrap. Otherwise smbtorture gives the same results
as on the base, and KASAN reported nothing.

This also affects smbtorture. Its durable handle tests ask for the
maximum timeout of five minutes, so on the base they fail when they run
within five minutes of boot.

This patch was developed with LLM assistance.

 fs/smb/server/vfs_cache.c | 17 ++++++++---------
 fs/smb/server/vfs_cache.h |  2 +-
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 7db0a52dd4ae..b157aabc7828 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -1234,9 +1234,8 @@ struct ksmbd_file *ksmbd_lookup_durable_fd(unsigned long long id)
 	fp = __ksmbd_lookup_fd(&global_ft, id);
 	if (fp && (fp->durable_reconnect_disabled ||
 		   fp->conn ||
-		   (fp->durable_scavenger_timeout &&
-		    (fp->durable_scavenger_timeout <
-		     jiffies_to_msecs(jiffies))))) {
+		   (fp->durable_timeout &&
+		    time_after(jiffies, fp->durable_scavenger_timeout)))) {
 		ksmbd_put_durable_fd(fp);
 		fp = NULL;
 	}
@@ -1408,7 +1407,7 @@ int ksmbd_invalidate_durable_fd(unsigned long long id)
 	}
 
 	fp->durable_timeout = 1;
-	fp->durable_scavenger_timeout = jiffies_to_msecs(jiffies);
+	fp->durable_scavenger_timeout = jiffies;
 	ksmbd_put_durable_fd(fp);
 	if (waitqueue_active(&dh_wq))
 		wake_up(&dh_wq);
@@ -1916,8 +1915,8 @@ static int ksmbd_durable_scavenger(void *dummy)
 					continue;
 
 				found_fp_timeout = true;
-				if (fp->durable_scavenger_timeout <=
-				    jiffies_to_msecs(jiffies)) {
+				if (time_after_eq(jiffies,
+						  fp->durable_scavenger_timeout)) {
 					__ksmbd_remove_durable_fd(fp);
 					/*
 					 * Take a transient reference so fp
@@ -1934,8 +1933,8 @@ static int ksmbd_durable_scavenger(void *dummy)
 				}
 
 				durable_timeout =
-					fp->durable_scavenger_timeout -
-						jiffies_to_msecs(jiffies);
+					jiffies_to_msecs(fp->durable_scavenger_timeout -
+							 jiffies);
 
 				if (min_timeout > durable_timeout)
 					min_timeout = durable_timeout;
@@ -2111,7 +2110,7 @@ static bool session_fd_check(struct ksmbd_tree_connect *tcon,
 
 	if (fp->durable_timeout)
 		fp->durable_scavenger_timeout =
-			jiffies_to_msecs(jiffies) + fp->durable_timeout;
+			jiffies + msecs_to_jiffies(fp->durable_timeout);
 	atomic_dec(&conn->stats.open_files_count);
 	write_unlock(&global_ft.lock);
 	up_write(&ci->m_lock);
diff --git a/fs/smb/server/vfs_cache.h b/fs/smb/server/vfs_cache.h
index bc1955b87855..26e10093b2ae 100644
--- a/fs/smb/server/vfs_cache.h
+++ b/fs/smb/server/vfs_cache.h
@@ -152,7 +152,7 @@ struct ksmbd_file {
 	bool				stream_del_pending;
 
 	unsigned int			durable_timeout;
-	unsigned int			durable_scavenger_timeout;
+	unsigned long			durable_scavenger_timeout;
 	/* CREATE action returned when this durable handle was established. */
 	__le32				create_action;
 

base-commit: 030c481c019bec1fcb3fd66287ad80dfbdc1b62f
-- 
2.47.3

