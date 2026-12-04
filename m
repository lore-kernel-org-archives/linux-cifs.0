Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397274;
	b=RKZ/6UuQCSi4/n9UK0pf2fLccDHsQN0QJI8CNEQDB2oYDwR90Te0z2WoJKKTyhWkl7TM
	 MZBFYBpcNr+NfLRx0N+0/udKE6UdmkZ6M706oGujTHMEkh3mBQmJUMP9SQqufSx++pRun
	 K4r4yDZNaZWnCkgfAwaGmcUtA0wJG/tH5WRXM4bvILttNlP3iXwrO+mAZ/hjU1ogyVxte
	 +KiPwaqGGd58VmAnfYNhc2EBQmx7VxvV0eq6FLpVEvKQoFStbKA3Y1ZVIzWGXYb9EkS9x
	 p6/VHDSeGztl3yIbRWW4WrErym3EaoupMVul++E+fQH9s3ye6oiZLmKrRrShP7karBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kG6oqlCMXPWT0U+k0i1XCPGxJl28DvddsWZBmB+/904=;
	b=3baWwyy3ZHtXkbI9XNlzTKp/+3B5IfzvGF/9zR6PQCw4kxNseiJahXi2ohXJUkwASLwu
	 ZpPDS7KOgflnnbYQ3Rl9CIPn6zA0I7im9GLE8PgHXdYQ2dZh9DSRm5+sdAkV9z/K/mrCH
	 5L/3RBblKYqDZJMzhzIz/bCaXaBTeveHiAZcxXt0pYiBViLdJIEP7pe6apI9EkP68KWS9
	 OjkGg/9GLim07m1paU/Owlf+FCk7fmRdnPZ1OkPj0jpL0Lu9DRhIYdEgQACFJzlE/dTP7
	 FE7ePB9zoP6V3+FdqwPE8BomZFyYbJuku24OfxPjKSOIgbmewQrtyHvWUv/hxUmdLgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=gJJj6dn7;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13F34606A32C
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 15:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13F34606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=gJJj6dn7
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cded3aee68bso608827a12.0
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 07:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796397272; x=1797002072; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kG6oqlCMXPWT0U+k0i1XCPGxJl28DvddsWZBmB+/904=;
        b=gJJj6dn7LamyQXTWUda0yOk+r4Y6qq51CQ0jbm3yPMUxoTaNAwYp2vI2hMn0qwIUVt
         mlqWxxwHl4FbE+1eN1DH2xJW8k9GOk+e3CyUHn5aUG9XG3Ra6VDiGGXqcqoCKYHvAf2J
         qDC7PyBPRgq3SncfU3uoggkfYvpUIk5YUipwE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397272; x=1797002072;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kG6oqlCMXPWT0U+k0i1XCPGxJl28DvddsWZBmB+/904=;
        b=KVE0OqKlsjpHiokSlFk8yC/juQox9CNxvvx8+kms73L4C+D2fCdm8INIP5kHWTVAfD
         iLb1RkeEaCBwpwyM4SIRwhNPgKN6n4DiJd3664fKL8nj1ANIfzfi8NccubfiGLSpUJtT
         psUnobMZehYts10KPEBZS9vp7QCJ/P/IbZB0wbropn6iDExh8Ymb/+dlYBlPtHUlVxrG
         xZdSoYCufq7wl/AHvNSfgXnRoH9VNMDbKzdPWEmuRGM/ObSdVX2J2/TgVND7BgYuTIxL
         EU+o1FK9wHjv1MALEQ9r5Bs5Mr8fwub+c9bPVfhcKQpjgzc3y2UV9JTlXRwNvB57wTsu
         pIig==
X-Forwarded-Encrypted: i=1; AL+hErHUFhIjjLsAUNaJxLVGl+7GBGJiiB3lNB7sJY8CFMxpFt4dCZaHOC16i1TZe4vzN8yDA31fqzynUee2@vger.kernel.org
X-Gm-Message-State: AB4q+uFscR5k/b8Gccj6Ilqg3SPK40mNPPE/43zPAxbkCnpD7kUkigkL
	bQmJ9+07oy9GjDRi0CclDyZq5YbIXaKnnbLZWtnCwDmFdGUMVVLX2y5EfKmir/qJPlE=
