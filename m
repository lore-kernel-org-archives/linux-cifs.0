Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825213;
	b=1ci0r1PLmCKLFOOcJeq1kg8HfO51+4A6dGyvtqNPdOTyT4raJi7Bhxt9sq+TpGW48CLe
	 gZcnAqdEQoU4GbBbIo9lK3GhkUEow62uZYFqYrq4qPuwtUK0eVtKOcm40BAV7inyyL5Sq
	 KLRiu0o6ViiaxpkkTlLRLNVDUswUno+Bipih4pzv2M/DrwQO4K6NS9ShQMfYqgPKJdoJ1
	 Lg5XiF/PQu9/cxA15zV3CM0RPsnmkp4qlJKG+M4JLlPgGQkhaHW8K/2XROoYCCMfRxAjd
	 McaCHC7nC8zuYDcdizR3NaqouIcAoH8LdjTmm71JsVnfVOqmlqcYp5TVb7/tXSSGvyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825213;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=VolTsSRDOLQYxOnNcIREhlfSnV7ra3mbmaxfhMCLV3Q=;
	b=xXraOlKl7ukYppizLm0cnvuZOhfiU26vs0GVecWAWIbh6XjOb8jq5q/ILY2p+vW886Hk
	 U5tnE1nKU5lkhsDpSv9gAvE6Y+soEhH++6/2MV4UVpqAMsMLGibaXk3doA5YEaZT+gFhi
	 FxVSH28qMxsCMIQiqNv7lJ48XTl03BIz7uuP8vL/p/LemsRGgIq1cLSl+BZ8DQmnNtKbh
	 t4rG8arb724wMersoyHa9NQ+yM3jSSoLN32nOHJ8QXAU2FqbH4ke8ioM8wFP6pRILMnTt
	 CIRk+ium7nwssClkJUxUgF42EGkB+GUgy4Fq1kRMKMwrbB7LOR3r1r4k+N93GsuaHCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=qqA40g95;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A274606A31D;
	Wed,  9 Dec 2026 14:06:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A274606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=qqA40g95
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=VolTsSRDOLQYxOnNcIREhlfSnV7ra3mbmaxfhMCLV3Q=; b=qqA40g95i2g1PobrJ7It/MssVZ
	YYqWhaSz6JkJ5+7Hb2KTtX4H9V+imG4XYikNEfmsBehTYuomkGC3cgSxpiEcBsTmvOI6b3so5OSgP
	bPBM6KTTBNSeKEf2UMErk0TMYwxzkc/yr/P5bguUvVXGjHzltbyVNuP2LYSTpi7La8Nf5e1WUxCc0
	xlLFVojtiDHinj/+P7o1ytRgnve2PjKeGh3yDldI4iQRihMsE3uxP+v65loIRn1snvt0LCD/kXmUF
	V1pIJ+7JNdOUNKQ21WZJ0nZ3ArrJKAGkhrCzJ1kCGO6tUIb+KGZvKneGF6RdpiS53TQwDeTkLx/UX
	VmTYmVQ16hSYWUZBRVa7vGmGTLnPGaqb0W8lRW6feqkRlrGuL15o3PF0XJqBiExSnM05acCG/EWKV
	sVErCiXalMVZVo420JuNx1266Ao0HbzIR7wBOeBf35UvfSU8fl2/BpNQ2rMxAGIfQrWID7T4o8+ro
	Amm4M7x4DFAWHa264Ii0xQv5;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xbIJl-00000001bZN-3SV2;
	Wed, 09 Dec 2026 14:06:49 +0000
Message-ID: <bc0442a9-b9f5-432f-ad5f-6145ad2280de@samba.org>
Date: Wed, 9 Dec 2026 15:06:49 +0100
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/14] smb: client: don't sleep through reconnects and
 umount
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
 Bharath SM <bharathsm@microsoft.com>, Eduard Zateev
 <hackerowskiy@gmail.com>, Aurelien Aptel <aaptel@nvidia.com>,
 linux-cifs@vger.kernel.org, samba-technical@lists.samba.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <cover.1796819475.git.metze@samba.org>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <cover.1796819475.git.metze@samba.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Namjae,

