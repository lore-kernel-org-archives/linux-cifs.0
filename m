Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946800;
	b=L8wdhARprMHncWXsFQnZs4HzKWFf4Z/6cwNQiJ7lS+vCvGq2xNxBCBkdfHj6Mb1i4PEM
	 Fd+Ql2jEUCKkr4OLTQw5MjPcIekMz/XeVBuTM3iEb+LxKhAT1yHhyv2JqOjZ08R7Ke3/n
	 yU2YurEA2vql9zs8d7TV6cDSC4RDGWHmJLTBrx3CemYbKD4QDAKkPKGYRDCh7JMQkjgWw
	 uaZDmOalFYD0MfqGhgBvHQLa5T29nFsA5qHDFwjJnj8HRbeMKGsLAbE7e82KXnk6zUT0D
	 0VzzOYilDjoCIl663ObgtBESDPYV6ltDagurjyW51kgjj5s5nGOz0W0NWBxGzD+674w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KoTSDcWeHV3W2/3thF+FOgZD3W6t0gu8t829iwfP0uk=;
	b=PgSM/Rsf/ZDQXHAc9y62ep0vctSR0cY5WuMKAKXv6Z8aYMr1ooSQKTm8fhdHvL94VQEl
	 HG7iqSsKWD3pSoqSMQbz/7ZdoIyk9p02Kj2yQoWa0YnZZ+ZIIrotPImk4OPY84kE+TqZz
	 hiN0l2MHw2U61Vj17uZNStPQ+H0ev06VgykAeTfso4H6VZCFueZUWlz8ll1tfACG/yy2k
	 OMxUKLv/q+OAZ1MyzygrNEvCS99LZcstw61lPujsJx1GF0HxPiJDbDLMlB2TsGHTLxdSQ
	 Juk2wH0gmD0GCfQ+1LA6QqMjp+ADgvObvYmxG5M4K1Mj4FfFkXxTtNHSs5C9Uzp50Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SO78KsKb;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CB2606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 13:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CB2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SO78KsKb
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1b324c772so434558a12.2
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 05:40:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797946799; x=1798551599; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KoTSDcWeHV3W2/3thF+FOgZD3W6t0gu8t829iwfP0uk=;
        b=SO78KsKbLCx4WREbIEO4UzNe6eG2Z9AzYAX5a1sRDZkugpS4FnTnTuHr466ImKmfGn
         yMGCuChIoKOWb/Lgdzz6rsk1ppCE0Y+i6N0NyY6GKXPDyfWna8I3Pdv8tVdBE3QeIZ/1
         kTvzM8XBG0szPxIvcX7Aq2DivQyttMqpZ30zHQoOjuBg+Jkfy/MwNz7CL6KC3RL1o5wg
         /aTgECOi0LTefW+cKgJG5l3gPuG4j+aU8TaGrBEFVT2U4WFv+BzwQTkjZuqn5mrLAWLT
         I/xDiN1Xsi+0NR6p7iEWxN/ZH9ttc42+HjEL1HDOTnqQEFquGAmFmI6M/te+EiC3admA
         mYfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946799; x=1798551599;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KoTSDcWeHV3W2/3thF+FOgZD3W6t0gu8t829iwfP0uk=;
        b=dPt4jpt1SdF4l/le7qI68PdiFfQi7v6Is6sajTClIFtNxKiVip3w0M2ztCsBE9/1j2
         acv2IFEDUUluAuGWU2Cfn0CwzmuEF5R4xQl2Vhmp9Cn37gA1wMnDv2xQeWS0IFiBwm6E
         wU2/dlFXmhlHJmq47T2BPBzIlH6U+ZrzDq0quED9ttGmawuvRf4McYQ108GEE+GH72DC
         9E9KXpWT6DjfscAvXIT50apM41TfCdgJtwzrLEstH7MiJvmXvVtHxmHlEP5C22o/QfvP
         RTyPz8tbzNoDFHtBDj6vk9fcUP/8iiLbPlIk3qxnedJdMtjsimId04+M9DOVNnUCL7Dy
         LMEA==
X-Forwarded-Encrypted: i=1; AL+hErEZgSbhLttd4D6bk3IS/PR5XJYz3D8O/QJX/fTuru9Guhwop7BzY++0Vfr8Cub0+zB+hk9F+P2M7KUL@vger.kernel.org
X-Gm-Message-State: AB4q+uGuYECV47145C3R5rqpdwF9eTKZuU0uai08122NgbOJsl2E+lYD
	HTrw85rHj9CNf/fZ8MfXLzSTTo6qipQNOLkBiNS+fqRX6vTiwyFgXbZtn20kEDcWg7k=
