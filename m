Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075140;
	b=5JmV005zoOmVYZpzOrcMojCh+Mf1kW4rq6in0TZr2QZFnon72/hwLyvRIrY84odb4QFS
	 dj+gB7RL+u7ry+MHfKV26CukSekHwGhzlR/0iZuiwOWoB364jkEV/5yLUmb/tx/G94oeu
	 yd94HK8NwLVlmQEIhIiwqprYunM8hSKzarziSAbWpeef5bLwz/M7X1gaEB1aQUIFBwkzP
	 N8fWTZqU0FTWufijT5eN+ICpyMYd41IPgjmYCUS9BuUP1PAgVBEtbv/GIeuqjICmxKONn
	 oZ7TxaYRS2d7rv9AcGxQOADwrnrDwnvyqIzqsuyHMMfgVNoPIQGC1aRvw+6/RCu1MFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O7DcrPAeLczSLuADViPvnJosu5a4V16k/lPFCq1N2Jg=;
	b=PIp5vsa+md/Qaxvg2ABeApG+zUs5S+nI+hqzO4Z1uwtuNoqgKePtwuiWWI1YHUBcJhv1
	 2aFfNGbrjGXgN1HTBMJV4QVf0En+IcNQ8p8lwPIiq9GZBYuWPxTKkStDDZWuBYr0ewvMC
	 GkLNoBaKzTcuce3SXURBz4F5UuMRzoQTKAM2tMgLcvLlCaUVFxDwTQdNx7wSscJygptEr
	 v6OiytxpCDpN1e3I/kURMDO9EguNs1cv38f+idWOWS5drEjGpdxu5vHjB/RPjommwdI3b
	 zZf6iK8s2wQ1ub8I3HTGbShXnmuO2oW78y7880HYEf/g80p33ZJShDee+mmu5Doij5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FkIRv05C;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 892A0606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 24 Dec 2026 01:18:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 892A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=FkIRv05C
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1a2761c69fbso4272922c88.0
        for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 17:18:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798075138; x=1798679938; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=O7DcrPAeLczSLuADViPvnJosu5a4V16k/lPFCq1N2Jg=;
        b=FkIRv05CB9VlidkBPhHPljlPFHguytqXm9uqxQi7A83YJp2He/7+WXsVptdMRxukfj
         UB668X1J5lZ0Njzctcv62R+p9Fbb7siJDiGRxOC0sjos0A1tlKF9kL9fZsIrVkZqFVcC
         wo/IMKAih1eQ4FxgIF1bL2YZJR4rlLuFXsaE6eVTodsNeJJ5LrYknhT4qdMK9vmersVO
         nz83Z9pL5/aYrVoJrIMhnnJRvNYMMsxZLIReUBUsj3AEpveBpvHfsv7iqi+aj2Zi2xo9
         J7xtWDlplozThAptJXZsKKJa4TwBX5JFWai3vrRi2aWd4PNSo6phF7UVZrizCQcmnBEt
         AnOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798075138; x=1798679938;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O7DcrPAeLczSLuADViPvnJosu5a4V16k/lPFCq1N2Jg=;
        b=VsT2RAQtkN1zxGmJCo1C+nf1ytH+Lz9ycVN1Z0/UgyCRqayZU8FYH/2A/dhdhYFyD7
         YigbBpi335iyWe8p1TJb48In98O/pkwvlJGlPEBkVEpuyKidJNyXKG6Mfa+gUK9JxIQ7
         ibgtILU93w3EVLPuMdcx3g3gfrEDFw7v8LPBD2mbTqfrYIFhPYCmNX0uKP7Y83Aro0+A
         P06zBhT/+LpXuWZ5gw9iWYSwmvOV/mYfpu0HFncrtfz5+a7nVb0RMAdisvLVfP3w1eBD
         X2+Tlfse9AIdm3acVdxyb56l9/dDYHxDrvhsO5N3Ru9L9RD2hAcrVa6brmmkDnzysvOv
         RM5w==
