Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797831039;
	b=q4VwE5oIE5lVlDXVd1Dx2FIF4WpdQjbPBO48B/Ksgta7MDL5TDXgRsnvR4jgcoVeBQjo
	 Jv/TJS7f5/suBLrQSRisW9P0TPeCSCMxsVJVQPfTg3xhQ2WH2Xe0ffvhBegHSfPQvsVAe
	 9+lZ+pw7ySsRBF21P0FqFgqbRiOD1sBK+GMlYtO5AiEQaR0DV1fJE+IpcLt8tojmHX5AF
	 pHW7JYkEY7KyRG4/IpCX0MRakfI2XpHha0Oth/ZEZ5n6bUFnxsbn/cae477UVSJVXfQQe
	 Gx+goxesfBJfl9DPhVXq52sLtgYk/W3Sq6/fzOzSIKSCAjCjOzALj+NKlnJ1HYkVqeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797831039;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QH02QC6kUFXAlmhWb0O/7HEfu3nn6EsB0sTLnESMqtE=;
	b=n0GfflYwRuXnacnGkU+BoMbxdXTLHkWOQxhlYyis8Sn31bQYv0FcEu08FT61ay2cb/Ma
	 cqA782098hRoALCGEHPUr+CNuUO1vKuPmMmtbi2NO1bfbitIpwyT5JOOIUBYju1XlHcZG
	 Fzmy0Y3HgnGNn5k9NERJmdhs77nbSFCwFnfU4PmU71bZiAuaOk6UUZhh04mUGkFYYhb4a
	 slhLPKpdh9m5lo1wqzdHws2oy17uCE5hgCsZeasaKCLL3jzF1sXo0wAP17XQSsKWICPfL
	 fgWSCvHk2Rb4D70lYwhpNJRsdjmP4ZgirJaRNBbRvslOtDwm7l6buuyYO8fJ9XRIpeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvL6QNnW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B0BE606A334
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 05:30:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VvL6QNnW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5345F1F000D9;
	Mon, 21 Dec 2026 05:30:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797831039;
	bh=QH02QC6kUFXAlmhWb0O/7HEfu3nn6EsB0sTLnESMqtE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VvL6QNnWsiHEoAHFiKOwOQGhzGP3+bokRYbgzvp1act9kIiT5ia3fz9N72JzS6joK
	 WgU/2Ye7D10HavmwrZ1OEsJBiJ6viiHoWRkKSnNfCcqhMwACdDzhBau023HQ8pOckM
	 kP94KS/fhZkuA1JOz92s2BLdP1yW11gDZe3i06hm5IvIybaBSPTNbjrczXWgQtj36f
	 xTWv9388LUtFd/74EXzsqfA4OD8ZATujlUJM1rWTW1be1SUaB8Eq0MAYbacZGdx6KW
	 lR7i6PwYYTdA7gj7//IWnV9yVJ12W0oyPuqeLtw9FMIe/33dhsT44GUiA6dT2Ruw+a
	 dw6WfpU7qSCzg==
Message-ID: <sashiko-outbox-280956@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: add smp_mb__after_atomic() before
 waitqueue_active() in connection.c
Reply-To: sashiko-reviews@lists.linux.dev
To: wangyang <wangyang25@otcaix.iscas.ac.cn>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <179782946959.3834726.17245384094853828538@otcaix.iscas.ac.cn>
References: <179782946959.3834726.17245384094853828538@otcaix.iscas.ac.cn>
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
Date: Mon, 21 Dec 2026 05:30:38 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ksmbd: redundant wake_up_all() defeats waitqueue_active()
  barrier
- [Low] ksmbd: missing Fixes trailer for barrierless waitqueue_active()
  fix
- [Low] ksmbd: commit message misdescribes atomic_dec() as release-only
  clear
--

commit 3789f453841cd3a6da965b2e11b7acd98cd851b7
Author: wangyang <wangyang25@otcaix.iscas.ac.cn>

