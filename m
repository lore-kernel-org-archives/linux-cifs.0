Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963639;
	b=akeTATeK7a4kDfeBOrvCQTwlEdVjQzB4BgoqIWELG0RqPbgIHQotIx3bb/rzBYCeBoKt
	 9fcZK9ztd2xYyrp89z0ZhIHHToKUkrHAUES2pQ2BpRue+oocksQhDi4q3YANKFt8Oq2+Z
	 PPqT3cA0Qs4/y+LcbmxXh1lyaQQj1Lv0MF6DVOmojvv2jB1KeScW42AxLxily8wz1ydbW
	 GDHokJWqhSU14r449B+OnN9+GRFU3ZGpxGU8DX/oEIpE7kwrZeJefpE9/9t0TTvj/oIsE
	 VJBYKkGpW39eGlvMUJpLjzM23CViQFr7jBVv6nb2o83VjDjyuupw0WCqZS6SzDuaiag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963639;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qFh94Xw1z2xAfpji4gKI7LzfnNnMqa7PqlWuPqxfRnc=;
	b=AqORmc7SnkObEjcQ9fmO/REAMh/keOVOmlIjsaffijscqE3T8LYTSQkTQLOtJ8TINLpc
	 tgzQmeFJnGFwOwR4KpQUutjhuWQQahpyDfU2OH61Jz6VtlLP75gHVx9UXboVm+NxWDeYU
	 NgQl39VYmYy5un9O0wLRV0RXWBL6JNaeyOpe3pc1e5lHZsTVdn6Jfu/avj5MqKGrMy+vq
	 u8ChB9h8mOYRV4DMP+LnGVs+JA0se54V1k9WcenR1I/DesN2pqHpimhN6UHk4XuaCTEYr
	 /qnjSfAtqzuMZN8upzQ3gOI5sn2NWw+fGscM0+CwdlQwRu71TyM5Oih7sMjsW+O/vEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI9Fji6w;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75765606A31C
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 14:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75765606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rI9Fji6w
Received: by mail-pj2-f6.google.com with SMTP id d9443c01a7336-2f08b80a840so58400075ad.1
        for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 06:47:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795963639; x=1796568439; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qFh94Xw1z2xAfpji4gKI7LzfnNnMqa7PqlWuPqxfRnc=;
        b=rI9Fji6wFhuA5gTVeQE+YN4TCAzdqO73Xbrt50ssZo6nwPW1hmZVR+ng+Ny1egxHO3
         RC8eSCMOBr/nw4b/wQC486+w2ChTdUPTw9+55UY4ENa2S/GrlFDsFjOA/d4Fo3lD0PXT
         VCU0ueoGWNMGbwU/1LjEgEQo9ukVP6lOqJMe2gfMgw75//jAnDol4ZKjvLptl01Vvoh1
         I/ReHC1DMyoIfYdDLUr8xdVNIEzETPG60wqg147/gcz538sxdnxP44eA1tQ+qO655W7Y
         pLX+6T+XeXEcpldUF/1+iQtt0qBPXag8wZep59dtmSlAv0Vh47HidgyK2wyWRQjg3+zl
         tZyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963639; x=1796568439;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qFh94Xw1z2xAfpji4gKI7LzfnNnMqa7PqlWuPqxfRnc=;
        b=q2nhRFHxLoOON1CgEI7of0bWctXN4TrBJ/q9trhsZwmIBqirVFgytJgxWS44OR+nIg
         p+3HdeWfhceDRicGvFuGJ60CDAUOc4D11fERWwC65sRpDPNG6XIla/+b2E67ypjwJUeS
         wFOtVuMXUyFuukZm7SUGY2mLfpjVNzBYXSxv3miB3+DCdJ3JBBQTf8qB15yNyNgUtk/L
         e8xncXCrz1BflU4mDAT/Sr98OiM4PbwxUmQDuIFJpt/omAH/9Rq/casdH2Luuo9xINPr
         sgLmPmZXmnhL76wnAwDCK5/WrPkkGCU2R8Il1DOub0Oiny1MTUBsQevBBSDEdNtY+jHK
         2BHw==
X-Gm-Message-State: APuU4Z/DnEMkkkP3/9Gim9Rb93WhSq/p7xH6Tnf6Dyi4Dg8hYBMzzUbi
	G0Ox3ogxYz5sKgVCssGfzQZFRUgW+OU1Bynqzf3JdMpkqEWJ0Pge/Q/jS+CKW/REbjrTEuPn
