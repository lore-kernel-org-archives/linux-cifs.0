Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796907021;
	b=sN9pLeovFeh58kSGIfLknYLaB4EAvnKxSWeY6+cfn3hCD9LdiFqFYtnuTvvHGKtHiJi8
	 pTBKZXmWS8uXcjivlY68OajTuuXeKBb2W6bur/FpuFUS80FRKWrgfG//oq1iXWc1BkQqu
	 gsjOHdmFnlWRi8l2VNue4SniOmH4EPe48+jDMYuKxD39mU3+syf2sUxOq9LAmRqj8s0Qv
	 Xgzj0n+TF0D5WdYC3JhsgmKqQADaJ2net+edYqClgT0n0M73IMYeBOW0dygWIH+KIWKu0
	 De0rfzxzNAqJ7OJd82+EN3qYmjDDbsGI7OFCKLccfpcirP1r8uhnjLTJwidZiiiBujQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=H9+YPniDTakApOULK29tKHpk3mDF+KbyEDMHpG4V3Xc=;
	b=KAF4i0Fgzv2tlzu+3ONCRzbf3Gja/t/1nZf6BkIN8otkvrPvF731Ql1PbZeb7+C1qDaT
	 Q8p6+NciEsDlZw1YbdIEpiK8yl+nxSBoVqGcAukVN4jGgrKPsVymwczDTzruOwZ2mijF7
	 lfHn32bPp7Zcl/hjOu9CzoaVBlbKMUdEIAW/4SZD9XuLDo1bX8vUlW33H1jUJ9x5BMsGf
	 bB5gX5xhU/qo1F3E8fsjTgJ4f7UbQwW9effNafcRQmuFrkpgFJeGRHcLsWgYUFgcaL5bi
	 +RX26F6Qqaq6NjY6IxlcfB7fgUc9ptFEEEkMdP01amWUqoqeeR2QVUNTKFBxAb7vATw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nP+tqbUp;
	arc=none smtp.remote-ip=209.85.217.41
