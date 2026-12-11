Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997959;
	b=SfyqCZLydSNwAwsypwEjlpDc+0KVoDHHpq7Yjbh/3lTxMe+z6826FBPz2m+IGS8dtmcq
	 xpZ7mo+ykaP8dLPtQ5JfnXclX2tB5mjBUzKjOC2ycqF8Ygqx2VcTddch2NCWVYMPxZ/xT
	 uCPZxcqqeRgnG8tycd4pcj4+3WJ6le6TPyzThaLilzQIP6RQoI22JxPP4t2kXIbDYDhzD
	 tmk9srIR/HFobLxnh5mXXXazSz0/MDIHNXkssAyMMGhpbTjvZBfS3cK9mmgGWHN4e+vGC
	 i1J2tp0ZP6vNiEbp8/kf0WzwCV0cn9b9jrD2lbH7C47UrOSycthK/YdqE0Gi7dIHgIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997959;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=unzp1tVlqGoursbSpBU01RmPAaj+gh07R/V6O6zs084=;
	b=pBqKq7YCQCVzlg5/Pr069HvjUwij+bK7uYtWMi/HIPMR/GuXc9h2aVBoBjj2I19HIl9L
	 mmC1QWxT0BBtgJStN0i8BZxX2aLQvGIY/96W1YcNxdBLp5PScbQdEmgVfumww66oYjCea
	 +15tvJdU2/OsFejxvP5Ovo9JacAAIFHP45wqF32H59gbx1oxSgrWhHZ9wFwWOu32Zrkjb
	 Md/+Xx41K8BlhNSQdh/yxjBzAu3/r9kxW5Lo0VEwgMttSVqnKbkYNKEW7kR1Tt01rDLU4
	 2zFyeS0/T3+l624DLWHEaE9aspepnKQCjyCc+WqLx8uYpVUJzLJadjeCRniVQhgKY6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJNpuP1q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 594F4606A335
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 14:05:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YJNpuP1q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 217E31F00A07;
	Fri, 11 Dec 2026 14:05:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796997959;
	bh=unzp1tVlqGoursbSpBU01RmPAaj+gh07R/V6O6zs084=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YJNpuP1q6+xubDuuJkpQhyUUJUFmsdTvD6CErK8qabR5qCC3FaPGxss6e9QLukxCn
	 E5SoIyAO3f10KXBFa4ccIbHFs7r9vzb/UVCq9Ldu7vlrtNMI98XNyr35G2QMf6Dlvj
	 vTZ7rRJuQ4jRjtPUo+3GU3TibleagGsSYuy7XElKtwSOA33FWtQdMM/J38ibOela6D
	 I2EHa0ByfP41f9yKN4JHeSjUXgu3zFKurX8AlzNnMxNo/ni6hY8o072xnJDqNAHaru
	 aD51iHsWy+ZSR5Ni2B/GZbTr/ZxSh0EhLwnBz1Xyri/nm9YEVTVcXqceGFIbHP0eAw
	 I1EDIHsxiV+gg==
Message-ID: <sashiko-outbox-263613@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 08/18] smb: client: don't let cifs_call_async() clean
 up after a handled response
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stefan Metzmacher" <metze@samba.org>, linux-cifs@vger.kernel.org
In-Reply-To: <28c077d7c1c944b444aaeec021f44282b4cddef2.1796995435.git.metze@samba.org>
References: <cover.1796995434.git.metze@samba.org>
 <28c077d7c1c944b444aaeec021f44282b4cddef2.1796995435.git.metze@samba.org>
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
Date: Fri, 11 Dec 2026 14:05:58 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] smb: client: __cifs_call_async() lacks reconnect when
  handed_over is true
--

commit 2fba78a620513e610e1f55a71a00d0f23ee7bcec
Author: Stefan Metzmacher <metze@samba.org>

smb: client: don't let cifs_call_async() clean up after a handled response

This commit takes an extra reference on the mid in __cifs_call_async()
before queueing it and checks cifs_mid_handed_over_locked() after a
failed send, returning 0 instead of deleting the mid if another thread
has already found or dequeued it.

> diff --git a/fs/smb/client/transport.c b/fs/smb/client/transport.c
> index 04e1e0f668e85..4f1f912178194 100644
> --- a/fs/smb/client/transport.c
> +++ b/fs/smb/client/transport.c

[ ... ]

> @@ -781,19 +815,55 @@ __cifs_call_async(struct TCP_Server_Info *server, s=
truct smb_rqst *rqst,

[ ... ]

> +		 * A mid that was only looked up, e.g. for an interim
> +		 * response, gets its callback when the connection is
> +		 * reconnected, which always happens after a failed send
> +		 * of a request that reached the server.
> +		 */
> +		spin_lock(&server->mid_queue_lock);
> +		/* the reference of the request and ours */
> +		handed_over =3D cifs_mid_handed_over_locked(server, mid, 2);
> +		if (!handed_over)
> +			__delete_mid_locked(server, mid);
> +		spin_unlock(&server->mid_queue_lock);
> +
> +		if (handed_over) {
> +			rc =3D 0;
> +		} else {
> +			revert_current_mid(server, mid->credits);
> +			server->sequence_number -=3D 2;
> +			release_mid(server, mid);
> +		}
>  		cond_sock_shutdown(server);
>  	}

[Severity: Medium]
Can this leave mid stranded on server->pending_mid_q if smb_send_rqst()
fails without signaling a reconnect?

Several error paths in smb_send_rqst() return an error while leaving
server->tcpStatus as CifsGood and server->need_sock_shutdown false, such
as __smb_send_rqst() returning -EAGAIN after a send timeout with
total_len =3D=3D 0.

While CPU0 is in smb_send_rqst(), a peer can send an unsolicited
STATUS_PENDING frame for the sequential MessageId:

CPU0                              cifsd
__cifs_call_async()
  list_add_tail(&mid->qhead, ...)
  smb_send_rqst()
                                  smb2_find_mid()  /* refcount =3D 3 */
                                  cifs_read_from_socket()
  returns -EAGAIN (no reconnect)
  cifs_mid_handed_over_locked()
    /* refcount > 2 -> true */
  rc =3D 0
  cond_sock_shutdown()  /* no-op */
  release_mid()  /* refcount =3D 2 */
                                  cifs_handle_standard()
                                    is_status_pending() -> -1
                                  release_mid()  <-- mid stranded

Because is_status_pending() runs before SMB2 signature verification and
returns -1 without dequeuing mid or running its callback, mid stays on
pending_mid_q with credits held and the netfs subrequest hung as long as
the peer answers SMB2_ECHO.

Calling cifs_signal_cifsd_for_reconnect(server, false) in the handed_over
branch before cond_sock_shutdown(server) would ensure a reconnect always
runs to complete any looked-up mid.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796995434.gi=
t.metze@samba.org?part=3D8
