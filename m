Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798045316;
	b=TR16ojjnfcyrkowrKKktWuZVp4CuCR00fs7D7tRe9qXeLrjzDNGlOjUPmNgCLvW6OaW4
	 h9zdMj7DGYXMs6VJ7MK8wY+b9XfgNTwEdJE2DgqZ3CMtrNDEOs7GLUGd7otgssGLtMaIu
	 7ME6KPeriAVspwKetSGuYXwxNeoVRQW35WHjn/gz6e2wx+Ns5J7CnI+OfKwEMsrhzO5Fg
	 RMmhrI5aWQCA1s2wA0PPo5v+1GKiUzoRYalbRKu4lzQjdJaDh0zQ6qMmtli/DMmaxJxU9
	 QyVFi8RlSk8oeaBrp7LLS+j7TCkW2jc3FPOS5w7ZWfIkokrUfUIvId8vFwcL1h1l5hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798045316;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+cEC8umT3KaVmoRjPLYY0xsQ7bP87sAoL5U+tePCEBU=;
	b=UOFJvwxHDLw6dVXde6BvrJ0+df6SF+h0J9T9VR+STr5SWx4gymiqGSO5vTBkiqHdaPIV
	 ml70BiGAM5Psy8HP06Mq4IA6dgZCdDeD7Lva36iW6aAnwsKSyHLjy93D5Hqxl6DGG9vWL
	 BvnKR6fHOMs4trllozzCmSHX21bGftcwCXeL539M1cD+3pkzOd6eLTs0n4mGoiXzulatk
	 wGDsyRjGeOU+ed7rHClEErnYpgkXSN8rRCHBKvLrqE261vlO26n+WXL6UkTyhfrznk5TP
	 8fD912IBq4ulqZY/R5ZEoLA20hyeMreU1cXyplGggJ9TYeRqvxOrc5b8EDSoTkj1yWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblsAxpi;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D89C606A333
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:01:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D89C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XblsAxpi
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38d03109f4cso2910975eec.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 09:01:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798045316; x=1798650116; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+cEC8umT3KaVmoRjPLYY0xsQ7bP87sAoL5U+tePCEBU=;
        b=XblsAxpiAwNsBmoWll8xmMCOL7ZoeCBwZuHdxQlcztN2X79y6UuVbcxWRnK8xhfJev
         9FzeHqHGpH2md5MpmUE8Px7qX9xAJYDaiEv6AtYGSn+D99YXoTgpWZcBxocjwsZBsyGA
         LaDZwIF8s0wrHS2SDA5cmV57JCfENHTpLlDVI2M6xFN1MSBh1qItDroVgGTL8aD18Uh5
         cRKzkD9A8IW03RnT6pcwM+rL3gQeYy0fE6chrtXsmUrNXyZglFGf8OcwGHbOSEXQzhsr
         YF5Pinbl56p2BBuhltr6TUSEqKtrQPH+OcUQZwo0UpbHvo3TEDLG1T2KdtRiJvUflDf2
         By9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798045316; x=1798650116;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+cEC8umT3KaVmoRjPLYY0xsQ7bP87sAoL5U+tePCEBU=;
        b=tyU+/PaAZ4UIK6Blh1mOPlbSxdG9TJ2acCtdhqZPXPzrgGtGgxlzzHAnjh4C2+MgDl
         ukGl5VyT8MMyJSU66HG6yP2bHJxiz3lOGDOpxHECXdVpmRvob3Zggk0ObbqOFt1+MFl0
         WLeynfiMkwaXBEZCTgiDwBA1p/9SdaIH0gtXRQTtyT1S+AeNh7dPpZ2GLwbs4p3wcmLN
         CBXkatnAEoFc8EfjaMdCPhJLcFM1BARdoTGtMb3eR8X6Bd9wgPIkd4J9589QbkDrwA4G
         HMfOstkyBE52rntWyDHrEs2DpUniIHkpXJf/1akKyJwc6KaL1UAj2rMjNC1ZG/eCsGmN
         sODw==
X-Forwarded-Encrypted: i=1; AL+hErH/UcuKa4EqVfKxYDDalbynH1JMPgpnzZAZG3/wfZpXS94lpZY6raC/zw+XA9/ozr1ou5aqkRfjjw+J@vger.kernel.org
X-Gm-Message-State: AB4q+uEBA+bzxpPUmCvns16dswuKYWwMCYxfOxrew5H69exV8Rw60s8e
	VNAK6PRsZbPRuqz8wOTQO2dkitHqREq02RXcfxRvtvfDIAP/pJ1ibKFz