could you bring ksmbd-for-next up to v7.4-rc6? A rebase is as good
as a merge of v7.4-rc6 for me, whatever you prefer.

This series needs smbdirect_socket_set_status() from ksmbd-for-next
and is based on the client fixes from cifs-fixes-7.4-rc6.

ksmbd-for-next is still based on v7.4-rc4, so there's currently no
public tree the series applies to completely: on ksmbd-for-next only
patches 1-12 apply, patch 13 conflicts in SMB2_open() with

   d07b26fe7c1c ("smb: client: fix -EACCES when creating read-only file without O_EXCL")

That's also the reason Sashiko is not able to apply the patches,
so there's no Sashiko review of this series yet.

The following smbdirect series depend on the same combination, so
having ksmbd-for-next on v7.4-rc6 would help for them as well.

Thanks!
metze

Am 09.12.26 um 13:53 schrieb Stefan Metzmacher:
> Hi Paulo, hi Namjae,
> 
> these remove fixed sleeps from the client's reconnect and shutdown
> paths, which delayed e.g. an umount after the server or the local
> address went away.
> 
> The first five patches fix the lifetime of struct TCP_Server_Info,
> which the rest relies on: since commit 482c117c6dbe ("smb: client:
> hold server info until cifsd exits") only the session side and the
> cifsd thread hold references, so cifsd frees the struct at the end
> of clean_demultiplex_info() while in-flight requests may still use
> it, which the 46 second sleep only made unlikely:
> 
>    - Don't add a decrypted mid back to pending_mid_q while the server
>      is exiting, clean_demultiplex_info() may already have completed
>      the pending mids, so nobody would complete it.
> 
>    - Convert the references to a kref with get/put helpers.
> 
>    - Let every mid hold a server reference, and compound_send_recv()
>      and cifs_call_async() one across the whole request.
> 
>    - Let the decrypt offload work hold one, it uses the server before
>      it owns a mid.
> 
>    - Let a channel hold a reference of its primary server struct.
> 
> Eduard: these build on your commit, which is already in mainline and
> stable, the session side and cifsd remain holders as before.
> 
> The rest:
> 
>    - The reconnect loops slept 3 seconds between attempts, also when
>      the server was already exiting; wait on server->response_q
>      instead.
> 
>    - clean_demultiplex_info() slept 46 seconds if mids were still
>      pending; wait until they are gone instead (with the same maximum).
> 
>    - Add cifs_server_wait_for_exit_ms() and use it for the retry and
>      RFC 1002 sleeps in the demultiplex thread. The two 125 ms sleeps
>      in clean_demultiplex_info() stay.
> 
>    - cifs_pick_channel() returns the channel server with a reference,
>      which the callers drop when they are done with it, netfs read and
>      write subrequests when they are freed. Before, nothing but the
>      srv_count of the session held the channel server, so a channel
>      removed during a request could be freed while the request still
>      used it.
> 
>    - The replay back-off uses cifs_server_wait_for_exit_ms() on that
>      referenced server instead of msleep(), so it ends once the server
>      is exiting.
> 
>    - SMB Direct connections ignored the srcaddr= mount option, bind
>      the smbdirect socket to it like the TCP connect does, and let
>      smbdirect fail a connect from an address of another family with
>      -EAFNOSUPPORT like TCP. A srcaddr= without an RDMA device now
>      fails with -ENODEV instead of being ignored. As the bound cm_id is
>      attached to an RDMA device before the connect, the initial
>      rdma_cm handler of smbdirect must not let the rdma_cm free it on
>      a device removal anymore.
> 
>    - Soft mounts give up waiting for the reconnect once the next
>      reconnect attempt failed with a local error (e.g. the address was
>      removed: -ENETDOWN, -ENODEV, -EAFNOSUPPORT, -EPERM, or
>      -EADDRNOTAVAIL, -ENETUNREACH, -EHOSTUNREACH, -EACCES if there is
>      no usable route to the server) instead of 10 seconds per target;
>      short outages like a server restart or ICMP errors from a router
>      on the way still keep waiting.
> 
> The long fixed sleeps in the reconnect, exit and replay paths are gone
> for all transports. Giving up early on local errors doesn't depend on
> the transport either: the classification only looks at the error of
> the failed reconnect attempt and at the local routing table for the
> server's IP address, and smbdirect passes the rdma_cm status of a
> failed connect through like the TCP connect does. For SMB Direct the
> route check is only an approximation, it uses the inputs of the TCP
> connect, iWARP uses port 5445 instead.
> 
> Not addressed here, possible follow-ups:
> 
>    - Since every mid and request holds a server reference,
>      clean_demultiplex_info() wouldn't need to wait for pending_mid_q
>      to drain at all anymore, which would also remove the wakeup and
>      barrier on every mid removal. I kept the wait, it still gives
>      in-flight requests the chance to complete normally.
> 
>    - Each request now does at least 4 atomic operations on the shared
>      server reference count (2 + 2 per mid of a compound), which could
>      matter for many CPUs doing small I/O to one server. The reference
>      count is in the cacheline that is written for each request anyway
>      (credits, in_flight, req_lock), but taking the mid reference only
>      when a mid is handed off (cancelled or async) or a percpu_ref
>      would reduce the number of atomic operations. Together with that,
>      __cacheline_group_begin()/__cacheline_group_end() around the
>      read-mostly fields and the fields written for each request, with
>      CACHELINE_ASSERT_GROUP_MEMBER() checks, could keep that layout from
>      being broken by later changes.
> 
>    - The replay back-off is still open-coded at about 25 places,
>      like the msleep() it replaces, just calling
>      cifs_server_wait_for_exit_ms() now. Folding it into
>      smb2_should_replay() would be a cleanup on its own.
> 
> These patches were developed with the help of Claude (Anthropic),
> which was used for code analysis, writing parts of the code and the
> commit messages. I reviewed all changes and take full responsibility
> for them.
> 
> Testing: on our RDMA test setup (TCP and SMB Direct over rxe, mlx5 and
> irdma with RoCEv2, and siw, cxgb4 and irdma with iWARP, against ksmbd)
> soft mounts give up after the next failed reconnect for an unreachable
> or prohibit route and a cgroup BPF program denying the connect (IPv4
> and IPv6), and keep waiting about 10 seconds for a stopped ksmbd, ICMP
> errors from the server and a local firewall REJECT. Mounts with
> srcaddr= work over SMB Direct and fail for an address without RDMA
> device, removing the address or setting the link down lets an umount
> finish after the reconnect failed, killing the processes with pending
> mounts and reconnects works, and ksmbd restarts under I/O reconnect as
> before. xfstests show no new failures over any of them. With siw the
> cases with a removed address, a down link or a blocked route need
> "RDMA/siw: abort the connection if data stays unacknowledged for 4
> seconds", a siw fix for linux-rdma, which isn't posted yet, otherwise
> siw only notices the broken connection after about 2 minutes. The DFS
> part of patch 12 wasn't tested, there's no DFS setup there. v4 passed
> the same tests again on the base below.
> 
> Changes in v4:
> 
>    - Patch 9: smbdirect_connect() and smbdirect_socket_listen() now
>      check the error and the status, change the status and replace the
>      initial rdma_cm handler under the handler lock, which closes the
>      remaining window v3 left for a separate change. An event that
>      arrives after the handler was replaced is recorded by the new
>      handler, smbdirect_connect_resolve_addr() and
>      smbdirect_socket_listen() return that error instead of -EINVAL or
>      success. This needs smbdirect_socket_set_status() from
>      ksmbd-for-next, so v4 is based on it.
>    - Patch 13: the __free() variables are declared in the if blocks
>      where they get their value, as include/linux/cleanup.h recommends.
> 
> Changes in v3 (thanks to the review by Sashiko):
> 
>    - Patch 2: move obj_refs out of the read-mostly cacheline with
>      tcpStatus, ops and vals, which cifsd reads for every received
>      PDU, into the 4 byte hole after req_lock, next to credits and
>      in_flight, which are written for each request anyway. The size of
>      struct TCP_Server_Info doesn't change.
>    - Patches 6, 7 and 8: the Fixes tags point to the 2005 commits that
>      replaced the interruptible sleeps of Linux-2.6.12-rc2, which the
>      SIGKILL of cifsd ended, with msleep(), instead of Linux-2.6.12-rc2.
>    - New patch 9: the initial rdma_cm handler of smbdirect cleared the
>      cm_id and returned -ESTALE, which lets the rdma_cm free it. With
>      the bind of patch 11 a device removal can arrive before the
>      connect, so keep the cm_id and record the error instead.
>    - Patch 10: Fixes: d1f187656797, which added smbdirect_connect().
>    - Patch 12: a native IPv6 srcaddr with an IPv4-mapped server address
>      counts as missing route, and a link-local srcaddr is checked on
>      the device of its scope id, which is also the output interface.
>    - New patch 13: v2 waited in the replay back-off on the channel
>      server from cifs_pick_channel(), which had no reference, so a
>      channel torn down at the same time could be freed while waiting on
>      its response_q. cifs_pick_channel() now returns it with a
>      reference, which also covers all other users of the channel
>      server.
>    - Patch 14 (was patch 9 in v2): unchanged apart from the commit
>      message, moved on top of patch 13, which it needs.
> 
> Changes in v2 (thanks to the reviews by Sashiko and Claude):
> 
>    - New patch 1: a decrypted mid added back while the server exits
>      was never completed.
>    - New patches 2-5: the wakeup in "smb: client: wait for pending
>      mids instead of sleeping 46 seconds" (now patch 7) let cifsd free
>      the server while the waking request still used it. The race
>      already existed with the 46 second sleep, the new patches fix it.
>    - Patch 6: the wait between reconnect attempts is a helper used by
>      both reconnect loops.
>    - Patch 7: add a barrier between removing the mid and checking for
>      CifsExiting, so that cifsd can't miss the wakeup, and also wake up
>      cifsd when __smb2_find_mid() removes the last mid, e.g. from
>      smb2_decrypt_offload().
>    - Patch 8 ("smb: client: add cifs_server_wait_for_exit_ms()"): also
>      Fixes: 665e18794804, which added the sleep after a negative
>      RFC 1002 session response, and a note why it carries the Fixes tag
>      of the replay back-off patch. The reconnect loops keep the wait
>      of patch 6, which also ends when another reconnect succeeded.
>    - Patch 9: only record the shared back-off of a write retry pass if
>      it wasn't ended early because the server of the subrequest is
>      exiting, and let the reopen retry back off on the primary server
>      of the session, not on the channel of the subrequest.
>    - New patches 10 and 11: let SMB Direct connections use srcaddr=,
>      so that the route check of patch 12 looks at the address actually
>      used, smbdirect returns -EAFNOSUPPORT for a srcaddr= of another
>      family.
>    - Patch 12: -EADDRNOTAVAIL, -ENETUNREACH, -EHOSTUNREACH and -EACCES
>      only count as a local error if a route lookup to the server fails,
>      with the same inputs as the TCP connect, as they also come from
>      ICMP errors of a router on the way. A removed IPv6 srcaddr is
>      checked explicitly, as the IPv6 route lookup doesn't. The counter
>      is an atomic_t, as SMB1 also reconnects from a request. IPC tcons,
>      e.g. the one used for DFS referrals, keep waiting as before.
>      -EAFNOSUPPORT (e.g. IPv6 disabled) and -EPERM (a cgroup BPF
>      program denied the connect or bind) are local errors as well. For
>      DFS a reconnect attempt only counts as failed locally if all
>      targets failed locally.
> 
> v3: https://lore.kernel.org/linux-cifs/cover.1796592506.git.metze@samba.org/
> v2: https://lore.kernel.org/linux-cifs/cover.1796391093.git.metze@samba.org/
> v1: https://lore.kernel.org/linux-cifs/cover.1796142565.git.metze@samba.org/
> 
> This v4 is based on ksmbd-for-next, as patch 9, and with it patch 11,
> needs smbdirect_socket_set_status() and 75b3dff2b69f ("smb: smbdirect:
> don't let the connection setup overwrite a teardown status") from
> there. So I'd propose to merge the whole series through
> ksmbd-for-next, with your Acked-by for the client patches. Namjae,
> Paulo, which way do you prefer?
> 
> Base: d7613773b8d6, a merge of ksmbd-for-next 26855f3110fe ("ksmbd: do
> not read past a directory entry name in __query_dir()") and v7.4-rc6,
> as the client patches need the smbd_conn fixes of cifs-fixes-7.4-rc6,
> which ksmbd-for-next doesn't have yet. It merges cleanly with
> linux-next, including the switch of cifs to a bvecq in
> smb2_decrypt_offload().
> 
> Stefan Metzmacher (14):
>    smb: client: don't add a decrypted mid back to an exiting server
>    smb: client: use kref for the TCP_Server_Info object references
>    smb: client: let in-flight requests hold a TCP_Server_Info reference
>    smb: client: let the decrypt offload work hold a TCP_Server_Info
>      reference
>    smb: client: let channels hold a reference of the primary server
>      struct
>    smb: client: stop waiting between reconnect attempts once the server
>      exits
>    smb: client: wait for pending mids instead of sleeping 46 seconds
>    smb: client: add cifs_server_wait_for_exit_ms()
>    smb: smbdirect: don't let the initial rdma_cm handler free the cm_id
>    smb: smbdirect: fail a connect from another address family
>    smb: client: let SMB Direct connections use the srcaddr= mount option
>    smb: client: soft mounts only wait until a reconnect attempt failed
>      locally
>    smb: client: let cifs_pick_channel() return the channel server with a
>      reference
>    smb: client: use cifs_server_wait_for_exit_ms() for the replay
>      back-off
> 
>   fs/smb/client/cached_dir.c    |   6 +-
>   fs/smb/client/cifsglob.h      |  14 +-
>   fs/smb/client/cifsproto.h     |  25 +++
>   fs/smb/client/connect.c       | 317 ++++++++++++++++++++++++++++++++--
>   fs/smb/client/file.c          |  46 +++--
>   fs/smb/client/link.c          |   6 +-
>   fs/smb/client/misc.c          |  48 ++++-
>   fs/smb/client/smb1transport.c |   2 +
>   fs/smb/client/smb2inode.c     |  17 +-
>   fs/smb/client/smb2ops.c       |  46 +++--
>   fs/smb/client/smb2pdu.c       | 147 ++++++++++------
>   fs/smb/client/smb2transport.c |   2 +
>   fs/smb/client/smbdirect.c     |  16 ++
>   fs/smb/client/transport.c     | 116 +++++++++++--
>   fs/smb/smbdirect/accept.c     |  10 +-
>   fs/smb/smbdirect/connect.c    |  57 ++++--
>   fs/smb/smbdirect/listen.c     |  24 ++-
>   fs/smb/smbdirect/socket.c     |  33 +++-
>   18 files changed, 769 insertions(+), 163 deletions(-)
> 

