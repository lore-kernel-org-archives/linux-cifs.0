Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541375;
	b=zADpM+tWaV+L6RUCarx5wOj8uYRmLWaVJ8JChSefCOfX7y/GsnqayJHxdjt5cQ4AFVYt
	 pb2mhlNE4fDkcDOg/n/gQXoIYrVPW9GyfLSea9tYV7/naOcP4Lg/FpLkTfMUF2YGhDhrS
	 tFGU3xVd9/VecQeUX4QBepaJqVllNxuCAlpYhqpb4nSGX+AI/mhBIT1uwQPqEzu/cz5nH
	 O/5AGd5EI7gN8LPMpPmMpIfCh3hT76JSnSXHRu7V2rxb+DVPcniPbPWZx6RfTzuFVdHxA
	 407HBBQ49SNf4cR+sXZ7Rr3DENJM1PFxdSJr5CrOa9zclVZMYGl2DhIScUzOhRZIA/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541375;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=z6qKbxYUnTe/bfVb87DV+Tsqb0LxZdNsOHT2LtoIx9E=;
	b=nVaahl7qMmWPNKyGdAiaeANIxQcoKfNFsHl81NbUMjc1Qx9CQYfuSyX4cVO62T2PjJaa
	 Xl24mfUPR+QvS3hT5KXwdIKKUr1ObQQ2Qp7fJMx/uAI9VoBIuif0giuka5QHu4PRy5y09
	 n54QO3231gMGkcs5n7T7BdMvxVl7sOwsiWA470OIP1x08WfcZ7QtuEpRJr6RYjkZCaYWR
	 HdsvIlWIrb+0GgDkCbWnvkkmyIKTs6f3Gwg6v8Ga+90ulIVsngcobnqjXIavKjy69hnaD
	 u+jfI/kWm2tohyN0LcPJEx595Lwl7rrhy6sG9956lFJukUL73LQJsurRhiW6aKF5rug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wj0DjCcL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83390606A31F
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 07:16:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wj0DjCcL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31DFC1F0093B
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 07:16:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796541375;
	bh=z6qKbxYUnTe/bfVb87DV+Tsqb0LxZdNsOHT2LtoIx9E=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Wj0DjCcLCIy2A8KopvASYsTUnX5EBR0HqnS4fmO4C9/VqM5DnERVR1vJgOJrP2h+a
	 X0AcvuJch+AnuLdG33c97J4iL3HruUx9QcQ0+R0fzVXWrn3e75NcC7MZsT0yd4trks
	 KDx3LIpZAKYgtGUSBLQ0AIAxYT0wjpvgGOIPpJlfBwanDHMxR0XsGrn+kHvS2YAEbv
	 raBodierM+KCG+xL5SFmC43cK413UsqNLOyFWJSheyZbaTw7zOB6R+bs2Hs9KG5ROJ
	 XtWZ31Ejs+/+Uc6HiFw7w+ZyvIK+kjGgTRgef899Q3TBJeoWnDDMYZZbXjVQrdNsIV
	 wRmw5Yrb6wjow==
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c50aaad19fbso280906566b.0
        for <linux-cifs@vger.kernel.org>; Sat, 05 Dec 2026 23:16:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHFubnpjcmZwcp+ofhJb6D5owBP/YABm76VKqd3N+NHbVhcAmpC/6AVwBpH5Tp2TNUlyuEpTw8waUqh@vger.kernel.org
X-Gm-Message-State: APuU4Z/7Yg1N4Ul1Ora01wRTTDbTgpVTrDWaRtSCD04RrDeUT5vMGxWw
	NItpU60ryuJ/KNu/bdAm+djHxeRCK79cK2TuoLpXR16pqSCUW7rX7q8jtNVOvWHUuOHj4vq8f+4
	jIcRyFeYmT0q2ud6lhD6GiNuOWMerZus=
X-Received: by 2002:a17:906:8e17:b0:c50:521f:13de with SMTP id
 a640c23a62f3a-c52625222aemr422669666b.35.1796541373872; Sat, 05 Dec 2026
 23:16:13 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204-ksmbd-conn-state-rsp-v3-1-b03e3c81743d@aclaesson.com>
