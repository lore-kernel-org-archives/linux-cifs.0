Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415147;
	b=VkB9p+iWAdYjMjme1iv0CCjI7LgP3bQFwQya4n399/cJtfI+cXsR+PKTie+LBcfduMiy
	 uGIeVmW81OQoI74AMsJpqWm10sX+892Oaa394dJ+tol54f59/XHW4ZKe7EU1TYsfhxA1B
	 1g23dKlyY0OcHkd/cNkDky0NYRQ7ajW5f7Wk/V/23Ice8hlmEOwqzty4+9oaxMw7JaQ3I
	 Q+3tNWE8rQrpoINoa4wWDLy9B7Vx32tY/azLeFs66xKaYk9YNOBEcscoYP+KYy3Ih40Zq
	 RcoBHERP5z1Z3xEPIuRoHMHRF1GdyD7gJVJYnGj1BWxJ4mXRCAsnZ5jO842Y5N9tHsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415147;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ee+5Sg+JUfdpGfDNwjiRmAjq/U1jOM59yeB3rymdjgI=;
	b=G0TTqQ8usklgbPTvi2lBZNjnmKt5yfFEznWV28nynWR0Fgq2oysf3jb/+s6+uaxppn5d
	 9URpE3sbxFnSVffztgOzwQE3sEWV4pl4B7Fwr/trO1SYHDdqFXURnJT87Sl6piYyTfcAg
	 Wz5+Cp52GLYGJmdDBbBhlro5pGVIZaBYjYG5sySmJLIGN3RfefVss2s4VKHA8GBVUzVND
	 gecQ1mi+01YN1tSfF+6Cbc/mTvQNy8krgDaL18FdONidbu0Q0lmO3ZCbC47CZfXiTOPSi
	 PXywsKBPdlJOjV822voEq4kFD8VoNlEJuAYHXGxPta1x4FmoWlSb5XYfp3JoBOvW3jA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K0g8iS3j;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dNkqsLc4;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 779FC606A32C
	for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 23:45:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 779FC606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=K0g8iS3j;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=dNkqsLc4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798415145;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=ee+5Sg+JUfdpGfDNwjiRmAjq/U1jOM59yeB3rymdjgI=;
	b=K0g8iS3jf73Hulg7hC6RiOOH+dcaI6o/LBVDtUr4/bTjPbK/KQ0y8dhi/0Rm/QN1itls6w
	22qbFZ53YD+NZvpiBN3p25hC7y2+/PKEnE8/jzO2YnSNTyKSHpvrSxLqmRtiTA9FY7UJqy
	L/wFTpi6ewGP+NUwG7NODuICzKnQSrc=
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com
 [209.85.167.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-65-hQzJqkEkPFypzaGj1iiDtw-1; Sun, 27 Dec 2026 23:45:42 +0000
X-MC-Unique: hQzJqkEkPFypzaGj1iiDtw-1
X-Mimecast-MFC-AGG-ID: hQzJqkEkPFypzaGj1iiDtw_1798415142
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-58b2e1bb8a3so3517365b6e.1
        for <linux-cifs@vger.kernel.org>; Sun, 27 Dec 2026 15:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798415142; x=1799019942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ee+5Sg+JUfdpGfDNwjiRmAjq/U1jOM59yeB3rymdjgI=;
        b=dNkqsLc48iYwdyUSVenyoubQgltz1IOeHzGcChPKc65sSGNssDIbWiqWmj0+4zGSSc
         G7tP1i+QSuE4PIDiWWKwfNCrdiLPqTMg0pns1L1pBt6M488484svS1aYyNZi+zJhV0IP
         ew3kwceCRjD0hUbeWPwwxbvD+cTtSpvY+hs0SoCTrvDu6YcIc9rn7i2cmzI74dfAU5a0
         vpa1+gLhm7WN/Hsag8X1QWoDNOBpMDYgJhmrG+yZ6J+H9Syib0Ni7Bp3GCh1Y6RZeyXk
         +zrx14oZYIUQD84oxGGKm/TsL5S0klSansYJa/ym1DEwRD2wkyDLZm6ICHdfiKJ/sjcy
         hHMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415142; x=1799019942;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ee+5Sg+JUfdpGfDNwjiRmAjq/U1jOM59yeB3rymdjgI=;
        b=WLPlWxoLBriLgVlXHg+lcYTowj5jR7DkxHadmedMVAsOoIotgd5aFZnGo6LQ2bWaNp
         jaAORcJa34eP2VK+u1zjxbuMhFz4kMR13Ad4SOisEprwSUNS3swEMuHcuoQZdTGVxA5r
         ZQWa6zvLahSH0zcyfxlWVTuXA3s4s79ze0jLVN9iDUBuVweYxiCc0P7AqZfsnc4MXDCz
         JxSI1GqFzark91aad5bTUf0dnhYz6XTw3rjPjnhtHXOD6medAWuAtejamp2DNjwZIbgj
         +8VUiroYiSPIYmM+BqD0QwELSg2j4UcmFMjrex17r8FGmrn43naN2hDw9isHmFjMJinE
         Kt/A==
X-Gm-Message-State: AB4q+uH5zPwQ/A+LcgY8y5W8/f4Ta8eLwvazIpZ1N2fczW4tap7meEaD
	WK0imrAfGsFkcP+5JRSnjBjPqM8h55CVGWRPGDlFWXAZhV4DQf4G2O0qFJWLFWzDg1VChK56k3i
	rSgJz6jNwkcM4g2rzSeQhEne4RESxx/R8b84teFhP/GGYX5XCEwZlRtYhLdGNtO+/9KcjkAon+g
	OX7xHlzl+b74CCHVDpxd/0gR+3bCg3xeFJp7ymekffRP1yAjQ=
X-Gm-Gg: AZFdTZe1lbXkwQDS+ajUoXQew5V/LsQd2fEUW3qR4jmMI79Qu7Sqqi8aQ00bAHSuIia
	YGPSIleX+WLaRzMWHvTkLPBBPw7TOXg9C4r4ZghchpnEsGnUwNqIzJYFhRxdX6RxsNfRYjphu3t
	EU2Xi9czFJ++da6F9OTBLyNKHL86f4C6HT+x+1p1hJhhgf/osjxnD0IOafB+1G/EVgs3w+2t6MP
	XYPcyAAbgAjFHIHLQ0PKDfBKxW6+0vDY6l2/3MDpiLeXnKa0gPZqlamTPpbbYk0CjZWNBEpjKAj
	uJHfh7LktRXIXKFoO75qtXGmLO0i3tgAp1+qSLnlg87UevrTiTrWDxrP6WCXfrzmsiuAZ/J/H4m
	xjbGcb/yjvAAgQqafTl4q9Z4L7CLLwcb5EMw0khJTV79hl0bRum4uZOo2UGDeFNJ7/YTzBdj9lE
	wpApsLvPkSgQ5CnUZj8ILU7q/lYDKrSuIO5snmfwN4wU6qM+Dm
X-Received: by 2002:a05:6808:1246:b0:4f1:5068:b93b with SMTP id 5614622812f47-5892cc7a78dmr12521310b6e.14.1798415141711;
        Sun, 27 Dec 2026 15:45:41 -0800 (PST)
X-Received: by 2002:a05:6808:1246:b0:4f1:5068:b93b with SMTP id 5614622812f47-5892cc7a78dmr12521296b6e.14.1798415141118;
        Sun, 27 Dec 2026 15:45:41 -0800 (PST)
Received: from bearskin.echidna-sunfish.ts.net (c-98-227-24-213.hsd1.il.comcast.net. [98.227.24.213])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-58565cad346sm18949702b6e.6.2026.12.27.15.45.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:45:40 -0800 (PST)
From: Frank Sorenson <sorenson@redhat.com>
To: linux-cifs@vger.kernel.org,
	pc@manguebit.org
Cc: linkinjeon@kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2] smb: client: fix data races in STATS2 per-command timing fields
Date: Sun, 27 Dec 2026 17:45:28 -0600
Message-ID: <20261227234531.1875259-1-sorenson@redhat.com>
X-Mailer: git-send-email 2.56.1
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


