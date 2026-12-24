Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798077801;
	b=4t6RW8gvk6X/dukYLlkkxsqlUYePhMxfo+2OiuMWuXUdy3P3ujs70nw/rgcDN6dYiKwk
	 /JGeyBuKWZMMh0cqkZT49PuU7NkXpc7zF8AJ67bnNHyvdq1Gj0ffAvgvWzkE84dhAxkGm
	 8GdxCJd2STprUXX76nSoDyy+crldlROpg6rORxf2Lkq5Jb9eD3NHF38cSmolRx/SYAEj/
	 3tzcensh0kMGkNQGAM14I9yKYY1tIFJuS+hrniX8ui/E8cOMaDVk6NAOEzjaTKaKSmxUm
	 7i+upWARdPicToSDRLax+NZj8CtP/fz/GJfCYbZUuDTJytMh7dkSehCifIRXIZ5LvmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798077801;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GCe7l7IpCdXjzh7JkU1m+b5nYzn2vCk33yEqa6eo4oA=;
	b=AdAwxiBB+5aNuzkqQnBVTGpsQNTVW/WUj85JQvrKw6TK00FH20AKzqvi3wnj9nz0Pk3T
	 9/BTwpMFtPaWOhXEtkyxkdwD3uMEBAX9HxbeojALhFPw+IluDHBLwBXkGExYiv4iV287O
	 whW5oCQSaStQgsPkasEwsVBlrerhR7Gx1j+D7ZwSH466iTdv7Ahk5+ns2uaCQS7jaqAdS
	 1rvawBXBf2/DBFupc8f6DLxejmypiwDij5MRsmurMJv3OXVlhWoMbger2XqyoTeIXsEvN
	 NFDvr086TfQHgMdgW0/cHM3kHF64VRWkCGZkiClspWBF+U5MpQ+mMqndTer1jK13HOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A52MCUXP;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC62C606A31F
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 02:03:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC62C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A52MCUXP
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f7470ce351so23806885ad.1
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 18:03:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798077800; x=1798682600; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCe7l7IpCdXjzh7JkU1m+b5nYzn2vCk33yEqa6eo4oA=;
        b=A52MCUXPOAOKWpWsMvrcVP/zU4RbaCUGERnsmIdg2ObGFi0rwoG0A9n2d+sjCEzTGO
         cyrqEC/nendd93ji2w8LP+3C75xjjA07yQRIin/Q3WLpJjMwMMvaMYiNhAFHOSePJ+FB
         qfcmbWJ4Dj5U7OP4uh2heqE5pPPRDvS+StAPQwxIqjctsKCTwTuMZJZtxS1sIFuKt+O5
         Ea0D8JMMXrebsnz31Uy+GPhNosdrIMenWP22AALnYbKueBk/MWnSoOKj71lYBWOWXvEW
         auxsgitZhMX9ozkTqd1yeRPEIBcpNqtsnclusnLoVU/DsjpBBjO7RB/jvQ7N2lSZTKR0
         vXRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798077800; x=1798682600;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GCe7l7IpCdXjzh7JkU1m+b5nYzn2vCk33yEqa6eo4oA=;
        b=WNTDrqSebIiz5E97ZW9aIh5Q+M2Gouwkwej97XbRXa9MFlb1hhZc8v0ASeB6RO+u7e
         xNJQnCnYb5J5SHznFWEHmglISA8seH54t2kv9/rJC0z74YFKZqUPliuHaNmFBmNf5zPs
         9aCe2VA7Cj280/R0OLdtpIEGF2RADxvg7mNan1QrXB4KJNez7LDJnUCacGXX8KJeQFbY
         5uRkDtS1xjw/WP4LLuXapM4ztlhG3xPfRhqyulLiSPabwJEwO+b/TlWvM0T691Cu+pVj
         OsZrKPKStmLBtSnc6IAGEFWWbfqy/oVLFVYzGTesQWrMj7XqQFWcWg7EAuTTTgeD4Q8q
         bj0g==
X-Forwarded-Encrypted: i=1; AL+hErF7Tce1npPaT2FZw5RfE6cAXu71NOgX0bXfYoG9MjYJBBJAR8xCDr9Jux9EPvrqzebEB3iP1gKMipy2@vger.kernel.org
X-Gm-Message-State: AB4q+uH/2fsl/RnnZRcU/R1Bk96dRtxIZ4weDDMJsS/CGVltpzqwMf6d
	StG68FueAkfajZBvGGEQ1ozrhyeuubEWV/hvNiZS0LJ693qWpmGeBGkex2pVHF6q