X-Gm-Gg: AZFdTZcgKszOaOOmzEhpaKuvvdl//mEEW5OLen20yOh5Jo3oZjnGoLHxe4yVDye6ArG
	EzzOWayXVU0AvfaTUNQ/b4ojxyY7RFmhq0mo2DweHyXifEii4A/hvdxqKkOJ+0XXQ7Z9qGrwp9Q
	iln5XnWPLnwN/a82oTjaVTpKbQ/OLPYyk2mcbfS8M0OFY+zKlkA1p0givosedXACa8iMsttdZ5F
	vTGyLWPKGbT1Zae2jUnIwb9AvTIhgDUitg9cYWSY0Sn6DDQd1G5OHW/Lhy6qx9Filgv9WYgYES+
	HBLkE+v3wXopeuXe8AepvMu/KTmBz8X8Wcv17WSd5WnOhJ55FxOZhjshG1bK102iLQ7+SlCz5tt
	3MqgSyDznS4P+G4H39sQZCyANuv4xiiK2JmFnn6PsChmNj8+jP0huXOc60grWVW6LPHFs7nuUqB
	kvXpMnsG217kpvsaRuxSqhLgyowdhNmneb6lCU1L67HxFyTqXmyn25UND0m2z43dvVsd7LZk9Fa
	ILalWchC1GW0ATEoLdLSC15UIRB+yl/z8iZ/3c5wCBJVbZ6o7bfqkgcwZuAaxGHb+qD+5+CWT3M
	9rUcnF/Jwjiw9fsv1Xx8W0GGthBs42yz0SLzpVcnjxBkFdpvjpbGNT9ZLeAa+RFNVui8dJhAABZ
	yNpiCcYDH2S1qONE=
X-Received: by 2002:a05:7301:4195:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38b148088d0mr9230099eec.2.1798045315366;
        Wed, 23 Dec 2026 09:01:55 -0800 (PST)
Received: from localhost.localdomain ([128.14.31.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d153e04ddsm4575123eec.1.2026.12.23.09.01.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 09:01:55 -0800 (PST)
From: Ruofan Zhu <zhuzhuzhuzai@gmail.com>
X-Google-Original-From: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: samba-technical@lists.samba.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] cifs: reject large encrypted READ response for sync mids
Date: Thu, 24 Dec 2026 01:01:51 +0800
Message-ID: <20261223170151.75573-1-zhuruofan.zrf@alibaba-inc.com>
X-Mailer: git-send-email 2.50.1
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

receive_encrypted_read() assumes a large (> CIFSMaxBufSize) encrypted
READ response belongs to an async netfs read and passes mid->callback_data
to handle_read_data() as a struct cifs_io_subrequest.  For synchronous
READs such as the related READ in smb2_query_mf_symlink(), callback_data
is the waiting task_struct, so a malicious server can make
handle_read_data() write I/O vector fields into task_struct and corrupt
scheduler state.

Only route the response to handle_read_data() when the mid has an async
receive callback.  Otherwise complete the mid as malformed and return an
error to the synchronous waiter.

Signed-off-by: Ruofan Zhu <zhuruofan.zrf@alibaba-inc.com>
---
 fs/smb/client/smb2ops.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/client/smb2ops.c b/fs/smb/client/smb2ops.c
index 54f6d54..21e9fd2 100644
--- a/fs/smb/client/smb2ops.c
+++ b/fs/smb/client/smb2ops.c
@@ -5522,6 +5522,14 @@ receive_encrypted_read(struct TCP_Server_Info *server, struct mid_q_entry **mid,
 		cifs_dbg(FYI, "mid not found\n");
 		smb2_add_credits_from_hdr(buf, server);
 		rc = -1;
+	} else if (!(*mid)->receive) {
+		cifs_server_dbg(VFS,
+			"Unexpected large encrypted read for sync mid %llu\n",
+			(*mid)->mid);
+		smb2_add_credits_from_hdr(buf, server);
+		dequeue_mid(server, *mid, true);
+		rc = 0;
+		goto free_pages;
 	} else {
 		cifs_dbg(FYI, "mid found\n");
 		(*mid)->decrypted = true;
-- 
2.50.1 (Apple Git-155)