Received: from mail-vs1-f41.google.com (mail-vs1-f41.google.com [209.85.217.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2FDF606A32E
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 12:50:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2FDF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nP+tqbUp
Received: by mail-vs1-f41.google.com with SMTP id ada2fe7eead31-7d2b25786d9so345458137.0
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 04:50:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796907019; x=1797511819; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H9+YPniDTakApOULK29tKHpk3mDF+KbyEDMHpG4V3Xc=;
        b=nP+tqbUpc8diLt14uXC2OodILrSfSDBY0joXpWgtgxEKoAw47plHvBHzDGoiGILpgn
         FJ4T1x1vC7FqGmNXSRls1MTeBZWdIt7VvcTc54iMD8xtOAYaqUriXct4a1AgQakDzMZB
         e/CfZNiCCCuk8UVqa6Rh/z8FK8FtKtAHggaqoNVqWJ56TjLaIiiOsUcEZfk5a80dwpwK
         OIyrjJjBpMGsLHaTlS6eUE2/iDwYMXpf+IgHiAIy8k1+BMVxNNdmOA5SCW/knfv+4Q11
         MiRcg1A4yHwkfkkCi57+PnvRHanxBoa0kZXCaE7ayYs6y0FSJmSmyQRzH+xtSp5afK1h
         lW3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796907019; x=1797511819;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H9+YPniDTakApOULK29tKHpk3mDF+KbyEDMHpG4V3Xc=;
        b=ORwEqg4mMg1jZQpBjpwB+3O49UM4ldSK7d1svXMZfKvaTyM5yxNEtM7PCv/sM/tB5j
         M3Xnt3YGisgF92kwGvJLM/sQYim9ggbuGW7LjpKkWVo1Du6srMO0+fUi8tibJfERKeEB
         LaQ8CNLgfhNtg6JRqKk7zcoFRLhSUvzFjg/bNSmggnAtnf1AJKncfUubjIwx8VizJFaw
         v95GHHv8tWjc0Ep6zddNbjKCvgVy4xUzfNIJg4yDB4TBgPKMmxqb9FaFOOVjMvnERQBe
         fI4njctZAMTjbuXwLygBCQac34EPeYQdmdNont+Ddul9ENU7k4UJZFgBPznSbiOpMtHf
         +eQw==
X-Forwarded-Encrypted: i=1; AL+hErHLZyvNiXiyKmTpEiEr6vgm+5tZS7Abrct5TsIW4vPq/1toadAXPG9WkSUXc5HfsmkAfGEYv9fO+L8h@vger.kernel.org
X-Gm-Message-State: AB4q+uFsYt6QQBR6K/JO4thJUxkJ+d1IsM3UZ89Jj1V3qu6utf4EP3lg
	9WtQsw85m8sND1B5BVAkRZoOvWypjMs9gh0bo8HAP3fhyGITulrUg2Z8N7Q8W9bksYRiUw==
X-Gm-Gg: AZFdTZf9FuX+xtODBO5im7W2Z5plIjvsvVE1s6QI7mFlaG2Vo20bqponzJGKAyu63w0
	2lHNK25q/Ug45aWLZo/ux6Nyvedv0yl+FT4nsOOlnx9NizwEu8oiDFLv4G59rjrNcR+p2AAYKyp
	JsJ8qPDbOGlmqCxojcqkvWkfa9kiKhcqIGNIr9V2fx39XLXXg5UsaLw/I2nFfRjXCHyBTCMF1V1
	97bi1uGJRLLUWVZc3SPMnTppFj7tYbuaY2XVDnfh2INpBAEPM5ycB1XWzqE8hJhvdIBo/rSHRnm
	Gnc2JdRofJ6pZ3f7CK1g72ZTEqbv8xV585Htd2at3syqR1TBStAa8u4iHSjbzkUFECc62Xl4LJI
	wSESS6g5Bqnbo2D2dkLJMI6cBUildbjcDzHQu3oA/+P4is1fABbfCp+Kyr3KJQeqQV9LL9e8ib4
	sI3nKGSRDo7jpYAQ9cRBjTJpV/0qkawL66DzwQNHS8thOaanYPKcYoz30itXfXP5pEYr/QBgSan
	687ozrpCMC94JDnkOhc7FaKurVJ9Lgk9E+9s08xJUWOvCoJCqn7OYz+YPjt75PyJtYiuPdWzwJ2
	1opD/yakCi9/8sBKBYtjRGkILN8Q6pfZUEQ=
X-Received: by 2002:a05:6102:290f:b0:7c3:1395:a090 with SMTP id ada2fe7eead31-7db48f3fbedmr3394953137.6.1796907019356;
        Thu, 10 Dec 2026 04:50:19 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id ada2fe7eead31-7db481730a1sm2229022137.2.2026.12.10.04.50.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 04:50:19 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <stable@vger.kernel.org>
Subject: [PATCH v2] smb: client: apply traditional oplock breaks on SMB3 connections
Date: Wed, 09 Dec 2026 16:24:47 -0500
Message-ID: <20261209212447.ee02da59030d9d13@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On SMB 3.x mounts, the client ignores traditional (non-lease) oplock
breaks.  smb2_is_valid_oplock_break() passes epoch 0 for them, and
smb3_downgrade_oplock() only applies a break with a newer epoch, so the
cached oplock level is never lowered.  With a server that grants
oplocks (ksmbd by default, or Samba with "smb2 leases = no"), reads
return stale data after another client writes, and a later local write
can overwrite that client's data on the server.

Apply a break with epoch 0 unconditionally, as smb2_downgrade_oplock()
does.  This covers traditional oplock breaks and lease breaks sent
without an epoch.  Apply it as an oplock level, which clears
cinode->lease_granted, unless the server supports leasing and the inode
holds a lease, so later opens do not ask a server without leasing for a
lease.  Breaks with a nonzero epoch keep the ordering check, and an
epoch-0 break leaves cinode->epoch unchanged, so later v2 lease breaks
are still ordered.

Fixes: 9bd454083668 ("CIFS: Properly process SMB3 lease breaks")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Assisted-by: Gemini:gemini-4-neon
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
v2:
- Apply epoch-0 breaks with smb2_set_oplock_level() unless the server
  supports leasing and the inode holds a lease, so traditional oplock
  breaks do not set cinode->lease_granted (Sashiko review).
- Drop "v1 leases" wording in the commit message and comment.

v1: https://lore.kernel.org/linux-cifs/20261209054415.83c7b6001126a819@gmail.com/

Tested on v7.4-rc6 with a two-client test against ksmbd (oplocks and
leases): with v2, stale reads and the lost write no longer reproduce,
and /proc/fs/cifs/open_files shows no lease key after an oplock break.
A minimal reproducer is available privately to maintainers on request.

 fs/smb/client/smb2ops.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 8783738a3..e284e08e3 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4463,6 +4463,9 @@ smb2_downgrade_oplock(struct TCP_Server_Info *server,
 	server->ops->set_oplock_level(cinode, oplock, 0, NULL);
 }
 
+static void
+smb2_set_oplock_level(struct cifsInodeInfo *cinode, __u32 oplock,
+		      __u16 epoch, bool *purge_cache);
 static void
 smb21_set_oplock_level(struct cifsInodeInfo *cinode, __u32 oplock,
 		       __u16 epoch, bool *purge_cache);
@@ -4476,7 +4479,14 @@ smb3_downgrade_oplock(struct TCP_Server_Info *server,
 	__u16 old_epoch = cinode->epoch;
 	unsigned int new_state;
 
-	if (epoch > old_epoch) {
+	if (!epoch) {
+		/* Oplock breaks and epoch-less lease breaks carry epoch 0. */
+		if ((server->capabilities & SMB2_GLOBAL_CAP_LEASING) &&
+		    cinode->lease_granted)
+			smb21_set_oplock_level(cinode, oplock, 0, NULL);
+		else
+			smb2_set_oplock_level(cinode, oplock, 0, NULL);
+	} else if (epoch > old_epoch) {
 		smb21_set_oplock_level(cinode, oplock, 0, NULL);
 		cinode->epoch = epoch;
 	}
-- 
2.53.0
