Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796818603;
	b=ZPWRobfv0sZMdCr/fEKdoZIPpUiYsuht2a6lp14wp2pPDwnt3Tmsc/Fqsgiq0m4mVeFx
	 MYAuWbEz4RErMgzF7AfWDGOFQtyUTS83NkKN3XatZzM2j5LRkpWoJpm0Lu/xrMTWj5lAQ
	 fVf3Dw18EgzOkEQR1vLgH/pOBA8NlHx1exOWHHhldPhr87pnyGimWNg4sozcqs+VAXE1Q
	 LChs56YqApRG+CpxXfodYw+nwb/Mm3qNOFMRBvfJ9GdATCjprJP2rEHVyCxr1yN/mHH92
	 bqVAyE9sMArC2Mc5KLQeT5wYDMUGrztCqFVc6SrE3e/81nZupcTnvUgXF5BUqyKHJjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818603;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zH+cUQ2auqIG3JkHSXa5VwzRnlcLhnl+Gp0NTWMoD5k=;
	b=mWQ05ghFOD6RHu5fZEPbkYrcMDxfxt4nCkkxL2TZ4vFv4r0CmUb7J5+17x7FS+XSm9ls
	 beYKvJo66eP4/WnyHmt1Cv0t19q4FrhFMGBXNL53j3ENOSZ6YzRASXikTV10VEgTO3NLP
	 clSfyRGQ6xSMPp6I+E4fIHKPf8SUfLfLmcc7DWBI+QHZELushqaofUPNvVsZzdoPF/zVl
	 p0P9nvQnx2Gn8wjLzvj3skYPbfcEPFA962RkYc3EZZIoj6SMydVta3Jta45sYZ2g6zWdT
	 ZMF0Sjlp3IcEzY918Y16PsU/YHT6qH0APT+NpKDuIt2gx8XjVRdSjj0sOQLXKeYjdEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8i158bU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CE7F606A32F
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 12:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f8i158bU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03FCF1F00A07
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 12:16:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796818603;
	bh=zH+cUQ2auqIG3JkHSXa5VwzRnlcLhnl+Gp0NTWMoD5k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=f8i158bUVR4BngjljA5zcn9GbuNtOyLCb0QQMBffy3aQTz6bM6UmrymiiyXCzwUoU
	 7YippRYeV6yh/kC+XxlrTTe04d0RYT6NRguwC7CR1TwQLoLopJSWls1EsL6sbSFVi8
	 sYY4Oiie9fQgDsy3rPaaJ0GeePV7HltTbOKOMnoNRC9zNXi7C6FLr6dDiWtCCXlZr9
	 RRmECMFYPtPjBpRRQVIJhsb94SZoUVuh8LpPJtW8F7Y0cZOO1xGnmMCKciY5G0W3af
	 Bp7At8xDVmYhP7xHYutOLQAGoTeyMlLWeere9i0WpZok9NcCdrUxkNPdpiUi4WhaMX
	 6GCP7lkE+vZnQ==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5552751333so120416566b.3
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 04:16:42 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGRkK4W/R7qfYWYUj9wPVZudXTsiQl86m86KlX3WI5LU6Q79pK9uuulIX8aRQRpfa/gkZ0F+/UtpO2X@vger.kernel.org
X-Gm-Message-State: APuU4Z++akBSXBQapC3D58weRGW6mO4GX4y+8atG1dUtWFDCbyh3Av/p
	tRN3gol6cytSUoYV1iET2zRPQAhkN250dhYeP2EkftFBCQy96SHKQ63lNSPysr/NjC9hKgl+V+1
	CNksnkgucC998yecR5X6lwrCyM5GVoxY=
X-Received: by 2002:a17:906:9fd0:b0:c40:231:6eab with SMTP id
 a640c23a62f3a-c559644a379mr202691466b.16.1796818601641; Wed, 09 Dec 2026
 04:16:41 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209084812.364-1-luob87709@gmail.com>
In-Reply-To: <20261209084812.364-1-luob87709@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 9 Dec 2026 21:16:29 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_B6cKT0MSOCU_qKfOqTT3KnY4=R9tOEdeM80-igGOf2w@mail.gmail.com>
X-Gm-Features: Aa3M54reOHo2E-xQ18UUNVwkQIa1vagnbRVPExEmA_2IpJuN-sMeBwSFp_W-4Xc
Message-ID: <CAKYAXd_B6cKT0MSOCU_qKfOqTT3KnY4=R9tOEdeM80-igGOf2w@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: fix deadlock between startup_lock and ipc_timer_work
To: luob87709@gmail.com
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 5:48=E2=80=AFPM Bin Luo via B4 Relay
<devnull+luob87709.gmail.com@kernel.org> wrote:
>
> From: Bin Luo <luob87709@gmail.com>
>
> ksmbd_ipc_soft_reset() acquires startup_lock and then calls
> cancel_delayed_work_sync(&ipc_timer_work) while holding it. However,
> ipc_timer_heartbeat() calls __ipc_heartbeat(), which acquires
> startup_lock when a heartbeat request fails. This creates an AB-BA
> deadlock between startup_lock and ipc_timer_work:
>
>   CPU0                                CPU1
>   ----                                ----
>   ksmbd_ipc_soft_reset()              ipc_timer_heartbeat()
>     mutex_lock(&startup_lock)           __ipc_heartbeat()
>                                           mutex_lock(&startup_lock)
>     cancel_delayed_work_sync(&ipc_timer_work)
>
> This is reproducible via Generic Netlink startup followed by a hard
> reset through /sys/class/ksmbd-control/kill_server while the heartbeat
> worker is executing, triggering lockdep's circular locking warning:
>
>   WARNING: possible circular locking dependency detected
>   init/1 is trying to acquire lock:
>   ((work_completion)(&(&ipc_timer_work)->work)) at: __flush_work+0x52a/0x=
c40
>   but task is already holding lock:
>   (startup_lock) at: ksmbd_ipc_soft_reset+0x17/0x40
>   which lock already depends on the new lock.
>   -> #1 (startup_lock):
>          ipc_timer_heartbeat+0x301/0x440
>   -> #0 ((work_completion)(&(&ipc_timer_work)->work)):
>          cancel_delayed_work_sync+0x85/0xb0
>          ksmbd_ipc_soft_reset+0x2d/0x40
>          kill_server_store+0x62/0x230
>
> Fix this by ensuring server_conf.state is set to SERVER_STATE_RESETTING
> (when still configurable) and clearing ksmbd_tools_pid under
> startup_lock, then dropping startup_lock before calling
> cancel_delayed_work_sync(&ipc_timer_work). Because handle_startup_event()
> checks ksmbd_server_configurable() under startup_lock, no concurrent
> startup event can reschedule ipc_timer_work while the reset is in
> progress.
>
> Also re-check ksmbd_server_running() under startup_lock in
> __ipc_heartbeat() after a failed heartbeat request and return 0 when
> the server is no longer running, so an in-flight heartbeat that fails
> because ksmbd_ipc_soft_reset() just zeroed ksmbd_tools_pid does not log
> a spurious timeout error or queue a stale SERVER_CTRL_TYPE_RESET work
> item.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Bin Luo <luob87709@gmail.com>
Applied it to #ksmbd-for-next.
Thanks!
