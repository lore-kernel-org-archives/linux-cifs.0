Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307162;
	b=pzzq0t/bmyLGUNezIp6pgImj4LK5/W38VvCsoa5LDJz1rM7ucIR9RDTi0+QnW/FtTT55
	 c+K6ONCso5BxdFccwKpUoHu0ac6LtTiuCyTsgfW1kz3V0aEMM18WLpuifOed8zYh3Qr1v
	 eTKJ7iGfjFQqWELmPcp39nlDC211EU/Z7cmJ05w9Y1sRLKSzG5ag8G9ivjDaejZk6rAj0
	 /HDsRp21vvHKlDXjItw/94I+xXjMyh3Ja4cMZtjxwxZCZOuT20esjW2Dl6tgH7eQ5QbZi
	 EAhDqiNQ6j3XaGZdoPRD1E/buLLp1yIiU8uMwqpFnz23j2ZQKCYmZF0QF8Ox22/4PzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307162;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uWzFYDNgSOSggKDOfHzsnkv9cH5O6VeufR9ExL/OG5k=;
	b=UvEenU9f+5JBouGPzmByRAasPsi2EQA77rW5JyQVXhy1H8oVtwUaXDmgeSXCB+3+AgzL
	 5QlyTSpvkocZ0VxS1qESVQCMA8a4a+G3uJrLkby39c9qRuZaznY5lesOg6npSD4+V18LO
	 RlWABQ+gTCefAlGxn2NI/FSYVNgqcvm/iE/5RwI8zTyuVEYG+IcLE75VRepYgbvAJE16c
	 WNtNJ6luOOyMhW/jtaVmyFo4ZywjkXghtHYjH2cL/gXWGyZqk5u36ltPZNk+uDVdl/ZLy
	 CPL8cTvtmqHE9iFtmFsyWl0JpsD/maXeWPR5waMf9aFM9Ss01l0p9YHzpQqoxkI1JvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=2rhwta7C;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kWCKU4xl;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 220AA606A32C
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 14:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 220AA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=2rhwta7C;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=kWCKU4xl
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 664EB7A013B
	for <linux-cifs@vger.kernel.org>; Thu,  3 Dec 2026 09:12:41 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Thu, 03 Dec 2026 09:12:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm3; t=1796307160; x=1796393560; bh=uWzFYDNgSOSggKDOfHzsn
	kv9cH5O6VeufR9ExL/OG5k=; b=2rhwta7CFvoLir8CFabb7ZF3BsdMba706DOaR
	JirRusYw7vqhx8jY67eWn9O74pniMxAgVZIPMecpoPzhyXyCxH82HXSna+GL+ydp
	8BlEifd3nD9KakvNCzW6TAI4LZEi890JsUtQ+Erlxy0BI1YvILm2n8FuMxPW9QTG
	WE3uZll085YRhNXW0Myez9xTm5QqUFdDWE9s11S2gVKwf0I4IU98aeWwhLxMnYvA
	KkDp5FR+pflSer8tA7TdEHFpCXDAwwpdNO0fGggrkUbHXoIPWce2kR+/8aq+cwmr
	/SRYRK5an9s6ftaMbCF+8Z4Qr+JW/J1tr64nwvzcdGRAmk42A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796307160; x=1796393560; bh=uWzFYDNgSOSggKDOfHzsnkv9cH5O6VeufR9
	ExL/OG5k=; b=kWCKU4xl+nBqJXgubhNRlGgxyRp4HTSTSMhnWdijcLLFYQ5brsK
	HcpocU0VetbtHVwr0I5wp9UP0hwjQ285dBwJL/GqKy3vnEp1wq1dwkK5NCWyQ7Bb
	raxh8fLr7HNMZhRBL04xN6CPPKMa/3btPZuIrviOH0ymoUqMjAfa7t91E4MITIe9
	SK9xZjEQtA9obQ0c3Pd8xOpqKqkvN3vx+qmuWfHenk7MNFVXX9XK0caXAiJk/ys0
	BoO/8nOw8ykjpD4aGtJSnlWk4RePVwFAC2Zk58scGy0qFfEizwwc4y0AolScEYno
	CY9uT1afjHDv0fJkkCLLkgfZas940SlEqcw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796307160; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:2BLC5478/R4hpfbffCqOFhufR7zdm9DeCAVlVd2j9ZN0zFn
	EgGd7zkNcBcxorg14gInFw3V2KEOG31tctO8v2jbmfroO1WcStyPpWFaj1DVTcZC
	udoTsDrJ+rFc0z2+4p4kYYYttEg+T1jZE4teD3ElofXQxla+hzoT3mE+FP4GN3he
	rOMApJ2if4mlOX9wXaA4zlUCa+1t21WOcdxIVq/GVhhS5HlFyYA6AAetFqWlcTOn
	VQWTd4vU8a3hhHQasfNixVjzak4luwUKBYO05oErVwPY5oXfq+oIJZtUUH6cumBp
	+2P4C/g+ejvaD8LVjJyC8bH1UIsLGKSPbxZK0Kw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:V/8D0BM/rZ1nbfa3hYi0Q5+VErPFqgiMzpJPNfqUFWM=:yfUOG9vPulPLQs92ttFSiNa27lwSfBl7wDhWxVWLPTM=;
