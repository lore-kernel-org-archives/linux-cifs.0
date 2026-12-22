Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951126;
	b=Obds5dcRIHb50QDjzztwIt2TNzL54b1fo24K7Vtba/yyuyY91413Xk3W7tdrqDz5Hn+n
	 2MBFljVtclPNUJVpLSCTnbnRrlt7F9s0KE3LMtmeCiRhlV5DbphVWXRejWXQZFLDeQ3OI
	 ppZPs92t4YaHdylY1WMZNPDi+sjvGPl5ZWXSigh3p9bXO7VQU/clBBRfZ27f5qg7celAo
	 s0Pqc1Y51I0NlEQ81xeczrj0DUZgnmQih7DKP8TWF5rsj/rBvpwlafFjeR1jamYsgQrzM
	 vQtYKYh6bNU5NQ8pfSjqXnfMnLT3F6AY/CB3PqoS69F32VCIFfniczCPMKdq77IVS7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951126;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=UDSz0SU6wIhj7Bbj3AGP/oIGfWvhoZ9X9JcCvrRpxNY=;
	b=ewulKGCia2vo585YT7VwEXk3UxtbkRbMdxqfSqCFs6A1VlwgUq1uhCSphtbjiph4YIuK
	 qdqyQ3ZtYgkZt4OM9kvGF0/oUR/ilW9lR5cgUJ9GlFkLlCtykN8SR238abrCyKMnwaiEc
	 2lQohbH0UILV0eorz9nZxMpwif+7FDJpVaAC0cusOQapl9cEf5ohE6LasDhgWDs+LqKsO
	 34I1JOODWstzGb7+WNFk2giPqsOdMpqd+xS6EdxpH6t2ZO1rrkzfnMbgWR1DWVY7a7ptn
	 SZ7HGN4UNrWWG3Yp8BgD0ra42dUZtCeof1C3vNDldAhsV3BMaddcyBW4jS7pP/F8ecA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErI7Npx2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7AE7606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 14:52:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ErI7Npx2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3D5601F000D9;
	Tue, 22 Dec 2026 14:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797951126;
	bh=UDSz0SU6wIhj7Bbj3AGP/oIGfWvhoZ9X9JcCvrRpxNY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ErI7Npx2d8JFzcgonDPpH8oyJQ+gWXEcqmF2TINL/+Wgvc/5MDgSWHo8lx7stK18e
	 NyjP/vYMA+dpmpZsoxvpXLqV2n3WMdR/xLiM5wQXQsvZujpIko8UawaFSS046i+9Xy
	 HpFvxzbjDO2uNQdC0QpwPScApKZfegYwVZzYojM2vRDaZ1LPqAoQaygAExHLJ5xMwB
	 fJZs2O76omd4uIzyr9n+7Q5i3VnBnngNflHaGInCT2pdUkdL0s/MjCskAPnB0JkfKk
	 RyeUpKX2qnLpS6QGfc/VeggZEEBcVdg8gQDNDGaWptWoSQgf6l7VIqDkTCh9SpOdRm
	 3+mIdzMWvfHRg==
Message-ID: <sashiko-outbox-284490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [Security Report] Two Linux ksmbd Vulnerabilities
 (setup_async_work/release_async_work UAF & NULL Deref, and smb2_lock
 Uninterruptible kworker Hang)
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alex Sokolov" <alex@datanyxsoftware.io>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <CAPR7kgeVObBMO-0jcO_eekD4bTtk=bGAmHUqBcpweYPUG1HNWg@mail.gmail.com>
References: <CAPR7kgeVObBMO-0jcO_eekD4bTtk=bGAmHUqBcpweYPUG1HNWg@mail.gmail.com>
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
Date: Tue, 22 Dec 2026 14:52:05 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] ksmbd: broken placeholder Signed-off-by trailer in commit
  message
- [Medium] ksmbd: smb2_lock() sends sync error response after
  STATUS_PENDING
- [Low] ksmbd: bundled unrelated fixes and raw disclosure email commit
  message
- [Low] ksmbd: missing Fixes trailers for bug fixes in commit message
--

commit a82ef0c5f4c3f359f988f3643327cf3a7d50e875
Author: Alex Sokolov <alex@datanyxsoftware.io>