X-Gm-Gg: AZFdTZc6uvkp/L2ysceDJKqA+ybUjfMWbUyGM7ji7nKdj5c/I4Q5xK+rK5vCBdx4sRA
	PmsnxWUfDASXfPcWQ1Lq1QfF97PVphNeTAoDR4KM8P5M+VsYSzSdw5eoW1HsxAGA452dCJMdOGg
	3iBXnJ34MPfmherIIGPdFHt5MIVZqw4rgNmCurP6HklvldZmyl0Ymym4kAcLa1KSNidTu+4UcHz
	obQbLs1PC4YmbTkqP4teAHzjuDtBNRvjYP6Ixmwaz2f5zVukSoNnF0BxS9OwcKjTp2HqHYX4Iv4
	WfgNWAaAbVc5YLqzIddM27847hIZWIhSibECDJNPIviCk3NK6WvKzEum1LMz5jydZ4UMG9uFDw2
	UAuPFih1xBVljBxyIiySkPjQr705/2ehRhQoiObtEnWo46duEvuHxxeEDuCWumkVjtyqkDY40jc
	sPTvwb3DtLYcisqCV2jnvcuuRxA3y49zgfrZt6WQvtmCydyFSYJZ3J2y74eU/krgmFR9+oijZwx
	fOfHZDIvQjLdg3nUYnToJG801GCTMbLLVHF2zO2afiYn6hq2dyfCFQLl36/1MiCWxiHtqOJHwpX
	tCXqWnkDb7eqza0VqdHslJS8xiqhFsJXUgcfkjAba9VyYGk599W+Rl5TR8e4M6aoKheCp24BECd
	uayNHcVME4FBPFgHHIEzuQhjB6BkOtdpD3UrjoIMbssBnEVz/aPsWK5gewgqGKvKjMQ==
X-Received: by 2002:a17:902:ea10:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f1ba05958dmr16084505ad.2.1796397272248;
        Fri, 04 Dec 2026 07:14:32 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7964777sm14151285ad.67.2026.12.04.07.14.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:14:31 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [BUG] ksmbd: slab-out-of-bounds read in ksmbd_compare_user() on session re-authentication
Date: Fri,  4 Dec 2026 20:44:26 +0530
Message-Id: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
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

Hi,

ksmbd_compare_user() compares two users' passkeys over the length of
the first one only:

  fs/smb/server/mgmt/user_config.c:108
      if (memcmp(u1->passkey, u2->passkey, u1->passkey_sz))

Each passkey is allocated by ksmbd_alloc_user() at the hash_sz of its
own login response from the user-space daemon:

  fs/smb/server/mgmt/user_config.c:59
      user->passkey_sz = resp->hash_sz;
      user->passkey = kmalloc(resp->hash_sz, KSMBD_DEFAULT_GFP);

so nothing makes u2's passkey as long as u1's.  ntlm_authenticate()
calls it when a client re-authenticates a session, with u1 the
session's user and u2 the user just logged in for this request
(fs/smb/server/smb2pdu.c:2344; the expired-session branch at 2355 makes
the same call).  When the second login response carried a shorter
hash, memcmp() reads past the end of the new passkey:

  BUG: KASAN: slab-out-of-bounds in memcmp+0x51/0xd0 lib/string.c:665
  Read of size 8 at addr ffff888040fc1dc0 by task kworker/2:2/3253
  Workqueue: ksmbd-io handle_ksmbd_work
   memcmp+0x51/0xd0 lib/string.c:665
   bcmp+0x36/0x60 lib/string.c:697
   ksmbd_compare_user+0x97/0xd0 fs/smb/server/mgmt/user_config.c:108
   ntlm_authenticate+0x37e/0x9a0 fs/smb/server/smb2pdu.c:2344
   smb2_sess_setup+0x155e/0x1730 fs/smb/server/smb2pdu.c:2774
   __process_request+0x28f/0x4e0 fs/smb/server/server.c:163
   __handle_ksmbd_work+0x440/0xbc0 fs/smb/server/server.c:296
   handle_ksmbd_work+0x5f/0xa0 fs/smb/server/server.c:387

  Allocated by task 3253:
   __kmalloc_noprof+0x2ba/0x620 mm/slub.c:5562
   ksmbd_alloc_user+0x13b/0x360 fs/smb/server/mgmt/user_config.c:60
   ksmbd_login_user+0xb2/0x100 fs/smb/server/mgmt/user_config.c:28
   session_user+0x1ba/0x240 fs/smb/server/smb2pdu.c:2294
   ntlm_authenticate+0x212/0x9a0 fs/smb/server/smb2pdu.c:2328

  The buggy address belongs to the object at ffff888040fc1dc0
   which belongs to the cache kmalloc-8 of size 8
  The buggy address is located 0 bytes inside of
   allocated 1-byte region [ffff888040fc1dc0, ffff888040fc1dc1)

