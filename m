Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031691;
	b=XvMlnU3juw1UbTe+Rku1pQoxrybX/L8Y7VWDukFQ2Mp29XNiYfrLMmHqZluuCkvGu8mh
	 cd3rmg+gT/VX7hSmhOpttoorDBFDJEAGGf5kxO644ab1aBIvQG50ag6Y9LjpEfo34oTRC
	 out+FSl7ZOqGVCEyXpVszHjtNw0zlUWKXBNIKJVLnQg8k6w/WDftXvL9s1kyJOF1Bkee4
	 I6od0LMs/Mm+BRWR4YlzJYVgDEnvG8HEvyL4EAlc2QVSsEN461jHxMAxafZggCs0Q5cTM
	 rGCt32iOlXQlPWtzgnw2qKhkV3M/Lbw+5gPFomt0czav86F/9Y8wnNrDT+5ha7zFljw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031691;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=9ZHrsrOrLuGUbAosDq4puoiU1CD4BD/Ju8HlYxgLos8=;
	b=pHk9Qu5i7Hzod+7K4YAqPaMEMEt4gjVF/BBnfBb0qvU9HeHJFqjk+R6ItZH/IgeRs+jH
	 LrCE5cHvrZ6Rc1avO1pyfRdEy7mn7q60RuQbEF5zr6XBBc67Kw8rXqg12uWHs40MkNjtD
	 gS2nAc8e2K1VjCwmfxHDX9HsLa11tbFLvl5uE6SgKdcnRb2Qwwak94ak3qqQvWbq9F4tM
	 7sGZ9cXyU+TFaD5cH0+5hPJb07WCDfd3yLHwF3V1g0IP1rESiX8lbwR++yMdpyyKTcmma
	 kL5+ish2ouFU81QJByrXOM7Eptx0RK9eTCVDeTQkJdhoWQ9nQ8WOMYuhiTGdZ2EtmkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNl2kBk4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97517606A31D
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 23:28:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NNl2kBk4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38D6E1F01563
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 23:28:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797031691;
	bh=9ZHrsrOrLuGUbAosDq4puoiU1CD4BD/Ju8HlYxgLos8=;
	h=From:Date:Subject:To:Cc;
	b=NNl2kBk46NRV5kYSqQtpOFuOvLQPdLZT0FIoniB5xswWyh9jFyyEzNetvtyp9VpId
	 yuATivSjkmwZ8OyDAOH6YLexy4cZnPUFu7t5kigm74FZJuB6sMRNZv5WD6pJS1dlri
	 w5opmwkdpyUZGL+SntVC/DhZlmlj1tsOkdYX6QfWEj67+GDocmiDz/I8WCP9exJzOi
	 Tu8O7E9FNRXn/jJMz2jbBn4Mv4johfHF5vZQeolZ7S2kEhWQZmCAvt4+JX9gD3jiBa
	 MQMnypGrZNyIWU6ORAW6X/l+ZKOpQT4zGvM2ff3z8iHrbptTh0x5xvWzErDlPPv+UE
	 s2UMRU7eET36w==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525b413cceso215496166b.1
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 15:28:11 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHswTz5kDt2efmP7Wx3uXeIZrNwH0Ekt+4pa3WzI92wf/70wRdcsPlJYztFN6KmpCRlAjv5+5nTnV0g@vger.kernel.org
X-Gm-Message-State: AB4q+uEHm2wcYNElH3I2hZLr5IvsBzjMijzSfhETxudjzP9RZdQZtEM3
	sYhBxq+YpM2h2dcQ+8+bM/F48W+dOr3iBeF4F0ixtkndNhK+W8mP1KatpZzdL1q8SbzdZAi85Nt
	8AkOyQXttYzevlzXV8D5vtl811ggXQDc=
X-Received: by 2002:a17:907:d649:b0:c31:8cfe:9a25 with SMTP id
 a640c23a62f3a-c55ed9e6e71mr9314466b.9.1797031689899; Fri, 11 Dec 2026
 15:28:09 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 12 Dec 2026 08:27:57 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8SY9tO-ncFr+ESU_cf-Vre9qmUUNH==iQgc24gOcSJ3w@mail.gmail.com>