> Two Linux ksmbd Vulnerabilities (setup_async_work/release_async_work UAF =
& NULL Deref, and smb2_lock Uninterruptible kworker Hang)
>
> Hi Linux kernel security and ksmbd teams,
>
> I was auditing fs/smb/server (ksmbd) on torvalds/linux master
> (verified against live master on 2026-12-22) and found two concurrency
> bugs: a slab/stack use-after-free and NULL dereference between
> setup_async_work and release_async_work, and an uninterruptible
> kworker hang in smb2_lock during close/pre-wait cancellation. Both
> patches are attached.
>
> 1. ksmbd slab/stack UAF & NULL deref in
> setup_async_work/release_async_work vs synchronous smb2_cancel (High)
> - Affected files: fs/smb/server/smb2pdu.c:1178-1242,
> fs/smb/server/smb2pdu.c:10554-10628,
> fs/smb/server/smb2pdu.c:11091-11148,
> fs/smb/server/smb2pdu.c:12788-12854
> - Root cause: Requests stay linked on conn->requests until the handler
> returns, where synchronous smb2_cancel matches by MessageId under
> conn->request_lock and calls iter->cancel_fn(iter->cancel_argv).
> setup_async_work publishes cancel_fn/cancel_argv before acquiring
> conn->request_lock (enabling cancel_fn !=3D NULL with cancel_argv =3D=3D
> NULL or -ESHUTDOWN cleanup UAF), and release_async_work unlocks
> conn->request_lock before clearing cancel_fn and calling
> kfree(work->cancel_argv), racing smb2_cancel with kfree(cancel_argv),
> locks_free_lock(flock), and smb2_notify stack unwind.
> - Impact: Remote authenticated SMB client (or remote unauthenticated
> if a share enables guest ok =3D yes); requires winning a concurrency
> race window.
> - Verification: Patch diff proves the lock gap in smb2pdu.c on both
> torvalds/linux and ksmbd-for-next (git apply --check rc=3D0). Verified
> via synthetic pthread C model harness under ASan/UBSan + TSan +
> Lockdep DAG (3 ASan heap-UAF aborts rc=3D134 and 1 NULL deref BEFORE;
> 26/26 PASS AFTER).
> - Patch attached: linux-ksmbd-async-cancel-lock-uaf.patch
>
> 2. ksmbd smb2_lock permanent uninterruptible kworker hang via
> close/pre-wait cancel race (+ smb2_virtual_lock_wait AsyncId=3D0 &
> smb2_notify cmpxchg) (Medium)
> - Affected files: fs/smb/server/smb2pdu.c:10796-10805,
> fs/smb/server/smb2pdu.c:11106-11155, fs/smb/server/smb2pdu.c:12832,
> fs/smb/server/vfs.c:2291-2294
> - Root cause: Unlike smb2_notify and smb2_virtual_lock_wait, smb2_lock
> appends work->fp_entry to fp->blocked_works without holding
> file_table.lock, without checking fp->f_state !=3D FP_INITED, and
> without checking READ_ONCE(work->state) !=3D KSMBD_WORK_ACTIVE before
> calling uninterruptible wait_event in ksmbd_vfs_posix_lock_wait. A
> concurrent SMB2_CLOSE or pre-wait synchronous SMB2_CANCEL permanently
> strands the kworker and pins conn->r_count. Sibling bugs clear
> async_id before STATUS_CANCELLED in smb2_virtual_lock_wait and use
> non-atomic WRITE_ONCE in smb2_notify.
> - Impact: Remote authenticated SMB client (or guest if guest ok =3D
> yes); race-dependent permanent kernel task hang DoS.
> - Verification: Verified via source audit, git apply --check on both
> torvalds/linux and ksmbd-for-next, and synthetic pthread C harness
> under ASan/UBSan + TSan + lockdep DAG (BEFORE hang rc=3D1 -> 26/26
> PASS).
> - Patch attached: linux-ksmbd-lock-close-cancel-hang.patch
>
> Full transparency on verification: I verified both code paths against
> live master and modeled the race conditions in standalone harnesses,
> but I have not yet compiled or booted a Linux kernel with KASAN and
> CONFIG_PROVE_LOCKING=3Dy to capture a live kernel splat or check lockdep
> ordering. Sharing early so the ksmbd maintainers can review the
> locking paths directly.
>
> If your team or program offers a bug bounty or reward for this, I am
> happy to claim it. Just let me know what details you need from me.
>
> Best regards,
> Alex Sokolov
> Datanyx Software, Montreal, Quebec, Canada
> Website: https://datanyxsoftware.io
> Email: alex@datanyxsoftware.io
> GitHub: https://github.com/alexandersokolov
> LinkedIn: https://www.linkedin.com/in/alexander-sokolov-a98655114/
>
> While a request is being handled, its ksmbd_work remains linked on
> conn->requests until ksmbd_conn_try_dequeue_request() runs after the
> command handler returns. A concurrent synchronous SMB2_CANCEL (without
> SMB2_FLAGS_ASYNC_COMMAND) matches the work on conn->requests under
> conn->request_lock and invokes iter->cancel_fn(iter->cancel_argv) while
> holding conn->request_lock.
>
> Previously:
> 1. setup_async_work() wrote work->asynchronous, work->async_id,
>    work->cancel_fn, and work->cancel_argv before taking
>    conn->request_lock, allowing a concurrent smb2_cancel() on
>    conn->requests to observe cancel_fn !=3D NULL with cancel_argv =3D=3D =
NULL
>    (NULL pointer dereference in smb2_remove_blocked_lock() /
>    smb2_notify_cancel()), or to invoke cancel_fn on the -ESHUTDOWN
>    cleanup path while the caller frees argv/flock or unwinds notify_req
>    off the stack.
> 2. release_async_work() dropped conn->request_lock after unlinking only
>    from conn->async_requests, and then cleared work->cancel_fn and freed
>    work->cancel_argv outside conn->request_lock while work was still on
>    conn->requests. A concurrent synchronous smb2_cancel() on
>    conn->requests could claim KSMBD_WORK_ACTIVE -> KSMBD_WORK_CANCELLED
>    and invoke cancel_fn(cancel_argv) concurrently with kfree(cancel_argv),
>    locks_free_lock(flock) in smb2_lock(), or stack unwinding of
>    notify_req in smb2_notify() (slab and kernel-stack use-after-free).
>
> Publish work->asynchronous, work->async_id, work->cancel_argv, and
> work->cancel_fn under conn->request_lock only when the connection is not
> exiting/releasing, and clear all four fields under conn->request_lock in
> release_async_work() before freeing the saved cancel_argv pointer and
> releasing async_id outside the spinlock.
>
> Signed-off-by: Security Audit <audit@example.com>

