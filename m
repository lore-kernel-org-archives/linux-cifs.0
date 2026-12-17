Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797492257;
	b=yWuV7Xu2z6+CXkJ+GUd3+WC69HuRTEY4bZnwV4eN6dRPfQR+rp8AzOWkZpTrBucjlcYB
	 JsXK69NE9ucGyY407PShwYwDFRGeEZU2S5b2aiPyazXOHMOY+1JYfX4J7djWV8ftsZQRd
	 PI3cQhvT60Rt2lsbcTLJdeOla1ZmwjtnzMq5FkVaYRgnIdcyx2lrOrJmcjfpXbyk6SRev
	 oEQBLCGN3mA2b+GlHSERWKM44v/ID0WDvb3AO124QUcoA/mtEiuPUAVmjP4JXWOT6JS5+
	 K//nnk+Ocnfo7eGQ4J55R7YgMkrA5VcJjZHJK37aedn7MVeF4IVuDPz7DvQ3gmvxo5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797492257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RJdtGFMQ9NTGTQhT19kXQ47WsCmkih8sIsk1XP8um0E=;
	b=y47hFKcUr/TujENWp3e8Z501QQOclBFAEz9jyXcFiklhrD1NewUImp0bVyTWBQK683IK
	 Pe76cMWkywXcy8stj3s6lYPxyhpBkU6h5xMaYltz4+YekRkvzV7yJFFq4Og3Uugys/9Rl
	 3fI0zJOUPC66PY6xVYYacynDtVI31htNl7fRzIe+mBL0X6slLyropGSFuuW4kwMpnHRwN
	 QXPNvVzF3MSjsC8PCG/BnBY/1mcTLo6zyWCdzkcOq1g10doTPRl0zES3ERilSIAHgJ4Ip
	 1by/GA07gPniLSYn94md0ltVylprxIkUrX88G1lh9pLBKuWwJzpwI84hznWnpdzoEtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ET1thOwZ;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EC2F606A329
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 07:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EC2F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ET1thOwZ
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so182555a12.1
        for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 23:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797492256; x=1798097056; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RJdtGFMQ9NTGTQhT19kXQ47WsCmkih8sIsk1XP8um0E=;
        b=ET1thOwZDOirl3WquQNkTRlU5MHtD8fnxyDpKuBD1+9feKV9RZu/dz7tzdDKjtNg3U
         Fhms1gDikj6uRZM8q0riLhLw7gzf4a+2f9jnq6SHFYPjdVsFaFWuYEP1k2Obp/smsG4a
         nlyCZOCTgwzDIB+hF2I8/zFANZAsuRZ6XZ5f9NrONgR1+m9qLrOHnliaEvhf/orKabVT
         06O9cMq1bp9ZCXmOEKk408Wb5SQlUeLpcJ7gKNakFevjY7tHHyWmL+o800R3J2KSQsrD
         5SWzH+97X6bWPQrYha3aFOaCIkrrJd3fEZ2W+F9FgS6Tw6AhqoPYU+XLmG5mByNEiApF
         +sRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797492256; x=1798097056;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RJdtGFMQ9NTGTQhT19kXQ47WsCmkih8sIsk1XP8um0E=;
        b=M2qnST4QBh8ONUG6ZfrfZSYq6i+WhkoEANU2xWIzxgG0kahuJUNX79z1UX20vzpzRQ
         wtjAscli78RXj9RIMn/NfFJjUo438ZBVqfCZ4TcCui0oM0E5GGNtYH4CFVn0sOEwlShw
         BQr6LTLh1NEBsaUd4O88Av4tBflYHAiv9olbz5A4sSDIRvDa+vx2D24kgfPSnb10iUbk
         w/zJTlFlaBU0fz+3sG7Si1TIRhDk43YXj0gfAvkKmU10fa+PmWS+Kk273vwsA0H7bUju
         Xl7CeKFEBBTfsS+hcYBQQymFUqf08WxcVzENePc2E9gTejkR0mSscm2UJ3yah8a8eAxY
         2TWg==
X-Gm-Message-State: AB4q+uE1wUXiz8Q4vEiO+JjCKMTnC7WpJNzz7dkFBnmpD3/YqwLfrZ/n
	PqGP2ip3Jla70OfZ9f+J5SSeIMuCzC6iaMVDjmmDazBEYhvcYZxATEMW
X-Gm-Gg: AZFdTZd70FS5J4TAJ2tqAenwc5ICnWHQ7yYNpkZk6uGjJur1p4VSVBjMntwDVp0wmdq
	cN0P5Fc6qa41H1V/0c26sioZfAerqQGrOPPfEoORelBJn0v8KwRqycKiSQTXYSYROJ2tYNytIu8
	igBu17mBaZyyzkWFfRJLDychvQMGqaOPa15/FSY+SWIpe39qCbnbkGmkgzKEnDR4HkiLroYh6uM
	fE1bmeIYXmLnbj1eS4xpgKTDAc6U1MgA0SwNEkeL6VscT6On47pC6zS/57CW2w8DHD+ObcMThoR
	1Og30BkjYmDGvp9ctqHxwLQEMVcD5NLxsPuIVDroolwkf+zTx29KRQgm9AqO1DkjJNoVuFmiic6
	ukh70JQ5qso0n2iqmT71ve7Wir9oYmqZCEFjHfRWG+kX8Z8vwg+QG6k6WPry8zbmKSTszMuJ9kF
	mB42ZmbwSb07TzRTmxNuf+3ZNdzLCJ4rtetfeisuwsmkzU94j1fmiMWAqve2nwukF5Pyssonu52
	o8EkRU2+32PN+k72fwOxTu7AQvtI78fmNajdQ76VYViRGU7qqhcKup3AgBzO0vp9eZY2y01+Hqp
	uU9rFnOH7syxKS1i/nlhzrD4K5IEvkn7tUqlxXKK2wpGtEn1kJsUtsXnT31pa7ksEvhbc4K3hWF
	GcwzJ/SfcMdVPbBorNJCxzr0cawgh5Sxjjr8yFWKLgWp60VzkEepIK9vJnCWMnA9/c95B2q+jRD
	mAl2w=