X-Forwarded-Encrypted: i=1; AL+hErFut5iRlYaxN7lcSuAuVlqORMnJr69DLHbd01krEzsqYv5bHpgEbq4I6a3WCyYHpvou2mN+Z3gK5Wh/@vger.kernel.org
X-Gm-Message-State: AB4q+uHKtjN49Z+Cc+8bnCkLQvvEU3dVCrEwF70gkWo7FjCX7HcJyDU8
	oiEB2UASVqmzjU424xxrNbedMjMC2ZaNIeL620MBWvqGEWGrPZwHdf0KiRQaDed4Ds8=
X-Gm-Gg: AZFdTZekFNnxX+WxHqdeK1H7DESFq1NBfYUFrxr9WX58SNmdRLEzB6QKsb/isfNvG/7
	Sc4ICTwZ5a0UpEs1maanEazNfxP5lw6SDuo8QdiGuhff7vaBI5rQHQ+wY5kt4dXf8czKQvTz1Eb
	4t0NL6K0r7pWciT3VIhsE/sveIGsXBkjzr2EuoGmIjqPreyZT+Jt+0wtMOiyFDnrjbodi7UOFev
	MRGiPG34L3lCyzr/yZWVKuP5XYN3r/KqB6i56nyDeWUiSyUT0BAmOBge+Y8WSy8av11ipJNXpN9
	xrkfzA5m1qY1lxro3qsCrloBicUiEwTrzQ+axCB49Qu7pAzEsK5odFGtMv0EiF6ANezmh9qJlD0
	jJqOGyYW0Okzx+ZtLN1JJ01KOlkrIfDZRXgAoF/iu8gbO1YHkINdwHPce6ekx0xlmMz9T6EykFn
	0LGRYNOQkLVPpGDHthXdKK5p9LJCNMCUzzWIUEb9K7vbs5RytEipbB3dsiOf+Lf1JIoY65yryM3
	O3tKI5nznCzcN55VCt6mVBX211jYAb2OtXQE1aQ0UXFpwWjoHdUGHzRMUD/QS1UcjgWV+uO9vUZ
	ILzlh9lLZ3CUah9aHJqRAgShkBuHCHyHRXWpwFri4VsrlOJVxfNGtl6wLsEcZaQ0jig2V4z4r3G
	ufak4dkjpltoq+V02qSbNig==
X-Received: by 2002:a05:701a:69a1:10b0:1c4:a5a9:e3c4 with SMTP id a92af1059eb24-1c9b669b77fmr6513870c88.11.1798075138416;
        Wed, 23 Dec 2026 17:18:58 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm47198514c88.0.2026.12.23.17.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 17:18:58 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Dairui Zhang <zhangdairui@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Steve French <smfrench@gmail.com>,
	Paulo Alcantara <pc@manguebit.org>,
	Sung Byeongchan <tjdqudcks0424@naver.com>,
	linux-cifs@vger.kernel.org,
	Yonghun Shin <choam2426@78researchlab.com>,
	stable@vger.kernel.org
Subject: [PATCH v2] ksmbd: reject durable handle reconnects through another share
Date: Thu, 24 Dec 2026 10:18:47 +0900
Message-ID: <20261224011847.694-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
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

A durable open that was preserved after a disconnect can be reclaimed
through a tree connect to any share that the same user can access.
smb2_check_durable_oplock() compares the reconnect name with the open
only for lease-backed handles. Batch oplock handles skip that check, as
MS-SMB2 3.3.5.9.7 specifies. ksmbd_reopen_durable_fd() then binds the
open to the new tree connect and its share.

Share policy such as "read only" is checked against the tree connect of
each request, but the access of the open was granted on the original
share. ksmbd grants an open with write access on a read-only share and
refuses the writes later. If that open is reconnected through a
writable share of the same user, writes to the file on the read-only
share succeed.