[Severity: High]
The Signed-off-by trailer uses a placeholder name and a non-routable
example.com address instead of the author's real identity.  It needs a
valid Developer Certificate of Origin sign-off matching the author
(Alex Sokolov <alex@datanyxsoftware.io>).

[Severity: Low]
The commit message pastes a disclosure email stating that two separate
patches are attached, while the commit squashes both unrelated fixes into
a single diff and omits the changelog for the smb2_lock() changes
(including the added ksmbd_vfs_posix_lock_unblock() calls and the
post-wait STATUS_CANCELLED handling).  Splitting this into separate
commits, each with a standard changelog covering all functional changes,
would make review and backporting cleaner.

[Severity: Low]
These are bug fixes and should carry Fixes: trailers (ideally on each
split commit):

  Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
  Fixes: 3a9b557f44ea ("ksmbd: delete asynchronous work from list")
  Fixes: 528af7cf69f3 ("smb/server: avoid registering async requests during=
 connection close")
  Fixes: a15d42f53184 ("ksmbd: track SMB2 locks above OFFSET_MAX in server =
lock table")
  Fixes: fe16b8f4ce34 ("ksmbd: refactor smb2_notify() to a blocking wait")

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index a5601d170d232..cb39c97f99cbb 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c

[ ... ]

> @@ -11103,29 +11105,66 @@ int smb2_lock(struct ksmbd_work *work)
>  					kfree(smb_lock);
>  					goto out;
>  				}
> -				if (!smb_lock->virtual_lock)
> -					list_add(&smb_lock->llist, &rollback_list);
> +				read_lock(&work->sess->file_table.lock);
> +				if (fp->f_state !=3D FP_INITED) {
> +					read_unlock(&work->sess->file_table.lock);
> +					release_async_work(work);
> +					ksmbd_vfs_posix_lock_unblock(flock);
> +					locks_wake_up(flock);
> +					rsp->hdr.Status =3D STATUS_RANGE_NOT_LOCKED;
> +					err =3D -ENOENT;
> +					if (!smb_lock->virtual_lock) {
> +						locks_free_lock(flock);
> +						kfree(smb_lock);
> +					}
> +					goto out;
> +				}
>  				spin_lock(&fp->f_lock);
> +				if (READ_ONCE(work->state) !=3D KSMBD_WORK_ACTIVE) {
> +					int state =3D READ_ONCE(work->state);
> +
> +					spin_unlock(&fp->f_lock);
> +					read_unlock(&work->sess->file_table.lock);
> +					release_async_work(work);
> +					ksmbd_vfs_posix_lock_unblock(flock);
> +					locks_wake_up(flock);
> +					if (state =3D=3D KSMBD_WORK_CANCELLED) {
> +						rsp->hdr.Status =3D STATUS_CANCELLED;
> +						err =3D -ECANCELED;
> +					} else {
> +						rsp->hdr.Status =3D STATUS_RANGE_NOT_LOCKED;
> +						err =3D -EIO;
> +					}
> +					if (!smb_lock->virtual_lock) {
> +						locks_free_lock(flock);
> +						kfree(smb_lock);
> +					}
> +					goto out;
> +				}
>  				list_add(&work->fp_entry, &fp->blocked_works);
>  				spin_unlock(&fp->f_lock);
> +				read_unlock(&work->sess->file_table.lock);
> +				if (!smb_lock->virtual_lock)
> +					list_add(&smb_lock->llist, &rollback_list);
> =20
>  				smb2_send_interim_resp(work, STATUS_PENDING);
> =20
>  				ksmbd_vfs_posix_lock_wait(flock);
> =20
>  				spin_lock(&fp->f_lock);
> -				list_del(&work->fp_entry);
> +				list_del_init(&work->fp_entry);
>  				spin_unlock(&fp->f_lock);
> =20
>  				if (!smb_lock->virtual_lock)
>  					list_del(&smb_lock->llist);
> =20
> -				if (work->state =3D=3D KSMBD_WORK_CANCELLED) {
> +				if (READ_ONCE(work->state) =3D=3D KSMBD_WORK_CANCELLED) {
>  					rsp->hdr.Status =3D STATUS_CANCELLED;
>  					smb2_send_interim_resp(work,
>  							STATUS_CANCELLED);
>  					release_async_work(work);
>  					work->send_no_response =3D 1;
> +					ksmbd_vfs_posix_lock_unblock(flock);
>  					if (!smb_lock->virtual_lock) {
>  						kfree(smb_lock);
>  						locks_free_lock(flock);
> @@ -11135,11 +11174,12 @@ int smb2_lock(struct ksmbd_work *work)
> =20
>  				release_async_work(work);
> =20
> -				if (work->state =3D=3D KSMBD_WORK_ACTIVE)
> +				if (READ_ONCE(work->state) =3D=3D KSMBD_WORK_ACTIVE)
>  					goto retry;
> =20
> -				rsp->hdr.Status =3D
> -					STATUS_RANGE_NOT_LOCKED;
> +				rsp->hdr.Status =3D READ_ONCE(work->state) =3D=3D KSMBD_WORK_CANCELL=
ED ?
> +					STATUS_CANCELLED : STATUS_RANGE_NOT_LOCKED;
> +				ksmbd_vfs_posix_lock_unblock(flock);

[Severity: Medium]
Can smb2_lock() emit a synchronous error response after it has already
sent an async STATUS_PENDING interim response?

CPU0 (smb2_lock)                    CPU1 (smb2_cancel)
smb2_send_interim_resp(work, ...)
ksmbd_vfs_posix_lock_wait(flock)
work->state =3D=3D KSMBD_WORK_CANCELLED  (false)
                                    work->state =3D KSMBD_WORK_CANCELLED
release_async_work(work)
work->state =3D=3D KSMBD_WORK_ACTIVE     (false)
rsp->hdr.Status =3D STATUS_CANCELLED
goto out -> smb2_set_err_rsp()      <-- sync error after STATUS_PENDING

Once release_async_work() runs, work->async_id is already cleared, and
falling through to out: -> smb2_set_err_rsp() without calling
smb2_send_interim_resp() or setting work->send_no_response =3D 1 sends a
synchronous error frame lacking SMB2_FLAGS_ASYNC_COMMAND and Id.AsyncId
(and allows subsequent compound commands to continue executing).

The same happens on the new fp->f_state !=3D FP_INITED and pre-wait
work->state !=3D KSMBD_WORK_ACTIVE branches if STATUS_PENDING was already
sent on a prior retry iteration or in smb2_virtual_lock_wait().

Sending the final async response before release_async_work() (matching
the smb2_virtual_lock_wait() fix in this patch) would avoid breaking
async framing.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CAPR7kgeVObBMO-0jcO=
_eekD4bTtk=3DbGAmHUqBcpweYPUG1HNWg@mail.gmail.com?part=3D1
