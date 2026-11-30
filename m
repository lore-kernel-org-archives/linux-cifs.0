Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036184;
	b=AZqDGJKgyzHychcLgE+/ocMV/3R+rBJgTk+KdY7BwL0Xpi89ynGF8ooaPWdXQRUkIwB0
	 U2YABwcO+l0Y5M7C8pQ0R9CD0BKlmR5PuatjIEpKp7EGjRYvSMgjeX8A4Sm51YBfY0igy
	 u7PodFYXQFs0baqUPi3PCvXyS28kEV9Bd9Ry/jiuitKOnNv7onQPz5dJmKo2jpVD+sH6c
	 +9EVULHLRVcYD+GfL/VW98HaOLvXX1ol7kOscrLdMOaYaoXuNGOivadPdc/3rOG/sSojq
	 RAtamS8KeAPkrq/1tJVfCv0Hjp6jKcqniKJnJTnNIOdfoTR3x1ENtWmmkIK7LGVgV3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036184;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Hz9ytU/h8+sd6R3Fh/0mpvixoQbM+wognWgNM+UKzrg=;
	b=ghUbRknDJxjyqHKSf1yDRH/+ZuMJkWhxu7FOix9AJr5PQQn8V68VKS57U8Een5iaSv5i
	 nJ8km1dlFdkPMj1qlfo2MOMv77YiAbnt/7ff/tlEymWTlB7BKOMsjuHQzVx7kluFuGmk0
	 YeogRvcdsR4CJqpBXpVkzSPK0uHeiKsCcl9j2z1OFRiFNVqNVweMVptEeg6sFal4nneA8
	 xPt4OV0evQVHB376qf8yWzR9uBYUrPRg+8koRgvNIvvn7mHAR+XYpqOJTy7Je46SGxi51
	 4bt81ke6pWypkJkG9Ziik2LLSxYDHdewnw2p7VvqUWGzDr/UgbUxcm8TYkA3LO/6Jgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=XJprRoXF;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD08C606A683;
	Mon, 30 Nov 2026 10:56:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD08C606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key, unprotected) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=XJprRoXF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=Hz9ytU/h8+sd6R3Fh/0mpvixoQbM+wognWgNM+UKzrg=; b=XJprRoXF8zm9Enek22yuhTj1rZ
	6tQRIy5Jib4aBzJlhZjjgGGdbbUk2iU0wUc3ouFa77JVVWtSeWRUD8+P/TnmR9ySHveg6XrWR4QGs
	DbS9i8pqHM2YAyX3+608cvlIvDpM486RUbL9J7kHABdzsZTIoE8zkCKj1IccjgiwiAmNtujK4wN5n
	GWbHU/U0TVFOeaXz6QmmNpWk4wLlT/XwsNw23GiE1S2RpeJ/LMBWd/MhiTilGnKAINEohbeUMW2FB
	fjx6l3OLdnwICDjRmpLTs4jRXqUHPoA73jIqIJEY2VvFqqRKVdx/a8ZOYx5u00kzFu95BOzqstmng
	NyOoYWyYNU5hJ/a8tLLbm0YWAIZVv1Nb8lpASsShgeVde1Rvfw3aoM1/A4+IBZlzlXoMNXEtf1HKP
	Cc8JboBDPRzhx2p2DJD+4zvkvviaoPgNyLop5YCSqcQR5l9Y+3nYxQ1fnKTUvG1oDbsQNTSBe+KLo
	1VaS5awQ4QTPnOGRF+ELDrLr;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXz3O-0000000269U-0Ax6;
	Mon, 30 Nov 2026 10:56:14 +0000
From: Stefan Metzmacher <metze@samba.org>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>
Cc: metze@samba.org,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	stable@vger.kernel.org
Subject: [PATCH v4 00/19] smb: smbdirect: urgent fixes for teardown races, sends and MR invalidation
Date: Mon, 30 Nov 2026 11:55:47 +0100
Message-ID: <cover.1796036054.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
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

Hi Namjae, hi Paulo,

