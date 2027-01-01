Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798843671;
	b=Y6k2WPhqb+ExhrMU2PQ0UY7rBEUswUIo+kF0PZCRusa3/z1RW2P5ZpUsRXmkhHqny5E5
	 Q1xrheN0XeP+7BnyPhSTxp66As4ui3h8whfP25XEdcupZSvKX9DU7uxGuRHw9Og1FlXFe
	 HHKU7xwumsG/37mn/BHHRvOGwLhIyKUPjT/xvKqjRP6ltnzLvE1RWTST/uwt4+l1qlHw9
	 UoeRhV3vatZqh0vp7eDex9F0yNq5gOpgACx+HOlK79EoDhdSU9Tsf/gkVdv4yqKeG5S5Q
	 CCS9x+xpP+upiqscp7NaMuOnOpZ8qde3WatFGOfuSc86sHHPAOnQMxM/i+iA7ghnSRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798843671;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Hk0TxaP+UrVjEc4BXHBbU3oehh2VEzppmg7KxvXNsfk=;
	b=FgEtgAAZ15mNI4ozktXwC39tFUbtahfHmSG7bW4mdRfab8VxWt6HJzHzaeLXm+0vTMLO
	 WQEvM2vS6xZWUVCWUzHMjEOxzdNlXjt2POiPMZKfBqXdnbqELLyR394h33M6zsZPzR/MM
	 1HlvLJmdCG5/HIp2p/WdsGnBZLCm32YQ8qw1jGs++nxgcffUb0Ue9QQqLh6hDMBX0Pn7X
	 i/4JhUUie0sNbC1zsoMOSZEpjojN00hd2HtTJvPSQ2gk6zDEbPDe1bls+TY4hOkLTYZ93
	 imsN4xc7l1e7h1swPpfbDAKuyHWc3PIWQlVLcUeyC9997p17/BwpLbSFT00Y94QBaHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeJpW6Je;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F3C4606A687
	for <linux-cifs@vger.kernel.org>; Fri,  1 Jan 2027 22:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F3C4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeJpW6Je
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38a3a7cb097so16836697eec.0
        for <linux-cifs@vger.kernel.org>; Fri, 01 Jan 2027 14:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798843670; x=1799448470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Hk0TxaP+UrVjEc4BXHBbU3oehh2VEzppmg7KxvXNsfk=;
        b=AeJpW6JeZmBhyt5AeOIi1z7H6+TynfI3+/S8gaCWedunA59Mvg3dkyjVogWnNcuxo5
         RusdZQBq4eySqnxIgp08DuJsxahzp7W29a4mqzKWQ1b/TRF2N9TEH6zGay8zdyKbjA8+
         +Oukmb7lf+gUoIlDkZq5oUxKqiLlWk9YipQjuQ53rUXOb+f3U41QXGIYPeRY5UwvVN0A
         KPZJpjTVN31VDpiqJcWf63JFcV+ifXROIYmfWR7Ob6xJhCgP1ih83cdsOCPT13EXjhQN
         ze/GslvY9Wpng1d0CrZhCJsGqQYShGs5pr/zRw8N6z4nf/1LxGFxuARnGKZft/Ls7HIT
         MPpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798843670; x=1799448470;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Hk0TxaP+UrVjEc4BXHBbU3oehh2VEzppmg7KxvXNsfk=;
        b=EQ71vCsFtR0oHwJ4jKglyIn7Pkjf1XMIwxxt8d5EAK16r7pcsIl35WWGeF+iwO08eE
         ur8d+m2DbtbSZUT4QlU6gPnagJsndJ6ugJJUJ28A2yIeAGaY3nPxpBsNnmRSB/WL7fms
         L2miQTYPeM/besVwUn/MC2iMQLISVqhpbZ0fOkVOwXKCAE+XlV9GbCFX6XlRVCfuBl3T
         F4uD1+3h+LYOr7WGvl7NPDvfJKEB8p46szvchtcXg3PFjcAEi4/C2fOE0jKxUXXXSnD7
         BfPbeQXbQF3smLfD3ETvcDELFatFbxZMXhZ2sRDvHFNCGSJEZZuOgJqXBptR5f9gPLSQ
         mqSA==
X-Forwarded-Encrypted: i=1; AL+hErEuLGCX8E1Sxkp59URrBs6ZunSH4eMZ2V+MIhGXYZjFpk6P+/wsWz0fpCSrNa1J41KAZDExeaA3iozA@vger.kernel.org
X-Gm-Message-State: AB4q+uFpZ09MUD5qr20Z0GLFRZW3C/vmVO+zFC/ayJjH83PtB4ktIzvx
	VkI1jjQVEdE8bYra19SZrdU8PnegzSnfA3SVVmz7W0d7Lzafz9dTDDiN
