Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798763009;
	b=hcMb0z649vn5btmL8wn2wmU0pIQftxYCinH3W5Nq/rusxn0zbfd8BDTicUJEiY2CKIf0
	 nQbX8WzLgqFTz72EzeGh2IxLFX4zalZvQlcmYwBOhPcxWzTtNJgIhg7QQmx4d49mHeveb
	 9c+zumUOkkF55eKzbUfxFG+45TvMH7tKiArDRrdd3yNuCHYHThaJn9WW/C+dv1jixbVsX
	 misQOifTm1jDLtsJnJU1aTnF8MJKJl0hm96h4UyYz63NuJt/14PaJjj3VWm6rEDMKxDs5
	 YxJ2jO9ZllFD6hud5OJQWAADy7m2u5gUs3aBlDTw1iWewp4po6HIlai0nqSLreOrUlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798763009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=BPfjbhu5JmTm5sa1OETgspCkV9k6EmadtjwY+fRXjQs=;
	b=ApMTS/2IrTO9h6/tkumb0beAoDtHlObzleb08ivjhi7F5ul8JrBMxIPl9bIq70DQIlM0
	 +3zaOVzcprDE+p7SsWOpY0GtGRK2p1sn4eTpCMjVqJg2QhjFIIY9THZyNkAObGw5QYxe2
	 34vuj6I+LHNq0aKitNqkfwucvKjQ/iDbG4NVFwoLKNdHolLcWQwQBUzhq5GzaaGchlLab
	 +EEoIB+L353zvo5UIEC21f2gQTfXZByoupnz7lSzXvX/pzuI5+YqXp/oLMptavKF6ljmM
	 Rs2DZtMZjFSqAF+6v+5kbG/EXbzPGrBjTohunzV2nje3GG1zZY1htjHYkOJPHQyW96A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFcVEWEy;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D888606A683
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 00:23:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D888606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VFcVEWEy
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so5174024f8f.1
        for <linux-cifs@vger.kernel.org>; Thu, 31 Dec 2026 16:23:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798763007; x=1799367807; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BPfjbhu5JmTm5sa1OETgspCkV9k6EmadtjwY+fRXjQs=;
        b=VFcVEWEyy64f6Z1yjqNTSfAICijh7YDM/apwIsnxdIQMQQ2Zt/JmRpSPy76JJ3FR4S
         z/Xl73ti4JKWgAgIefMotAXMu1ttChPZ0n6fzTW9cD6kE4xfU7LGDg4GIKeZUORqZG4D
         nb2dH7TG2e0LNHFNdZsKe4A5ELcKEhYDe/ShK8rbbKNE0y7xVPHPeZGNuXcNOYj9C3ch
         Ee2PKbaEbMPEE4Sp4UKfBYoGBeZeSPN2uukCNKlWcu3PPK3z8JkCY1QM5tcrM3u+0apO
         kxOp4mH4twCCBOX2k4E9mXzUzQCJmrtxQ+JVXOfnMeJpnlCOatXogLjrH3U60gMSowOi
         v52w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798763007; x=1799367807;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BPfjbhu5JmTm5sa1OETgspCkV9k6EmadtjwY+fRXjQs=;
        b=kOwZCF+2kIij+Dv/bL+BQTwIXc3cOTHwrsX+L7+4JcBUjLIgES0wZUj32dVpdnnOtj
         kg3y0FdtdORGv95JKeMinSfQ69kl4ogo7mnu1bOPWqI/TdnlGyMGdN9HryXMaqwHd+Cc
         qJ8wkKuuz/5MSN2rfTwtMckEWV8AF95KT2i/q0q+AR8/AzQVaXPclIQgd7s3+g/HwHGZ
         91at3M3O9G7pExDszkfGLHi8aPOeLrYxo9VxFHbu/ayI4WyvbE02YLgTZqYmDbyn7uwY
         vZLD9VaDOi/WDoCai+HSwX8eg0U43Oz0Mw4H8XCkOkDtI3Q2tJBPYB44c68Kb+pUdoDO
         a0Ww==
X-Forwarded-Encrypted: i=1; AL+hErHxpJLI+//6gDh9WMgmizV+h5Y9MNp0w650as2H493twwXbeIfpetZvGCf+/Ohnz9XWFU877FUxrtb4@vger.kernel.org
X-Gm-Message-State: AB4q+uFowQQkNnO2HpdX9MzyaSuYINP6my9oI0PhLQVymOteQVgQFcdC
	DbZKHC5DAEZxqa8HQCMeNvsKo0wHeNWxQ1HZ5VzNYKXjSikhywSAli2V
