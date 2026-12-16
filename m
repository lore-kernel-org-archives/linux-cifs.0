Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797453635;
	b=xUzhxsGiWCDPwmTZ4T3SWGmVc7nwpbRPYzpoJAklyjjOwoXTXJsKOB8VSupaOaOV5J5O
	 y6b5keCddgmCQjwbf+EIyuz1cjEP+NCIDwqkv2P3lJ37icmeP1CgHktTFDAttNY0BXwtK
	 AEdpyau/XeXbzzQoNlLXtP6tqSRtOW3JwfpUgQWsBK/gbu+TQoUu8PZVi9hAdVhSXpHBa
	 HrDNuC9DBR9uvPmNzs3gGU93RGeGcm9Ew2iPOcRFB8ePFqUdyfHz7mUSjPGwSkB0GwiQB
	 J8o+yxbpo2D8hyukqp/EFY0wC5PcyboKHGeBeHQBHJEJ0pLSHhY+cERvMm4bJbsH7lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797453635;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kljmhabqxBQNd0yCuaXYJk9zUHCmz7F21npmC1GAuno=;
	b=nURPtarg9CjPghbCLp6VlXr87gsCbT44QiTn83sv/R0It6HLthOpB24j5JD8Bbr2k0HD
	 48GxrAWoCjwLjcX3KkP6UefaPZAZaaWhmo9egNDOB99GstnD96OUgFNFkrpYHw5CbOiPb
	 Ixvapw8NdV8YGXblgsy95yREg/Af8bPS8na/P4s5T0NLK2wphSxnGdm0vkZU5XesLeRzr
	 BewIhiKYDA508psAyA/58LgOqhzbOUDb6s/u0/yoxonAAzDX3d3cl/bhO5QNvwF9wnORc
	 esfIYS3LAIRmebJ3beP5sxUOVCNZa9MEkN62XljtPnQJeup48QRC4kLkTJW16Ot2f9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=cLX9A3bz;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADFC4606A33A;
	Wed, 16 Dec 2026 20:40:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADFC4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=cLX9A3bz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=kljmhabqxBQNd0yCuaXYJk9zUHCmz7F21npmC1GAuno=; b=cLX9A3bzCo00v6iOr2fQ1V2HmS
	QKmZ9kEZxaw4XR8fsJ4fgBYHzs2LZVYyLy5BFN9qMHMvm/QrL7vQczqROaHxOl2bh0eakkmQWLbsq
	MFhq4qyYgXOIhgYyFd8fdK0c7fr/tgr2eFHAoAxCtkJjQEDa2MZo32XJMAjdAC/3S/LhmVP6v/blr
	GbSaXb7QgBF33HDidSeB+LgL23iexABhthnttRvQn9wYTx9koekiU1jWGKkwPPBAUuRQ3XD/m9kuI
	du8A+wde7i7AgC/eMj2ZcT6D5tO5Whp+qcaDKfx0B5iCHsIVMC0XjE9F4fTV+LrrbCcu15BJlnUYq
	aMWKciRSYgW/+E0ddQYfubhZBUdp4qU7p7vu7MVmqEu5yJWx0rsSayhlPgOPsYe3wjC8tFE4Gxg2c
	q09Xv01R3fU4fynqtKq3dbO5MCbK0KRlBeBanidxZnC0+EPIrvsPMO93y8DX3bsP1i/OCdv6wJHfi
	xn/kfzui2elH9P8EP/0T4mAl;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xdvnR-00000003odX-2Xe8;
	Wed, 16 Dec 2026 20:40:21 +0000
From: Stefan Metzmacher <metze@samba.org>
To: Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: metze@samba.org,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>,
	Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>,
	Eduard Zateev <hackerowskiy@gmail.com>,
	Aurelien Aptel <aaptel@nvidia.com>,
	Jeff Layton <jlayton@kernel.org>,
	Aaditya Kansal <aadityakansal390@gmail.com>,
	Wang Zhaolong <wangzhaolong3@outlook.com>,
	Enzo Matsumiya <ematsumiya@suse.de>,
	David Howells <dhowells@redhat.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v9 00/24] smb: client: don't sleep through reconnects and umount
