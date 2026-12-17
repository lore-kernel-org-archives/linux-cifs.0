Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517315;
	b=ITCfRbt4r2KASI+pE5fQvQ/uUX3AVmyy/vdSOCaV2O9a2T7qAWifXDPOdwixMzfKhPjX
	 gVSrm7eBmtYvh56iqa+fUJSitNlNQsOS7L2RA39LEGEwwKANgG8H+Wwgkah1kB7rr7LFx
	 ESjsntrCAntAxhCPUQ5M7gDw9jn1uEHnUN3Q+eLvlcLDmkHNtYRBc9w6mdqPWj16GViZm
	 pEdEzn4gnHPmpS2z9HSFG5K2FaO68BODXR33TjvbkI3ODf3lAynAPEy8o9s3L4d41A0uk
	 +Z9MGlPUXX3juH6jptLn40hIWw2/gyzU7aW1IombxgLue+yG5tyYtebMhE1GKLwP2GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2vqqFEzpFVX5HQR7g58jpzbCbfRoTRakV0XoiDJeQJM=;
	b=jUEzsYUVmjKYKV0liHiqAJvBgJD7OD8FZ2tIIRzI4kLMu1n6lSnZgaSckouzjrQtbPIH
	 onYuIEg+1E3o5qSqrRwqkfb4P4qhSYhwSxPMa7YTezvGOL9uOUihVRB5Uv60IclbKqykK
	 RYBMSnJpIzeWAOQfYfLmOtV6xYGdlAfY77cOWHlVBx4RgYQq6OPRNMiTNUN5sCgDrffsb
	 iqW1WJAtXcxbClqfzN5MjMPsHM9JfGCdeTxZM2rCEhcqwDI85V/wIMZmNGp0VY7yNPJIC
	 cDmxvT0a5++iM/VcFK1IaWJ08Fa7YXA5g+hFYV8pgfkxrfh+OkOLdg2f5oxwRMIQKhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrgJxo4Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA76606A329
	for <linux-cifs@vger.kernel.org>; Thu, 17 Dec 2026 14:21:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VrgJxo4Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8C911F01567;
	Thu, 17 Dec 2026 14:21:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517314;
	bh=2vqqFEzpFVX5HQR7g58jpzbCbfRoTRakV0XoiDJeQJM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VrgJxo4YqOpN09OqKQGc46ETUKf3UqMYAvaSMH1W+zOecSgKUhfSI69M/jh6N1VPk
	 d3Jkgy04AS6ydkMaH+ezweO/Tr97njElIEbPJYRKZNQy4v7YiIgu8go3mrxHX7ngh7
	 2l//SrfHItQT8ovDz1k2RqvTh3XtnA+jtL2GzVyVN0eh5UdbmEEhWJ9JGHQ8FSTULd
	 7JEg9GDtSAZrVdUfDTDfsMeLxrwuGahsjQlYc77ZmLIbHKrUDS2inTHdXFlTc9vzPk
	 qEC4lTLuhXth2FFIFabVvmLN60AUNYejlP0QId+JMEmEmyJCWvwfKcn84ZoPh5/1Bf
	 RX/MhQ4bkBjJQ==
Message-ID: <sashiko-outbox-275478@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 3/3] ksmbd: support SMB2 quotas through mountd
Reply-To: sashiko-reviews@lists.linux.dev
To: "Namjae Jeon" <linkinjeon@kernel.org>, linux-cifs@vger.kernel.org
In-Reply-To: <20261217140223.337686-3-linkinjeon@kernel.org>
References: <20261217140223.337686-1-linkinjeon@kernel.org>
 <20261217140223.337686-3-linkinjeon@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 14:21:54 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Medium] ksmbd: smb2_get_info_quota() rejects combined SidList and
  StartSid
- [Medium] ksmbd: fp->quota_lock held across IPC blocks cancel and
  teardown
- [Medium] ksmbd: missing error backoff in ksmbd_ipc_quota_probe()
  causes IPC storms
- [Low] smb: unused FILE_SYNCHRONOUS_IO_*_LE macros in common smb2pdu.h
--

commit c708b486855fc915e4eb2fd2aac230ab5b344561
Author: Namjae Jeon <linkinjeon@kernel.org>

ksmbd: support SMB2 quotas through mountd

This commit adds SMB2 user quota queries, enumeration, and limit updates
backed by ksmbd.mountd over Netlink, along with volume quota capability
probing and state queries.

[ ... ]

