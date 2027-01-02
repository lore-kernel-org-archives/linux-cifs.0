Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798879904;
	b=mx5e9S69ls7D8+3bh2tkiSdAxci8nH7dArrjXUEVFQB2H9D6TtvC39ZWzDmRgC1LFY87
	 vkfl2z4XU9kgF0o0ViUpdMOJKTbIv9dRjEpYTWoK5dW3Er7YCD746jGMIBdoGFKXUOhtS
	 2gDIh9e75Kbqz/DoWmcl2a60Xo4yROibnYm18LSWycjQhnkmuK+yGGc0F1VciH2cuFK1I
	 SFtNACpm/Y3rtS/7gWMMhC+CM4Bdfl56nVbpCzi1HaSyVzLCQCjSnOHXZR5dKNqrCQ4Dl
	 KQta7keL8mQ/xbtZ4vQPaaQNcA+5YGRBb+GbjSfgiQvULbrmCSDZ7M3cu4kLg2YRe5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798879904;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=5g7s0yngehiJgV3m1U/X3JPuiJ6D+15J45V27KmRjy8=;
	b=GHr4e9olu9FHgLLnyF3WH2mjzq98Bcmmq2msPwO9u2dgg05EAfMgkWWDt6HZ15wkZhQv
	 X6USYpXIMMRvEv8Rjn7ntd/OQ4kVneqYQRd4bKv/LST7OQTviGKq3VqXpmFitbKN/P2T5
	 VUXIcmNkQCtMwty3IDpdVb4UFXkP8pEntDSUkP4PZENn63ZK7mgPecl5JteOOYAisej/m
	 LLAue5X98hyuTSDa2wUfbvRvPTEwoG26CFwq7X8KjCH6wq1nnnQt9OSiwbR1Bs2OHcRvP
	 otLmHE62u9B1h9MKXyQ1Ch8RA7dABevGAJXmyykjphm3zGIsHxrkCkFCOSqyIo5rHBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XMPLmqAE;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F85606A31F;
	Sat,  2 Jan 2027 08:51:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F85606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=XMPLmqAE
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=5g
	7s0yngehiJgV3m1U/X3JPuiJ6D+15J45V27KmRjy8=; b=XMPLmqAEGeLA1Xp31o
	+Oh5eiSy9f07vFbltjh9ea3Je/HjLRh6amENo2esNcJ4lx2ts+IzhEkFefoZbi2j
	74N338nPeRafPUrWsTRazYKtKOcFPhL/IwquKVVDPDz3hh9n9CHh2xE/t0t1w2Dk
	ZbKpSygRhvfrqWXTySnfZz9vg=
Received: from user-VMware-Virtual-Platform.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wD3v9hjujhrSVWOUA--.41304S2;
	Sat, 02 Jan 2027 16:50:45 +0800 (CST)
From: Ziheng Wei <zihengw03@163.com>
To: pc@manguebit.org,
	linkinjeon@kernel.org,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com
Cc: rohiths@microsoft.com,
	pshilov@microsoft.com,
	stfrench@microsoft.com,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] smb: client: fix tree_name UAF in smb2_is_network_name_deleted()
Date: Sat,  2 Jan 2027 16:50:41 +0800
Message-ID: <20270102085041.3263237-1-zihengw03@163.com>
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
X-CM-TRANSID:_____wD3v9hjujhrSVWOUA--.41304S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7uF1DXFy5Zw18Jw4fuFW7Jwb_yoW8Ww47pF
	WUWrWjkFWrWwnaka1kWa1Sga4UZw4kur1kCrs3Cw1xuFy7Aa1IqF4qkr9F9F1ayFW8trs8
	GrsFvF109FyUA37anT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UffHbUUUUU=
X-CM-SenderInfo: p2lkv0ljzqjqqrwthudrp/xtbC7QawAWs4umaIXQAA3A

smb2_is_network_name_deleted() walks pserver->smb_ses_list and
ses->tcon_list under cifs_tcp_ses_lock without taking a reference on
tcon. After dropping cifs_tcp_ses_lock, it passes tcon->tree_name to
pr_warn_once().

A concurrent cifs_put_tcon() can remove tcon from ses->tcon_list once
cifs_tcp_ses_lock is released and free it via tconInfoFree(), causing
a use-after-free read when formatting tcon->tree_name on the first
pr_warn_once() call on default SMB2/3 mounts.

Move pr_warn_once() before spin_unlock(&cifs_tcp_ses_lock).
cifs_put_tcon() acquires cifs_tcp_ses_lock before unlinking and
freeing tcon, and tree_name is a fixed-size array in struct cifs_tcon.

Found by LLM-assisted static analysis.
Compile-tested with W=1 on x86_64; not tested on real hardware.

Fixes: 9e550b085206 ("TCON Reconnect during STATUS_NETWORK_NAME_DELETED")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
---
 fs/smb/client/smb2ops.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 298f549bd7ed..fc1759396dfc 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -2822,9 +2822,9 @@ smb2_is_network_name_deleted(char *buf, struct TCP_Server_Info *server)
 				spin_lock(&tcon->tc_lock);
 				tcon->need_reconnect = true;
 				spin_unlock(&tcon->tc_lock);
-				spin_unlock(&cifs_tcp_ses_lock);
 				pr_warn_once("Server share %s deleted.\n",
 					     tcon->tree_name);
+				spin_unlock(&cifs_tcp_ses_lock);
 				return true;
 			}
 		}

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.43.0