X-Gm-Gg: AZFdTZft4ke+LuUFpk2mlPo5sMlzTfTiD4oyp8Luh7/HFqQ36sFHAL72O1Gngc5zbqN
	5ax4m4Z9jYJAF2s/xWTFU/6lN1ZzKA/+3AU+zcTWI6AUTMYgFvHsippkMI5qotgB+s/WlVJP/dU
	YgCHS0FkXMnMZ61QtiRJW6mFq0ZoaLvbANXHEu3/qTi/VANxp43Ndxkq6scV9ZjTNqyIat0N17W
	Hay9IRYDrbMUhHNhHOQyVd198cyWrbZVhZJkp+JaMugY6EEUb6tTSIs/X3KTdy3wZJITdAxr93t
	Sm5fNN7Q32RqEbFH+GfCZVtBfhdCOhZzYWbUAmIFTyCBnDS3X4k1uX2NxTKzE9KsBnkqVaFC7m5
	imOtCKH8HEgfBwXWlwnFwZ41ZZJODNoJtu05ISrsg3PEhd9ITx8kE8OWPHHO57sOVxXnlklxija
	O4+KXQvRRV5EVi+oAfKFNcphjPc0dhSdd07DxFY+N7K3quIzuYy+gtvyTpEimR3y7mn55g9ucmi
	VB2NMX+vIW0VifMenBzSBDwaNhvEQwWVH1Pmhh6q7mamiiyqJu3ah6b8lnnBMJjEG45qAmpokWy
	eLL0uN3LZljYLGmVFJYHZsYPOy06wl6C8hV2kRqc
X-Received: by 2002:a17:902:f545:b0:2f0:3123:8995 with SMTP id d9443c01a7336-2f03f1e856dmr362125135ad.22.1795963638586;
        Sun, 29 Nov 2026 06:47:18 -0800 (PST)
Received: from localhost.localdomain ([111.55.8.126])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f04f8aca00sm140895425ad.38.2026.11.29.06.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:47:17 -0800 (PST)
From: Hang Nan <nanx95726@gmail.com>
To: smfrench@gmail.com,
	linkinjeon@kernel.org,
	tom@talpey.com,
	senozhatsky@chromium.org,
	chenxiaosong@kylinos.cn
Cc: linux-cifs@vger.kernel.org,
	Hang Nan <nanx95726@gmail.com>
Subject: [PATCH 0/2] ksmbd: bound the NTLMSSP negotiate blob and validate startup strings
Date: Sun, 29 Nov 2026 22:46:46 +0800
Message-ID: <20261129144648.393564-1-nanx95726@gmail.com>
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

A SESSION_SETUP that is not part of a compound gets a 448 byte response
buffer, but the NTLMSSP challenge is built straight into it and grows with
the netbios name.  With a name longer than 30 characters the write runs
past the end of the kmalloc-512 object (KASAN report below, reproduced on
7.4.0-rc3 sources with an 83 character name obtained through the second
issue).

The name can get that long because the startup IPC payload is not
validated: the policy only checks the minimum attribute length, and
kstrdup() keeps reading into work_group and server_string when
netbios_name[16] is not terminated.

Patch 1 bounds the blob against the space that is actually left in the
response buffer, for both the raw and the SPNEGO path.  Patch 2 fixes the
source: every startup string field must be NUL terminated inside its own
array, which also caps the netbios name at the 15 characters NetBIOS
allows.

Reproducer: userspace writes KSMBD_EVENT_STARTING_UP with netbios_name[16]
and work_group[64] filled with 'A' and server_string set to "srv", then
any unauthenticated client sends an SMB2 NEGOTIATE followed by a
SESSION_SETUP carrying a bare NTLMSSP negotiate token:

  BUG: KASAN: slab-out-of-bounds in ksmbd_build_ntlmssp_challenge_blob
  Write of size 166 at addr ffff8880094ac926 by task kworker/0:1/12
  The buggy address is located 294 bytes inside of
   allocated 448-byte region [ffff8880094ac800, ffff8880094ac9c0)

With both applied the startup request is rejected with -EINVAL, a
well-formed startup gets its challenge written normally (secbuflen=118 for
a 5 character name).

Hang Nan (2):
  ksmbd: bound the NTLMSSP negotiate blob to the response buffer
  ksmbd: validate the startup string fields from the IPC payload

 fs/smb/server/smb2pdu.c       | 36 ++++++++++++++++++++++++------------
 fs/smb/server/transport_ipc.c | 19 +++++++++++++++++++
 2 files changed, 43 insertions(+), 12 deletions(-)

-- 
2.56.1