> diff --git a/fs/smb/common/smb2pdu.h b/fs/smb/common/smb2pdu.h
> index f9a8862cb3d42..a81af5d96af01 100644
> --- a/fs/smb/common/smb2pdu.h
> +++ b/fs/smb/common/smb2pdu.h
> @@ -1137,8 +1137,8 @@ struct smb2_server_client_notification {
>  #define FILE_WRITE_THROUGH_LE		cpu_to_le32(0x00000002)
>  #define FILE_SEQUENTIAL_ONLY_LE		cpu_to_le32(0x00000004)
>  #define FILE_NO_INTERMEDIATE_BUFFERING_LE cpu_to_le32(0x00000008)
> -/* FILE_SYNCHRONOUS_IO_ALERT_LE		cpu_to_le32(0x00000010) should be zero,=
 ignored */
> -/* FILE_SYNCHRONOUS_IO_NONALERT		cpu_to_le32(0x00000020) should be zero,=
 ignored */
> +#define FILE_SYNCHRONOUS_IO_ALERT_LE	cpu_to_le32(0x00000010)
> +#define FILE_SYNCHRONOUS_IO_NONALERT_LE	cpu_to_le32(0x00000020)
>  #define FILE_NON_DIRECTORY_FILE_LE	cpu_to_le32(0x00000040)

[Severity: Low]
Are FILE_SYNCHRONOUS_IO_ALERT_LE and FILE_SYNCHRONOUS_IO_NONALERT_LE still
needed?  Neither macro is referenced anywhere under fs/smb/, and this hunk
drops the comments noting that those CreateOptions flags should be zero and
ignored.

[ ... ]

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 8174a7ae82645..83fdc490c6cc7 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> +static int smb2_get_info_quota(struct ksmbd_work *work,
> +			       struct smb2_query_info_req *req,
> +			       struct smb2_query_info_rsp *rsp)
> +{

[ ... ]

> +	/* MS-SMB2 3.3.5.20.4: ignore StartSid when SidListLength is nonzero. */
> +	if (list_len) {
> +		if (list_len !=3D in_len - sizeof(*query)) {
> +			rc =3D -EINVAL;
> +			goto out_fd;
> +		}
> +		count =3D smb2_quota_list_count(query->SidBuffer, list_len, false);

[Severity: Medium]
Should this check be list_len > in_len - sizeof(*query) rather than !=3D?

When a client populates both SidList and StartSid in SidBuffer (or adds
trailing padding after SidList), in_len - sizeof(*query) is larger than
list_len, so this rejects the request with STATUS_INVALID_PARAMETER instead
of ignoring StartSid as MS-SMB2 3.3.5.20.4 specifies.

[ ... ]

> +		mutex_lock(&fp->quota_lock);
> +		if (start_len) {
> +			struct ksmbd_quota_response dq;
> +			u32 uid;
> +
> +			rc =3D smb2_quota_sid_to_uid(query->SidBuffer + start_off,
> +						 start_len, &uid);
> +			if (rc) {
> +				rc =3D -EINVAL;
> +				goto out_scan_done;
> +			}
> +			/* StartSid must identify an existing quota entry. */
> +			ipc_req->command =3D KSMBD_QUOTA_GET;
> +			ipc_req->uid =3D uid;
> +			rc =3D ksmbd_ipc_quota_request(work, ipc_req, &dq, deadline);
> +			if (rc =3D=3D -ENOENT)
> +				rc =3D -EINVAL;
> +			if (rc)
> +				goto out_scan_done;
> +			next_id =3D uid + 1;
> +		} else {
> +			next_id =3D query->RestartScan ? 0 : fp->current_quota_id;
> +		}
> +
> +		nr =3D 0;
> +		if (next_id !=3D U32_MAX) {
> +			ipc_req->command =3D KSMBD_QUOTA_GET_NEXT;
> +			ipc_req->uid =3D next_id;
> +			nr =3D ksmbd_ipc_quota_batch(work, ipc_req, entries, count, deadline);

[Severity: Medium]
Can holding fp->quota_lock across the quota IPC calls stall SMB2_CANCEL and
multichannel connection teardown?

When two concurrent quota enumeration requests arrive for the same handle f=
p,
the second worker blocks uninterruptibly in mutex_lock(&fp->quota_lock)
without registering on conn->ipc_wait_q.

While the first worker waits on mountd for up to KSMBD_QUOTA_TIMEOUT (30s),
SMB2_CANCEL cannot wake the second worker, and if its multichannel connecti=
on
disconnects, ksmbd_conn_handler_loop() stalls waiting for conn->r_count to
reach zero.

[ ... ]

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index c108828262381..7eb75d5056cf2 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c

[ ... ]

> +int ksmbd_ipc_quota_probe(struct ksmbd_work *work)
> +{

[ ... ]

> +		/*
> +		 * A caller's permission or signal error says nothing about the
> +		 * share. Back off on a daemon timeout only if this request did
> +		 * not spend part of its budget waiting for another probe.
> +		 */
> +		cache =3D !ret || ret =3D=3D -EOPNOTSUPP || ret =3D=3D -ENOSYS ||
> +			ret =3D=3D -ESRCH || (ret =3D=3D -ETIMEDOUT && !waited);
> +	}
> +	mutex_lock(&share->quota_probe_lock);
> +	if (cache && generation =3D=3D ipc_quota_generation()) {
> +		share->quota_probe_status =3D ret;
> +		share->quota_probe_generation =3D generation;
> +		share->quota_probe_expires =3D jiffies + QUOTA_PROBE_CACHE_TIMEOUT;
> +		share->quota_probe_cached =3D true;
> +	}
> +	share->quota_probe_inflight =3D false;
> +	WRITE_ONCE(share->quota_probe_seq, share->quota_probe_seq + 1);
> +	mutex_unlock(&share->quota_probe_lock);
> +	wake_up_all(&share->quota_probe_wait);
> +	return ret;
> +}

[Severity: Medium]
Can uncached probe failures trigger an IPC storm and thundering herd on
share->quota_probe_lock?

Non-caller-specific errors such as -ECONNREFUSED (if mountd exits before the
heartbeat expires) or -ENOBUFS are never cached, and a waiter (waited =3D=
=3D true)
that takes over after a cancelled probe and hits -ETIMEDOUT against a hung
daemon also skips caching.

On each uncached failure, wake_up_all() wakes all N-1 waiters at once, so N
concurrent FS_ATTRIBUTE_INFORMATION queries (including from guest sessions)
serialize into O(N) failing Netlink probes and O(N^2) wakeups and mutex
acquisitions.

Caching transient daemon or transport failures briefly, or using an exclusi=
ve
wakeup when the result is not cached, would avoid the storm.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217140223.3376=
86-1-linkinjeon@kernel.org?part=3D3
