Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316462;
	b=QHLc0b//DMjjrZSOHJu679OEIh8wnwhbfe8/tUzfGqsL8P4NtldhBlALhzvxtnTArxQU
	 hl+Arb/5q4FuVyRitYp7dz4HHeQ5GzvNMTVMfRNkxi3Dp+Adnygl3YstDr40+EYGBFf/u
	 eTgeZEWEunrDK/yFy5KN5suac1NiyaOwnEdUn/IbZdvb3dncsAaCt9u1bGTOVpdJLkNqG
	 npA1jha2wG70di3lRWe6AmVL7jLHBzdDmSqS/r2usyREfIy/3jWYg+xnfsgaDYpZVGOni
	 qb+oNU8RS963beXhBW3hZ1ZmKALWfpJSZHP4SI0qgHDqtiY7oFbOX0pJwxdTlqozcPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316462;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9Ey19LcOrnnnPJoIh+2Z5H0evyCRmtr8BxoeGLS/XIc=;
	b=SE2hNOs1nC9HMDHeFm5ZgFkm7iEFC/qei0ag9gmIR2kz9KQWZ8SE9P59UX04BN5kFz1v
	 P1GfEUJ1ilxRRVNje30iYSGa5yOI2h2M9I6KEFKeEDbLPkjBrEgRLkKUkDwsQ86D0IUy2
	 SzzbBJ3tmDvi1IZgNn0Gfj2/6F75SXVk1L7V6mFrd6p4n+ohPOztaTpX27DNfYBu4VTyx
	 JLjeDD27zCZpY/r8eqLkE0ga67ySDwwWvSK0L8FNXIuWDmDIQlSMpea1Or3Bh2fYgp460
	 uvIaabg1tLXfB85PALq3R7R2IGp99Edz8zPe29Pos2SRspmD+5LPIndhgLheSrM7J9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L+tb9bNG;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bynxWvX9;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3E7606A31A
	for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 20:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C3E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=L+tb9bNG;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=bynxWvX9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798316461;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=9Ey19LcOrnnnPJoIh+2Z5H0evyCRmtr8BxoeGLS/XIc=;
	b=L+tb9bNG5/ZojAzHB1io5bTC1S0lKWuEf4iwAjUJnvT8wAe+14Rn4dRVJo3OfSApyXQj2M
	rvfBFmo+Bm6zgnomPuUlAEUuvIrY0knRXIGFFK7t0X5rRmDb/fGtwm3zf5oP//G2wiztT7
	brWV6YqJByMt1DzK43JVx/TrARt/xSM=