KCSAN reports concurrent read/write races on server->time_per_cmd[],
server->slowest_cmd[], and server->fastest_cmd[] inside __release_mid().

These debug counters are updated by every thread completing an smb2
request without holding any lock, which can lead to inaccurate
accumulated totals and min/max values.

Reduce the data races by protecting the statistics updates:
 - Convert time_per_cmd[] to atomic64_t and use atomic64_add(); skip
   the update when roundtrip_time is zero (sub-jiffy completions are
   common on fast networks and add nothing to the total).
 - Initialize fastest_cmd[] to U32_MAX at server allocation and after
   a stats reset; use try_cmpxchg_relaxed() retry loops to safely
   update both slowest_cmd[] and fastest_cmd[] unconditionally,
   eliminating the first-completion branch that could be preempted and
   clobber arbitrarily many later updates.
 - Display fastest_cmd[] as 0 when it still holds the U32_MAX sentinel.

Update cifs_stats_proc_show() and cifs_stats_proc_write() to use the
corresponding atomic and READ_ONCE/WRITE_ONCE accessors.

Fixes: 433b8dd7672b ("SMB3: Track total time spent on roundtrips for each SMB3 command")
Cc: stable@vger.kernel.org
Signed-off-by: Frank Sorenson <sorenson@redhat.com>
Link: https://lore.kernel.org/linux-cifs/20261226202046.268131-1-sorenson@redhat.com
Link: https://lore.kernel.org/linux-cifs/sashiko-outbox-289233@kernel.org/raw
---
v2 changes: fixes based on Sashiko findings

 fs/smb/client/cifs_debug.c | 17 ++++++++++-------
 fs/smb/client/cifsglob.h   |  2 +-
 fs/smb/client/connect.c    |  4 ++++
 fs/smb/client/transport.c  | 26 ++++++++++++++++----------
 4 files changed, 31 insertions(+), 18 deletions(-)

