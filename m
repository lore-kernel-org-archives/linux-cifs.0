Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797460161;
	b=awVTrBb9VV9uG6xotzHkkoRDAPsPNaIP1XrC+aRzSrfb0IRHK7eCEjjaI4v+lpLImj2+
	 VGO08YwD+0lcVUrE2x2pM6sIXnu2CnVV1PsnFGYJ5AcFov/omh130b6FQs+2oXzmLFwPd
	 chbVYiqsvEHkMbbZr+QtsIMJFdVYZPMgGBJydu41BQSWtkBJNXnUI8oJay1Dpp8D3PSq8
	 MLR8dJ2SvDPiFZJPExRpeRtUBNp69lEy2ZRfH6lfCdjXlnPjrTMiBnHU0qXYTKVbzlD0I
	 XvIx3gE25P0jjVSYcPaIWMbiBRw3bR9OA2xlV8JUWxcvdb1jIAmkfKCIZbO0rnyk6rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797460161;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=kNsqDEnTJVnMZJvIKqvbD2jNyYDOpHnWM8dPsuq7C3k=;
	b=0uo+v4UASbKvCzVdVR1iiRYj44kye1XCZtjbZL/1iu5dpiflrOUCZskLc7PlVDfGPs1q
	 V73yw3thOvefOvVnWobpbUYox6SDjrmZ2Oo/xCYxjSSuT31WLtoCcaGqmPgo1h7PU19qr
	 VYbc9IT1Dz2Ao1RFPMtqDS2PC8eGVEHm5/z17ZsNRgKcL3uc0zFm/naawOM1yDf/k8mek
	 eA1IUgjpyqGA9VE6ekaemxosW4RQtGfUcs4XOG4zuM6C/sRHkMuyZPQ8ZeZSly7S9xzkV
	 0ce/Ev0P9vPwz5FzY3drqyWbfY770psF23uXgX3INbgB3NFxnGxJv82PnV347Vc5FWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONJg0i+4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4791B606A31D
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 22:29:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ONJg0i+4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECE001F01562
	for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 22:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797460161;
	bh=kNsqDEnTJVnMZJvIKqvbD2jNyYDOpHnWM8dPsuq7C3k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ONJg0i+4Og14vJQRC08Y5/dQFUg3U0krvtBoaqPT/lwgiZrCVjLasbuctJrZFl+fz
	 fYw6aqIfA4ayLVB9F+275+nIImsABg/H326ovOR/TChA3RYWzsZdhkkBaxD/wr7ziD
	 Rp4zzcvZ4EgWXkbm+Xr53sd2bqvEWn26VobOYoSRrljnlzsC4XrDDx+l1VYFPOT4fd
	 s57icb4/k5oNEvfSLMxxTqIiV+j7739CoI027G2qIA+HExoDIZ4lLWsC8jRNdBNsMk
	 UVHNocg0ZioXLiUtD7wDMBUIvgK5D7uWdP/gNpDPerm7dD90hFjlMIbHLB1QUyKdFt
	 xXbDjWB8wfArQ==
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso84321a12.2
        for <linux-cifs@vger.kernel.org>; Wed, 16 Dec 2026 14:29:20 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFviLo7yi6weZXaUa1mzYIgHv8K7l4RgiZhZ7MArIsQ6LgL/PSsnZ0DFO6mtsOUkeI4flCJMFBwqEzw@vger.kernel.org
X-Gm-Message-State: AB4q+uHtfb+ZHHlB+1xLRthWjC7+6CVSda0vDd9ojX+7LAlOMCpWDfSx
	5ltZ6kyx8i+OJkjqz1H0QfEJUnU18B4yHAa/HKDmS4zd/CQvkZCEgdpfsfT+BizgXJw+C8MMVwq
	KxpMCVjhkScb4i5obj68SMj0mmb6l/iA=
X-Received: by 2002:a05:6402:46d5:b0:6c6:953e:427d with SMTP id
 4fb4d7f45d1cf-6c932f2fffdmr2419451a12.8.1797460159602; Wed, 16 Dec 2026
 14:29:19 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216155402.897340-1-sashal@kernel.org>
In-Reply-To: <20261216155402.897340-1-sashal@kernel.org>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 17 Dec 2026 07:29:05 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9P+AZaw_Ai7XthhydgTECwn454UKrLeUe_q1xJiHX0zA@mail.gmail.com>
X-Gm-Features: Aa3M54qYxls8NzQL5WVTm93BBpD_h2R5rG2xsAG3LKpThKR_vaf4WEcRHw04bSI
Message-ID: <CAKYAXd9P+AZaw_Ai7XthhydgTECwn454UKrLeUe_q1xJiHX0zA@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: don't start the server from an init work that a
 reset overtook
To: Sasha Levin <sashal@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, Hyunchul Lee <hyc.lee@gmail.com>, 
	linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 12:54=E2=80=AFAM Sasha Levin <sashal@kernel.org> wr=
ote:
>
> If "hard" is written to /sys/class/ksmbd-control/kill_server just after
> ksmbd.mountd's startup request was accepted, the reset can run before
> the INIT control work that the request queued. The reset detaches the
> daemon and frees the netbios name, server string and work group, and
> the INIT work then starts the transports and sets the state to RUNNING
> anyway. /proc/fs/ksmbd/server shows "running" with all three strings
> "(null)", and the first NTLMSSP SESSION_SETUP from any client that
> reaches the port dereferences the NULL netbios name:
>
>   Oops: general protection fault, probably for non-canonical address 0xdf=
fffc0000000000: 0000 [#1] SMP KASAN NOPTI
>   KASAN: null-ptr-deref in range [0x0000000000000000-0x0000000000000007]
>   CPU: 2 UID: 0 PID: 50 Comm: kworker/2:1 Tainted: G           O        7=
.4.0-rc6 #1 PREEMPT(full)
>   Workqueue: ksmbd-io handle_ksmbd_work [ksmbd]
>   RIP: 0010:strlen+0x1c/0xb0
>   [...]
>   Call Trace:
>    ksmbd_build_ntlmssp_challenge_blob+0x1b1/0x910 [ksmbd]
>    smb2_sess_setup+0x5192/0x8bd0 [ksmbd]
>    handle_ksmbd_work+0xb6b/0x2290 [ksmbd]
>    process_one_work+0x907/0x1650
>    worker_thread+0x4b5/0xd10
>    kthread+0x32f/0x420
>
> In that state a new startup request is also accepted, because no daemon
> is recorded. It starts the transports a second time, which warns
> "notifier callback ksmbd_netdev_event [ksmbd] already registered".
>
> Writing to kill_server needs root, and sending the startup request needs
> CAP_NET_ADMIN with the default CONFIG_SMB_SERVER_CHECK_CAP_NET_ADMIN.
> Once the server is in this state, a client that reaches the port can
> crash it before authenticating.
>
> Make the INIT work do nothing unless the server is still starting up
> and a daemon is connected. The startup request records the daemon under
> startup_lock, which the INIT work now takes to read it, and every reset
> clears it while holding ctrl_lock, which the INIT work holds too. An
> INIT work that a reset overtook therefore does nothing unless a new
> daemon has since connected and configured the server, and a second INIT
> work finds the server already running.
>
> Found while reading the code around a lockdep report from slockdep.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Signed-off-by: Sasha Levin <sashal@kernel.org>
Applied it to #ksmbd-for-next.
Thanks!
