Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798086100;
	b=vUr/6FYNmg+bXTvcEvjA5F+E4nOy0/+390dBvNdUnVasLeDJuoB8+K97HbUJZI7esKFt
	 mcvUEHx4FszWtQJ4tf2Q9ERE5U+fJtDHav9Ka3/26GS6WKGokokRMF/kF3jEyLG7dxdT+
	 GiJVWbJsuvYDQUXqz1UYnOiEIeMyoerPKkRckfgEIKwuIYukrm0/YO61xzqPkpy0iW2o5
	 V6S0XnzwYanSSJ9emu6NckALkUaENOrx9hj6nVOj2f1ku4t9SVikd/coYNJsoGRWB2CP0
	 rEDULM0loFWQ/Rys6EDqgd0dSI6SmSpfMAUZESDIiKQ2ZsgofCAkqZakH2CYpTy58dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798086100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5/iNs3fW/7dtn3j9HRHbgZzvaBo9w/6RdhWfiJbHc30=;
	b=MSkFVeKGXD6ZJwj2kwr4FYrfk8rUW57kuWpjnn/cftWEVOuKXjVydzb42VunGJPoQRph
	 wurIjLj19nfSeKx7gNONitHGIWsx7jGVVLjmxDLmggvxDY2SIp5KB++Ud0nhKPhzc3AN8
	 Jdf+dvP48wrkSG15ta1vWfs8J4Fa0pbehb4rSBFUYrygPFzW6n7Cuz82aImXoa70YKlF6
	 +OPfG2WJoyDNSoRwBG9EbqXZInVsy1ykF7zq7pAh7675sNA4q9YzSAn7merXT0eLGcniL
	 11zYbkrResKUfIAzes7KHY8pnkwf+PWXtWdNJ7SO2N2a/m6zKIH1NXn2WBSkuUUiCvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mS4pYjPQ;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3445606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 04:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3445606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mS4pYjPQ
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce1b324c772so1478428a12.2
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 20:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798086099; x=1798690899; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5/iNs3fW/7dtn3j9HRHbgZzvaBo9w/6RdhWfiJbHc30=;
        b=mS4pYjPQjIrb6e4WuNSvUzCoIfwLtlH2KqT5jb5ZKzFJdv1XtAlVSSeB/Iuof/5rHg
         TLNG1dIb0PQqDf+U7kqDq4qDGyWqYEA+XIzjfpCKfvboOt0fdqT00Gs+oWD7Ds/s2WKK
         FxqZv2y903Zlcgr3DBZC4KkLsIHiA+3oqim8oCrIRMJ3nqJ5UoudF0ykWph6PcN6jYaZ
         350DuO/6eaNmTrJB9DUrfuB6No7A1vfQ1YDwU7svuPP/W9UYRMyfrwURa9TbGehZUz4s
         Q06YuUq8i7CNv23GMBTuO9+v0rGxd3AgFS2a29xgy2mDEsy+EJpbE5eNix0ms0oYFtTr
         E+zA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798086099; x=1798690899;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5/iNs3fW/7dtn3j9HRHbgZzvaBo9w/6RdhWfiJbHc30=;
        b=dMcOG6govY+mnvRL6HIAmSmtvug9l6JPMvyXnP2MsYw3x5rLzWV7U0Iok/rqwJw1wl
         mply9PLp8oQHdct+9PgDKwH9gZ5wOL8gVP3JirlYMpyNHrBGmNzZGd2OpLuoO6bW4uXk
         9XoOojPr9yipXFXZGS3HjjfFoziSyCsvt+RyXrq8jKLJvfLhm924qXSLCbGGRhdX9FwH
         7yRzCljGQg4KtIbrGgozg5/Qu67Ca4COhBCBiUW4ml6x/ZHKV45Otb5vgWa7wcaVOFNN
         aJNnJmJP0xFhl690WmsjyhO9wVKT6LsU+OIGvJlA/SUnYqSr20EMserSrAxSUGgQXooI
         DyHA==
