Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795337;
	b=tH7OdlFf+NGUDehzK8FNPAigrF+lYIas/ffLdXhp8WDEby3gc8gNcOtfRlUuVkHeKOcx
	 +cowIGsqL7FSkSO2wnBT8OFecDWniqTLiUIFh/OnOAdJz4jtX8cbl5sKV+vIFs1BRoB7d
	 UF49apKhEi7anMog3Mly3iBv/DDhoo6yiQlnq9Zm+5dqeA4BNFUsV5OML7Zz8hhhQYeJo
	 XZpX19uyADitjbagbnGEDd8XKkLgNLDkGQjzFsMO4Z2QqUyfcZAyLQ7oTGJsV4jpTDbv2
	 D6pJcaRyStjL1wc7AQzWR2HzDNOWA2V5EdMpyDSGP7rvEFQWX/IpBxBKjvqlCRqesWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795337;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oSIzyau9VywkbNG81DIxWqO/KX58+DRCcEg74idkVI8=;
	b=Cbgy5919k1+pAu/8UgBs/wb3z6v/xyJ3898bQbhnGDAPbM2JquG9Q/fOA9rZSwC6DyRB
	 d+Tcx4KqqGPtdOtK7gQ9WhIULgY4MHLqFfUKm5sf8H6LiY6X7cAeRQ+nv1WHnZO/X02Eq
	 Y6XyM8R3+/hyarhcUFAlFVttBQZplJhIcvHRMQTPxlpJxMzfJMsyFxCQpOjotuW0EI8JM
	 T2YfYIPYT5TnpVX6rr594kSjmHIobX6sDtq5PjM5Otzc5gqOoWjG/Eo2OUOpEvlb4rMmj
	 +4ooHJby+DXGBesH0M4Sqi8Twjp4BZafViPKl0KvawK0PCOjVAdyVoUEFROss0zNVkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Has88EMR;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4663D606A320
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 05:48:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4663D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Has88EMR
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-53644b28706so6522851cf.3
        for <linux-cifs@vger.kernel.org>; Tue, 08 Dec 2026 21:48:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796795336; x=1797400136; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oSIzyau9VywkbNG81DIxWqO/KX58+DRCcEg74idkVI8=;
        b=Has88EMRdLxTYFd5mmXoG9G2woXBaBM2YP49ScfkrtsI/T+cldaM+q0wO0TAmGb26C
         gJFpXscecf9pAvfWGVa1wUqW4XZqqpKj08OZ0+FkgFtw31x148nzpYCj0riNRI6c7q4K
         A92O7VnflnJZ+m6U2dHdtlxiA4dXcaBR3QwqiXjy8jZXP4wtAqsI0gYtVEM4tOAfzuYi
         7QUxVgX8PmsSOPKvMLi8b+TputnxTh7jneP2pOi2vN5AeteR4gr900zudpAUf8DP9KO9
         46yIWTELd7eYAp7WTgm5SxMChs1F1KB8/Nw1XXj58DiCq007sFfMuI24PcVyQ2n/rNUB
         L/AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796795336; x=1797400136;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oSIzyau9VywkbNG81DIxWqO/KX58+DRCcEg74idkVI8=;
        b=sjuNeWfh6qZr3A0VDQvvwC/6YKwN0tJsKTocbZ6FaIV53ODo0I6xSDSEt6HirrGmfh
         5KB8Eg38wCACGv/Z0UVzqGWaOo+w0BPNhPOIpNSF/txYPxVDLELrx8ZnV2yIZojDSRRj
         VSDWZK/9PZEBS8UIoA95ITaxK5E83uvKtqYKVeDsDoYT3GQwh2rczFa90tVofCdj66yP
         dh7sdwjSTFpHNwX3URlsCL6uSOKr119r4d7ZP93knNyqbdiD972QqZQVcC8uoKChA5RY
         a4gkvZIJZ6jBlNnMv2MMlZul5rITe8CkNczQM/8HlV90IQy/2PWHUef2wPRYjVarTh8j
         8AOg==
X-Forwarded-Encrypted: i=1; AL+hErHch1zGlJjCDt9w9rwc10xIoLAfpRDxeVL6ZW8SeaxGs6Y8CCviJpmh2lyKa0Ux2oLSuWHqZjihborK@vger.kernel.org
X-Gm-Message-State: APuU4Z9Hz91o6KqE4pdpOUOHvDPaaISr78v1SAFqldywWbOIalVUi8+h
	pc+ypf7bA0JuR9IFou/d6pqzkzQDIvBMLtABivTeI5HR/tOv4t3L+1AZ
