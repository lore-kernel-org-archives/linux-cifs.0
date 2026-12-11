Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028834;
	b=fYBKlpL7XFWRDbSsi425ysLOLCieUelha/x9Mb9dacJ0EP658QsruQVGA+j2fmwYQ1PP
	 tTdKD1l5YogehGVFJTx029DjqOY+wQ8YcIIdLJgzEcfHyGFzoE2nGcudFz5E2G0PABmzB
	 9WS21kS+1dKZVtK7vUXHir1ymipyJgWu6ZQxLCYmV8UhJFveQoeEwEtc6PssZKB6k67qN
	 aOqporJGf4ErZmKaJhSySNUKIZHFWjoVwrWboZ5mKx/1lkqdhcmM00rXLTqCPTR0hXh02
	 fAVLpvyE+nSfbHOHZB+wDPYu1yZSH27gFZI2lq7xWjnMxAwBEr+P0l9dKokBlRhyLIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5+i1t/k/upX2CJbfoGWZ61qXyJvWwbvX+xV7w5j+jDA=;
	b=Dv96oHSbxz0jAUgmd0bNmLd5F+CHTniLoB2dl8E+yuIpadVW18jwJ3N0r7lTFp3F8JoG
	 KW+qjy9kEd3JZhxz3xUXq87JPG8wvN63/c252pwpJcYZ5tLOT2Opwh4Z5g1O8M8vL43H3
	 cz1G59G2pE+X+Kg3xoi1KZPpEzXb5dRQkDQXQnAWda3KVzRPt3xbEFveMQo46LSVtKauO
	 3pqMyuEKSaCw41XJngYpbL5oAY/QtrFTKenHGSNSba2ILKBwO60dLamYlkvBCRGGiwGnv
	 pbblcqedpmyGWjz59PE6CPqmiP8PXD/6cRZ7yEskaFRigqWrd1u0TObWbhK52jmEZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSfIRKrJ;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6465A606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 22:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6465A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MSfIRKrJ
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9214032a2fdso12192346d6.0
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 14:40:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028832; x=1797633632; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5+i1t/k/upX2CJbfoGWZ61qXyJvWwbvX+xV7w5j+jDA=;
        b=MSfIRKrJjCkqw1UhTEKHKCKy/YR+PpepOorFYrpwOFBwZh8eOHkD7aZB4Uq5j19hny
         s1tWUNFMgyPAXWD03A8zX8A8ZrC8GedvtmkeR3t5ZRu7+NQEvzKI1tFWfE8rgdcx79KF
         3IBOUygCZlDhBBOLisoGayqSy/RuZSbqXbuB5EREJWeUAwa8BO/JtKS2KNvU7ap6mHY3
         hmDkpw2bwNau1acPw/ihZ+DmXeXcQpdlj5K7LSSxPEd71bZifnam2QDM5WKWyIDIlBNM
         C+FGQrVCZS95VPO7IZB9xU61Yg9FcznC8yP9x6pc5lKL3Jqt+4kFZ8/FqLZ9gHqFQ3hh
         Pz+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028832; x=1797633632;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5+i1t/k/upX2CJbfoGWZ61qXyJvWwbvX+xV7w5j+jDA=;
        b=TGcbvYPzBo9s04FAcGbLUmA9KfqcvrR/BzijHV21CsW3DFKNFupOpQDqABE20jF+Z0
         VuLhaqjf+Iu0yjbyNVywtOpLmgFX1e8jSw5DZDHs+Q0W+aPDSHUFzF7A+/gFOu+tYcdm
         grP3zvscqm1VUL6QlanHBb5BXOEEFI0jkrnxDdWfF8oT8BGahA4E7aVzWJp5lMuzNMx/
         B8TCgU7SQ5d1uEHxqp2nSblzYBn84KHVOstKwFkazy+20eMD3BAHHhJbgpO+cVs5MrxU
         Hg6R7YmYmyZlT4c2djClk4Q7xPpWuDbAdhXsB02nVy7xHYJi9Act/IVuuuUjmmrE7AVR
         hGOQ==
X-Forwarded-Encrypted: i=1; AL+hErH/WI5+e2+CQtXfUocT5ThNhxLYOAk8m7dQ9q2OO96hWU4ckU/biEbHa6XsqfGZVfA9IsbPrM+DbRrc@vger.kernel.org
X-Gm-Message-State: AB4q+uGHa6dR4dpnmELHN4gSi49L2jPzRYKkcQy2VP20sAOm5xV7akZb
	Bnz8tt5Utoitz3ubcMs7yMRTpbt4g7e5e3ALptLeIUxZISu8WiQl5cuU