these are fixes for fs/smb/smbdirect:

  - Don't register MRs or post sends on a connection that is being
    torn down concurrently (NULL pointer dereferences of mr->mr and
    sc->ib.qp, reported by Sashiko).

  - Handle errors of smbdirect_iter_to_sgt(), an incomplete sg table
    was registered before.

  - A send credit leaked if the wait for a recv credit to grant
    failed, so all following sends waited until the connection was
    torn down.

  - After an error in the middle of a PDU, the fragments built so far
    were still posted, so the peer appended the next PDU to the
    incomplete one. Now the connection is torn down instead, also
    for smbd_send() of the client.

  - If the peer didn't invalidate a remotely invalidated MR, e.g.
    because of an error in the server, the client also skipped the
    local invalidation, so the peer kept access to the memory.
    smbdirect now tracks the remote invalidations itself.

  - The LOCAL_INV of an MR reused the cqe of the REG_MR and
    overwrote its done handler, so a not yet polled REG_MR completion
    finished the invalidation too early and the MR went back to the
    ready list while the LOCAL_INV was still outstanding. Now the
    LOCAL_INV has its own cqe.

  - INIT_[DELAYED_]WORK() in the connect and accept code reset the
    disable count of the work items, so a disable from a concurrent
    teardown was lost and e.g. the idle timer could be queued again
    after the socket was freed. Now the teardown sets first_error
    and disables the work items under a new lock and they are only
    activated under that lock while first_error is still 0.

  - SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}() warned about a status
    changed by a concurrent teardown, e.g. when the waiter of a
    connect was interrupted by a signal (reported by syzbot).

  - An IB_WR_REG_MR or IB_WR_LOCAL_INV posted after a status check
    that raced with smbdirect_socket_destroy() could miss the drain
    of the QP, its completion then used the mr after it was detached
    from the socket (reported by Sashiko).

  - The error paths of smbdirect_connection_send_single_iter() gave
    back credits without waking up the waiters and didn't give back
    the receive credits granted in the message that wasn't sent
    (reported by Sashiko).

  - The connect and accept code checked the status and then set the
    status of the next step, a concurrent teardown in between was
    overwritten, so rdma_disconnect() could be skipped and
    rdma_accept() was called for a socket being torn down. A listener
    being torn down could still accept new connections (reported by
    Sashiko).

  - The DMA address of the first page was used as iova of our MRs and
    sent to the peer as offset of the buffer descriptor, without an
    IOMMU these are physical addresses. Now only the offset within
    the first page is kept in the low 24 bits, the bits above up to
    bit 55 are random and the top byte stays 0. This also avoids irdma
    rejecting an MR ending exactly at 2^64 (IRDMA_AE_AMP_TO_WRAP),
    which happens with an IOMMU allocating the first 64-bit IOVA
    range at the very top.

  - If the connection was torn down while an IB_WR_REG_MR was still
    pending, deregistering the mr didn't wait for it, so mr->mr was
    deregistered and the pages unmapped before the QP was drained
    (reported by Sashiko).

  - The backlog of a listener was only set after rdma_listen()
    returned, so early connect requests ignored the backlog and if
    rdma_listen() failed for a later device, the cleanup skipped the
    child sockets and the listener was freed without RCU (reported by
    Sashiko).

  - Concurrent teardowns changed the status without a lock, so it
    could move backwards, e.g. from SMBDIRECT_SOCKET_DISCONNECTED to
    SMBDIRECT_SOCKET_ERROR (reported by Sashiko).