X-ME-Sender: <xms:2HgRaw3ZB9cO7TbYniVHPrzbv4nfd03JtGWVWytp4WDwgPqJz2Qqgg>
    <xme:2HgRa7yGBIhS30lVsQbGwr9OfnqnXGj7qcy5-QrdxcTChGImnl0zCkhs_thp_-0f8
    PzDpHtNBLsIM1lOnHp5np4dV6kdw9SWXllsN_Rj7sYrV7NZuS-Tr6u3>
X-ME-Received: <xmr:2HgRa3Ea_38bo7tjRIP3fkfAxnG3TEPAsJ9ArE0E2DUwmCIfqrm2UoII3XYRTx_v>
X-ME-Proxy-Cause: dmFkZTFkk/ip1u7TFKnR1o7+VUH9f4RNLw58HC78zcdezuXcl2SLUiX+Km4w3oxZpuqi8t
    1T0AZeqdxny9HJs+cI46qmqq5QWAZ30G6prX6L+mGRC0u/zX4jM+x/J+ALoXqwD+0imZPt
    sIIiIvkiBegNkLf3fhS/KnXpTmT/5wauyFuvo8DgZJ50ILox81v4CsA4TduPUI5iMksP7y
    8hnEehEZKx64SZfWO713rAMiPoENI9Ef2xiH68wdEJrIwzC0tu5Wa5fGMbevXbj8pfSqpZ
    xeENw1RGHMZ3hVeaij4dJo3nwaMxnJqtZPzhVO50ZGeOipZpK+b99SQZoBol+o8H95hYD7
    cebHp2LV/4YV7C/HcjOjvp/Uy6Zyp9uOUknh4brxxUeclRkcUfJrUTWSkbw4oN/BtlyDOm
    0Xd8kaCZSsM29BgLy4Y5F2uU/8c+4VjY8mLoVMWzwmM8MO89/s+74BoleuZivAjqB++leh
    SWEiUwbuq2IrTUFlngOEgV1Qg1lDmlBdamM/nXG2mPSfdV1AnmkC115Lk1gz86JnaMrziw
    cV1n2tapnJ3LtiWdHO1alT312sVIACnXZdPdjDW3kAHwtbY0WVxv4KMq4VSid0tQRdxq41
    zWU9VUJ2b5FNpkNZE69hYog4GHpBIrepQgGRx+lDJy8cdyZo98OQak3dg6Yg
X-ME-Proxy: <xmx:2HgRa-Yn2WGR5qzKpUN-ZSKK0YmL7B-ofmqHjM-1hFxbhMNaqHmZRg>
    <xmx:2HgRa5D8MHOm2hhrVIh84pXXm_VbLNyy3Osa8NVVsd6KdYKCM3GQ9A>
    <xmx:2HgRa2nk7VH88niDqcOxGR-tAK5IzjgcY4uCcT-3gID_Q7ihq0XjCw>
    <xmx:2HgRa6xU2c-vTIwP8EOO8Oz323WrQadPwNrDiQhF8ruU0Z7mjJ88zg>
    <xmx:2HgRa1xsLlfTxgvloCEBkL5yU-xX7Wys8dyUa8HIJu_n-eqXsVbNQFTJ>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 3 Dec 2026 09:12:39 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v2] ksmbd: use wrap-safe durable handle deadlines
Date: Thu,  3 Dec 2026 08:12:29 -0600
Message-ID: <20261203141229.3570996-1-icb@fastmail.org>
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
deadline. The reconnect lookup now checks the handle under
global_ft.lock. session_fd_check() clears the connection and sets the
deadline under that lock, so the lookup sees both changes or neither.

