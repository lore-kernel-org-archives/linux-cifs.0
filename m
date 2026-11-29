Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795935685;
	b=dBoOAPhHqPK9ue2b/Oyu/UtdmzH5ihnyKQenJ/hADSWX6u5xTVBwoCd/IGZYRVZ5TEb8
	 0nEonW5e3njL1aGaMGwoRuA+5NfWsuDHdwi+bXH9yFVH5cg20AQsN4ACFwU4m81doeET3
	 JVSJcJmWn7mtdtWGtKdMshNcvuisuiH98zn+CouQf6NV0wxIUR4mPV5jl80NNeOA2CrWB
	 v4lxP2g0BzAzkXFuSyD1c5Pa5MET2WCZ+Psjtgo/vcC7cx+0kgUqNbodWr0/zpZLdnsWW
	 BFPu8r3sWAUxotpKiDrMdY8drnn8GsCWYjihCfmBWp4cPEWeN36mO9rfubsA2CfZ/Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795935685;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=YjAldx1TVeQbFXT49+NP6p9hs+XQDpEbNaju541uSl8=;
	b=c8Lh2884o6Nhqp/+GQyI5Q/RGwsNsalFPRMsJMO2QgzJ8jhG7BhqUNfOiTfMj+GTsVnB
	 7ozsXJ3LpXZVLgq463irbdkCx3as6VBs3CNVIqAbD9PieMT2XnFzN2slMdhG22OoJL3n9
	 Y9WKmCmedJxYSM7mId1eXOw3iuqv2G3Z83vn2kCjbcPZuJxUSpeBysf9cGb7psIIEgh77
	 93r31DHtPdAAvD5ECRwqs9+2FKggy/W6/AabCvoekrebupAZi2cyzr2uz4nqY9SfiX8dz
	 XyMlbhfO7KcV+/N8zF1guz5M31Lz++47N35S897FLXt8nRFtx2nKmqCJQBbA1XLkV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdUIqcSv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A65B606A31C
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 07:01:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BdUIqcSv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A73821F0089F
	for <linux-cifs@vger.kernel.org>; Sun, 29 Nov 2026 07:01:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795935684;
	bh=YjAldx1TVeQbFXT49+NP6p9hs+XQDpEbNaju541uSl8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=BdUIqcSvr5+FH+ltdKOoU+gJdizQgDPeij5mYX4TKKr/gwtXbkyBDwaxW3I3E4RN7
	 V1ITvEXwM2AI0vbC6cIT2NxFVA1R0UTTCKEoTepYVfISRRnYdkwW22t7wOjo4+QB5R
	 +XueZNgjAySZ5hsbIb7cK0rBD5TCFi73xEsRhrw8FTadgaLu3pHe0d2wDNjXmxhIgv
	 d7mDvyWZx5KE4aOlskNeuT8k58+qT+p05s224Mdw+8hmDMYdcMR7/gs0DWmyu5vBQ3
	 pIujj8qmmWwGKwL/yuhH3zvaYPJBIQPNNttkaSObcRBmPUyjhMDuQ7wRXnnq+/fqPR
	 6RWqedh5qfZgw==
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7673047a12.1
        for <linux-cifs@vger.kernel.org>; Sat, 28 Nov 2026 23:01:24 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHOYabwjpJdEGzxir+YMG7iHnr1JbU2w6vMerWav4dPW90s6ja4o2MUNDg2tGfWvN3Bg7ot+pBMKqyT@vger.kernel.org
X-Gm-Message-State: APuU4Z9A2eFN0b0fHYTDJhIlS3WRq8uhkh0qzdnCPWlzzf1j3NoHOe0I
	SFiXakrwT5eAgvIiyGK1O1QhGt+jotrz5zw2zj7F6JA/a1+5ZjP9Sxkfx87hiBDzhP+dmDwIzUE
	2uNcJ6bd5a67Wusk34lza1WmdIb1CE3c=
