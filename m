Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796077770;
	b=x8Wfmh/bFYb37jf+wQw7qcfhFzHhWZFDmolY3PoFYp4ULJyy1fTfIsTB/hYwg81HmRmc
	 MrXuLtp8O7aZ7LqFgdxiFco00gem1cA1THLb61fRkLjzjJJMap7LCKQ0KoR9TEmrqKFnG
	 RQWRxYMVAl6EQM2SHhkFxOpIT2O7e0GoWjDA8PO1HHUilS0Kx9szNyJdhYivp22Q8WSb5
	 nH7NXy1WmVjDCaWCR19Rgih++tYrWUqqcXaT+hsMiP0ovuIPy0K+Whi0jwO3aRK8MmQfS
	 I0IxCseJyN+2FnEuwexGKYAf+URR7IhyuelDfAKyGiOoq3hxT6fA6MNnN3wWlxjZWwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796077770;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7eDJUmo47pFEzTE5OlqjcRKIPHu0Ez6ylWjQaXuQE54=;
	b=PpSMJFLeyuAo5G7J40sZktS1qUdJHGRVqUuXSMagwzWjIffSl8fRp0V/jJqM767MaxJu
	 vZLmKwR4JslYb57YxaOnyA5z7zcXrA53m1umM7TPZ8LD31i6+71kbQxnjqEV0ucikkaOb
	 kxU3GgsfBPFCo17ELK4mLMcPhgpzdyFlNSu9FK/9usziXjDFOYgZkpUrMW5KRmgWTewDC
	 QU7z4VhP+kzoL5y+GEoEKcX+9AgRRaUE9n4PuLLyCmDwM7bM9z/VDvNpg+eptteTDw8hs
	 Y1NQFmhOmcrIdafOu+WS74GNlMnse4ij8CVNV129AeEOmRsFhjGjD1HNbnmR7aM52NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=QD0oxzMB;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34129606A31A;
	Mon, 30 Nov 2026 22:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34129606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=QD0oxzMB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=7eDJUmo47pFEzTE5OlqjcRKIPHu0Ez6ylWjQaXuQE54=; b=QD0oxzMBarY3Sy2TU+um7jX9xd
	QPLuO9/6GH3PChT4Mb/J0gGAqfodBPpaGiYcFtIF2zlaHDxI4295aOAB9YqfeJayeaNOYN9UbmZ4z
	Hf+LqKlRi0whoIX4UGx1Ixlk/jgm7B4Tjx+LbxhRgb6GCcG+aIH5X1s2gMGDqQ4kBDlZ6DO2UODFz
	ag1RHxeCggYEK4VJO4URpV6V69VY7JKWpIe8ShBaCgZCMFk8xgxvb7hknQKn6JBVyQqq/pODp0gGj
	xbtcw9E5LQCKYa6BMlyXie0Abz/B10QVIgWs+1sEcRRvoNvYnEdh6RpzUCfRdkCaTKM6D2bCAWXj6
	F9rfOKATOXpwSec4mLE6AGcXKhlysnOG+MKvyCodrDeBwXlzBQvgy6LSyif6yR5K/Q5h/49Uo/Cz9
	BsJnusBE3BaDqW1CHVHiUtiUBLAMenfIBoD+3bdHLXDr31SWLZWMzYW/Kz74RMQGoH7m8MkawzAAP
	8d5A75/5rIMH9KBqEk3GqgNO;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xY9sC-000000006KU-3qGi;
	Mon, 30 Nov 2026 22:29:25 +0000
From: Stefan Metzmacher <metze@samba.org>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Paulo Alcantara <pc@manguebit.org>
Cc: metze@samba.org,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	David Howells <dhowells@redhat.com>,
	Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
	Jacob Moroni <jmoroni@google.com>,
	linux-cifs@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	samba-technical@lists.samba.org,
	stable@vger.kernel.org