X-Forwarded-Encrypted: i=1; AL+hErH16cafWqe/TO2SDTfyRW0Mf+UgFzx+h48vWyvfXSNz6L9H+yiQY2aY7IYVbSavqRwPCJZ54JPRVNZY@vger.kernel.org
X-Gm-Message-State: AB4q+uH88pR6qOPI42jDDgJkj8XF2sWfz2IoVqsIg0udM7q5L60MfJPf
	VSCO60ZFjL7UliDxjEuO3gVmyQ2vFfoeeu61RsjThGDB2Ikmnzzgv9XN
X-Gm-Gg: AZFdTZcHpPjOziivBcefjlS7RQIl5RhJW+5cK06pcX/Mvj/zcB0LlvNRoAChWyo8kpO
	pa8sblhqYHD2PB6SwdSGuGVpe1femXTnzBIVhn5a3POv7D2mwmSOT7xG98gsKuxQxAF5rBdak9G
	xnWagjjAcOzxdt2P6skrmS77aXva+eOp5QODj1euASVcjl0dHPaZuSa025g4A/yxueLDQinxQHO
	rowNUdvz2F5DyfI+hvI15ky0nX+2noy/ppZbiNVomzRdfI6K1bTQQSp24qjKs8ijRuNd0qA2yoU
	o3ngmcettgWkND9WhqgVXwOoSFxXQEuG56p2RKjnoDrm9A7MkbXF2z4gXT1CxW7kv6B1AhT+zxy
	buwWalIiY9r506wkPpxKEoypeEhr4GqRvdG7Ppue18eWki6LSSBn60TTnuQGZr87p/2v3RE/auL
	LkLGMUwGzbfuQR5zaKKhxUhnj3rrwXMZhA7mcSvVjtrRN2iTSvzzs5OdkLXPsVHqSPazv6wcNrx
	2fi48/+rV1cL3tmFNA1xv18F2PSSxOs47nRwA6eLNWb0zqbft7eS99g50ivyz2X1E7PvsReTFDF
	a2vbqQ/NB5lNFyEg3LW3cNZLWgmyXpqiI7YJTHMxDNCwnbSTJY0twh2BR8nNFnDlTXpB1DlH6oD
	tQhjyCvSOqIDQfQUNjvApAQkhOgPbu5CkCDO1zLO0GinOYACd0xIpV5Y=
X-Received: by 2002:a17:90b:4b03:b0:3b9:b417:f78c with SMTP id 98e67ed59e1d1-3bbbb7d20fcmr6133610a91.42.1798086098799;
        Wed, 23 Dec 2026 20:21:38 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm25929415a91.0.2026.12.23.20.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 20:21:38 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v19 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 13:21:26 +0900
Message-ID: <20261224042127.500-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221051409.1009-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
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

v19:
 - Pass inode UID/GID through the mount idmap
   (i_uid_into_vfsuid/i_gid_into_vfsgid) to smb_inherit_dacl()
   instead of raw i_uid_read/i_gid_read, so inherited CREATOR_OWNER
   and CREATOR_GROUP ACEs use the file owner/group correctly on
   idmapped mounts.

v18:
 - Preserve DACL_PROTECTED when stripping removes all NFS mode ACEs:
   keep the DACL present (empty) so the protected SD is stored and
   DACL inheritance is blocked.
 - Pass inode UID/GID to smb_inherit_dacl() instead of session
   UID/GID.
 - Updated comments and commit message to document behavior for
   originally absent DACLs and stripped-to-absent DACLs.

v17:
 - Rewrote the absent-DACL handling as a single early-return block
   completely separate from the normal set_info_sec() path.

v15-v16:
 - Incremental fixes: return -ENOENT after notify_change(), skip
   ATTR_MODE to preserve S_ISGID.

v12-v14:
 - Incremental fixes for the -ENOENT vs skip trade-off.

v9-v11:
 - Replaced posix_open with strip_nfs_mode (Namjae).

v2-v8:
 - Rebased and iterative fixes.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c | 16 +++---
 fs/smb/server/smbacl.c  | 96 +++++++++++++++++++++++++++++++++------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 99 insertions(+), 16 deletions(-)

--
2.53.0