X-Gm-Features: Aa3M54oFXpv3k4ZZkv9U8-wgFLPvby4AbKUltTTgRTmLm7q2rq9qvm8mwvBlISY
Message-ID: <CAKYAXd8SY9tO-ncFr+ESU_cf-Vre9qmUUNH==iQgc24gOcSJ3w@mail.gmail.com>
Subject: [GIT PULL] ksmbd server fixes for 7.4-rc7
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, CIFS <linux-cifs@vger.kernel.org>, 
	Stefan Metzmacher <metze@samba.org>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

This is ksmbd server fixes pull request for v7.4-rc7. I add a description of
this pull request below. Please pull ksmbd with following ones.

Thanks!

The following changes since commit e844957d87c06463e4a63eae5a2544b9fec88b31:

  Merge tag 'nfsd-7.4-3' of
git://git.kernel.org/pub/scm/linux/kernel/git/cel/linux (2026-12-09
13:55:52 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/smb.git
tags/ksmbd-for-7.4-rc7

for you to fetch changes up to 0d62f9f0148dc449ca1ef41cfd48d47f7329f6c8:

  smb: smbdirect: don't warn if a teardown races with the connection
setup (2026-12-10 07:13:41 +0900)

----------------------------------------------------------------
- Serialize connection setup and teardown status changes, and prevent
  work initialization from re-enabling work disabled by teardown.
- Stop accepting new connections once listener teardown starts, and
  initialize the backlog before rdma_listen() so early connection
  requests are accounted for and cleaned up correctly.
- Protect sends and MR operations against teardown, ensure MR work
  requests are covered by the QP drain, and wait for registration
  completions before deregistering MRs.
- Separate MR registration and invalidation completion entries, track
  actual remote invalidations, and handle scatterlist construction errors.
- Randomize MR IOVAs to avoid exposing DMA addresses and prevent address
  wraparound errors with irdma.
- Abort failed send batches to avoid incomplete PDUs, wait for posted
  sends before releasing caller buffers, restore credits on failure,
  and wake credit waiters.
- Avoid spurious warnings caused by concurrent teardown and use the
  correct socket argument in the status-check logging macro.

----------------------------------------------------------------
Stefan Metzmacher (20):
      smb: smbdirect: don't register MRs on a torn-down connection
      smb: smbdirect: don't post sends on a torn-down connection
      smb: smbdirect: handle errors from smbdirect_iter_to_sgt()
      smb: smbdirect: give back the send credit if waiting for a recv
credit fails
      smb: smbdirect: don't post a partial PDU after a send error
      smb: smbdirect: introduce smbdirect_connection_invalidate_rkey()
and its logic
      smb: smbdirect: use separate cqes for MR registration and invalidation
      smb: smbdirect: don't let INIT_[DELAYED_]WORK() undo a disable
from the teardown
      smb: smbdirect: don't warn about a status changed by a concurrent teardown
      smb: smbdirect: don't expose DMA addresses as iova of our MRs
      smb: smbdirect: don't let MR work requests miss the QP drain
      smb: smbdirect: wake up the credit waiters after a failed send
      smb: smbdirect: give back granted receive credits if a send fails
      smb: smbdirect: don't let the connection setup overwrite a teardown status
      smb: smbdirect: use the socket argument in __SMBDIRECT_CHECK_STATUS_WARN()
      smb: smbdirect: don't accept new connections on a listener being torn down
      smb: smbdirect: don't deregister an MR before its registration completed
      smb: smbdirect: set the listen backlog before calling rdma_listen()
      smb: smbdirect: don't let concurrent teardowns move the status backwards
      smb: smbdirect: don't warn if a teardown races with the connection setup

 fs/smb/client/smbdirect.c     |  14 +-
 fs/smb/smbdirect/accept.c     |  90 ++++++++---
 fs/smb/smbdirect/connect.c    |  74 +++++++--
 fs/smb/smbdirect/connection.c | 217 ++++++++++++++++++++++----
 fs/smb/smbdirect/internal.h   |  12 ++
 fs/smb/smbdirect/listen.c     |  66 ++++++--
 fs/smb/smbdirect/mr.c         | 296 ++++++++++++++++++++++++++++++++---
 fs/smb/smbdirect/socket.c     | 355 ++++++++++++++++++++++++++++++------------
 fs/smb/smbdirect/socket.h     |  62 +++++++-
 include/linux/smbdirect.h     |   5 +-
 10 files changed, 973 insertions(+), 218 deletions(-)