diff --git a/fs/smb/client/cifs_debug.c b/fs/smb/client/cifs_debug.c
index 577f0ddede90..b87d562f40b1 100644
--- a/fs/smb/client/cifs_debug.c
+++ b/fs/smb/client/cifs_debug.c
@@ -751,9 +751,9 @@ static ssize_t cifs_stats_proc_write(struct file *file,
 			for (i = 0; i < NUMBER_OF_SMB2_COMMANDS; i++) {
 				atomic_set(&server->num_cmds[i], 0);
 				atomic_set(&server->smb2slowcmd[i], 0);
-				server->time_per_cmd[i] = 0;
-				server->slowest_cmd[i] = 0;
-				server->fastest_cmd[i] = 0;
+				atomic64_set(&server->time_per_cmd[i], 0);
+				WRITE_ONCE(server->slowest_cmd[i], 0);
+				WRITE_ONCE(server->fastest_cmd[i], U32_MAX);
 			}
 #endif /* CONFIG_CIFS_STATS2 */
 			list_for_each_entry(ses, &server->smb_ses_list, smb_ses_list) {
@@ -822,12 +822,15 @@ static int cifs_stats_proc_show(struct seq_file *m, void *v)
 		seq_printf(m, "units are jiffies (%d per second)\n", HZ);
 		seq_puts(m, "  SMB3 CMD\tNumber\tTotal Time\tFastest\tSlowest\n");
 		seq_puts(m, "  --------\t------\t----------\t-------\t-------\n");
-		for (j = 0; j < NUMBER_OF_SMB2_COMMANDS; j++)
+		for (j = 0; j < NUMBER_OF_SMB2_COMMANDS; j++) {
+			u32 fastest = READ_ONCE(server->fastest_cmd[j]);
+
 			seq_printf(m, "  %d\t\t%d\t%llu\t\t%u\t%u\n", j,
 				atomic_read(&server->num_cmds[j]),
-				server->time_per_cmd[j],
-				server->fastest_cmd[j],
-				server->slowest_cmd[j]);
+				(unsigned long long)atomic64_read(&server->time_per_cmd[j]),
+				fastest == U32_MAX ? 0 : fastest,
+				READ_ONCE(server->slowest_cmd[j]));
+		}
 		for (j = 0; j < NUMBER_OF_SMB2_COMMANDS; j++)
 			if (atomic_read(&server->smb2slowcmd[j])) {
 				spin_lock(&server->srv_lock);
diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 3bfa9b1bacf5..655f56a0dc64 100644
--- a/fs/smb/client/cifsglob.h
+++ b/fs/smb/client/cifsglob.h
@@ -772,7 +772,7 @@ struct TCP_Server_Info {
 #ifdef CONFIG_CIFS_STATS2
 	atomic_t num_cmds[NUMBER_OF_SMB2_COMMANDS]; /* total requests by cmd */
 	atomic_t smb2slowcmd[NUMBER_OF_SMB2_COMMANDS]; /* count resps > 1 sec */
-	__u64 time_per_cmd[NUMBER_OF_SMB2_COMMANDS]; /* total time per cmd */
+	atomic64_t time_per_cmd[NUMBER_OF_SMB2_COMMANDS]; /* total time per cmd */
 	__u32 slowest_cmd[NUMBER_OF_SMB2_COMMANDS];
 	__u32 fastest_cmd[NUMBER_OF_SMB2_COMMANDS];
 #endif /* STATS2 */
diff --git a/fs/smb/client/connect.c b/fs/smb/client/connect.c
index b56b9022d120..dd501acc96c0 100644
--- a/fs/smb/client/connect.c
+++ b/fs/smb/client/connect.c
@@ -1797,6 +1797,10 @@ cifs_get_tcp_session(struct smb3_fs_context *ctx,
 		goto out_err;
 	}
 	refcount_set(&tcp_ses->obj_refs, 1);
+#ifdef CONFIG_CIFS_STATS2
+	/* fastest_cmd[] uses U32_MAX as sentinel for "no data yet" */
+	memset(tcp_ses->fastest_cmd, 0xff, sizeof(tcp_ses->fastest_cmd));
+#endif
 
 	tcp_ses->hostname = kstrdup(ctx->server_hostname, GFP_KERNEL);
 	if (!tcp_ses->hostname) {
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index ea1f4fe42ee5..638b9f210ef4 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -65,17 +65,23 @@ void __release_mid(struct TCP_Server_Info *server, struct mid_q_entry *midEntry)
 	roundtrip_time = now - midEntry->when_alloc;
 
 	if (smb_cmd < NUMBER_OF_SMB2_COMMANDS) {
-		if (atomic_read(&server->num_cmds[smb_cmd]) == 0) {
-			server->slowest_cmd[smb_cmd] = roundtrip_time;
-			server->fastest_cmd[smb_cmd] = roundtrip_time;
-		} else {
-			if (server->slowest_cmd[smb_cmd] < roundtrip_time)
-				server->slowest_cmd[smb_cmd] = roundtrip_time;
-			else if (server->fastest_cmd[smb_cmd] > roundtrip_time)
-				server->fastest_cmd[smb_cmd] = roundtrip_time;
-		}
+		u32 old;
+
+		old = READ_ONCE(server->slowest_cmd[smb_cmd]);
+		while (old < roundtrip_time &&
+		       !try_cmpxchg_relaxed(&server->slowest_cmd[smb_cmd],
+		       &old, roundtrip_time))
+			;
+
+		old = READ_ONCE(server->fastest_cmd[smb_cmd]);
+		while (old > roundtrip_time &&
+		       !try_cmpxchg_relaxed(&server->fastest_cmd[smb_cmd],
+		       &old, roundtrip_time))
+			;
+
 		cifs_stats_inc(&server->num_cmds[smb_cmd]);
-		server->time_per_cmd[smb_cmd] += roundtrip_time;
+		if (roundtrip_time)
+			atomic64_add(roundtrip_time, &server->time_per_cmd[smb_cmd]);
 	}
 	/*
 	 * commands taking longer than one second (default) can be indications
-- 
2.56.1

