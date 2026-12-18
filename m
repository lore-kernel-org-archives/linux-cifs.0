Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613375;
	b=vfyBrI2f6G2heFEU0NAsaeVSTOVmGi8lMmi5ZNSyNM+HwfoE8f8BkE3bZKNILykDtueO
	 AGUfJYvHIMRaXaudgIiHxVkb/pm4WSNOkpMEJCKobzKwhkzzRwjw4HH3oHAxalcwOOm6f
	 pZq352g8VW8QrZgV2jlN6xVNBnFB/DZSbZRBcmMr0ZNPbyp5JmGhDI9QMGYxTNkGJH4mQ
	 qpMeqs1U+7m2rvZrFWSLPRf1cAj1ZqLoPvAL1fP3WdoPuWJVRw1PPgpQESYjRZhV7wItQ
	 Y93RVrBb74x6Fmr/rLppcG6d+GlRHE+ckyabTFiL+Kfhgg2WoNYrunRHZuSGQjfW0kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613375;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5uBytTrXn7vTeWxTl1SXtkhVE1xr5HLo+3P3KwdFoMM=;
	b=tPc0bX9OJp4ikXF8sMbFav49kzAy/0tV11YHWn6XcC8ztGyfVT4a/Otyf2PwZyrudrb1
	 NTRDDVvqPvllDHA9lbCEMrDLJcC+h+3VH1B5p40Nq0GCinGEjyJERImGCy/Q6LsK6ahv2
	 v+aO5bjPuZ6zADrUSTRaFomNITvn7E7gAvkWCfOvY1jmtLFhP8XDzfU67VkIC5S11AWTr
	 pdQuZx53Zuhk72iAN5pxQUtbkYbcCmzgdZSPA9dSTXzbb4lpyWN1m99uPzUejMO1Qay6C
	 hq3f9k69/wMaFtaFIxdky68tVIpYh4LvCceCiIhyUYAV1UgfrR6JvrLV1AXeKdZBZfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mchbIlr6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8969E606A32E
	for <linux-cifs@vger.kernel.org>; Fri, 18 Dec 2026 17:02:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mchbIlr6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 536271F000DB;
	Fri, 18 Dec 2026 17:02:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797613375;
	bh=5uBytTrXn7vTeWxTl1SXtkhVE1xr5HLo+3P3KwdFoMM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=mchbIlr6O1RIZpdlv6xoVZaCg9swVqF+st019G3bxFrGxJ41XvKnR8nmND7IfyH/X
	 dgMvcBNtVodKat5qbsUroaVJ6MUKicQfqe3BRCb5gcJttR4qM0rB39WbFuoRbv3cMG
	 31yWnRh5KX0FolIIUxf/5B7E16xjsyYPcopiKSE2kZwqogyZaL2dr7B+tQKd8S1riy
	 eW22NI6NTY+9LKvmM4QmkZYffaSsVW33Li5CP0DFryg94P5jbTnrBJq7VAXJFk61Zm
	 giMbKsWa36Bl4mu+ZKc5aB4+ozlnVSzoOQjEakF6L5e1YwtEcpvGqiec3d4y+Z251v
	 zpsDJp/By9TBw==
Message-ID: <sashiko-outbox-278248@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/3] ksmbd: destroy the request workqueues after the
 transports are stopped
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261218164720.3543720-1-sashal@kernel.org>
References: <20261218164720.3543720-1-sashal@kernel.org>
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
Date: Fri, 18 Dec 2026 17:02:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: ipc_msg_send_request() sends RPC_CLOSE after
  genl_unregister_family()
--

commit 69b015a7025fd4626cda491eadaad230527e1efe
Author: Sasha Levin <sashal@kernel.org>

ksmbd: destroy the request workqueues after the transports are stopped

This commit moves ksmbd_workqueue_destroy() after
ksmbd_conn_transport_destroy() during shutdown and adds an ipc_msg_stopped
flag so IPC requests fail once the generic netlink family is unregistered,
while still sending RPC_CLOSE messages without waiting for a reply.

> diff --git a/fs/smb/server/transport_ipc.c b/fs/smb/server/transport_ipc.c
> index c108828262381..0000cd4892653 100644
> --- a/fs/smb/server/transport_ipc.c
> +++ b/fs/smb/server/transport_ipc.c

[ ... ]

> @@ -619,6 +621,15 @@ static void *ipc_msg_send_request(struct ksmbd_ipc_m=
sg *msg, unsigned int handle
>  	init_waitqueue_head(&entry.wait);
> =20
>  	down_write(&ipc_msg_table_lock);
> +	if (ipc_msg_stopped) {
> +		up_write(&ipc_msg_table_lock);
> +		/* The daemon still has to free the pipe; no reply can arrive. */
> +		if (msg->type =3D=3D KSMBD_EVENT_RPC_REQUEST &&
> +		    (((struct ksmbd_rpc_command *)msg->payload)->flags &
> +		     KSMBD_RPC_CLOSE_METHOD))
> +			ipc_msg_send(msg);
> +		return NULL;
> +	}
>  	entry.handle =3D handle;
>  	hash_add(ipc_msg_table, &entry.ipc_table_hlist, entry.handle);
>  	up_write(&ipc_msg_table_lock);

[Severity: Medium]
Is it valid to call ipc_msg_send() here after genl_unregister_family() has
already removed ksmbd_genl_family.id from genl_fam_idr?

ksmbd_ipc_release() sets ipc_msg_stopped only after
genl_unregister_family() frees the family ID while leaving it populated in
ksmbd_genl_family.id.  If the freed ID is reused by another family, the
message or ksmbd.mountd's reply can be misrouted.

Returning NULL here also makes __session_rpc_close() log a spurious
"Unable to close RPC pipe" error for every open pipe during shutdown.
An in-flight KSMBD_RPC_OPEN_METHOD woken with NULL in
ksmbd_session_rpc_open() can also leak the pipe handle in ksmbd.mountd.

Because ksmbd_ipc_release() leaves ksmbd_tools_pid set, if ksmbd.mountd
exited before module unload, an unprivileged local user in init_net can
bind that portid via netlink_bind() and receive teardown IPC metadata.

Tearing down the transports and request workqueues before unregistering
ksmbd_genl_family (after blocking new startups and cancelling heartbeats)
would avoid sending netlink messages on an unregistered family and remove
the KSMBD_RPC_CLOSE_METHOD special case.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218164720.3543=
720-1-sashal@kernel.org?part=3D1