X-Received: by 2002:a05:6402:1ecf:b0:6ba:92c4:2314 with SMTP id
 4fb4d7f45d1cf-6ba92c42493mr16084938a12.11.1795935683265; Sat, 28 Nov 2026
 23:01:23 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261129024654.276556-1-zhenwenliang@google.com>
In-Reply-To: <20261129024654.276556-1-zhenwenliang@google.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 16:01:10 +0900
X-Gmail-Original-Message-ID: <CAKYAXd97Fp8AsaJVEmrjE4g+02hT2yXfT4m3m+ZGbSjRcD6EhQ@mail.gmail.com>
X-Gm-Features: Aa3M54qlByISU6o1lxbMsjfRW2sjTCKeKNqm4CP4dervhpUd4uMlT_SRCsRQsFQ
Message-ID: <CAKYAXd97Fp8AsaJVEmrjE4g+02hT2yXfT4m3m+ZGbSjRcD6EhQ@mail.gmail.com>
Subject: Re: [PATCH] smb: client: use clear_and_wake_up_bit() for the inode
 flag bits
To: Zhenwen Liang <zhenwenliang@google.com>
Cc: Paulo Alcantara <pc@manguebit.org>, Ronnie Sahlberg <ronniesahlberg@gmail.com>, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Bharath SM <bharathsm@microsoft.com>, NeilBrown <neil@brown.name>, linux-cifs@vger.kernel.org, 
	samba-technical@lists.samba.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 11:46=E2=80=AFAM Zhenwen Liang <zhenwenliang@google=
.com> wrote:
>
> cifs_done_oplock_break() clears CIFS_INODE_PENDING_OPLOCK_BREAK with
> clear_bit() and then calls wake_up_bit(). clear_bit() does not return a
> value and is unordered, and wake_up_bit() checks for waiters with a
> lockless waitqueue_active(). The comment on wake_up_bit() requires a full
> barrier after the bit is cleared and before wake_up_bit() is called; the
> comment on waitqueue_active() explains why: without it, the
> waitqueue_active() load can be satisfied before the cleared bit is
> visible. The waiter, wait_on_bit() in cifs_get_writer(), adds itself to
> the wait queue, sets its task state (a full barrier) and then tests the
> bit. The waker can therefore see an empty wait queue while the waiter
> still sees the bit set, and the wakeup is lost. The writer then sleeps in
> TASK_KILLABLE, with no timeout, until it gets a fatal signal or until
> another oplock break completes on the inode.
>
> cifs_get_writer() and cifs_put_writer() clear and wake
> CIFS_INODE_PENDING_WRITERS in the same way, for the wait_on_bit() in
> cifs_oplock_break(). Holding writers_lock does not help there, because
> the waiter does not take it.
>
> Use clear_and_wake_up_bit(), which is clear_bit_unlock(), then
> smp_mb__after_atomic(), then wake_up_bit(). This also makes the clear a
> release operation, which pairs with the acquire semantics of a
> successful wait_on_bit().
>
> A 2024 RFC series converted these three sites in "[PATCH 9/9] Use
> clear_and_wake_up_bit() where appropriate." (link below), but that patch
> was dropped from later versions of the series; this completes the change
> from that RFC that was not merged.
>
> The outcome is allowed by the Linux kernel memory model for a litmus test
> derived from the code, and by the AArch64 and PPC models for a litmus
> test of the same pattern. The fix was checked with herd7 on these litmus
> tests with the barrier added (LKMM, AArch64, PPC models: forbidden).
>
> The problem was found, and this patch prepared, with the help of a
> formal analysis tool we are developing that uses AI assistance; I have
> reviewed the analysis and the patch.
>
> Compile-tested on arm64 (clang) and x86-64 (gcc) with W=3D1; not
> runtime-tested.
>
> The three sites date from 2014; maintainers may want this change for
> stable.
>
> Fixes: c11f1df5003d ("cifs: Wait for writebacks to complete before attemp=
ting write.")
> Link: https://lore.kernel.org/all/20240819053605.11706-10-neilb@suse.de/
> Signed-off-by: Zhenwen Liang <zhenwenliang@google.com>
Looks good.
Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
Thanks.
