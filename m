Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017911;
	b=xCfSM9NkC2vEtpzO/PpB82yizruad69QmAf+uh9IOcxkKDW+PAoGASRIR5f59h4crln7
	 7Lnui8BvfagbiviMJQQwrRt7HQYfd6fHQJKKRgxUqWkWNXrf0mmDvaQ/Ei+ZFc6VIBPGU
	 Iia1SHzP2ntJCfhbhO/Sr3/x2u96JShs7Q4UIoKSrDHOKfDQppeVHWpm8WPYn09FZ76zK
	 QeUMCfkBESd1jJEsEdaLKOYuq4XgAOkcRV2JsQzu9mjXg172UwF9PZRkO8ntiXiabEht9
	 +Jb02tt/XsG4kww0q7C7jikJxug2JV7okvtlNxY9aK7YqxpxGDPlDbhOqnXxf+dIE3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017911;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IdEiQraJuHDIt1dNBf6Ad4DHzd3gytZRPm1jSm8+vNE=;
	b=g5dEjfjqKC6aIeQ+IRRVgcCqqOkZfXIezyT5aPulwrO6yqYBwlU7ZblYufoCdPlDefTn
	 afIqxzWQICmyeUbfiNxFFwQvB1sdoP/22ZV1FbxyLNqhkE1ZQdjGsPV6vHwA3Nq0vEl1L
	 3rE+4ErY4WQTtP0+kHUBJLu88S3/zETohR99ulcC6W61PBtHy2dUPMJ7yQwls+N7iy3nL
	 7M1DiMoq9eT/+Hn3Yv0ky/89x5dR4LEmlp660V3C/6M0UseCu6jZ4zzx4ecSLWKowZ7BO
	 Vdjzg4tQ5hhDubNJKbjCEo5wIsr05JEXvY9S3SOhc+KUZ2ZdEacCWXRWsxnJl7UlGjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b="kp6cZ/L1";
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A402606A31A;
	Fri, 11 Dec 2026 19:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A402606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=kp6cZ/L1
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=Message-ID:Date:Cc:To:From;
	bh=IdEiQraJuHDIt1dNBf6Ad4DHzd3gytZRPm1jSm8+vNE=; b=kp6cZ/L168b/NtIkAxjLXHLzCd
	Bzxdc+6h0mHEGnH553ghj10lUu6RcWBtGpLceuQe/o0SwUVz93GyrnvqlfXgLscOJSCj2dAV4d9cc
	eiPDSRuhjJCXmpxoismal9ootHAXka3fo/L+LdabCGpM50D/kpQYFdMp/pCXFf8y7zrAdSvtpX/J6
	+qCQLg3VMSuNHZ+UaRZqFiyplOfaLs8UnLq4laMi3QMbsYNvZLHQdR7+J3I9NAi67KgBfRDYEjlVn
	Pzox4fDg4RMtKx5j4xieyD4Csf7aTVwetyY6CIKgPhfs1k2ZyJOktLgteQ5QPFS9e5DzRddK+2tnb
	8dtnQMjvNed4uwyCDre1X+WiJiXZVaEeGHI01XWECu9ZEYaleeeFxk+wsHGx8lwVlPSySIgetxY+2
	8GqY23y5os9qfKj2iNgBC93eFO7C9M6Nj9uq/3HbypTFXt6SmDLU+Rn2C7NrVuRa9RWEzfhX6NAti
	iv0Bg6IcVA/+QHfkXVkqodNy;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xc6Rl-00000002Hf4-1tSL;
	Fri, 11 Dec 2026 19:38:25 +0000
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
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v7 00/19] smb: client: don't sleep through reconnects and umount
Date: Fri, 11 Dec 2026 20:37:58 +0100
Message-ID: <cover.1797017646.git.metze@samba.org>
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
address went away.

