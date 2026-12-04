Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397292;
	b=B2otsMlnnNkV097Ib+fn+DD8VT4CEu4sh6Bo4J29sh3LhtikOOhk8y9d5YHlMFjGLPED
	 J0GfznWVBZVXs//OGCDFs0czT5dGDIj0u518U42QVqPsUCxcnOiYtxvhG8MTLvB9H++kM
	 lR7ySGE0++A035gphCwdpqD/qYS77pZesTF+VLabNL6PCWUJKxGmmn588L0odifuCyNBE
	 L4tYT7b+DtEKh5CIzEpSqxSr9f4bxDgp8Bo07CDpHem1Q2jpAbmO2aIZurWvpf4emkGgV
	 YEj9bvpE+Bq1VOgHChbu68Kk/dIVcX73qQygnUfS27TAiBH3KbmoN4CbqK79ZBZ5rKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kG6oqlCMXPWT0U+k0i1XCPGxJl28DvddsWZBmB+/904=;
	b=AkB/bUWZ7Mw0547XiU1Pk3OZCKdgLZFLhp3FK8ZNM/mlZQxpIhD2yxriVFA8513ZcSu2
	 OtwDEp3wE1ikJrA2iFQrFXx1oSdVcu49mLavULuQ7E077li30MJKZR2KIT/OpzyvHpwb7
	 HO29I6bh5OaAAaQSUpCrHVStwae0OB4Q/HAnY3d27Ny2z2O0amZTeOvApUkZOjyFoO5pt
	 i/7sttDei73NuuFwDbrMf/s+RJgiRkB+fzYHrsRsDqLRMhrLYCGJjsU+vMsZFlJtDHTWg
	 5pJT3TNQwn6EqC2CDIYNOw12+oua4LAQ30eVeUU16WrXYEs+wtpuCh2oqZ+M0TZomjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=flhmtzpz;
	arc=none smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C647606A32D
	for <linux-cifs@vger.kernel.org>; Fri,  4 Dec 2026 15:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C647606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=flhmtzpz
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f0634667aaso12725915ad.0
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 07:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796397291; x=1797002091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kG6oqlCMXPWT0U+k0i1XCPGxJl28DvddsWZBmB+/904=;
        b=flhmtzpzJrsySQliBnWJcJWciwOWij5ekovTzeFrBm8grT3mZ5WO4lE9r4qpKtK/Jx
         LLhEG+6e9MTVgJYj+VecYN7/VWGO5Vu0jkCKQ/PvWmekoA8J9JdVvly0Bha8hBKgfo84
         RATSWoEXsH6KWSC6TviLTwMQv9K1z0Pk7IHH0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796397291; x=1797002091;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kG6oqlCMXPWT0U+k0i1XCPGxJl28DvddsWZBmB+/904=;
        b=N0ASrBRliL9WRKK/oKvY2KF2R+Ysz+bvyr42QqjBpni1ZD1sn6OK9z4phNBh8HQlAF
         iHX5UzCkCzDo4IMCjNoQQBtC7MXym5angzX199hKUFoNEb3Ppkw49ZQwBdjtAitA+n0T
         DSt9TfiZWffLH4fFIy7VvT/M30lAFYzbf4T2+IYhrG1EHVtVJMtgqVWSI2cvKjXbPb19
         9PIvThvDoPWJpyPhLMeTIbctDbIchxGhsazMQvP4oF2sFUr43+TK/opQhaUdus2Z4GrA
         KMLCIBSaewGBwgU4iGoZxkI12HwKn53PfXGolV6AGrVgUCsZ5XqKKh4NJWJUgf/Ir+cf
         aB7A==
X-Forwarded-Encrypted: i=1; AL+hErEMfA6WOXYYB8LXz86FO1KuQdEPoPuUV2wrgngQPO0T3ADTrfZ/1rILrJUHi/v6remZiLcu3T5Ps2Ew@vger.kernel.org
X-Gm-Message-State: AB4q+uHDOv+3ShfuamASEaICpWCVq+IUFZxuPwHbBN+/6U+cmWSNUS6r
	o+iz+7ifqrC94ha6tJR4U+n4BBrBiSywj5TwXYn7RyHpg2Jtti4mlMWOctH9jexzAFxSzCzZlrW
	Xu371bRo=
X-Gm-Gg: AZFdTZd0akZO3wol1vx7+DiQKfNDy/F5gDmo7mwQ6ePW6LudcNQBBNWf6ATIkDwBycw
	WtFwYs4jYKahgGAIxZEDuZMdUcnkcQU6ojR4M7kebSScvmL7NnPDM2bY3s8sBJODW+ZlQl6yf/A
	PDpJAasJ4bi+OAxPLL508KMmI1gPaPKz+vL9VlyizCHHFIoo6gN3elwTBTGeYTDKhJkCV2RwhGJ
	/G8VScwXAew0Daqm4JJ68bkhpM1Q69zTYbnlToPFT6xX5X5sQrsoJhJtrfuDoNGy+tA1rLTv64h
	tqjBadt7a1FVKnqyp+Vd1cgIxk0sTpI1v19fFV7JxqqxTZVCisdaAmouFZvpTauJV5qPtj7X2ki
	ih6JTaxx/lsmvlYakY9LXHc5PSuM5MonVdLP43ARFL9NBNnsnq2VzAhPsfV6pJxhuhDVdUqUrWM
	Jh0Jpr01EXktNwiAaq8WFP9/6tbU5QkM3645WyeMFi3gOw3jRuEqPo9slx6wX+Q1BwGTPBJv/Od
	8qg/c61USmVC//Yg9JPvYFWtwJVe5EaB+qAD5ZAkagOuEKZ6aaKQKDcwqCMRvgYeN44rOQ6TmAQ
	qKmKh4pQ1UNkL07ZBuuDA2jKIHWCPNdm6ATFEgAs1kHQDz3TGc0GlVzUaHmZztLMgLgs2cmd5B+
	PyrdzG9hDs2XK3lEoSn4HYGG2LViwgpG3tEGPBt0E/ZzJjAfj9STinieItdL99wnz
X-Received: by 2002:a17:902:ec86:b0:2e9:5e06:3345 with SMTP id d9443c01a7336-2f197076780mr45156095ad.2.1796397290788;
        Fri, 04 Dec 2026 07:14:50 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784da61sm14284285ad.1.2026.12.04.07.14.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:14:50 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: Namjae Jeon <linkinjeon@kernel.org>,
	linux-cifs@vger.kernel.org
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [BUG] ksmbd: slab-out-of-bounds read in ksmbd_compare_user() on session re-authentication
Date: Fri,  4 Dec 2026 20:44:45 +0530
Message-ID: <ksmbd-compare-user-passkey.20261204@iiitd.ac.in>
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
Message-ID: <20261204151445.0JTQkluyTK-SmGb2K12_LG_pBCkcgyIqkEzh9Y-KTzQ@z>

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