How it is reached.  The reproducer registers itself as the ksmbd
daemon over the ksmbd generic netlink family (KSMBD_EVENT_STARTING_UP),
then connects to the server over TCP as an SMB 3.1.1 client and does
an NTLMSSP session setup as user "u" twice on the same SessionId.  Its
daemon answers the two LOGIN_REQUESTs for "u" with hash_sz 18 and then
1, with KSMBD_USER_FLAG_GUEST_ACCOUNT set so the NTLMv2 check is
skipped and the first setup leaves the session valid.  The second
setup then compares the session's 18-byte passkey with the new 1-byte
one.  It has reproduced every time we ran it: five runs on two
kernels, one of them unprivileged (below).

Impact - who can trigger it:

  - The two lengths come from the daemon's login responses; an SMB
    client controls only the account name and the NTLMSSP blobs.  So
    the trigger is a daemon that reports a different hash size for the
    same account on a later login.  We have not found a way to make
    ksmbd.mountd do that from the network, but we have not audited
    ksmbd-tools either.  This is the trust boundary of 7405d0ba2943
    ("ksmbd: fix slab-out-of-bounds read in ksmbd_alloc_user()"),
    which bounds hash_sz from above; nothing bounds it from below
    against the session's earlier login.

  - With CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN=y, the default,
    handle_startup_event() and handle_generic_event() require
    CAP_NET_ADMIN, checked by netlink_capable() against the initial
    user namespace.  An unprivileged user cannot register as the
    daemon or send it a login response, from a user namespace either,
    so on a default build this needs root (or a compromised or buggy
    daemon).

  - With that option disabled, neither handler checks anything.  We
    ran the same reproducer as uid 65534 with every capability dropped
    (CapEff and CapBnd 0), on a 7.4.0-rc5 build with the option off
    and no daemon running: it registered as the daemon and triggered
    the same KASAN report.  So on such a build any local user can
    trigger it while ksmbd.mountd is not running.  While it is
    running, handle_startup_event() refuses a second daemon, but
    handle_generic_event() matches a response to its request only by
    type and by a handle from an IDA, not by sender, so a forged
    LOGIN_RESPONSE from another process would be accepted as well; we
    have not tried that.

  - What the read does: it reads up to passkey_sz bytes from a
    shorter allocation, here 17 bytes past a 1-byte kmalloc-8 object.
    Nothing read is returned to the client; the bytes only decide
    whether the re-authentication is accepted or fails with
    -EKEYREJECTED.

Seen on 7.4.0-rc5 and REPRODUCED ON ksmbd-for-next (d70570cf8003,
2026-12-04) with KASAN.  On 7.4-rc5 the read came from the
valid-session call (smb2pdu.c:2344 there); on ksmbd-for-next the same
program reached it through the expired-session call, smb2pdu.c:2402:

  BUG: KASAN: slab-out-of-bounds in memcmp+0x8b/0xb0
  Read of size 8 at addr ffff88805834a120 by task kworker/1:0/26
   memcmp+0x8b/0xb0 lib/string.c:665
   ksmbd_compare_user+0x82/0xb0 fs/smb/server/mgmt/user_config.c:108
   smb2_sess_setup+0x222d/0x3610 fs/smb/server/smb2pdu.c:2402

ksmbd_compare_user() and both calls are the same in mainline
(007722b8211f, 2026-12-03).  The comparison has been this way since it
was added in a58b45a4dbfd ("ksmbd: set RSS capable in
FSCTL_QUERY_NETWORK_INTERFACE_INFO"), so v5.17 and later.

A patch follows in reply to this mail.  Users whose passkeys differ in
length are not the same user, so it compares the lengths before the
bytes.  On ksmbd-for-next, same config and image before and after,
only that change between the two builds:

  without the patch   KASAN slab-out-of-bounds read, as above
  with the patch      the same program runs to the end and the
                      re-authentication is rejected (STATUS_ACCESS_DENIED,
                      as before), no report, twice

This was found by AI-driven fuzzing built on top of syzkaller; its
analysis was then checked by hand against the code and every claim
above was reproduced.  The reproducer is fuzzer-generated, runs the
daemon and the client in one program over loopback, and we are happy
to send it on request.

Kapil Vaswani
Piyus Kedia