Dairui Zhang reported that a durable open is not bound to its original
share and suggested binding it; commit 783a7fc45499 ("ksmbd: fix OOB
read and cross-share confusion in ksmbd_validate_name_reconnect()")
checks the share path in the name validation, which only lease
reconnects go through. Sung Byeongchan reported that batch oplock
reconnects can rebind the open to another tree and proposed sending
them through that validation. That was turned down, because MS-SMB2
3.3.5.9.7 does not validate the name for them.

Reject a reconnect, before the oplock and lease checks, unless the tree
connect is to a share with the same name and the same path as the
share of the open. The path matters after a configuration reload that
points the share name at another directory: a batch oplock handle
opened under the old path could otherwise be reconnected through the
new share and written to, although the file is no longer inside that
share. The file name is still not checked, so batch oplock reconnects
keep the MS-SMB2 behaviour. MS-SMB2 3.3.5.9.7 does not compare the
share of the tree connect with that of the open, for lease or batch
oplock handles. A client reconnects through the share on which it
opened the file (MS-SMB2 3.2.4.4), so this only refuses reconnects
that a conforming client does not send. Samba also fails a durable
reconnect whose share path does not match.

Tested with "durable handles = yes", a read-only and a writable share,
and a raw SMB 3.0.2 client. Cross-share DHnC and DH2C reconnects now
fail with STATUS_OBJECT_NAME_NOT_FOUND and the file is unchanged. So
do reconnects after a reload that points the read-only share at
another directory and makes it writable, and the file in the old
directory is unchanged. Same-share reconnects, and writes after a
reconnect on the writable share, still work, also after a reload that
changes nothing, after ksmbd.adduser and after a restart of
ksmbd.mountd.

The issue was found and this patch was written with help from an AI
assistant.

Reported-by: Dairui Zhang <zhangdairui@gmail.com>
Link: https://lore.kernel.org/linux-cifs/20260926081335.1671600-1-zhangdairui@gmail.com/
Reported-by: Sung Byeongchan <tjdqudcks0424@naver.com>
Link: https://lore.kernel.org/linux-cifs/20261007074444.84875-1-tjdqudcks0424@naver.com/
Fixes: c8efcc786146 ("ksmbd: add support for durable handles v1/v2")
Cc: stable@vger.kernel.org # 7.3+
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Yonghun Shin <choam2426@78researchlab.com>
---
Changes in v2, after Sashiko's review of v1:
https://lore.kernel.org/linux-cifs/sashiko-outbox-285254@kernel.org/

- Also require the share path to match, so that a reconnect is refused
  when a configuration reload has pointed the share name at another
  directory. With v1, a batch oplock handle opened under the old path
  was reconnected through the new share, and its WRITE changed the
  file in the old directory.
- Comparing the share config pointers, as the review suggested, would
  break normal reconnects: ksmbd.mountd marks every share for update
  on each reload, including ksmbd.control --reload and ksmbd.adduser,
  so the share config object is replaced even when the share did not
  change. With ksmbd-tools 3.5.3 and a pointer comparison, every
  reconnect failed after a reload that changed nothing and after
  ksmbd.adduser changed the password of another user.
- A reload that makes a read-only share writable is not refused: a new
  open of the same file can then write it as well.
- v1 was sent as a reply in the bug report thread; this is a new
  thread.

v1: https://lore.kernel.org/linux-cifs/20261223015716.18278-2-choam2426@78researchlab.com/

Tests: QEMU with KASAN, ksmbd-tools 3.5.3, "durable handles = yes"
and "smb2 leases = yes", a raw SMB 3.0.2 client on the host. Each
case with DHnC (batch oplock), DH2C (batch oplock) and DH2C (lease),
3 runs each, on mainline 204d9a62039b alone, with v1, with v1 changed
to compare the pointers, and with this patch. The handle is opened on
the read-only share (made writable first for the case that makes it
read only).

- reconnect through the writable share: refused with v1, the pointer
  comparison and this patch; alone, the batch oplock reconnects wrote
  the read-only file
- reconnect through the same share with no reload, after a reload
  that changes nothing, after ksmbd.adduser and after a restart of
  ksmbd.mountd: reconnected (WRITE refused on the read-only share),
  except that the pointer comparison refused the reconnect after the
  reload and after ksmbd.adduser
- read only changed to writable and reloaded: reconnected and written
  except with the pointer comparison; a new open wrote the file too
- writable changed to read only and reloaded: reconnected and WRITE
  refused, except with the pointer comparison (refused)
- path changed to another directory, made writable and reloaded:
  alone and with v1, the batch oplock reconnects wrote the file in
  the old directory and the lease reconnect failed with
  STATUS_INVALID_PARAMETER; refused with this patch and the pointer
  comparison
- with this patch, a symlinked parent or a bind mount in the share
  path: same results; repointing the symlink acted as a path change
- cifs mounts of both shares in the guest: fine on all of them

No KASAN report or warning.

A lease-backed reconnect through another share was already refused by
the name check with STATUS_INVALID_PARAMETER; it now fails earlier
with STATUS_OBJECT_NAME_NOT_FOUND. The same holds for a lease-backed
reconnect after the share path changed.

The patch is against ksmbd-for-next (14be9d75aaad) and applies as is
to mainline 204d9a62039b, where the tests above were run. On
ksmbd-for-next with the patch, the same cases (except the symlink and
bind mount variants) gave the same results.

7.3.y has fp->share_conf (the backport of e0386cd6498b) and the share
vfs_path; the patch applies to 7.3.10 with an offset. There it refused
the same reconnects as on mainline. On 7.3.10, some same-share
reconnects that should succeed also failed with
STATUS_OBJECT_NAME_NOT_FOUND, with and without the patch. I ran the
sequence twice on each kernel, and the two runs failed at nearly the
same points (27 of 120 reconnects without the patch, 15 of 108 with
it). In a third run without the patch, with ksmbd debug messages on,
20 of 60 failed, partly at other points, each with "Failed to get
durable handle state" (ksmbd_lookup_durable_fd() returned no handle);
I have not looked further. Mainline and ksmbd-for-next showed no such
failures.

Kernels without fp->share_conf cannot take this as is: a disconnected
fp has no tcon there, so a backport would first have to record the
share of the open in the fp.

 fs/smb/server/oplock.c | 20 +++++++++++++++++++-
 1 file changed, 19 insertions(+), 1 deletion(-)

diff --git a/fs/smb/server/oplock.c b/fs/smb/server/oplock.c
index d66baf0a8..b6816e3f3 100644
--- a/fs/smb/server/oplock.c
+++ b/fs/smb/server/oplock.c
@@ -2755,9 +2755,27 @@ int smb2_check_durable_oplock(struct ksmbd_conn *conn,
 			      struct ksmbd_user *user,
 			      char *name)
 {
-	struct oplock_info *opinfo = opinfo_get(fp);
+	struct oplock_info *opinfo;
+	bool same_share;
 	int ret = 0;
 
+	/*
+	 * The preserved open keeps the access it was granted under the
+	 * policy of its own share.  Do not let it be reattached to a tree
+	 * connect of another share, whose policy (e.g. read only) differs,
+	 * nor to a share of the same name that a configuration reload has
+	 * pointed at another directory.
+	 */
+	spin_lock(&fp->f_lock);
+	same_share = !strcmp(fp->share_conf->name, share->name) &&
+		     path_equal(&fp->share_conf->vfs_path, &share->vfs_path);
+	spin_unlock(&fp->f_lock);
+	if (!same_share) {
+		ksmbd_debug(SMB, "Durable handle reconnect failed: share mismatch\n");
+		return -EBADF;
+	}
+
+	opinfo = opinfo_get(fp);
 	if (!opinfo)
 		return 0;
 

base-commit: 14be9d75aaada119c6bf73595816040417a742dc
-- 
2.47.3