Fixes: 520da3c488c5 ("ksmbd: avoid reclaiming expired durable opens by the client")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
Changes in v2

Sashiko found a race in the reconnect lookup. The lookup now checks the
handle under a lock. The same unlocked read could also see the
expired deadline of an earlier disconnect. That part existed before
v1.

v1:
https://lore.kernel.org/linux-cifs/20261203061636.3016138-1-icb@fastmail.org/
Sashiko's review:
https://sashiko.dev/#/patchset/20261203061636.3016138-1-icb%40fastmail.org

Tested on ksmbd-for-next 030c481c019b, on x86_64 with KASAN, in freshly
booted guests. On the base, a durable handle whose timeout ran past the
first wrap after boot could not be reconnected. With the patch, the
same reconnect succeeded, and a reconnect after the wrap succeeded too.

A test-only delay held the disconnect after it cleared the connection
and before it stored the deadline. A reconnect sent during that delay
failed with v1. It succeeded on the base and with v2.

This bug also affects smbtorture. Its durable handle tests ask for the
maximum timeout of five minutes, so on the base they fail when they run
within five minutes of boot.

This patch was developed with LLM assistance.

 fs/smb/server/vfs_cache.c | 37 +++++++++++++++++++++++++------------
 fs/smb/server/vfs_cache.h |  2 +-
 2 files changed, 26 insertions(+), 13 deletions(-)

diff --git a/fs/smb/server/vfs_cache.c b/fs/smb/server/vfs_cache.c
index 7db0a52dd4ae..5ae64a319c34 100644
--- a/fs/smb/server/vfs_cache.c
+++ b/fs/smb/server/vfs_cache.c
@@ -1229,17 +1229,30 @@ struct ksmbd_file *ksmbd_lookup_global_fd(unsigned long long id)
 
 struct ksmbd_file *ksmbd_lookup_durable_fd(unsigned long long id)
 {
-	struct ksmbd_file *fp;
+	struct ksmbd_file *fp, *stale = NULL;
+
+	if (!has_file_id(id))
+		return NULL;
 
-	fp = __ksmbd_lookup_fd(&global_ft, id);
+	/*
+	 * session_fd_check() clears fp->conn and sets the deadline under
+	 * global_ft.lock, so check both under the same lock.
+	 */
+	read_lock(&global_ft.lock);
+	fp = idr_find(global_ft.idr, id);
+	if (fp)
+		fp = ksmbd_fp_get(fp);
 	if (fp && (fp->durable_reconnect_disabled ||
 		   fp->conn ||
-		   (fp->durable_scavenger_timeout &&
-		    (fp->durable_scavenger_timeout <
-		     jiffies_to_msecs(jiffies))))) {
-		ksmbd_put_durable_fd(fp);
+		   (fp->durable_timeout &&
+		    time_after(jiffies, fp->durable_scavenger_timeout)))) {
+		stale = fp;
 		fp = NULL;
 	}
+	read_unlock(&global_ft.lock);
+
+	if (stale)
+		ksmbd_put_durable_fd(stale);
 
 	return fp;
 }
@@ -1408,7 +1421,7 @@ int ksmbd_invalidate_durable_fd(unsigned long long id)
 	}
 
 	fp->durable_timeout = 1;
-	fp->durable_scavenger_timeout = jiffies_to_msecs(jiffies);
+	fp->durable_scavenger_timeout = jiffies;
 	ksmbd_put_durable_fd(fp);
 	if (waitqueue_active(&dh_wq))
 		wake_up(&dh_wq);
@@ -1916,8 +1929,8 @@ static int ksmbd_durable_scavenger(void *dummy)
 					continue;
 
 				found_fp_timeout = true;
-				if (fp->durable_scavenger_timeout <=
-				    jiffies_to_msecs(jiffies)) {
+				if (time_after_eq(jiffies,
+						  fp->durable_scavenger_timeout)) {
 					__ksmbd_remove_durable_fd(fp);
 					/*
 					 * Take a transient reference so fp
@@ -1934,8 +1947,8 @@ static int ksmbd_durable_scavenger(void *dummy)
 				}
 
 				durable_timeout =
-					fp->durable_scavenger_timeout -
-						jiffies_to_msecs(jiffies);
+					jiffies_to_msecs(fp->durable_scavenger_timeout -
+							 jiffies);
 
 				if (min_timeout > durable_timeout)
 					min_timeout = durable_timeout;
@@ -2111,7 +2124,7 @@ static bool session_fd_check(struct ksmbd_tree_connect *tcon,
 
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