> ksmbd: add smp_mb__after_atomic() before waitqueue_active() in connection=
.c
>
> Insert `smp_mb__after_atomic()` between `atomic_dec(&conn->req_running)` =
and `waitqueue_active(&conn->req_running_q)` in `ksmbd_conn_try_dequeue_req=
uest()` (`fs/smb/server/connection.c`).
>
> Affected Location:
> - Repository: `https://github.com/torvalds/linux` (`linux-v7.3-rc7`)
> - File: `fs/smb/server/connection.c:377`
>
> ```c
>
> void ksmbd_conn_try_dequeue_request(struct ksmbd_work *work)
> {
>         struct ksmbd_conn *conn =3D work->conn;
>
>         atomic_dec(&conn->req_running);
>         if (waitqueue_active(&conn->req_running_q))
>                 wake_up(&conn->req_running_q);
>
>         if (list_empty(&work->request_entry) &&
>             list_empty(&work->async_request_entry))
>                 return;
>
> ```
>
> Analysis:
> missed-wakeup defect in `fs/smb/server/connection.c:376-378` (`ksmbd_conn=
_try_dequeue_request`).
>
> Verification:
> `herd7 7.58` litmus verification: AArch64 release-only clear before `wait=
queue_active()` load yields `Sometimes 1 3` (`0:X2=3D0 /\ 1:X2=3D0`, missed=
 wakeup), fixed to `Never 0 3` with `DMB ISH`; RISC-V yields `Sometimes 1 3=
` without `fence rw,rw` and `Never 0 3` with `fence rw,rw`.

[Severity: Low]
Does the Verification section accurately describe the operation being
ordered?

ksmbd_conn_try_dequeue_request() executes atomic_dec(&conn->req_running),
which is an unordered atomic decrement (stadd or ldxr/sub/stxr on arm64),
not a release-only clear.  smp_mb__after_atomic() is still the right
barrier here, so only the commit message description is inaccurate.

>
> Signed-off-by: wangyang <wangyang25@otcaix.iscas.ac.cn>

[Severity: Low]
This fixes the barrierless waitqueue_active() check introduced by commit
43fb7bce8866 ("ksmbd: fix broken transfers when exceeding max simultaneous
operations").  Should this include:

  Fixes: 43fb7bce8866 ("ksmbd: fix broken transfers when exceeding max simu=
ltaneous operations")

> diff --git a/fs/smb/server/connection.c b/fs/smb/server/connection.c
> index 0fcf90b877ae4..81e3391e7dd7b 100644
> --- a/fs/smb/server/connection.c
> +++ b/fs/smb/server/connection.c
> @@ -373,6 +373,7 @@ void ksmbd_conn_try_dequeue_request(struct ksmbd_work=
 *work)
>  	struct ksmbd_conn *conn =3D work->conn;
> =20
>  	atomic_dec(&conn->req_running);
> +	smp_mb__after_atomic();
>  	if (waitqueue_active(&conn->req_running_q))
>  		wake_up(&conn->req_running_q);

[Severity: Medium]
Does the unconditional wake_up_all(&conn->req_running_q) at the end of
ksmbd_conn_try_dequeue_request() defeat the waitqueue_active() fast path?

fs/smb/server/connection.c:ksmbd_conn_try_dequeue_request() {
    ...
	if (list_empty(&work->request_entry) &&
	    list_empty(&work->async_request_entry))
		return;

	spin_lock(&conn->request_lock);
	list_del_init(&work->request_entry);
	spin_unlock(&conn->request_lock);
	if (work->asynchronous)
		release_async_work(work);

	wake_up_all(&conn->req_running_q);
}

Every non-cancel SMB request completion in handle_ksmbd_work() falls
through to wake_up_all(&conn->req_running_q), so it pays both the new
smp_mb__after_atomic() and the waitqueue spinlock on every request, and
wakes waiters twice under backpressure.

Since all waiters on conn->req_running_q use non-exclusive wait_event*()
and none wait on work->request_entry or release_async_work(), removing the
trailing wake_up_all() or replacing both sites with a single unconditional
wake_up() would fix the missed wakeup without redundant locking.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179782946959.383472=
6.17245384094853828538@otcaix.iscas.ac.cn?part=3D1
