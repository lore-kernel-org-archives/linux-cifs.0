Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360920;
	b=QAYUcTUbTtuS96oFrP2sOSRf0aeC/8aJPQVLC1W5U92bjyaz16St+BNPgxvjZsiEdMkX
	 AWuJilImWFREg7wuSptdECR8WnqiRTfaVNWrkdnONz3ELhReZUSdL1/GsFbEjGciJ3QSd
	 Pff7YUIwiJPlLg4n+g9exNdW0MNaDNwJr582Ke3SokXAtaFeBQYS1olGhlN3Vod/BJEMt
	 w0ipA7y0CZawdT2Uu6UkiiR6y/6b7JmD9xijXZqX9Qe/lBFj0fqkD8XmFbADNrSPL0DLv
	 /R5ar+bik7vF3U0pi1Y2IuzG6c19w4Ec62h564yLj3Pd9UwDrnXVu7MWlGthMZaZJoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360920;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V7w/9udIWUuJlK8TuN302VSEV9D6eRQS7WqRVfWvfVk=;
	b=yZrjeiDtBazeApL8Nrhq7SCgAlcq24w8GYp27znmFDa95jT2rmhn5a6tuIoI6KoQB49A
	 c/mFi76NCJg8mwGMbY8gmUrvfE4d1F89ulrjkDKbt/oR3LKJtt/W7HLX4sPCQ5OQHmklO
	 WtE786DlTe9IgOpxFkcY1N1rsIDqxOEBk8/yxYoPJ2VSICz2cq8xyazbPLKPuykWf3a9B
	 gdWuOFya9NPn1ZtXqV3PJ4arUlFbSvM5PJE9io1pbmZSoRtN/oMOB/P15jeIkhvfDMlpo
	 8+Cjbu4BlCusPveEeAyXQXG3/nmBqvUEMecGewI0+uTOOpu6MrfG246eAR/LHmk4VPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HW4f/rHb";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 521DE606A689
	for <linux-cifs@vger.kernel.org>; Tue, 15 Dec 2026 18:55:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HW4f/rHb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BB421F00936;
	Tue, 15 Dec 2026 18:55:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797360920;
	bh=V7w/9udIWUuJlK8TuN302VSEV9D6eRQS7WqRVfWvfVk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=HW4f/rHb6OvTT3lHenKqZesoUlOryw0NcKXMTlE6Y5+k5uSud+crxEKkdC2gYHBvF
	 tiQXuKXhUTOMZY7LXce+GxIRTWp7OSsnpGd4uada9fCQiqc5meNC8OO18PuDsP7/dq
	 Fr89/3WhsnysbbjbfzyQmB6oQhywEI3yun7gyUFkqr1vOUMDsMX9t0aO7dBEA4c3f7
	 p9sH1YsOufyOut6bC3F9QpnnfB/w2V56qhLgamM3/XFM/IBV5HdRN5q1gjZwVahtEZ
	 J2DvtIUOFwMl6lTYZ+mPzzvDczMNQ4p3jWV0DcQwEf+A5dyB4op0orsbHoUDK/hOKG
	 6s9AZe53bzQ4w==
Message-ID: <sashiko-outbox-271287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: don't take conn->session_lock in
 show_proc_sessions()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sasha Levin" <sashal@kernel.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261215184623.1475736-2-sashal@kernel.org>
References: <20261215184623.1475736-2-sashal@kernel.org>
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
Date: Tue, 15 Dec 2026 18:55:19 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] ksmbd: missing WRITE_ONCE() on sess->state writers racing with
  READ_ONCE()
--

commit 37c3413a4d41761af98dfb547cc95ed01897ee59
Author: Sasha Levin <sashal@kernel.org>

ksmbd: don't take conn->session_lock in show_proc_sessions()

This commit removes the conn->session_lock read lock from
show_proc_sessions() to avoid a lockdep circular locking dependency warning
with session->chann_lock, and switches session_state_string() to read
session->state with READ_ONCE().

> diff --git a/fs/smb/server/mgmt/user_session.c b/fs/smb/server/mgmt/user_=
session.c
> index 4146d00e89a36..033a1da3aaf46 100644
> --- a/fs/smb/server/mgmt/user_session.c
> +++ b/fs/smb/server/mgmt/user_session.c
> @@ -71,7 +71,7 @@ static const struct ksmbd_const_name ksmbd_signing_cons=
t_names[] =3D {
> =20
>  static const char *session_state_string(struct ksmbd_session *session)
>  {
> -	switch (session->state) {
> +	switch (READ_ONCE(session->state)) {
>  	case SMB2_SESSION_VALID:
>  		return "valid";
>  	case SMB2_SESSION_IN_PROGRESS:
> @@ -248,7 +248,6 @@ static int show_proc_sessions(struct seq_file *m, voi=
d *v)
>  	hash_for_each(sessions_table, i, session, hlist) {
>  		down_read(&session->chann_lock);
>  		xa_for_each(&session->ksmbd_chann_list, id, chan) {
> -			down_read(&chan->conn->session_lock);
>  			ksmbd_user_session_get(session);
> =20
>  #if IS_ENABLED(CONFIG_IPV6)
> @@ -263,7 +262,6 @@ static int show_proc_sessions(struct seq_file *m, voi=
d *v)
>  				   session_state_string(session));
> =20
>  			ksmbd_user_session_put(session);
> -			up_read(&chan->conn->session_lock);
>  		}
>  		up_read(&session->chann_lock);
>  	}

[Severity: Low]
Should the concurrent sess->state writers also use WRITE_ONCE() to pair
with READ_ONCE(session->state)?

Dropping conn->session_lock here lets show_proc_sessions() race with the
plain sess->state store in smb2_session_logoff(), which holds only
conn->session_lock.  smb2_sess_setup() and destroy_previous_session() also
use plain stores, while other writers use WRITE_ONCE() or atomics.

Reading /proc/fs/ksmbd/sessions/sessions while a session logs off or expires
will trigger a KCSAN data race between READ_ONCE(session->state) and those
unmarked stores.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215184623.1475=
736-2-sashal@kernel.org?part=3D1