X-Gm-Gg: AZFdTZe9R/+ZU9kfwJMw3T2OuzYpfRGRqVh4WCojHH7dCg8Y+p/+NxMoryqKIb9yclN
	tjFqHylGaZIpi3LzgjIDjH3bnbFEvFAxv60tos6JqIM3UqAWsvDyC+CzoLx0Hp+ozfUD5VjvRIb
	UqDnSULD+DpPjKpvD2MaCQuHuWG2Dt6ALiEJ+afTzeQStwzSp4+gQy77Ejo0cpZNJzV0xe+n4jy
	gcUSZ8S4/D7ta1FiVlApoEEkjaXi0zRVp+CQvzQXceIOWATNk25LNAkMTiUGF/t4MXBqBgmYki5
	3KvOUZis4dWosFro4fgqYNKR75D3GDgEjXQrJw4IcAiVy/38LSJ4U5uq70nxKrdp0a9Kf+IM6Xc
	iDFpjV6rBDxljcn+KLmFYJcKNmakMD9eMoN38pqLPHqOmEWGFWf0LuIttahTxXpClZ6Q4rk6d1d
	L6Y4lNkS6MIbqn7fPNU9Cbx+rAXoyU1+uZm3J2YMn0Z9UFs5n9O5WfZDECevxqfebNTGLyhNAN+
	lTOTgHfuN01i8qIZ4rqTRXhdnSTM2BYeNp9JGeocB5JOZieVG+8mRaQwyxQyBHBhb/E5k5QaoDu
	ZKslZnWFLi+Ym7q2ywWw
X-Received: by 2002:a05:622a:508:b0:535:f9dd:cb97 with SMTP id d75a77b69052e-55e7da6b654mr21276821cf.48.1796795336361;
        Tue, 08 Dec 2026 21:48:56 -0800 (PST)
Received: from localhost ([70.8.223.26])
        by smtp.gmail.com with UTF8SMTPSA id 6a1803df08f44-923c3125d23sm10850566d6.9.2026.12.08.21.48.55
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 21:48:56 -0800 (PST)
From: "Peter Graham" <petegeeg@gmail.com>
To: "Paulo Alcantara" <pc@manguebit.org>,
 "Namjae Jeon" <linkinjeon@kernel.org>
Cc: "Steve French" <stfrench@microsoft.com>,
 "Ronnie Sahlberg" <ronniesahlberg@gmail.com>,
 "Shyam Prasad N" <sprasad@microsoft.com>, "Tom Talpey" <tom@talpey.com>,
 "Bharath SM" <bharathsm@microsoft.com>, <linux-cifs@vger.kernel.org>,
 <samba-technical@lists.samba.org>, <stable@vger.kernel.org>
Subject: [PATCH] smb: client: apply traditional oplock breaks on SMB3 connections
Date: Wed, 09 Dec 2026 00:44:15 -0500
Message-ID: <20261209054415.83c7b6001126a819@gmail.com>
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
does.  This covers traditional oplock breaks and lease breaks without
an epoch (v1 leases).  Breaks with a nonzero epoch keep the ordering
check, and an epoch-0 break leaves cinode->epoch unchanged, so later
v2 lease breaks are still ordered.

Fixes: 9bd454083668 ("CIFS: Properly process SMB3 lease breaks")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Peter Graham <petegeeg@gmail.com>
---
Tested on v7.4-rc6 with a two-client test against ksmbd: the stale
reads and the lost write reproduce without the patch and not with it.
A reproducer is available on request.

 fs/smb/client/smb2ops.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 8783738a3..95b865f4a 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -4476,9 +4476,11 @@ smb3_downgrade_oplock(struct TCP_Server_Info *server,
 	__u16 old_epoch = cinode->epoch;
 	unsigned int new_state;
 
-	if (epoch > old_epoch) {
+	/* Traditional (non-lease) oplock breaks carry no epoch (0). */
+	if (!epoch || epoch > old_epoch) {
 		smb21_set_oplock_level(cinode, oplock, 0, NULL);
-		cinode->epoch = epoch;
+		if (epoch)
+			cinode->epoch = epoch;
 	}
 
 	new_state = cinode->oplock;
-- 
2.53.0