Reports fixed by this series:

  - https://sashiko.dev/#/patchset/cover.1791225453.git.metze%40samba.org
      smb: smbdirect: don't register MRs on a torn-down connection
      smb: smbdirect: don't post sends on a torn-down connection

  - https://syzkaller.appspot.com/bug?extid=a989758ffc6f93223eb6
      smb: smbdirect: don't let INIT_[DELAYED_]WORK() undo a disable from the teardown
      smb: smbdirect: don't warn about a status changed by a concurrent teardown

  - https://sashiko.dev/#/bug/linux-4461fbd8-a522-43ee-81d1-651432a55de9
      smb: smbdirect: don't let MR work requests miss the QP drain

  - https://sashiko.dev/#/bug/linux-a2180487-c0d3-4f9a-92d7-208e032dd966
      smb: smbdirect: wake up the credit waiters after a failed send

  - https://sashiko.dev/#/bug/linux-27f04b17-0356-40b9-94be-b0b865fde826
      smb: smbdirect: give back granted receive credits if a send fails

  - https://sashiko.dev/#/bug/linux-a45eaa5a-b564-4557-bd53-2c0b037a6acb
      smb: smbdirect: don't let the connection setup overwrite a teardown status

  - https://sashiko.dev/#/bug/linux-c32e9d93-62f2-4b1e-9c3a-5c3325ce1081
      smb: smbdirect: don't let the connection setup overwrite a teardown status
      smb: smbdirect: use the socket argument in __SMBDIRECT_CHECK_STATUS_WARN()
      smb: smbdirect: don't accept new connections on a listener being torn down

  - https://sashiko.dev/#/bug/linux-200f771b-df1a-475d-9279-29e23b8f6c3e
      smb: smbdirect: don't deregister an MR before its registration completed

  - https://sashiko.dev/#/bug/linux-2d69ea06-22d7-411a-9dd0-04928cfb513e
      smb: smbdirect: set the listen backlog before calling rdma_listen()

  - https://sashiko.dev/#/bug/linux-f94f1a82-7d57-4986-8f96-28f3bd02767d
      smb: smbdirect: don't let concurrent teardowns move the status backwards

The urgent client fixes and the ksmbd fixes are posted separately,
they are independent of these, the remaining smbdirect fixes follow
on top of all of them.

These patches were developed with the help of Claude (Anthropic),
which was used for code analysis, writing parts of the code and the
commit messages. I reviewed all changes and take full responsibility
for them.

Testing: v1, v2, v3 and again v4 on real hardware, client and server running
the urgent client, smbdirect and ksmbd series together, over RoCE with
mlx5 (ConnectX), irdma (Intel E810) and rxe:

  - xfstests (59 tests of the cifs and generic groups) and O_DIRECT
    reads/writes with data verification
  - removing the local address or setting the link down while a
    connection is established, the umount finishes in time
  - 10 ksmbd restarts per device while I/O is running and
    /proc/fs/cifs/DebugData is read in a loop, each restart reconnects
  - mounts killed by a signal while their RDMA connect is pending
    (the syzbot case), no tasks in D state and no warnings

Note I didn't test with iWarp as there are existing problems with it,
I have patches to fix iWarp, but I'll post them later, as they
also rely on some rdma-core changes.

As we are already late in the 7.4 cycle, I leave it up to you two to
decide if they should still go into 7.4 or into the next merge
window, all of them are marked for stable.

Changes in v4:

  - Added the Reviewed-by of Paulo to patches 1-16, thanks!
  - Patch 4: the code comes from the server side, so the Fixes: tags
    are 8cf2bbac6281 and 54abc694ebb8 instead of 93ac432274e1.
  - Patch 15: the Fixes: tag is 2de35d992ba1, which added the log calls
    using sc, instead of 1adb2dab9727.
  - New patches 17-19 for more problems found by Sashiko in the
    unchanged code.

v3: https://lore.kernel.org/linux-cifs/cover.1795891083.git.metze@samba.org/

Changes in v3 (thanks to the review by Sashiko):

  - Patch 2: document in smbdirect_socket_destroy() that the owners of
    the socket don't send while they call smbdirect_socket_release(),
    the re-check of first_error and the wait for
    send_io.pending.count are only a safety net, the commit message
    says that too.
  - Patch 3: also fail if smbdirect_iter_to_sgt() extracted less than
    the whole buffer, an MR covering only a part of the buffer must
    not be registered.
  - Patch 8: immediate_work and refill_work are activated separately,
    immediate_work on the accept side before the idle timer is armed,
    as the timer may queue it as soon as smbdirect_socket_accept()
    changed the status to SMBDIRECT_SOCKET_CONNECTED.
  - New patches 14 and 16 for the status races with a concurrent
    teardown found by Sashiko in the unchanged code, patch 15 fixes
    __SMBDIRECT_CHECK_STATUS_WARN() to use its socket argument, which
    patch 16 needs.