X-Received: by 2002:a05:6372:4593:b0:424:2b5a:92ba with SMTP id adf61e73a8af0-429e59f60f6mr1177428637.8.1797492256305;
        Wed, 16 Dec 2026 23:24:16 -0800 (PST)
Received: from dev-vm-rm.hzz4ddxqtfeetjrh00qlbgyytb.rx.internal.cloudapp.net ([20.197.52.255])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80d88esm5142673a12.1.2026.12.16.23.24.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 23:24:16 -0800 (PST)
From: rajasimandalos@gmail.com
To: stable@vger.kernel.org
Cc: linux-cifs@vger.kernel.org,
	pc@manguebit.org,
	dhowells@redhat.com,
	sfrench@samba.org,
	sprasad@microsoft.com,
	bharathsm@microsoft.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	Rajasi Mandal <rajasimandal@microsoft.com>
Subject: [PATCH 6.6.y] smb: client: pick channel before taking credits when resending direct writes
Date: Thu, 17 Dec 2026 07:24:04 +0000
Message-ID: <20261217072404.3874406-1-rajasimandalos@gmail.com>
X-Mailer: git-send-email 2.43.0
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

From: Rajasi Mandal <rajasimandal@microsoft.com>

[ Upstream commit de40579b903883274fe203865f29d66b168b7236 ]

Since commit 4cdad8026186 ("cifs: set replay flag for retries of write
command"), smb2_async_writev() picks a new channel when wdata->replay is
set. cifs_resend_wdata() takes credits from the old channel before that
happens, so the write goes out on a different channel than the one its
credits came from. cifs_call_async() then fails with -EAGAIN and the
resend loops forever. If the reconnect instances happen to match, the
write is sent with the wrong channel's credits and the credit/in_flight
accounting of both channels is corrupted.

On a multichannel mount, O_DIRECT writes hang after a channel reconnect
and the kernel logs:

  WARNING: CPU: 0 PID: 31917 at fs/smb/client/smb2ops.c:97 smb2_add_credits

Pick the channel in cifs_resend_wdata() before taking credits, and stop
re-picking it in smb2_async_writev() on replay.

Upstream fixed the same issue in the netfs write path, which 6.6.y does
not have, so this is a stable-only adaptation of that fix.

Fixes: 4cdad8026186 ("cifs: set replay flag for retries of write command")
Signed-off-by: Rajasi Mandal <rajasimandal@microsoft.com>
Reviewed-by: Shyam Prasad N <sprasad@microsoft.com>
---
Only 6.6.y needs this: 5.10.y to 6.1.y don't have 4cdad8026186, and
6.12.y and later already have de40579b9038.

Tested on Azure Linux 3.0 (6.6.159) against Azure Files with
multichannel,max_channels=4, killing one channel every few seconds
during libaio O_DIRECT writes: the writers hung without the patch and
passed 3/3 runs with it. The same test hangs Ubuntu's 6.8 kernel, which
has the same code, and it no longer hangs there with the patch. I'll
post the reproducer as a reply.

 fs/smb/client/file.c    | 8 +++++++-
 fs/smb/client/smb2pdu.c | 2 +-
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/file.c b/fs/smb/client/file.c
index 0ca0381fd7bb..8fdd153cb7b0 100644
--- a/fs/smb/client/file.c
+++ b/fs/smb/client/file.c
@@ -3535,7 +3535,7 @@ cifs_resend_wdata(struct cifs_writedata *wdata, struct list_head *wdata_list,
 	unsigned int wsize;
 	struct cifs_credits credits;
 	int rc;
-	struct TCP_Server_Info *server = wdata->server;
+	struct TCP_Server_Info *server;
 
 	do {
 		if (wdata->cfile->invalidHandle) {
@@ -3546,6 +3546,12 @@ cifs_resend_wdata(struct cifs_writedata *wdata, struct list_head *wdata_list,
 				break;
 		}
 
+		/*
+		 * Pick the channel before taking credits, so that the credits
+		 * always come from the channel the write is sent on.
+		 */
+		server = cifs_pick_channel(tlink_tcon(wdata->cfile->tlink)->ses);
+		wdata->server = server;
 
 		/*
 		 * Wait for credits to resend this wdata.
diff --git a/fs/smb/client/smb2pdu.c b/fs/smb/client/smb2pdu.c
index a93421b8c382..e51ae74da218 100644
--- a/fs/smb/client/smb2pdu.c
+++ b/fs/smb/client/smb2pdu.c
@@ -4943,7 +4943,7 @@ smb2_async_writev(struct cifs_writedata *wdata,
 	struct cifs_io_parms *io_parms = NULL;
 	int credit_request;
 
-	if (!wdata->server || wdata->replay)
+	if (!wdata->server)
 		server = wdata->server = cifs_pick_channel(tcon->ses);
 
 	/*