Date: Wed, 16 Dec 2026 21:39:31 +0100
Message-ID: <cover.1797453367.git.metze@samba.org>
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

Hi Paulo, hi Namjae,

these remove fixed sleeps from the client's reconnect and shutdown
paths, which delayed e.g. an umount after the server or the local
address went away: the 3 second sleep between reconnect attempts, the
46 second sleep for pending mids, the 125 ms sleeps in
clean_demultiplex_info(), the replay back-off, the retries of a failed
server close, and the uninterruptible polling sleeps of up to about 16
seconds of the noblocksend sends, which SMB root file system mounts
always use together with a non-blocking connect.

The first six patches fix the lifetime of struct TCP_Server_Info,
which the rest relies on: since commit 482c117c6dbe ("smb: client:
hold server info until cifsd exits") only the session side and the
cifsd thread hold references, so cifsd frees the struct at the end
of clean_demultiplex_info() while in-flight requests may still use
it, which the 46 second sleep only made unlikely:

  - Don't add a decrypted mid back to pending_mid_q while the server
    is exiting, clean_demultiplex_info() may already have completed
    the pending mids, so nobody would complete it.

  - Convert the references to a kref with get/put helpers.

  - Only install the cancelled callback of an interrupted
    compound_send_recv() if the callback didn't run yet, otherwise
    the mid leaked, which the next patch would let pin the server
    struct as well. Commit e3835731e169 fixed that already, commit
    28405cb5b2fd brought the old check back.

  - Let every mid hold a server reference, and compound_send_recv()
    and cifs_call_async() one across the whole request.

  - Let the decrypt offload work hold one, it uses the server before
    it owns a mid.

  - Let a channel hold a reference of its primary server struct.

Eduard: these build on your commit, which is already in mainline and
stable, the session side and cifsd remain holders as before.

The rest:

  - With noblocksend, sends and the receive of the NetBIOS session
    response polled the socket with msleep() up to about 16 seconds,
    under the server mutex, and nothing ended these sleeps early, also
    not a shutdown of the socket for a reconnect or umount. They block
    now, bounded by the socket timeouts, like without noblocksend, the
    option is only accepted for compatibility. This also fixes the
    reconnect of root file system mounts with a NetBIOS session, whose
    session request is sent while the non-blocking connect is still in
    progress: the polling retried its -EAGAIN, but since commit
    80f49404968d ("smb: client: fast fail sends if need to reconnect")
    it fails the send during a reconnect, so every reconnect failed.

  - Root file system mounts connect blocking as well, the
    non-blocking connect only moved the wait for the TCP handshake to
    the first send, under the server mutex, while a blocking connect is
    already bounded by the send timeout of the socket (5 seconds). As
    it reported success at once, a refused or unreachable server only
    showed up at the first send, without the back-off between the
    reconnect attempts, the DFS failover to the next target and the
    fallback from port 445 to 139.

    Paulo, was there a reason for the non-blocking connect that isn't
    in the commit messages of 8eecd1c2e5bc ("cifs: Add support for
    root file systems") and d532cc7efdfd ("cifs: Handle -EINPROGRESS
    only when noblockcnt is set"), e.g. a specific boot setup where a
    blocking connect was a problem? If so, please let me know and I'll
    handle that case instead.

  - The reconnect loops slept 3 seconds between attempts, also when
    the server was already exiting; wait on server->response_q
    instead.

  - clean_demultiplex_info() slept 46 seconds if mids were still
    pending; wait until they are gone instead (with the same maximum).

  - cifs_call_async() cleaned up after a failed send, even if the
    demultiplex thread already handled the response and the callback
    freed the mid and terminated the netfs subrequest. It keeps a
    reference on the mid now and only removes it after a failed send,
    if nobody else has it, otherwise the callback reports the result.

  - Add cifs_server_wait_for_exit_ms() and use it for the retry and
    RFC 1002 sleeps in the demultiplex thread. The two 125 ms sleeps
    in clean_demultiplex_info() are not needed anymore with patches 10
    and 20.

  - SMB Direct connections ignored the srcaddr= mount option, bind
    the smbdirect socket to it like the TCP connect does, and let
    smbdirect fail a connect from an address of another family with
    -EAFNOSUPPORT like TCP. A srcaddr= without an RDMA device now
    fails with -ENODEV instead of being ignored. As the bound cm_id is
    attached to an RDMA device before the connect, the initial
    rdma_cm handler of smbdirect must not let the rdma_cm free it on
    a device removal anymore.

  - Soft mounts give up waiting for the reconnect once the next
    reconnect attempt failed with a local error (e.g. the address was
    removed: -ENETDOWN, -ENODEV, -EAFNOSUPPORT, -EPERM, or
    -EADDRNOTAVAIL, -ENETUNREACH, -EHOSTUNREACH, -EACCES, -EINVAL if
    there is no usable route to the server) instead of 10 seconds per
    target; short outages like a server restart or ICMP errors from a
    router on the way still keep waiting.

  - cifs_pick_channel() returns the channel server with a reference,
    which the callers drop when they are done with it, netfs read and
    write subrequests when they are freed. Before, nothing but the
    srv_count of the session held the channel server, so a channel
    removed during a request could be freed while the request still
    used it.

  - The replay back-off uses cifs_server_wait_for_exit_ms() on that
    referenced server instead of msleep(), so it ends once the server
    is exiting.

  - The retries of a failed server close slept 250 ms each, also after
    the last one, about one second for a close in flight when the
    session was reconnected, which the umount waits for as well.
    __SMB2_close() replayed such a close itself: on hard mounts without
    a back-off, so it spun a CPU for the whole reconnect, with retrans
    sleeping in the replay back-off. A close when the tcon or the whole
    session needs a reconnect isn't tried, retried or replayed anymore:
    smb2_reconnect() fails such a close like it does during the
    reconnect, before and after waiting for it and after getting the
    session_mutex, and with retrans __SMB2_close() checks it again right
    before sending a replay, after the back-off, and it doesn't hand an
    interrupted close to the cancelled close worker then. The handle
    being closed can't be used after the reconnect, the server closes it
    with the old tcon or session or, for a durable or persistent handle,
    after its timeout. A single broken channel of a multichannel session
    doesn't count. The other retries wait on server->response_q, a dying
    tcon ends the current wait early.

  - clean_demultiplex_info() released the socket or the SMB Direct
    connection without cifs_server_lock(), under which requests may
    still be sending, it waits for them now like
    cifs_abort_connection(), after it disconnected the transport,
    which wakes up such a send, e.g. one that waits for credits.

  - compound_send_recv() returned the credits a second time after a
    failed send, if the demultiplex thread already handled a response,
    like cifs_call_async() before patch 11, and so did an SMB1 oplock
    release if a reconnect dequeued its mid after the send.

  - After a failed cifs_reconnect_once() cifsd read from a NULL socket,
    and a socket whose bind or RFC1001 session setup failed was
    reused by the next attempt, which then failed again and again.

  - The flags of a mid were bitfields in one byte, but written under
    different locks, so an interrupted request could lose
    deleted_from_q set by a reconnect and remove the mid from the
    reconnect's private list.

  - cifs_readv_from_socket() passes MSG_WAITALL, so the socket waits
    for the whole length instead of the loop going around for each
    TCP segment of a large response.

The long fixed sleeps in the reconnect, exit and replay paths are gone
for all transports. Giving up early on local errors doesn't depend on
the transport either: the classification only looks at the error of
the failed reconnect attempt and at the local routing table for the
server's IP address, and smbdirect passes the rdma_cm status of a
failed connect through like the TCP connect does. For SMB Direct the
route check is only an approximation, it uses the inputs of the TCP
connect, iWARP uses port 5445 instead.

Not addressed here, possible follow-ups:

  - Since every mid and request holds a server reference,
    clean_demultiplex_info() wouldn't need to wait for pending_mid_q
    to drain at all anymore, which would also remove the wakeup check
    on every mid removal. I kept the wait, it still gives
    in-flight requests the chance to complete normally.

  - Most requests now do at least 6 atomic operations on the shared
    server reference count (2 for the channel from cifs_pick_channel(),
    2 for the request and 2 per mid of a compound), which could
    matter for many CPUs doing small I/O to one server. The reference
    count is in the cacheline that is written for each request anyway
    (credits, in_flight, req_lock), but taking the mid reference only
    when a mid is handed off (cancelled or async) or a percpu_ref
    would reduce the number of atomic operations. Together with that,
    __cacheline_group_begin()/__cacheline_group_end() around the
    read-mostly fields and the fields written for each request, with
    CACHELINE_ASSERT_GROUP_MEMBER() checks, could keep that layout from
    being broken by later changes.

  - The replay back-off is still open-coded at about 25 places,
    like the msleep() it replaces, just calling
    cifs_server_wait_for_exit_ms() now. Folding it into
    smb2_should_replay() would be a cleanup on its own.

  - An interim response (STATUS_PENDING) that isn't the last PDU of a
    frame, or the last one of an encrypted frame, makes the
    demultiplex thread skip the rest of the frame, so the earlier
    mids of an encrypted compound response may never get their
    callback, and a request waiting for them hangs. This is older
    than these patches, but patches 11 and 21 wait for such a handed
    over mid after a failed send now, where they returned an error
    before.

  - smb2_is_network_name_deleted() finds the tcon only by its TreeId,
    across all sessions of the connection, so it can mark a healthy
    tcon of another session as needing a reconnect, it should compare
    the SessionId as well. Patch 19 then skips the closes of that tcon
    too, like _cifsFileInfo_put() did before.

  - __SMB2_close() could fail a close of a handle that isn't valid
    anymore with an error that isn't retried, instead of -EAGAIN, then
    the retry layers wouldn't need to check it again each.

  - On hard mounts smb2_should_replay() doesn't count the retries, so
    the open-coded replay loops that only back off and set
    SMB2_FLAGS_REPLAY_OPERATION once retries is non-zero (since
    16d480ed4990) never do so on hard mounts.

  - The setup functions put a mid on pending_mid_q before
    compound_send_recv() sets its state and callback, queueing it
    only once it's initialized, like cifs_call_async() does, would
    make the check for a callback that already ran unnecessary.

  - tcpStatus is written with plain stores under srv_lock, while some
    places read it with READ_ONCE() without the lock. That's fine for
    KCSAN by default (plain aligned writes are assumed atomic), only
    CONFIG_KCSAN_STRICT reports it. Converting all tcpStatus writes to
    WRITE_ONCE() would be a cleanup of its own.

  - A reconnect attempt that failed locally wakes all waiters on
    response_q, also those of hard mounts and the IPC tcon, which go
    back to sleep. A separate wait queue for the soft mount waiters
    would avoid that.

These patches were developed with the help of Claude (Anthropic),
which was used for code analysis, writing parts of the code and the
commit messages. I reviewed all changes and take full responsibility
for them.

Testing: on our RDMA test setup (TCP and SMB Direct over rxe, mlx5 and
irdma with RoCEv2, and siw, cxgb4 and irdma with iWARP, against ksmbd)
soft mounts give up after the next failed reconnect for an unreachable
or prohibit route and a cgroup BPF program denying the connect (IPv4
and IPv6), and keep waiting about 10 seconds for a stopped ksmbd, ICMP
errors from the server and a local firewall REJECT. Mounts with
srcaddr= work over SMB Direct and fail for an address without RDMA
device, removing the address or setting the link down lets an umount
finish after the reconnect failed, killing the processes with pending
mounts and reconnects works, and ksmbd restarts under I/O reconnect as
before. xfstests show no new failures over any of them. With siw the
cases with a removed address, a down link or a blocked route need
"RDMA/siw: abort the connection if data stays unacknowledged for 4
seconds", a siw fix for linux-rdma, which isn't posted yet, otherwise
siw only notices the broken connection after about 2 minutes. The DFS
part of patch 16 wasn't tested, there's no DFS setup there. v4 passed
the same tests again on the base below, v5 only restructures patch 5
(patch 4 in v5), and v6, v7, v8 and v9 passed them as well.
The root file system paths of patches 7 and 8 (rootfs mounts, also
with a NetBIOS session) were only build tested, as the test setup
loads cifs as a module, and patch 19 was only exercised indirectly by
the reconnect tests.

Changes in v9 (thanks to the reviews by Sashiko and Claude):

  - New patch 3: the cancel path of compound_send_recv() installs
    the cancelled callback only if the callback didn't run yet,
    otherwise the mid leaked, with patch 4 also the server struct.
    The later patches moved by one.
  - Patch 21 (v8: 20): a request that took cifs_server_lock() after an
    exiting clean_demultiplex_info() released the transport could
    queue a mid that the exit dequeued and completed, then overwrote
    its state with MID_REQUEST_SUBMITTED and, as the mid was handed
    over, waited for it forever. SMB1's allocate_mid() doesn't queue a
    mid anymore once the server is exiting, like SMB2 already does,
    and under mid_lock the state only moves from
    MID_REQUEST_ALLOCATED to MID_REQUEST_SUBMITTED and the callbacks
    are only installed if the callback didn't run yet. An RFC1002
    negative session response still dequeues the mids without that
    lock and completes them with MID_RC (set under mid_lock now),
    normally after its reconnect, but right away if the server is
    exiting, so such a mid keeps MID_RC and gets the compound
    callback, or isn't waited for in vain. is_smb_response() keeps
    the order of the mids and sets MID_RC for all of them before the
    callbacks, like cifs_abort_connection().
  - Patch 10 (v8: 9): the wait for the pending mids checks
    pending_mid_q under mid_queue_lock, which also orders it with the
    removal of the last mid, so the barrier on every mid removal is
    gone.
  - Patch 11 (v8: 10): cifs_sync_mid_result(), __smb2_find_mid() and
    dequeue_mid() use __delete_mid_locked() instead of their own
    copies, the wakeup helper of patch 10 is static now.
  - Patches 7 and 8: Cc Aurelien Aptel, who reviewed 8eecd1c2e5bc.
  - Patch 13 (v8: 12): READ_ONCE() for the new reads of the smbdirect
    status and first_error that run without the lock of the writer.
  - Patch 16 (v8: 15): reco_wait_done() reads tcpStatus with
    READ_ONCE().
  - Patch 17 (v8: 16): open_cached_dir() only picks a channel once it
    needs to send something, not for a cached fid.
  - Patch 19 (v8: 18): cifs_tcon_opens_dropped() reads need_reconnect
    with data_race() as well and computes the channel mask only once,
    the comment explains why it ignores bits above the channel count,
    unlike CIFS_ALL_CHANS_NEED_RECONNECT().

Changes in v8 (thanks to the reviews by Sashiko and Claude):

  - New patch 6: noblocksend is a no-op (an ignored option), sends and
    the NetBIOS session response receive block instead of polling with
    msleep(). This also fixes the NetBIOS reconnect of root file system
    mounts, which fails since commit 80f49404968d in v7.4-rc1 turned
    the -EAGAIN of the session request sent during the non-blocking
    connect into -ECONNRESET.
  - New patch 7: root file system mounts connect blocking as well, the
    noblockcnt flag and the unused rootfs flag of the mount context are
    gone.
  - Patch 15 (v7: 13): the IPv6 link-local cases in which the bind()
    or the connect fails with -EINVAL count as no usable route: a
    link-local srcaddr without scope id, a link-local server address
    without scope id and without a device bound by the srcaddr, or
    with a scope id that doesn't match that device.
  - New patch 18: a server close when the tcon or the whole session
    needs a reconnect (not when only a single channel of a multichannel
    session is broken) isn't sent, retried by serverclose_work() or
    replayed by __SMB2_close() anymore: smb2_reconnect() fails it,
    before and after waiting for the reconnect and after getting the
    session_mutex, and with retrans __SMB2_close() checks it again right
    before sending a replay. Before, the replay spun a CPU on hard
    mounts. The other retries wait on response_q instead of sleeping
    250 ms each, and not after the last one anymore, a dying tcon ends
    the current wait early.

Changes in v7 (thanks to the reviews by Sashiko and Claude):

  - Patches 8 and 17: a mid that got an interim response
    (STATUS_PENDING) counts as handed over as well, it shows that the
    request reached the server. If a mid was handed over after a
    failed send, ask for the reconnect that completes it, a failed
    send doesn't always do it, e.g. not for -EAGAIN from smbd_send()
    after the request was posted.
  - Patch 17: an SMB1 oplock release without a response
    (CIFS_NO_SRV_RSP) is checked in the same way under
    cifs_server_lock() right after the send, also a successful one, so
    a reconnect can't dequeue the mid in between, which let the
    callback return the credits a second time.
  - Patch 13: -EINVAL counts as a local error if there is no usable
    route, e.g. from the bind() of an IPv4-mapped srcaddr with
    net.ipv6.bindv6only.
  - Patch 16: smb_send_kvec() also gives up on an error once the
    server is exiting, instead of retrying with uninterruptible sleeps
    while cifsd waits for the server mutex. Fixes: dc96f01d54cc, which
    added the reconnect from cifs_check_receive().
  - New patch 19: plain bools instead of bitfields for the mid flags.

Changes in v6 (thanks to the reviews by Sashiko and Claude):

  - New patch 8: cifs_call_async() no longer cleans up after a failed
    send, if the response was already handled, a bug Sashiko reported
    separately. When it removes the mid, it wakes up
    clean_demultiplex_info() like delete_mid() since patch 7.
  - New patch 16: clean_demultiplex_info() releases the transport
    under cifs_server_lock(), another bug Sashiko reported separately.
    Together with the server references of patches 3 and 14 it also
    covers a channel that is removed while a request is still sending.
    It disconnects the transport first with the new
    cifs_shutdown_transport(), so that a send waiting for credits or
    TCP send space doesn't keep cifsd waiting for the lock. The
    reconnect uses it as well, and SMB1 lets cifsd reconnect after a
    failed signature check instead of doing it in the request, so that
    only cifsd changes the transport. The 125 ms sleep before the
    release is gone.
  - Patch 7: the 125 ms sleep after the callbacks of the remaining mids
    is gone as well.
  - New patch 17: the same race as in patch 8 for compound_send_recv(),
    found by the review of patch 8.
  - New patch 18, found by the reviews of patch 16: cifsd read from a
    NULL socket after a failed cifs_reconnect_once(), and a socket
    whose bind or RFC1001 session setup failed was reused.
  - Patch 10 (was 9): after a failed rdma_resolve_addr() or
    rdma_listen() look at a recorded error under the handler lock with
    the new smbdirect_socket_wait_handler_error(), as the rdma_cm
    changes the state of the cm_id under it before it calls the handler,
    smbdirect_socket_listen() returns a recorded error instead of
    -EINVAL, and the expected event is set together with the handler.
    The initial handler maps an address change to -ECONNABORTED like the
    connect and listen handlers and logs the expected events with
    smbdirect_log_rdma_event() at INFO level instead of pr_err().
    smbdirect_socket_set_initial_parameters() and
    smbdirect_socket_set_kernel_settings() return the recorded error
    instead of warning, as the initial handler changes the status of a
    bound socket. smbdirect_connect() logs the addresses only after the
    status check.
  - Patch 13 (was 12): a srcaddr of the other address family than the
    server address, net.ipv6.bindv6only with an IPv4-mapped server
    address and no removed IPv6 srcaddr with net.ipv6.ip_nonlocal_bind
    count as a local error. The route check is skipped for the remaining
    DFS targets once one of them failed remotely. The commit message
    mentions that an RDMA device reset counts as local.

Changes in v5:

  - Patch 4: the decrypt offload work drops its server reference in a
    new wrapper work function smb2_decrypt_offload_work() instead of
    at the end of smb2_decrypt_offload(), so that the patch also
    applies with the switch of cifs to a bvecq in linux-next. The
    behavior doesn't change.
  - Rebased on the smbdirect patches of ksmbd-for-next, which are now
    based on v7.4-rc6.

Changes in v4:

  - Patch 9: smbdirect_connect() and smbdirect_socket_listen() now
    check the error and the status, change the status and replace the
    initial rdma_cm handler under the handler lock, which closes the
    remaining window v3 left for a separate change. An event that
    arrives after the handler was replaced is recorded by the new
    handler, smbdirect_connect_resolve_addr() and
    smbdirect_socket_listen() return that error instead of -EINVAL or
    success. This needs smbdirect_socket_set_status() from
    ksmbd-for-next, so v4 is based on it.
  - Patch 13: the __free() variables are declared in the if blocks
    where they get their value, as include/linux/cleanup.h recommends.

Changes in v3 (thanks to the review by Sashiko):

  - Patch 2: move obj_refs out of the read-mostly cacheline with
    tcpStatus, ops and vals, which cifsd reads for every received
    PDU, into the 4 byte hole after req_lock, next to credits and
    in_flight, which are written for each request anyway. The size of
    struct TCP_Server_Info doesn't change.
  - Patches 6, 7 and 8: the Fixes tags point to the 2005 commits that
    replaced the interruptible sleeps of Linux-2.6.12-rc2, which the
    SIGKILL of cifsd ended, with msleep(), instead of Linux-2.6.12-rc2.
  - New patch 9: the initial rdma_cm handler of smbdirect cleared the
    cm_id and returned -ESTALE, which lets the rdma_cm free it. With
    the bind of patch 11 a device removal can arrive before the
    connect, so keep the cm_id and record the error instead.
  - Patch 10: Fixes: d1f187656797, which added smbdirect_connect().
  - Patch 12: a native IPv6 srcaddr with an IPv4-mapped server address
    counts as missing route, and a link-local srcaddr is checked on
    the device of its scope id, which is also the output interface.
  - New patch 13: v2 waited in the replay back-off on the channel
    server from cifs_pick_channel(), which had no reference, so a
    channel torn down at the same time could be freed while waiting on
    its response_q. cifs_pick_channel() now returns it with a
    reference, which also covers all other users of the channel
    server.
  - Patch 14 (was patch 9 in v2): unchanged apart from the commit
    message, moved on top of patch 13, which it needs.

Changes in v2 (thanks to the reviews by Sashiko and Claude):

  - New patch 1: a decrypted mid added back while the server exits
    was never completed.
  - New patches 2-5: the wakeup in "smb: client: wait for pending
    mids instead of sleeping 46 seconds" (now patch 7) let cifsd free
    the server while the waking request still used it. The race
    already existed with the 46 second sleep, the new patches fix it.
  - Patch 6: the wait between reconnect attempts is a helper used by
    both reconnect loops.
  - Patch 7: add a barrier between removing the mid and checking for
    CifsExiting, so that cifsd can't miss the wakeup, and also wake up
    cifsd when __smb2_find_mid() removes the last mid, e.g. from
    smb2_decrypt_offload().
  - Patch 8 ("smb: client: add cifs_server_wait_for_exit_ms()"): also
    Fixes: 665e18794804, which added the sleep after a negative
    RFC 1002 session response, and a note why it carries the Fixes tag
    of the replay back-off patch. The reconnect loops keep the wait
    of patch 6, which also ends when another reconnect succeeded.
  - Patch 9: only record the shared back-off of a write retry pass if
    it wasn't ended early because the server of the subrequest is
    exiting, and let the reopen retry back off on the primary server
    of the session, not on the channel of the subrequest.
  - New patches 10 and 11: let SMB Direct connections use srcaddr=,
    so that the route check of patch 12 looks at the address actually
    used, smbdirect returns -EAFNOSUPPORT for a srcaddr= of another
    family.
  - Patch 12: -EADDRNOTAVAIL, -ENETUNREACH, -EHOSTUNREACH and -EACCES
    only count as a local error if a route lookup to the server fails,
    with the same inputs as the TCP connect, as they also come from
    ICMP errors of a router on the way. A removed IPv6 srcaddr is
    checked explicitly, as the IPv6 route lookup doesn't. The counter
    is an atomic_t, as SMB1 also reconnects from a request. IPC tcons,
    e.g. the one used for DFS referrals, keep waiting as before.
    -EAFNOSUPPORT (e.g. IPv6 disabled) and -EPERM (a cgroup BPF
    program denied the connect or bind) are local errors as well. For
    DFS a reconnect attempt only counts as failed locally if all
    targets failed locally.

v8: https://lore.kernel.org/linux-cifs/cover.1797416283.git.metze@samba.org/
v7: https://lore.kernel.org/linux-cifs/cover.1797017646.git.metze@samba.org/
v6: https://lore.kernel.org/linux-cifs/cover.1796995434.git.metze@samba.org/
v5: https://lore.kernel.org/linux-cifs/cover.1796897634.git.metze@samba.org/
v4: https://lore.kernel.org/linux-cifs/cover.1796819475.git.metze@samba.org/
v3: https://lore.kernel.org/linux-cifs/cover.1796592506.git.metze@samba.org/
v2: https://lore.kernel.org/linux-cifs/cover.1796391093.git.metze@samba.org/
v1: https://lore.kernel.org/linux-cifs/cover.1796142565.git.metze@samba.org/

As discussed for v4, the series should go through cifs-next, Namjae,
please review the smbdirect patches 13 and 14.

Base: 0d62f9f0148d ("smb: smbdirect: don't warn if a teardown races
with the connection setup"), which is in v7.4-rc7 now, the series
applies there as well.

Stefan Metzmacher (24):
  smb: client: don't add a decrypted mid back to an exiting server
  smb: client: use kref for the TCP_Server_Info object references
  smb: client: install the cancelled callback only if the callback
    didn't run
  smb: client: let in-flight requests hold a TCP_Server_Info reference
  smb: client: let the decrypt offload work hold a TCP_Server_Info
    reference
  smb: client: let channels hold a reference of the primary server
    struct
  smb: client: stop polling the socket with sleeps for noblocksend
  smb: client: use a blocking connect for root file systems too
  smb: client: stop waiting between reconnect attempts once the server
    exits
  smb: client: wait for pending mids instead of sleeping 46 seconds
  smb: client: don't let cifs_call_async() clean up after a handled
    response
  smb: client: add cifs_server_wait_for_exit_ms()
  smb: smbdirect: don't let the initial rdma_cm handler free the cm_id
  smb: smbdirect: fail a connect from another address family
  smb: client: let SMB Direct connections use the srcaddr= mount option
  smb: client: soft mounts only wait until a reconnect attempt failed
    locally
  smb: client: let cifs_pick_channel() return the channel server with a
    reference
  smb: client: use cifs_server_wait_for_exit_ms() for the replay
    back-off
  smb: client: don't sleep between server close retries while
    reconnecting
  smb: client: don't release the transport under a sending request on
    exit
  smb: client: don't let compound_send_recv() clean up after a response
  smb: client: don't read from or reuse a failed socket
  smb: client: don't share a byte between the mid flags
  smb: client: pass MSG_WAITALL in cifs_readv_from_socket()

 fs/smb/client/cached_dir.c    |  14 +-
 fs/smb/client/cifsfs.c        |   2 -
 fs/smb/client/cifsglob.h      |  84 +++++-
 fs/smb/client/cifsproto.h     |  31 +++
 fs/smb/client/connect.c       | 499 +++++++++++++++++++++++++++++-----
 fs/smb/client/file.c          | 106 ++++++--
 fs/smb/client/fs_context.c    |  11 +-
 fs/smb/client/fs_context.h    |   3 -
 fs/smb/client/link.c          |   6 +-
 fs/smb/client/misc.c          |  48 +++-
 fs/smb/client/sess.c          |   2 -
 fs/smb/client/smb1transport.c |  23 +-
 fs/smb/client/smb2inode.c     |  17 +-
 fs/smb/client/smb2ops.c       |  69 +++--
 fs/smb/client/smb2pdu.c       | 199 ++++++++++----
 fs/smb/client/smb2transport.c |   2 +
 fs/smb/client/smbdirect.c     |  31 +++
 fs/smb/client/smbdirect.h     |   2 +
 fs/smb/client/transport.c     | 431 ++++++++++++++++++++++++-----
 fs/smb/smbdirect/accept.c     |  10 +-
 fs/smb/smbdirect/connect.c    |  70 +++--
 fs/smb/smbdirect/internal.h   |   1 +
 fs/smb/smbdirect/listen.c     |  39 ++-
 fs/smb/smbdirect/socket.c     |  98 +++++--
 24 files changed, 1455 insertions(+), 343 deletions(-)


base-commit: 0d62f9f0148dc449ca1ef41cfd48d47f7329f6c8
-- 
2.43.0