Received: from mail-ot1-f69.google.com (mail-ot1-f69.google.com
 [209.85.210.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-318-GXyMDJeHOfajlXV2a7n2Uw-1; Sat, 26 Dec 2026 20:20:56 +0000
X-MC-Unique: GXyMDJeHOfajlXV2a7n2Uw-1
X-Mimecast-MFC-AGG-ID: GXyMDJeHOfajlXV2a7n2Uw_1798316455
Received: by mail-ot1-f69.google.com with SMTP id 46e09a7af769-86680491f52so4187703a34.0
        for <linux-cifs@vger.kernel.org>; Sat, 26 Dec 2026 12:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798316455; x=1798921255; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9Ey19LcOrnnnPJoIh+2Z5H0evyCRmtr8BxoeGLS/XIc=;
        b=bynxWvX96ECeJVAtXBoBy+4kfqaKT5cV+eiuvmB6ypik6F1RNy/0PpylA4zgG/8Vo0
         TC5j+RWMmdfymrjlagainJZvQUejYPVEpLkZEw4QQnBULJpu1OiEfhw6eTx1tr8V5h/m
         gMMZO9a3VLIpyM2vlb3rTCISG/EOIhejx7SDQHwiUmX0kbFQwnWVZ1DNFHxgTki0ZtTz
         v0HOVKGeajktdjhItZid2x1MzYQ8wVREP18ztncxQ08zuV80qmAxtJ2aRA61k++sObqk
         o4GpnxxTxtRfU2xwGx2fMzNbQziJYaKPeKOOHuRbnEdDvkTpex/7HFF7NR7jGW+kuhlm
         QbtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316455; x=1798921255;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Ey19LcOrnnnPJoIh+2Z5H0evyCRmtr8BxoeGLS/XIc=;
        b=ao6vNxx1aXRU6n3ECNoh2m7E0YCGYFUQQHifQulozyFV8O7ownCeypjzKLl/weznkS
         BqdygBAvf1aVl7N7KSzgSgOGV7TeR4zL7YxZ5uZgj8GH4iz2OH48ge71f+zBIpk2ZwXM
         NErkoh/1X/6hWzUOBEzVNLBoD4+XHz8zu2wFwJZxXDXDYfW+rEwVlgdTQF3dxWLZRD1T
         bOM32oHP4TyxdBdor/TSJb0jFtSZWrV6B/sFW40TQArF8jNjRNw1n71HDXzPCTM62nwR
         rMnoH9wF4q8NUb/kjCRhiWpoq58RGC7Sgln1ICOXY5ZmSwu1ndQiILo30JBTy9i4oRgy
         QNDQ==
X-Gm-Message-State: AB4q+uHyXyLCNqzc9BLzKleLDnQOW1gio5DeXpRimYI9c0yEEOYVRTvs
	4dZZwqp2Zk9aDd6yqtuWNWMrO798cio/0pRUhetuBcFnREJ3XwdpH0ZB1RF90/vNZmRlqqGwlul
	nKWQlf+dCmjOu2nODIBo2OrRgs3x8sHvM4BJiwf0sgXnBNOn5SeR6WW4p4TIsaLFKDZBkgfKAeC
	hg1saWedZWphiXQ/Y+HgVoT+TAANrhibR/kUfNR20QtYKaNBQ=
X-Gm-Gg: AZFdTZe/wN4sQcE+OmvvSdRfftiVyQHv0DslSHuFA2u8YbCXGgPdZnDAUfhZ1vYJXi2
	JvKRHFlxrsRX/VC9aPNwNB6usRVRqZ9uRsyMC0PmLHxNVimJqfpmFH7eZ0LQXAFDmijzR1DIUdB
	swQx1lwGObRBmGMm5B6QS/ymOcY86DftgFx34GMY7yfk+T7Pr+yDx5GK9WtAT4UOmQxFTxMarXr
	S+wiRy8S5QtevNvX0SquN08sPNZHB1Cj8TSEA3zVJ0XuDcOt4B8wpXZuA6Xh8uRsTkImgBy6YsY
	9/iF8lgG+cHIMPm69wCzrXwf1oFBMT3RvkgsSl6tvJWlQ56AiesWlUlOJqFfdpztCy7QqSwMxwo
	Ub5rPDKDz8E96atETuSIqbX+LlosWGS6QWd93q3QnGMLh4gZvrGnVUEZaP7jeBAKl2OvL3Sv6ip
	gTwf6ektOaPIk9B9pLZ3CprOF/8RVOK8lZ8/kmB52vrHwdZ6pw
X-Received: by 2002:a05:6830:2549:b0:866:26ce:eff1 with SMTP id 46e09a7af769-86683fee3f5mr12975192a34.8.1798316455180;
        Sat, 26 Dec 2026 12:20:55 -0800 (PST)
X-Received: by 2002:a05:6830:2549:b0:866:26ce:eff1 with SMTP id 46e09a7af769-86683fee3f5mr12975170a34.8.1798316454551;
        Sat, 26 Dec 2026 12:20:54 -0800 (PST)
Received: from bearskin.echidna-sunfish.ts.net (c-98-227-24-213.hsd1.il.comcast.net. [98.227.24.213])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8665440a4desm22396967a34.19.2026.12.26.12.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:20:53 -0800 (PST)
From: Frank Sorenson <sorenson@redhat.com>
To: linux-cifs@vger.kernel.org,
	pc@manguebit.org
Cc: linkinjeon@kernel.org
Subject: [PATCH] smb: client: fix data races in STATS2 per-command timing fields
Date: Sat, 26 Dec 2026 14:20:40 -0600
Message-ID: <20261226202046.268131-1-sorenson@redhat.com>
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
 - Convert time_per_cmd[] to atomic64_t and use atomic64_add().
 - Use try_cmpxchg_relaxed() retry loops to safely update
   slowest_cmd[] and fastest_cmd[]
 - Use WRITE_ONCE() for the initial assignment on first completion,
   accepting the narrow race which might overwrite the very first
   statistic.

Update cifs_stats_proc_show() and cifs_stats_proc_write() to use the
corresponding atomic and READ_ONCE/WRITE_ONCE accessors.

Signed-off-by: Frank Sorenson <sorenson@redhat.com>
Link: https://lore.kernel.org/linux-cifs/20261001223817.2542012-1-sorenson@redhat.com
Link: https://lore.kernel.org/linux-cifs/20261021031451.3376404-1-sorenson@redhat.com
---

 fs/smb/client/cifs_debug.c | 12 ++++++------
 fs/smb/client/cifsglob.h   |  2 +-
 fs/smb/client/transport.c  | 24 +++++++++++++++++-------
 3 files changed, 24 insertions(+), 14 deletions(-)

diff --git a/fs/smb/client/cifs_debug.c b/fs/smb/client/cifs_debug.c
index 3761d3ad6088..c354a554853a 100644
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
+				WRITE_ONCE(server->fastest_cmd[i], 0);
 			}
 #endif /* CONFIG_CIFS_STATS2 */
 			list_for_each_entry(ses, &server->smb_ses_list, smb_ses_list) {
@@ -825,9 +825,9 @@ static int cifs_stats_proc_show(struct seq_file *m, void *v)
 		for (j = 0; j < NUMBER_OF_SMB2_COMMANDS; j++)
 			seq_printf(m, "  %d\t\t%d\t%llu\t\t%u\t%u\n", j,
 				atomic_read(&server->num_cmds[j]),
-				server->time_per_cmd[j],
-				server->fastest_cmd[j],
-				server->slowest_cmd[j]);
+				(unsigned long long)atomic64_read(&server->time_per_cmd[j]),
+				READ_ONCE(server->fastest_cmd[j]),
+				READ_ONCE(server->slowest_cmd[j]));
 		for (j = 0; j < NUMBER_OF_SMB2_COMMANDS; j++)
 			if (atomic_read(&server->smb2slowcmd[j])) {
 				spin_lock(&server->srv_lock);
diff --git a/fs/smb/client/cifsglob.h b/fs/smb/client/cifsglob.h
index 5c5b76a9e9fe..96d945627548 100644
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
diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
index 6e21b5f8754a..437fc08dbfb5 100644
--- a/fs/smb/client/transport.c
+++ b/fs/smb/client/transport.c
@@ -66,16 +66,26 @@ void __release_mid(struct TCP_Server_Info *server, struct mid_q_entry *midEntry)
 
 	if (smb_cmd < NUMBER_OF_SMB2_COMMANDS) {
 		if (atomic_read(&server->num_cmds[smb_cmd]) == 0) {
-			server->slowest_cmd[smb_cmd] = roundtrip_time;
-			server->fastest_cmd[smb_cmd] = roundtrip_time;
+			/* First completion for this command: initialize min/max. */
+			WRITE_ONCE(server->slowest_cmd[smb_cmd], roundtrip_time);
+			WRITE_ONCE(server->fastest_cmd[smb_cmd], roundtrip_time);
 		} else {
-			if (server->slowest_cmd[smb_cmd] < roundtrip_time)
-				server->slowest_cmd[smb_cmd] = roundtrip_time;
-			else if (server->fastest_cmd[smb_cmd] > roundtrip_time)
-				server->fastest_cmd[smb_cmd] = roundtrip_time;
+			u32 old;
+
+			old = READ_ONCE(server->slowest_cmd[smb_cmd]);
+			while (old < roundtrip_time &&
+			       !try_cmpxchg_relaxed(&server->slowest_cmd[smb_cmd],
+			       &old, roundtrip_time))
+				;
+
+			old = READ_ONCE(server->fastest_cmd[smb_cmd]);
+			while (old > roundtrip_time &&
+			       !try_cmpxchg_relaxed(&server->fastest_cmd[smb_cmd],
+			       &old, roundtrip_time))
+				;
 		}
 		cifs_stats_inc(&server->num_cmds[smb_cmd]);
-		server->time_per_cmd[smb_cmd] += roundtrip_time;
+		atomic64_add(roundtrip_time, &server->time_per_cmd[smb_cmd]);
 	}
 	/*
 	 * commands taking longer than one second (default) can be indications
-- 
2.55.0

