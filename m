Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502471;
	b=VKAkYyzuHN6FjuQc0W6FvIi21ZQq2eazmvF1geISPzAYOEtdFQZG0s9lgZ7AjKxcJ48X
	 YXVfazE6IDAYEo7M8J93b8eBA3sPPhF/KWNrNsVJrSF1+J/5ZDN4xys4vNRX7/HKLXc78
	 GTVbbKcNjdrJ5vbhYTWeWZ/cOaqOkQ6svfHDG2ODPBai/8HUu1YWCAfn85GENb/xI1TAS
	 DMsIoxDqxtJJ0o7PD8TSzk8JbCEY7/j/sxk5oxhzlbSNuLnhWWlqV4IMsvc14y1+oATiC
	 tkTcQukvFbaf4q3FK8nREFyVMkMnRnVA4h4ZrTtabl09GpZNZkLlH01ZUZbT6lSwv+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502471;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2P0Xj84fV46AHlZ9ZwJkFPaQFcGZn7BfTCVoRggSkhQ=;
	b=mZEc0ytkOfgkxPpwe7fMbl7DweRzyzSrFQHZ79JkW8yDx5qQAdQYAB/Sn4LoJrwl1rda
	 QIJOswivhsEEgq2pXDmLuLSyTksGuDeZlo7bhqWd31Cz/b3wc7i0QVIV7eJkpw57DsunA
	 wftOXDInv/nNYo3rqBjJGT6g1gzhljV9Orzwn6ygrxWa0PimNklkCpBl5qDe3ljnpLXFU
	 iRJd6q2hQX0JWWopiVjJX7NkDi+b4piBuaB+AhWgodz1QCXdzWiBq7WUmkJhgmBk9Z1Tw
	 tka4zHw9J+vk/jA6k4fI2YsFl5VnRYNAIEJ2Gj6yURb5JX7/dUqoIrA8HhGixtk8KWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxYQHJo1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A304606A330
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxYQHJo1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EA1CB1F000D9;
	Tue, 29 Dec 2026 00:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798502471;
	bh=2P0Xj84fV46AHlZ9ZwJkFPaQFcGZn7BfTCVoRggSkhQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FxYQHJo1dhqHE7tTnamIAe7EYMgxaOJBKbFdyy858vBGBDfgvC9pMbdINkJ8X3FkM
	 pEgn/Q0s6Z23ldMK4HBqsrrFF9EUG8ixt88BDOvCKZ8mP2B0DCZklrnOcdJ3+TXLuH
	 FdK+az1MJqHXvv/bmv04cs7ZM20gqxLYWeJJQ29XuuVLQbkCNoIseblfPhAu2PMpZv
	 jdqYa2CWBs/0F8e0YOs9R9FQLtxhY7J+lYmrO0gUeI1Z10D+U0Ubg7HtzcNc3SKKfU
	 fPUtpE43joDICUHKrlmV7dVNbuePfa/9R/qVc/Xjpx2A8QMliUcMzr8Wifn2Eu9lQH
	 bPPRkksMM7cZg==
Message-ID: <sashiko-outbox-290999@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] smb: smbdirect: don't post RDMA READs that siw
 can't start
Reply-To: sashiko-reviews@lists.linux.dev
To: "Ian Bridges" <icb@fastmail.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261228234707.4104440-2-icb@fastmail.org>
References: <20261228234707.4104440-1-icb@fastmail.org>
 <20261228234707.4104440-2-icb@fastmail.org>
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
Date: Tue, 29 Dec 2026 00:01:10 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: smbdirect: inverted iWARP RDMA READ depth check on cxgb4
--

commit 4632caa705c8649f4c88518a68ce52df09d52401
Author: Ian Bridges <icb@fastmail.org>

smb: smbdirect: don't post RDMA READs that siw can't start

This patch checks the iWARP responder_resources depth on
RDMA_CM_EVENT_ESTABLISHED and sets sp->initiator_depth to 0 when the peer
accepts no RDMA READs, then rejects RDMA READs in
smbdirect_connection_rdma_xmit() when sp->initiator_depth is 0.

> diff --git a/fs/smb/smbdirect/accept.c b/fs/smb/smbdirect/accept.c
> index d9e2fea73e384..0881e862bb6c7 100644
> --- a/fs/smb/smbdirect/accept.c
> +++ b/fs/smb/smbdirect/accept.c

[ ... ]

> @@ -812,6 +813,19 @@ static int smbdirect_accept_rdma_event_handler(struc=
t rdma_cm_id *id,
>  	case RDMA_CM_EVENT_ESTABLISHED:
>  		smbdirect_connection_rdma_established(sc);
> =20
> +		/*
> +		 * With iWARP, responder_resources is the number of RDMA READs
> +		 * that we can start. erdma leaves both values at 0. Set this
> +		 * before the status changes, the negotiation can start then.
> +		 */
> +		if (rdma_protocol_iwarp(id->device, id->port_num) &&
> +		    event->param.conn.initiator_depth &&
> +		    !event->param.conn.responder_resources) {
> +			smbdirect_log_rdma_event(sc, SMBDIRECT_LOG_INFO,
> +						 "peer accepts no RDMA READs\n");
> +			sp->initiator_depth =3D 0;
> +		}

[Severity: Medium]
Does this check miss cxgb4 iWARP devices when the peer accepts no RDMA
READs?

cma_iw_handler() copies iw_event->ird to event->param.conn.initiator_depth
and iw_event->ord to event->param.conn.responder_resources. Unlike siw,
irdma, and qedr, cxgb4 swaps ep->ord and ep->ird:

drivers/infiniband/hw/cxgb4/cm.c:established_upcall() {
	...
	event.event =3D IW_CM_EVENT_ESTABLISHED;
	event.ird =3D ep->ord;
	event.ord =3D ep->ird;
	...
}

When an MPA v2 peer advertises ird =3D 0 over cxgb4, c4iw_accept_cr() clamps
ep->ord to 0 and configures the QP with max_ord =3D 0 while ep->ird stays
non-zero. Because of the swap, the event arrives with initiator_depth =3D=
=3D 0
and responder_resources > 0, leaving sp->initiator_depth non-zero.

ksmbd then still posts RDMA READs to a QP with ord_max =3D 0, causing the
transfer to fail asynchronously and abort the connection instead of failing
only the SMB2 WRITE request.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228234707.4104=
440-1-icb@fastmail.org?part=3D1