X-Gm-Gg: AZFdTZf63wHahtBUbiho3OlCNHUD4E7Eq3gKvfauKExcqNXpksbZFnxZTZoH6DHdfl3
	N2CI69mAzT3ije78dHfId2dRfAxE2tDJiHD91E+HJaW6HPmYoCvYPBBZ8XgpY76fKcd2GHRat56
	LsKWE5O5ZqyIJy42Qg7+TXTH0kPcb0to3Np2Yq84+bqAEJ66mncQ2NrrZlxvlmwso6o63U6RRj2
	KkXNLI8myNWhwpRuwAA8qLPUDauAfIVYvdzAxZA5KrYVmIESu61dOxjz2ug+TD3S20vCTHvHGZy
	qSRRrLrNYRpucUr/kGs1+8WgQBNo1S1ZAN/XtyLBSR1inSalmGIApdv2MfNtNFXb7sqIzKMjXRj
	eCZpJ53y3dJehwpuBc/LYO2vmiw6CRjEmAuZnS8w43k1cF15rG9+MsofHaPuvnxllK2Byl9Z4rS
	pUfj9OK+XPfxTBusZHmFA9rGW1mbArQANUIgyI2zM8Xnee/3MnQVkV/hKzpfb9pyc1J34ER1qyi
	RpezheFUDiz//hFOXApG22O4KyhsmcaY1iF/sdUrBII2HCcNVHvyCuMLfKekxKQw9oskspshJb5
	mrq+NxnilBOYXhg1vd8S2E+9gpxsE2AdwUJ+qbjs5rV8KV37VNcalmW8DmubRv0b7eYwJ/GhWhc
	/VZOS+8OVvryE8gdu7i0fQLsL8E6l7Wm7pBxKqYlrr1I=
X-Received: by 2002:a05:7300:d70b:b0:38a:a854:b707 with SMTP id 5a478bee46e88-38b2787b7edmr47969493eec.9.1798843670384;
        Fri, 01 Jan 2027 14:47:50 -0800 (PST)
Received: from DESKTOP-RER1FES (47-159-20-86.fdr01.glnd.ca.frontiernet.net. [47.159.20.86])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1d542840sm82632893eec.20.2027.01.01.14.47.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 14:47:50 -0800 (PST)
From: Taylor Phuong <macncheesetay@gmail.com>
To: stable@vger.kernel.org
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	gregkh@linuxfoundation.org,
	sashal@kernel.org,
	linux-cifs@vger.kernel.org
Subject: [PATCH 6.18.y v2] ksmbd: handle encrypted compressed requests
Date: Fri,  1 Jan 2027 14:46:23 -0800
Message-ID: <20270101224627.352445-1-macncheesetay@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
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

From: Namjae Jeon <linkinjeon@kernel.org>

[ Upstream commit 6639b6928ba22dd6750ff3c6f6de77715cf46d50 ]

SMB3 permits a message to be compressed before it is encrypted. After
decrypting such a request, ksmbd must trim the AEAD tag using
OriginalMessageSize, decompress the nested compression transform, and
validate the resulting SMB2 PDU.

Share the decompression helper between the connection receive path and
the post-decryption work path so unencrypted and encrypted compressed
requests follow the same validation.

Fixes: a08de24c2b85 ("ksmbd: negotiate and decode SMB2 compression")
Signed-off-by: Namjae Jeon <linkinjeon@kernel.org>
[ Backport to 6.18.y: only take the check in __handle_ksmbd_work() that the
  decrypted payload is a complete SMB2 request. Drop the decompression and
  the length changes in smb3_decrypt_req() that go with it, because 6.18.y
  does not support SMB2 compression. Its smb3_decrypt_req() already refuses
  a payload that is smaller than an SMB2 header.

  6.18.y needs the check without compression too: ksmbd_verify_smb_message()
  accepts an SMB1 NEGOTIATE header without validating the message. Inside
  an encrypted message nothing refuses it, so it is handled as an SMB2
  request with unchecked offsets and lengths, and ksmbd reads past the
  request buffer.

  An AI tool was used to help make and test this backport. ]
Signed-off-by: Taylor Phuong <macncheesetay@gmail.com>
---
Changes in v2:
- Restore the original subject, commit message, author and Signed-off-by.
- Document what was left out or changed, and why.
- No functional change.

Tested on 6.18.71 with KASAN: requests that caused reports before are now
refused, and file sharing with smbclient and the kernel client works as
before.

 fs/smb/server/server.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
index ba625b5..6a66654 100644
--- a/fs/smb/server/server.c
+++ b/fs/smb/server/server.c
@@ -186,6 +186,14 @@ static void __handle_ksmbd_work(struct ksmbd_work *work,
 		}
 		work->encrypted = true;
 
+		/* The decrypted payload must now be a complete SMB2 request. */
+		if (((struct smb2_hdr *)smb_get_msg(work->request_buf))->ProtocolId !=
+			SMB2_PROTO_NUMBER ||
+		    get_rfc1002_len(work->request_buf) < sizeof(struct smb2_pdu)) {
+			ksmbd_conn_abort(conn);
+			return;
+		}
+
 		rc = ksmbd_check_transform_session(work, tr_sess_id);
 		if (rc < 0) {
 			ksmbd_conn_abort(conn);