X-Gm-Gg: AZFdTZd0IEo7vliqZAhNWqsoUu5FdrRQCzFqNaH4HgLO9mGJaVw6fbzKS5GvBMaxLar
	Ae28BJklfDPWJsLhSnYDlgRgvbb+/VhfdA1K51BUmGo6XdUAZrDn0INE3pmMh0pWvSQDDuZUnRR
	qGBilluzkBw1xkMH/h/uixtZ0cVpBVZG23KCDcr49+NSnnwqZaKZ03WTaEh7UBm5w/EOru7kISw
	U8D1dO7GIsNYBfuFMFY4zykvQTtH4ngMScIUkXiH4e1L53M1nBwCwv08KoJGMAcsQHCODiXZ99+
	7Uf3rID1lSFg/PC3kQZNwaWnDp6wBdYFelXa4Mq1wrXFin7kUfR8CupqYxKExaxfXJglqlXAfaL
	7eSTd8z00HWkSPriNwYd/9w4hBSCD4HUD5JaMlkZVGBxHesLYZE3Mu6RxOCfKy+8KW9lQCgwA9n
	a8VCddkJuoC+17DKffwjE2UrXBQtYdqnoaxm/sgBP0a75deMCKcGcS/LoVqJdvEcMooHdozbymN
	kt3m0KbpcNrdTnT0EnDYo4DHfdXxs+onr7sMJrAcXvQs/W2VXw6wspHtL1ADoOjzGpuoGYgvrRx
	zbv9MFPfOKaHgibzKqEeoHlnMK+RT2Cvr8EDEoO11KJ+z7swQT0OARSxLw==
X-Received: by 2002:a05:6000:430e:b0:4ee:223e:c7eb with SMTP id ffacd0b85a97d-4effbcc6e93mr39698583f8f.23.1798763007465;
        Thu, 31 Dec 2026 16:23:27 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4effb00e476sm58941724f8f.41.2026.12.31.16.23.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:23:27 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:23:20 +0300
Subject: [PATCH] smb: client: fail SMB1 writes that report more bytes than
 were sent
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
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-smb1-write-overlarge-v1-1-f09de1c00fca@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXM0QqCQBCF4VeRuW5h1gLBV4ku3PGoI6YxYxaI7
 95Wlx+c8+/kMIVTXexk2NR1mTPiqSAZmrlH0DabSi4rjhyD31MML9MVYdlgU2N5c25FEncXBgv
 l68PQ6fuXvd7+9mcaIeu3RcfxAeXKHJ14AAAA
X-Change-ID: 20270101-smb1-write-overlarge-3dccb0f40e0c
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
 Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798763006; l=2225;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=K9yxph3MvTBcnFxif1FS9AgwNnB+ki/uEby1gSKL6jY=;
 b=Wx8uQPRw8/HxTj+Lktxz5kOfKH49pqa9dXhRDjsGrhWoGzMaZtMYTc3/1DpN7SGPupduIv8NY
 omEU3xpGa0/ANOv6Xez5UIkPTzRKoJosmdgFFLSRx8LhOMeIWhqMma/
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

cifs_writev_callback() masks the byte count of a WRITE response with
0xFFFF if it is larger than the request, for old OS/2 servers, and then
returns it as the result.  The count can still be larger than the
request after the mask, for example 0x8002 for a 5-byte write.

cifs_write_subrequest_terminated() uses that result to work out the end
of the write, so the remote file size and i_blocks, and for direct
writes the zero point, are moved past the data that was sent.  netfs then hits the "Subreq excess
write" WARN and clamps the result, but only after that.  A malicious or
broken SMB1 server can do this with any write.

Commit f834c81f108f ("smb: client: do not let the server grow a write
subrequest") fixed the same count in smb2_writev_callback().  Fail the
SMB1 write with -EIO in the same way.

Fixes: 3ee1a1fc3981 ("cifs: Cut over to using netfslib")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Found by reading the code next to f834c81f108f; not reproduced. Low
impact: it needs CONFIG_CIFS_ALLOW_INSECURE_LEGACY and vers=1.0, and the
result is a WARN (a crash with panic_on_warn) and a wrong file size on
the client. I left out the stable tag for that reason.

Based on current mainline (f69035c81d). Build-tested with LLVM=1 W=1 on
x86_64 only.
---
 fs/smb/client/cifssmb.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/smb/client/cifssmb.c b/fs/smb/client/cifssmb.c
index ecfd31b0f6..c726dfe284 100644
--- a/fs/smb/client/cifssmb.c
+++ b/fs/smb/client/cifssmb.c
@@ -1937,6 +1937,13 @@ cifs_writev_callback(struct TCP_Server_Info *server, struct mid_q_entry *mid)
 		if (written > wdata->subreq.len)
 			written &= 0xFFFF;
 
+		/* The server must not report more bytes than were sent. */
+		if (written > wdata->subreq.len) {
+			result = smb_EIO2(smb_eio_trace_write_overlarge,
+					  written, wdata->subreq.len);
+			break;
+		}
+
 		if (written < wdata->subreq.len) {
 			result = -ENOSPC;
 		} else {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20270101-smb1-write-overlarge-3dccb0f40e0c

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

