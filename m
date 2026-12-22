Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797910473;
	b=a7LuuuaT3ys25TTNO9LhbcWkzOMT+mpDyz9tg+gNW7Y/h6jOxIzLnzZxCW/hZIsOIWqF
	 d6ISJK6yP/zu91u0/VZQBv8YHewMVE9edw34ldXJ8o56rDQlDjFfJrhU1kDbX4q0BYzFp
	 iODS1UJmiOBpE+G/q+58UpcSC+oQmfZRkUJxdIVg6claIN3l15hiGBJlFO6/W3D6KGEAy
	 0jaP7sRG8op0BcgvaJIGpQrRiueWgrqajnM2GnaX2bRrWT3f+RV1wCvAUSgDJ1L0eQjql
	 NPqJrrSjHxsOjaAk4n26F0x6daf+zyD5hSy3c6iAg65ijeqKN3X47FiW2Uw8HXix+Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797910473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g3xBTpIQ2psc7eHTbwlKtBQO/XXg1XBfz9+02sR5zZ0=;
	b=EIGbSJ+pFDBmuQacHf+VXEm52LmFcrQ9LGAzQDBjkUCLJwOEvFIF2/oD6gVEsRIzHmWk
	 9v1zf56Tdy8cdD+DgO8jk+G7UsNr4hEoWNGE0y6LlqOY//gkYzGBTbs/yr1lbzmA8SnYT
	 l8swoDHoea4hFIT5zmdpvHRy1kqevCW98VPcodXFnttlaIeMRWstxo5kiLKSG3B+x1HX7
	 hDv4IrAkHbSxerm2qyWyr8Gp1HtHmawLW8duVqxswbfDNAuIoca+BLsvvHDsK8DqsMLXP
	 txuL/jh2HIy1awqL0CkM4xfiWLog3YMp80uuftzc/HIaRmR3bzGa2PrscfgAHMzq45A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRQf4NAH;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9861606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 03:34:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9861606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uRQf4NAH
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb719a2acdso182996a91.1
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 19:34:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797910472; x=1798515272; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3xBTpIQ2psc7eHTbwlKtBQO/XXg1XBfz9+02sR5zZ0=;
        b=uRQf4NAHaoYYJ+hKSE3cbIxkIvV5kD/aDcM725ux12usP6sgnqvUWbtyybRlIrzgHH
         Q+H0iBP+QRapGCfODaVcQDwBDVGHX/2irWnc/XW+UQ1COeqrhJIC12Ee2BEbhddAwrMA
         +ekltfMCAKGPttJkd74tFYhZFH0lTqDspObCLE6LcjUrdVCu4vAU9v8/nTvdmSzvuROm
         w6xaPcfc5OoSX3OBBc3F4v6im4NTD+syi2GTJBG94RKVj+KG/VJXiqtZYk540LtWvJZh
         PUSnPBdaOD12ErfY9gy14KHHl3S0CK/sRxpmlA6dh1Bth6axS7DzZ8HbAC6/grqIs/Fm
         ucQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797910472; x=1798515272;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3xBTpIQ2psc7eHTbwlKtBQO/XXg1XBfz9+02sR5zZ0=;
        b=JC6my3RsAXqhNiLBUe35ajRwD97tQ6nIsrsqp29JcpP/UCq2HPiX+DDB8d6pJ+iDCK
         Kz6LTR86MoDDQabdg/0jfGzoyL3GTzEtmYF+B9FagRY2epHxtKYgcokx2S+2Q6cl2M2Y
         BlGaq7YCPqbkQ2iNhiB1jf9wseF7tRK78QqSRgCb90O0fpXGKkSpots3sMHmbbJ1o1oB
         ryoSw+ZPQ5s3UU1t82SXFJs/ICCcbGZKsdSbzfIXW2IpQuzIYAEZ6vpmNhdES40m3hSl
         rGMLV8aKWQS/NmemjPukJq2Q46HE4KoNEL5+n7Fj0Z4fBxSHpsSvvpJkiYh0gyEXDIGT
         vi+w==