X-Gm-Gg: AZFdTZcEXEEe6DP1ks4n5eBaloQqHOhcfQSC8YD8pRYmZpSli/2JAm4+EstkDbEU64R
	KLqpXyIyNFJeVuteyQWLqiFIzsCtyQ5a1PSTlpWQl7QHhcAWzTlgJj1wOtn7RMbTIpqb1jxAG1C
	f0K+PGPpptNvF96SDH2I+awdJXvlKZxuqmyZ+URjYFvWZoYtSxj4Cf8m//8KXaJ4IsJTHDiY1VM
	1Hj9B6B0EXK7PvOOArksZ0doTrNL3GQXzTFvvJN6Bg+DqXsDGGcple4Pc9JHEPGuE8lpelOkWqn
	1+sBznbCRHbjLjxpTiKsXAp9Gp3pQOXcSLK5l9teCDMlzn0VaHG+z8Xv1Yq1uM2p+owDAnVXJhg
	OLuKfZvRlMyuuzwFvT4Agdib+R/eV1rtQFlpZ62jHmNkcQXY1+gSmnSpEWwZ69W4mTVuENYzQkd
	CHwr2gAQRc37xiSkD6uKwl3iV1rUOnVUlNPiCTUmx/Plg8Ky80r9houK5qlm5DyJ3L3Ed70qoqc
	b8r7zFcnw/Yje1tnt/cZmA3X0ykADo81uryx8xaYmGdDEbXxc2AszUucn+3OxVkro6vZmBFjvm5
	f9p4yaxMHXM5ES0wwyWDxxN+IOSykLtiRHuHr7iBODBQLMA03kEuRmC8iNZiAp6ZJhuaB0FXhj5
	oS9BC3F4OocVCUbotyfhP53DO540443lRfQ==
X-Received: by 2002:a05:6214:62cc:20b0:923:f343:a21a with SMTP id 6a1803df08f44-923f343a34fmr15005726d6.4.1797028832284;
        Fri, 11 Dec 2026 14:40:32 -0800 (PST)
Received: from FKXX2DL94F.bytedance.net ([71.18.96.12])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923e3ee5c7dsm31741656d6.32.2026.12.11.14.40.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 14:40:31 -0800 (PST)
From: Yifan Feng <evanfengff@gmail.com>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Steve French <stfrench@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	Yifan Feng <evanfengff@gmail.com>
Subject: [PATCH] smb: client: fix the inverted setuids mount option
Date: Fri, 11 Dec 2026 14:40:26 -0800
Message-Id: <20261211224026.66995-1-evanfengff@gmail.com>
X-Mailer: git-send-email 2.39.3 (Apple Git-146)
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

For an option declared with fsparam_flag_no, result.negated is true for
the "no" form.  smb3_fs_context_parse_param() stores it in ctx->setuids
as it is, so "setuids" clears CIFS_MOUNT_SET_UID and "nosetuids" sets
it:

  # mount -t cifs -o guest,setuids //10.0.2.2/share /mnt
  # grep -c setuids /proc/mounts
  0
  # umount /mnt
  # mount -t cifs -o guest,nosetuids //10.0.2.2/share /mnt
  # grep -c setuids /proc/mounts
  1

Before the conversion to the mount API "setuids" set ctx->setuids to 1
and "nosetuids" set it to 0.

Store the opposite of result.negated, as the options next to it do.

Fixes: 24e0a1eff9e2 ("cifs: switch to new mount api")
Signed-off-by: Yifan Feng <evanfengff@gmail.com>
---
On v7.4-rc5. Tested in QEMU (arm64) against Samba 4.19 with vers=3.1.1 and vers=1.0: the text in /proc/mounts for both forms of the option, and with vers=3.1.1 the owner of a directory made by another user and the result of chown.
Found and written with the help of an AI coding assistant.

 fs/smb/client/fs_context.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/smb/client/fs_context.c b/fs/smb/client/fs_context.c
index abc29500a664..15f4e417b116 100644
--- a/fs/smb/client/fs_context.c
+++ b/fs/smb/client/fs_context.c
@@ -1808,7 +1808,7 @@ static int smb3_fs_context_parse_param(struct fs_context *fc,
 		ctx->mand_lock = 1;
 		break;
 	case Opt_setuids:
-		ctx->setuids = result.negated;
+		ctx->setuids = !result.negated;
 		break;
 	case Opt_intr:
 		ctx->intr = !result.negated;

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.39.3 (Apple Git-146)