In-Reply-To: <20261204-ksmbd-conn-state-rsp-v3-1-b03e3c81743d@aclaesson.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 6 Dec 2026 16:16:00 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-B6hM4ttW+czNGn98w4dTigQ7zYTCfbv6XUknamFLkXg@mail.gmail.com>
X-Gm-Features: Aa3M54pmEHaO88PXhmh1fyFGOXJmuuH9XKVBZ9xMeS0QQ130UtimG4GckSm0Mn8
Message-ID: <CAKYAXd-B6hM4ttW+czNGn98w4dTigQ7zYTCfbv6XUknamFLkXg@mail.gmail.com>
Subject: Re: [PATCH v3] ksmbd: build a response when the connection state
 stops a request
To: andreas@aclaesson.com
Cc: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	Tom Talpey <tom@talpey.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Ian Bridges <icb@fastmail.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 11:18=E2=80=AFPM Andreas Claesson via B4 Relay
<devnull+andreas.aclaesson.com@kernel.org> wrote:
>
> From: Andreas Claesson <andreas@aclaesson.com>
>
> __process_request() does not run a request when the connection is
> exiting or needs to reconnect. check_conn_state() then writes
> STATUS_CONNECTION_DISCONNECTED at the start of the response buffer,
> through a struct smb_hdr, which is the SMB1 header, and
> __process_request() returns SERVER_HANDLER_CONTINUE, so
> __handle_ksmbd_work() goes on to set the credits and to decide whether
> to sign the response.
>
> Since commit e2b76ab8b5c9 ("ksmbd: add support for read compound") a
> response is only sent if it is pinned with ksmbd_iov_pin_rsp(), and
> check_conn_state() does not pin one.
>
> For a single request nothing is sent. On a session that does not
> require signing nothing is signed either, because the command value
> that is passed to is_sign_req() has not been read yet and is still
> zero, which smb2_is_sign_req() takes for a NEGOTIATE.
>
> For a later command of a compound, that value is still the one of the
> previous command, so a signed compound is signed. The status is not in
> the response of that command either: with the SMB1 layout it overwrites
> part of StructureSize, CreditCharge and the low byte of Status in the
> header of the first response. The signing code then does not find the
> response it is asked to sign:
>
>   WARNING: fs/smb/server/smb2pdu.c:13151 at smb2_get_sign_rsp_iov+0x13d/0=
x260
>   Workqueue: ksmbd-io handle_ksmbd_work
>   Call Trace:
>    smb3_set_sign_rsp+0x2ba/0x510
>    handle_ksmbd_work+0x10a2/0x27a0
>
> A client with a session can trigger this. One connection sends a signed
> compound of a LOCK that blocks and a NEGOTIATE. A second connection
> then sends a SESSION_SETUP with the PreviousSessionId of that session.
> destroy_previous_session() marks the first connection as
> KSMBD_SESS_NEED_RECONNECT and wakes the blocked LOCK, and the NEGOTIATE
> that follows it is stopped by check_conn_state(). A second NEGOTIATE on
> the connection of the compound, which sets it exiting, has the same
> effect on the command after the blocked LOCK.
>
> Build the response with the set_rsp_status() operation, which writes
> the status into the response of the current command and pins an error
> response, and return SERVER_HANDLER_ABORT, as the other early error
> paths of __process_request() do. This skips the credit and signing
> steps of __handle_ksmbd_work(), which must not run for a request whose
> MessageId, CreditCharge and signature have not been checked.
>
> The stopped request is not charged. Its response ends the work, so it
> carries the credits that the earlier commands of a compound were
> granted.
>
> The response is signed only if the request is signed and passes
> validation and the signature check. Otherwise a single request that is
> signed, or whose session requires signing, gets no response, and a
> later command of a compound gets an unsigned response: the previous
> response already points to it, and dropping the message would also
> drop the earlier responses. An encrypted request is answered encrypted,
> as before.
>
> Move the handling of the last response of a compound out of
> is_chained_smb2_message() into smb2_end_compound_rsp(), so that it can
> be used here before signing.
>
> Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
> Assisted-by: Claude:claude-mythos-5-2
> Signed-off-by: Andreas Claesson <andreas@aclaesson.com>
Please check Sashiko's review comments.

https://sashiko.dev/#/patchset/20261204-ksmbd-conn-state-rsp-v3-1-b03e3c817=
43d%40aclaesson.com

Thanks.