The first five patches fix the lifetime of struct TCP_Server_Info,
which the rest relies on: since commit 482c117c6dbe ("smb: client:
hold server info until cifsd exits") only the session side and the
cifsd thread hold references, so cifsd frees the struct at the end
of clean_demultiplex_info() while in-flight requests may still use
it, which the 46 second sleep only made unlikely:

  - Don't add a decrypted mid back to pending_mid_q while the server
    is exiting, clean_demultiplex_info() may already have completed
    the pending mids, so nobody would complete it.

  - Convert the references to a kref with get/put helpers.

  - Let every mid hold a server reference, and compound_send_recv()
    and cifs_call_async() one across the whole request.

  - Let the decrypt offload work hold one, it uses the server before
    it owns a mid.

  - Let a channel hold a reference of its primary server struct.

Eduard: these build on your commit, which is already in mainline and
stable, the session side and cifsd remain holders as before.

The rest:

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
    in clean_demultiplex_info() are not needed anymore with patches 7
    and 16.

  - cifs_pick_channel() returns the channel server with a reference,
    which the callers drop when they are done with it, netfs read and
    write subrequests when they are freed. Before, nothing but the
    srv_count of the session held the channel server, so a channel
    removed during a request could be freed while the request still
    used it.

  - The replay back-off uses cifs_server_wait_for_exit_ms() on that
    referenced server instead of msleep(), so it ends once the server
    is exiting.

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

  - clean_demultiplex_info() released the socket or the SMB Direct
    connection without cifs_server_lock(), under which requests may
    still be sending, it waits for them now like
    cifs_abort_connection(), after it disconnected the transport,
    which wakes up such a send, e.g. one that waits for credits.

  - compound_send_recv() returned the credits a second time after a
    failed send, if the demultiplex thread already handled a response,
    like cifs_call_async() before patch 8, and so did an SMB1 oplock
    release if a reconnect dequeued its mid after the send.

  - After a failed cifs_reconnect_once() cifsd read from a NULL socket,
    and a socket whose bind or RFC1001 session setup failed was
    reused by the next attempt, which then failed again and again.

  - The flags of a mid were bitfields in one byte, but written under
    different locks, so an interrupted request could lose
    deleted_from_q set by a reconnect and remove the mid from the
    reconnect's private list.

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
    to drain at all anymore, which would also remove the wakeup and
    barrier on every mid removal. I kept the wait, it still gives
    in-flight requests the chance to complete normally.

  - Each request now does at least 4 atomic operations on the shared
    server reference count (2 + 2 per mid of a compound), which could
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
    than these patches, but patches 8 and 17 wait for such a handed
    over mid after a failed send now, where they returned an error
    before.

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
part of patch 13 wasn't tested, there's no DFS setup there. v4 passed
the same tests again on the base below, v5 only restructures patch 4,
and v6 and v7 passed them as well.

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

v6: https://lore.kernel.org/linux-cifs/cover.1796995434.git.metze@samba.org/
v5: https://lore.kernel.org/linux-cifs/cover.1796897634.git.metze@samba.org/
v4: https://lore.kernel.org/linux-cifs/cover.1796819475.git.metze@samba.org/
v3: https://lore.kernel.org/linux-cifs/cover.1796592506.git.metze@samba.org/
v2: https://lore.kernel.org/linux-cifs/cover.1796391093.git.metze@samba.org/
v1: https://lore.kernel.org/linux-cifs/cover.1796142565.git.metze@samba.org/

As discussed for v4, the series should go through cifs-next, Namjae,
please review the smbdirect patches 10 and 11. Patch 10, and with it
patch 12, needs smbdirect_socket_set_status() and 869dfd99deef ("smb:
smbdirect: don't let the connection setup overwrite a teardown status")
from ksmbd-for-next, which Namjae will send upstream with the other
smbdirect patches, so cifs-next needs them before this series.

Base: 0d62f9f0148d ("smb: smbdirect: don't warn if a teardown races
with the connection setup"), the last of the smbdirect patches in
ksmbd-for-next, which is also in next-20261210, where the series
applies as well.

Stefan Metzmacher (19):
  smb: client: don't add a decrypted mid back to an exiting server
  smb: client: use kref for the TCP_Server_Info object references
  smb: client: let in-flight requests hold a TCP_Server_Info reference
  smb: client: let the decrypt offload work hold a TCP_Server_Info
    reference
  smb: client: let channels hold a reference of the primary server
    struct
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
  smb: client: don't release the transport under a sending request on
    exit
  smb: client: don't let compound_send_recv() clean up after a response
  smb: client: don't read from or reuse a failed socket
  smb: client: don't share a byte between the mid flags

 fs/smb/client/cached_dir.c    |   6 +-
 fs/smb/client/cifsglob.h      |  34 ++-
 fs/smb/client/cifsproto.h     |  29 +++
 fs/smb/client/connect.c       | 417 ++++++++++++++++++++++++++++++----
 fs/smb/client/file.c          |  46 ++--
 fs/smb/client/link.c          |   6 +-
 fs/smb/client/misc.c          |  48 +++-
 fs/smb/client/smb1transport.c |  14 +-
 fs/smb/client/smb2inode.c     |  17 +-
 fs/smb/client/smb2ops.c       |  60 +++--
 fs/smb/client/smb2pdu.c       | 147 +++++++-----
 fs/smb/client/smb2transport.c |   2 +
 fs/smb/client/smbdirect.c     |  31 +++
 fs/smb/client/smbdirect.h     |   2 +
 fs/smb/client/transport.c     | 333 +++++++++++++++++++++++----
 fs/smb/smbdirect/accept.c     |  10 +-
 fs/smb/smbdirect/connect.c    |  65 ++++--
 fs/smb/smbdirect/internal.h   |   1 +
 fs/smb/smbdirect/listen.c     |  37 ++-
 fs/smb/smbdirect/socket.c     |  94 ++++++--
 20 files changed, 1142 insertions(+), 257 deletions(-)


base-commit: 0d62f9f0148dc449ca1ef41cfd48d47f7329f6c8
-- 
2.43.0