X-Forwarded-Encrypted: i=1; AL+hErEsOTC1LFJ3H1FeR299C3Znwj/oVgf02VqStgQTAtSfuMw1mtWh+bBv0NhajNFqOrVFOH9o0E6UTP6O@vger.kernel.org
X-Gm-Message-State: AB4q+uEIzCb5XcOxGX5P89JEeU9I913fMkJkAEVZgDCZpfVFWaQQ5C2k
	mujOdQ9U8yjTnAPOJYfDuQBXOf/a1KN/psvHJ0CkeYKnKQTy4ps5mEif
X-Gm-Gg: AZFdTZdsuq6ojuj23EmlAx5VmmKEo3pLA6nTRPY8127JPtL0uy9s3RFtLXq1ZSfZoVX
	IBvfWqpOGai1dBk+0n3g3w3AxshARxIjohJvl/rqbGTtFAaTgsPPb708v5rGuIEH3XdAOsTgvHr
	EBSuflb+vPCLyJWgE8ZDGzPLRb9xV8RD6FZMa1fABoAlQ9tmFkAlfKtWbkPsJbiTOWEubP4bhuw
	2mfO88LJGxaXwnld6BzrRAVgcOqs6U8A+H8PWzo47P2ggg2i81MjFko5EEMx0NugJPncILb6X1J
	jcVMcXKXdK4gAcKqO/kocpcnwzAoNo8MbNR3ISmoHE3QiY5lhp1gBz3w9sWEm3bcUpTh7XHiB4E
	F7SQ6fUZ7V3lQsNlDpYszr+gL8G/VuerxDpfdLSnRerjst5wXx5gGIkC/jY+HNvgFWHKh6YjUfs
	n/xMge2xM3AuCPA8vjMVNV4NrFEFeGGHQLNwSZPeaPOnu9qg445c2fuzxE0MUbNmDN8UJho8xGQ
	AmmdNguG99IMViCbepB0D2a8TQ0CK5wJiYqKnhIzLgNdqcM4wyDUgEN61jeUrnoj2g7GOZrRFbJ
	QVeUbyXSsRLuMQLZ2PGkMHsFwVpgnl57a7B+OpC4BFlDRQygqGcXrMR2ZhVV2kl69zrHA3IT74M
	/DavzNczCuZxstDwFmH/CSe0kBQI1KXzrrJQtRbiw8mQ5yCHkRPCiAy4h
X-Received: by 2002:a17:90a:d2ce:b0:3bb:c384:ca24 with SMTP id 98e67ed59e1d1-3bbc384d715mr280757a91.32.1797910471947;
        Mon, 21 Dec 2026 19:34:31 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm14207501a91.16.2026.12.21.19.34.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 19:34:31 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH v7 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 12:34:18 +0900
Message-ID: <20261222033419.502-1-sid753855@gmail.com>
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

v7:
 - Addressed all three Sashiko AI review findings from v6:
   [Medium] ACE type/subauth bypass: NFS mode ACEs are now detected
   by SID prefix (num_subauth >= 3 && compare_sids), regardless of
   ACE type, so ACCESS_DENIED or multi-subauthority variants that
   cifs.ko modefromsid would honour are also caught.
   [Medium] Early return on cf_posix_mode: changed the post-loop
   early-return check from cf_posix_mode to nfs_mode_found, so
   non-POSIX creates continue processing Windows ACEs and building
   POSIX ACLs normally.
   [Medium] O(N^2) memmove: replaced in-loop memmove() with a
   post-loop O(N) compaction pass using a write index.

v6:
 - Stripped NFS mode ACEs from sd->aces[] via memmove() in the loop.

v5:
 - Skipped NFS mode ACE in parse_dacl() but left it in sd.

v4:
 - Squashed into one patch, guarded the fallback to create path only.

v3:
 - Masked mode to 0777 instead of returning -EOPNOTSUPP.

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), allowing any authenticated SMB2 client to inject
SUID/SGID/sticky bits on newly created files via the SD_BUFFER
create context, even without negotiating POSIX extensions.

Tested on kernel.org ksmbd-for-next (commit 14be9d75aaad):
 - Without patch: SUID bits applied via SD_BUFFER (vulnerable)
 - With patch: NFS mode ACEs stripped, Windows ACEs processed normally

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++++---
 fs/smb/server/smbacl.c  | 37 ++++++++++++++++++++++++++-----------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 32 insertions(+), 15 deletions(-)

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.53.0