Subject: [PATCH v5 00/20] smb: smbdirect: urgent fixes for teardown races, sends and MR invalidation
Date: Mon, 30 Nov 2026 23:28:57 +0100
Message-ID: <cover.1796077472.git.metze@samba.org>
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

  - smbdirect_socket_accept() changed the status of a ready socket
    without the lock of that socket, so it could hand out a socket whose
    teardown had just started (reported by Sashiko).

  - A teardown racing with the connection setup triggered a spurious
    WARN_ON_ONCE(!recv_io) (reported by Sashiko).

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

  - https://sashiko.dev/#/bug/linux-cadbc11c-02d9-4f3a-93f8-fa3a27f45acd
      smb: smbdirect: don't let the connection setup overwrite a teardown status

  - https://sashiko.dev/#/bug/linux-eb934b08-9b80-4e13-a535-6332a3d53abb
      smb: smbdirect: don't warn if a teardown races with the connection setup

The urgent client fixes and the ksmbd fixes are posted separately,
they are independent of these, the remaining smbdirect fixes follow
on top of all of them.

These patches were developed with the help of Claude (Anthropic),
which was used for code analysis, writing parts of the code and the
commit messages. I reviewed all changes and take full responsibility
for them.

Testing: v1, v2, v3, v4 and again v5 on real hardware, client and server
running the urgent client, smbdirect and ksmbd series together, over RoCE
with mlx5 (ConnectX), irdma (Intel E810) and rxe:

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

Changes in v5 (thanks to the review by Sashiko):

  - Patch 14: smbdirect_socket_accept() also uses
    smbdirect_socket_set_status() now, instead of checking first_error
    and using cmpxchg() without the cleanup_lock of the child socket.
  - Patch 17: count the pending IB_WR_REG_MR of an mr instead of using a
    completion: wait_for_completion() consumed the single complete(),
    so the wait after the retry hung, and the IB_WR_REG_MR of an
    earlier registration of the mr, that the peer invalidated, could
    complete the wait for the next one.
    smbdirect_connection_destroy_mr_list() also wakes the waiter once
    the mr is disabled, and the IB_WR_LOCAL_INV post failure keeps the
    used.count accounting.
  - Patch 19: smbdirect_socket_cleanup_work() only calls
    rdma_disconnect() if the status is still
    SMBDIRECT_SOCKET_DISCONNECTING under the handler lock, an
    RDMA_CM_EVENT_DISCONNECTED or RDMA_CM_EVENT_DEVICE_REMOVAL may have
    moved it to SMBDIRECT_SOCKET_DISCONNECTED after cleanup_lock was
    dropped. Also fixed stale comments about accept.listener.
  - New patch 20 for a spurious WARN_ON_ONCE() found by Sashiko.

v4: https://lore.kernel.org/linux-cifs/cover.1796036054.git.metze@samba.org/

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

Base: v7.4-rc5, like the other smb series. The patches also apply
cleanly (git am) on cifs-next (00f21240b7d3, which has the urgent
client series), on ksmbd-for-next (c486f982a188) and on both merged,
and build on both merged.

Stefan Metzmacher (20):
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
  smb: smbdirect: don't warn if a teardown races with the connection
    setup

 fs/smb/client/smbdirect.c     |  14 +-
 fs/smb/smbdirect/accept.c     |  90 ++++++---
 fs/smb/smbdirect/connect.c    |  74 +++++--
 fs/smb/smbdirect/connection.c | 217 ++++++++++++++++++---
 fs/smb/smbdirect/internal.h   |  12 ++
 fs/smb/smbdirect/listen.c     |  66 +++++--
 fs/smb/smbdirect/mr.c         | 296 ++++++++++++++++++++++++++--
 fs/smb/smbdirect/socket.c     | 355 ++++++++++++++++++++++++----------
 fs/smb/smbdirect/socket.h     |  62 +++++-
 include/linux/smbdirect.h     |   5 +-
 10 files changed, 973 insertions(+), 218 deletions(-)

-- 
2.43.0