X-Gm-Gg: AZFdTZcULfwB/YO+lIlcBSNItX6SEAalZvE6MITVS8U5Kw0WhWJrWMpXG6WNh3LZICe
	8mQLDHq9Ab5Zy15kvTaC+cp5yo8Ltwr1shhsmuY0S8DjUB+533H1Ovlz1ugJnbzWnoNn91Jj9xK
	Hqx9HUiG2XEJx36e508c6/l27s14UHEwcFJQKWU/ylrxNadVTPyp6wcpEUgwIaFAcbVJiOLZH7k
	rVZbIbohDAztZKc+cCgIRm0fFZs0+GMRETgkvjdCL4edqNBungITmZ2P7QmvFZHYQdaplohcUgC
	oem+3pTqqhDvYHdQZOw7Eab4RlsyrDFZxv/xBNonrVpZUI7dlPzRPd9Y6KEbqVRNiUmDVx5LZB2
	LFYrGz+P/+QrGwST+rp8T5wsAOHk9pzflDWsS46ZSDs7OjhnEN7CcU1TCD2qwzdczE7vtGdR2fM
	UQKSCHXUSeXSbl4JVkcUa2t5AL/L+Jjtz5xV/9gcou7TIqtfRbSTwxETPafZDeTW6kiehebwuom
	YICgrre0x3GUGm5mCIXv8Ckwn8Bt+cJC1/WTefdsdE096e0Cz34iT0nJBJDrMdXWAiNAcNy73Zz
	PgLdH2qCQpgPRoBtdbBPbQoTsOGoyK9EWwkVy7xBuM/jVNR6njYd4ihajdbP7tkAYOrUDOBZnNX
	4CHfWrndq1kQ99kuVcMHr1JhyVbjthyeCCzDbOwDZKrPHjjcLBU5QSIQ=
X-Received: by 2002:a17:902:f686:b0:2f7:2a74:5f65 with SMTP id d9443c01a7336-2f77233aff6mr66298935ad.22.1798077799928;
        Wed, 23 Dec 2026 18:03:19 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e666d6sm73605945ad.56.2026.12.23.18.03.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 18:03:19 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	stable@vger.kernel.org,
	sid753855@gmail.com
Subject: [PATCH v13 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Thu, 24 Dec 2026 11:03:08 +0900
Message-ID: <20261224020309.500-1-sid753855@gmail.com>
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

v13:
 - Replaced the early -ENOENT return (which dropped owner, group,
   and DACL_PROTECTED) with a conditional skip of
   ksmbd_vfs_remove_acl_xattrs().  notify_change() now always runs
   so owner/group changes are preserved.  smb2_create_sd_buffer()
   returns 0, keeping the existing behavior for SDs without
   DACL_PRESENT (Sashiko).

v12:
 - When stripping removes every NFS mode ACE on a CREATE
   (type_check && dacl == KSMBD_ACL_ABSENT), return -ENOENT
   before ksmbd_vfs_remove_acl_xattrs() so inherited POSIX ACLs
   are preserved (Namjae, Sashiko).

v11:
 - Restored smb2pdu.c and smbacl.h changes missing from v10.
 - Fixed Fixes trailer: cb19d0ef4513, not 818336c6eff7.
 - When stripping removes all NFS mode ACEs, mark the DACL absent
   instead of returning -ENOENT from parse_dacl().

v9:
 - Replaced posix_open parameter with strip_nfs_mode, set only when
   type_check && !posix_open (Namjae).

v8:
 - Reverted to the original ACE-matching criteria
   (ACCESS_ALLOWED + num_subauth == 3).

v3-v7:
 - Iterative fixes for edge cases in parse_dacl() and
   set_info_sec().

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD.

Hyeonwoo So (1):
  ksmbd: strip NFS mode ACEs from non-POSIX SDs to block SUID injection

 fs/smb/server/smb2pdu.c |  7 ++---
 fs/smb/server/smbacl.c  | 64 +++++++++++++++++++++++++++++++++--------
 fs/smb/server/smbacl.h  |  3 +-
 3 files changed, 59 insertions(+), 15 deletions(-)

--
2.53.0