X-Gm-Gg: AZFdTZcl5dEFekI7nSTGt0MNE23mKLx+91ZN4mYFIZN45eW7xJEIDQxvREc0H3dvDdI
	qavygpGfdysC/Lgancj+uC/Ct/FaVVQ3yfAnIdCBEN5ZppdElKjzSoOknQ06ceCFPYj9lPj4GPf
	dX9rvU2Ro/lXsIW5yxeNNpiKZeydyiANfM+b00jb7Nj0rkQwq2KHc7NTQQtP/G5/TOsFYusWeyX
	Sck99Fgi3sbljgdI48nDaWp3s+9ZwQEAhTXnP6nq2s3yxF2tbeVSjMHg3qvt1PMjWMSSWyObbfR
	+lJyzpNmvoBt9PP71Jp15U59ib0OoPqQDCf1cG15Bw0DmhfcftFU7pApOLkK4kL2mGAzN1xJXs2
	hzXbO10UewWNgtBVUz9XfjBw74wXZT8KbZY3gCCnzvfi/dqFvQJbHIfGGgfKG0YEk+FkDeu+ceK
	N/dahtg1u5s569UWT8926w8bTYBA4CD/Rt1sObeLFYVvzYpGKf5iFKgAadnUiEGUT718GfWkIFC
	QeaacNFSB+zH7vsdgeeho+OitOfG6RXfzctroapA0COfePphLGxos4NdVL8ue0QkNoDrQ3BsXFh
	Yn8GEXmYVlqYeAzaJzVlWyo7oqSvIY5X2dXOcCj1RkZkpwo6Oqzj2PgQ4F733zXLaZz33fRwULF
	XobGU2rwZUCmLnAq3s2UmcIUaDVTJ8KZcxN3o+AO0wx2z1C/Kbu6l/4s=
X-Received: by 2002:a17:90b:1fc7:b0:3bb:8c11:c7ad with SMTP id 98e67ed59e1d1-3bbbbbcb534mr1832951a91.63.1797946799337;
        Tue, 22 Dec 2026 05:39:59 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce434e9e5ecsm4907118a12.26.2026.12.22.05.39.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:39:59 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v9 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 22:39:35 +0900
Message-ID: <20261222133936.487-1-sid753855@gmail.com>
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

v9:
 - Replaced posix_open parameter in parse_dacl() with a dedicated
   strip_nfs_mode flag, set only when type_check && !posix_open,
   so stripping is limited to non-POSIX CREATE and does not affect
   the SET_INFO path.  (Namjae Jeon)
 - When stripping removes all ACEs, return -ENOENT instead of setting
   sd->dacl = KSMBD_ACL_ABSENT, so smb2_open() takes the usual
   inheritance path.  (Namjae Jeon)
 - On non-POSIX CREATE, the !posix_open + type_check path now clears
   cf_posix_mode so that cf_acls/cf_dacls from subsequent Windows
   ACEs are not installed when DACL_SECINFO was not requested.
   (Namjae Jeon)

v8:
 - Reverted to the original ACE-matching criteria
   (ACCESS_ALLOWED + num_subauth == 3).  v7 widened the match to
   any ACE type and num_subauth >= 3, which broke modefromsid
   compatibility.

v7:
 - Widen strip to match any ACE type, not only ACCESS_ALLOWED.
   (Reverted in v8.)

v6:
 - Strip NFS mode ACEs from sd->aces[] before ksmbd_sd_encode()
   so they are not persisted in security.NTACL on non-POSIX creates.
 - Thread posix_open into parse_dacl() and parse_sec_desc().

v5:
 - Ignore NFS mode ACE in parse_dacl() when !posix_open instead of
   masking in set_info_sec().  This avoids the early return that
   skipped all subsequent Windows ACEs.

v4:
 - Squash both patches into one; mask SUID/SGID bits in
   set_info_sec() when !posix_open instead of returning -EOPNOTSUPP.

v3:
 - On non-POSIX creates with NFS mode ACEs, clear cf_posix_mode and
   continue instead of returning -EOPNOTSUPP (which left orphaned
   files).

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), allowing any authenticated SMB2 client to inject
SUID/SGID/sticky bits on newly created files via the SD_BUFFER
create context, even without negotiating POSIX extensions.

Tested on kernel.org ksmbd-for-next (commit 14be9d75aaad):
 - Without POSIX extensions: SUID bits applied (vulnerable)
 - With patch: SUID bits rejected for non-POSIX sessions

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 57 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 ++-
 3 files changed, 53 insertions(+), 14 deletions(-)

-- 
2.53.0

