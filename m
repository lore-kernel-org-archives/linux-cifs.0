Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797892563;
	b=V488QStkibsWAD7Gt6ipSCNRGWGa03rFo5Ec93IbR4l+NZX/OV1rwi6y8fmGL7twyWPl
	 8gR9gF9p0Qg8mAbxgZDyldONCr79GWwS/TvLKLlYXrxnUt2tG6NAitUnXjGZYVbkOThJl
	 GpHDknfMg9+4k8/Mb1Ag824vTJ+n0oQJA2Kj3odeAmlh+p6K1atIGbfNLYce+1W+LTmNg
	 dnEk5UDFSfDKIYexMxrOHqTxcjyBhD+cSxdU6OHzCN8kLe/ACzbzsbDgz/wQLHEPYOHHT
	 rdgNyrVXwZucmV8ei/M0fNnOUg8+owIP2Rb8APnKQWnO5VW2h6ROVwE+Vso2vHI25qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797892563;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=7tjIzp5Tg5CmL3clIqYk2FltG0a5LSriuwcAc4PZ47k=;
	b=hZsKumhJDLHp0nBbAB5y02cEK79+LzH4VfYOXOvz4aToPGceA9bKKqM9f1OF9jVmyiBd
	 Emih+eCOpX0qYkvD/1wxigkx6I1FZPG7/zixjApEhj9FxwfsCbQw5ZA2u/Y3c6UwM2OYe
	 X9RCbPYgSdVtgbmViluC+aieEz5Ad+jkVFxhWkLJXY7ze0QiyuqowWKTI/qOro+7zPnhp
	 bUP0xFOmnq1yBc59eSuSvXqfhvtsWlZslwcVd4ac/mcIs54FTeMSV5UL/t0bHJQfPvGvm
	 gGWzqMn0azyron2gwz+CKi2aLe5oRv6zzDtUxMOdISw3mCGT8Z/+I9Ga71LYFMzcFmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFP3OTzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 487CA606A31A
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 22:36:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFP3OTzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FF5E1F000DA
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 22:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797892562;
	bh=7tjIzp5Tg5CmL3clIqYk2FltG0a5LSriuwcAc4PZ47k=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OFP3OTzw56hxorLoHshGAGCRaoVGJcgQ8uX9hw6Kyx8rl1cf7rRzO8zwkbqxil4pK
	 rIovT9cd7Nu8CwpknB25kgcoGeQ/yBuPp5p0FuCvGOEnZVc4pOei6QXLPyibOM2Z7B
	 gVGjM+GJ9AVvokX6rPzxprUaWGvYHwkKZBiEqa8Yfqn60h07WZ9jrXZT0pp7eXQMWy
	 z1Wm/53fjsG6cl8+FKIJJA6wlc+TRS04jl+PybZOyBeher4EMEKIENA/jwlj97DOCP
	 zYki05hqoInJI/UfcRthrAhwpnMAdlKj3/1s2MVQPGLeTiJzX7lHb7aVsmPLuGfjV+
	 9IqRBl+gJ1WEA==
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so216624a12.2
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 14:36:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHWAc20isxB271t/lJ9B6aebrupCtHv6khJ6X6MpSRXgQWU4G/UXxWP+D06HFRcD6QFxYKvtlfZHoac@vger.kernel.org
X-Gm-Message-State: AB4q+uGeycD/iLCghguN3xhuvk/9cK6HRIPqj3GMUNlzUOBdU8F2MgwX
	Opmac8X7p8V7N1hr6arIagH029ypOImYjsJuHyxL2VffernhmDoeB3/YEf259u8Xjg3IoNXMjFe
	RQUijMY1miXNYcj3bpfuxtjpmQG/cqCU=
X-Received: by 2002:a05:6402:2343:b0:6d2:99f8:987b with SMTP id
 4fb4d7f45d1cf-6d2ff8cab53mr29936a12.26.1797892561291; Mon, 21 Dec 2026
 14:36:01 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179786425054.243262.1650776070432167337@whu.edu.cn>
In-Reply-To: <179786425054.243262.1650776070432167337@whu.edu.cn>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 22 Dec 2026 07:35:49 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8RwfFto3Us+9QN2CPMrbHZEC0CVKban2QX4AQfhauJcw@mail.gmail.com>
X-Gm-Features: Aa3M54oLo1msdZjN1MBRMDl14zCCI7ad7swuO4OVM6Q8QO52-PiLpVioQo60LDo
Message-ID: <CAKYAXd8RwfFto3Us+9QN2CPMrbHZEC0CVKban2QX4AQfhauJcw@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: avoid cancelling ipc_timer_work synchronously
 under startup_lock
To: Keqin Zhang <2024302183046@whu.edu.cn>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 11:44=E2=80=AFPM Keqin Zhang <2024302183046@whu.edu=
.cn> wrote:
>
> ksmbd_ipc_soft_reset() acquires startup_lock and calls
> cancel_delayed_work_sync(&ipc_timer_work) while still holding it.
> Meanwhile, ipc_timer_heartbeat() -> __ipc_heartbeat() acquires
> startup_lock when heartbeat checks fail.  If ipc_timer_heartbeat() is
> running and waiting on startup_lock when ksmbd_ipc_soft_reset() enters
> cancel_delayed_work_sync(&ipc_timer_work), both deadlock.
>
> Ensure server_conf.state is moved to SERVER_STATE_RESETTING (if still
> configurable) and reset ksmbd_tools_pid under startup_lock, then release
> startup_lock before calling cancel_delayed_work_sync(&ipc_timer_work).
> Keeping SERVER_STATE_RESETTING prevents handle_startup_event() from
> re-arming ipc_timer_work until server_ctrl_handle_reset() completes.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
This issue has already been fixed in ksmbd-for-next by commit
bacdcd4d4664 ("ksmbd: fix deadlock between startup_lock and
ipc_timer_work").
Thanks for the patch.
