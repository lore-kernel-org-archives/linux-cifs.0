Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796453555;
	b=F/HGwf73+XJNlRvsqKAJ6fLID9J6vH/Cm9ICfPCWL3RaVT9Mif5GdqqNbXZsbev2NMMy
	 l1rSXyxOGo2RIaSEfGrPoG/vq91NtsTD5pATEHriu0+euanr+beIw2X9NpM4mkb6Eqskw
	 xGvhU9XcW+ez9nooc7qRAOIH1G5KY7FOYOCq87w8wLNjRCLfsdp0WzbWG7MQ2OOULMa1j
	 jVVdnCynL8o7m18hc6LiPVxbCtN7H1HRqFzaJgAPD62OGtX1sadkr6c/MUWO2E6XvzawR
	 s8dN1gRycB6KFSm7qqSpdSUW6INdlOlbE3ruAHfEpt0sHtImR/iIjqL16gPBjBkz3eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796453555;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZtEh0eWd3Jl+VdGIlxBFjh8k3rH5+Fvn5LdfqqaLxls=;
	b=rxRKeGklV9V4UjbXBxUxTL1+U8JKxB7dwbWkZk3XR4g8srYK2A1cP6EAuTufQjGgZYmI
	 t9wd/v6cOQhH+OOEsCnGizVCPOL9z8nC4iDWQS1KYaEzPTZ7LzLDXVtkwhWv9KiSYUU3R
	 cShmyHhqgGbrpVzwtl9bEjmU9AVmBZ/clpmfT14fSeYtrdev/iWmAQ/4SSZDmBFA09ol2
	 arL2URQJkv0IXH9AC7Fodx5LoiL55XZxVy1jtFwlbd3ZTOwA8XYfIWdN2VzP+i5sw2kv4
	 PH4C0xwVWQeNQAPIhn2mLUC+CyZTRXVsIdrR8UBvQ4n0Dt4VHqmPi3MYZH+Q7f5dbtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQk8JKEc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68E5C606A322
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 06:52:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eQk8JKEc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45B941F0092B
	for <linux-cifs@vger.kernel.org>; Sat,  5 Dec 2026 06:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796453555;
	bh=ZtEh0eWd3Jl+VdGIlxBFjh8k3rH5+Fvn5LdfqqaLxls=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=eQk8JKEctgBOMscK8XCwepKpZ15ObTL78w60cjnddrV7LFsDLOqI1HZdxPL7Qxz6S
	 9/pN+mnBJPXUzXlGlLieIJwEp9j4eW6BUS3/iSEnBLSpK7aIXXDhT6GthZqdb7BU4k
	 oXJwZjjKHy4YEunY2edqJvWVZ05H/ES70lM6YQ35NCBdCtyoIJGOG0I+lAmiyuYIUl
	 H4Ju3WwwlrwNP3a6sbySMlFO0CRhkoB3vo5yZDT53Jp0PomnYv0Tjm0L7Krz4Tzmh2
	 yqhAA1mZ8puRVOt7KB+kDzePvlxjPNa6BX2NjtjTs8pUK2NCU5chp8KTxu/W/LpYyS
	 +C0AIr3J0pJBw==
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c525ca2b7b5so253294066b.2
        for <linux-cifs@vger.kernel.org>; Fri, 04 Dec 2026 22:52:35 -0800 (PST)
X-Gm-Message-State: APuU4Z+Sb1s5maecN4OhFw+2Nd2o86Eie59gYEkZI5gjAPUafVeGo6u4
	J3ibvppjhl37rAMDvHJnO9Unl+efyfl2KdVBPzHGAqLvsLUY5+/KkcLlsBJ1z1tGp13tJHpkYX9
	mUHEo5u1g6dKFdF6qplSKEIzH2hfJ74Y=
X-Received: by 2002:a17:907:2da5:b0:c52:76ec:9dde with SMTP id
 a640c23a62f3a-c5276ec9e81mr182051666b.34.1796453553879; Fri, 04 Dec 2026
 22:52:33 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ksmbd-lock-cancel-unblock.20261205@iiitd.ac.in> <20261205043038.4003485-1-piyus@iiitd.ac.in>
In-Reply-To: <20261205043038.4003485-1-piyus@iiitd.ac.in>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 5 Dec 2026 15:52:21 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_O6Fqka+iD6VtQZNCmEQAaie61BDZFWGefEFLawK_xcQ@mail.gmail.com>
X-Gm-Features: Aa3M54oc0SaCNd_jLQpZZo3pDZDwCH9759LavWiOPVkwwpjzfXoaI0dmvtjQMVs
Message-ID: <CAKYAXd_O6Fqka+iD6VtQZNCmEQAaie61BDZFWGefEFLawK_xcQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: unblock a deferred byte-range lock before freeing it
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: linux-cifs@vger.kernel.org, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 1:30=E2=80=AFPM Piyus Kedia <piyus@iiitd.ac.in> wrot=
e:
>
> When smb2_lock() has to wait for a byte-range lock, its file_lock is on
> the posix blocker tree while the work sleeps in
> ksmbd_vfs_posix_lock_wait(), and a later request that conflicts with it
> is queued under it, on its flc_blocked_requests list.  The holder's
> unlock wakes the waiter but leaves those requests queued on it.  If the
> work is then no longer KSMBD_WORK_ACTIVE, smb2_lock() frees the
> file_lock without unblocking it:
>
>   kernel BUG at fs/locks.c:312!
>   Oops: invalid opcode: 0000 [#1] SMP KASAN PTI
>   Workqueue: ksmbd-io handle_ksmbd_work
>   RIP: 0010:locks_release_private+0x19a/0x1b0 fs/locks.c:312
>    locks_free_lock+0x15/0x30 fs/locks.c:362
>    smb2_lock+0x2809/0x2f40 fs/smb/server/smb2pdu.c:11486
>    handle_ksmbd_work+0x4d7/0x13d0 fs/smb/server/server.c:223
>    process_one_work+0x6f7/0x11a0 kernel/workqueue.c:3497
>    worker_thread+0x417/0x7b0 kernel/workqueue.c:3580
>    kthread+0x23c/0x290 kernel/kthread.c:436
>
> The work's cancel_fn, smb2_remove_blocked_lock(), does unblock it, but
> a CANCEL can set KSMBD_WORK_CANCELLED while no cancel_fn is installed.
> smb2_cancel() matches a synchronous CANCEL by MessageId on
> conn->requests and calls cancel_fn only if one is set, and smb2_lock()
> clears it in release_async_work() after every wake-up, before it tests
> work->state for the retry; it is not set yet either between a deferring
> vfs_lock_file() and setup_async_work().  A CLOSE after such a CANCEL
> does not call cancel_fn, since set_close_state_blocked_works() calls it
> only for an ACTIVE work.  A retry that fails, with -EDEADLK for
> instance, frees the woken file_lock the same way.
>
> Unblock it on each exit that frees it, as do_lock_file_wait() does with
> locks_delete_block() after its wait loop.  That wakes the requests
> queued on it, which retry against the locks that remain.  For a request
> that never waited, which can take the error exit too, the call finds
> nothing to do.
>
> We found this with a syzkaller-based fuzzing harness driven by an AI tool=
.
>
> Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
> Closes: https://lore.kernel.org/linux-cifs/ksmbd-lock-cancel-unblock.2026=
1205@iiitd.ac.in/
> Cc: stable@vger.kernel.org
> Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
Applied it to #ksmbd-for-next.
If you're going to submit a patch, you don't need to send a separate bug re=
port.
Thanks.