v2: https://lore.kernel.org/linux-cifs/cover.1795794871.git.metze@samba.org/

Changes in v2 (thanks to the review by Sashiko):

  - Patch 1: if smbdirect_connection_destroy_mr_list() already
    disabled the mr, only drop our reference, without setting
    mr->state to SMBDIRECT_MR_ERROR, which led to a second
    smbdirect_mr_io_disable_locked() with mr->socket == NULL.
  - Patch 3: fix the function name in the error message.
  - Patch 5: smbdirect_connection_send_wait_zero_pending() also waits
    for the posted messages if the connection is broken, so the
    device no longer reads the pages of the caller after it returned.
  - Patch 6: clear need_invalidate before mr->mr is deregistered, so
    smbdirect_connection_invalidate_rkey() never uses a deregistered
    mr->mr.
  - Patch 8: smbdirect_connection_recv_io_done() leaves disabling
    refill_work to smbdirect_socket_schedule_cleanup(), and refill_work
    and immediate_work are activated before the receives of the data
    transfer phase are posted, not in
    smbdirect_connection_negotiation_done(), as a receive completion
    may already queue them.
  - New patches 11-13 for the problems found by Sashiko in the
    unchanged code, the commit messages of patches 1, 4 and 5 point
    to them.
  - Dropped the Cc of Long Li, his address bounces.

v1: https://lore.kernel.org/linux-cifs/cover.1795781300.git.metze@samba.org/

Base: v7.4-rc4, like the other smb series. The patches also apply
cleanly (git am) on cifs-next (00f21240b7d3, which has the urgent
client series), on ksmbd-for-next (4543a3349127) and on both merged,
and build on both merged.

Stefan Metzmacher (19):
  smb: smbdirect: don't register MRs on a torn-down connection
  smb: smbdirect: don't post sends on a torn-down connection
  smb: smbdirect: handle errors from smbdirect_iter_to_sgt()
  smb: smbdirect: give back the send credit if waiting for a recv credit
    fails
  smb: smbdirect: don't post a partial PDU after a send error
  smb: smbdirect: introduce smbdirect_connection_invalidate_rkey() and
    its logic
  smb: smbdirect: use separate cqes for MR registration and invalidation
  smb: smbdirect: don't let INIT_[DELAYED_]WORK() undo a disable from
    the teardown
  smb: smbdirect: don't warn about a status changed by a concurrent
    teardown
  smb: smbdirect: don't expose DMA addresses as iova of our MRs
  smb: smbdirect: don't let MR work requests miss the QP drain
  smb: smbdirect: wake up the credit waiters after a failed send
  smb: smbdirect: give back granted receive credits if a send fails
  smb: smbdirect: don't let the connection setup overwrite a teardown
    status
  smb: smbdirect: use the socket argument in
    __SMBDIRECT_CHECK_STATUS_WARN()
  smb: smbdirect: don't accept new connections on a listener being torn
    down
  smb: smbdirect: don't deregister an MR before its registration
    completed
  smb: smbdirect: set the listen backlog before calling rdma_listen()
  smb: smbdirect: don't let concurrent teardowns move the status
    backwards

 fs/smb/client/smbdirect.c     |  14 +-
 fs/smb/smbdirect/accept.c     |  64 +++++--
 fs/smb/smbdirect/connect.c    |  63 +++++--
 fs/smb/smbdirect/connection.c | 217 +++++++++++++++++++---
 fs/smb/smbdirect/internal.h   |  12 ++
 fs/smb/smbdirect/listen.c     |  66 +++++--
 fs/smb/smbdirect/mr.c         | 277 ++++++++++++++++++++++++++--
 fs/smb/smbdirect/socket.c     | 336 ++++++++++++++++++++++++----------
 fs/smb/smbdirect/socket.h     |  56 +++++-
 include/linux/smbdirect.h     |   5 +-
 10 files changed, 906 insertions(+), 204 deletions(-)

-- 
2.43.0

