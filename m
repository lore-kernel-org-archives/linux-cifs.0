Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796766712;
	b=jgGI4jipaiFDl7QOmkszCrLx6pNPMa8D/A8rNCNZ9Lfy8PJtQbVUq3Fsp3Qw2wvFCDMn
	 Q0P2pS24vRkVzcrj2tVJdZ05MVX2+hfSVMiAc5x8Hkevff86cHN5xw9vS/aTraPhsrEce
	 m9T0HnrULmDjAd2IRrugvfmRkXtPMcuSMu9aypJfDK2rswuDlV+DSUsC6yrKapWYFsJJ1
	 2YPJxdQZQ56EJkMbntGIL/ndb0LCg5LtQdwGUd4nOK2TMqM5KtXCkGFua2YqosqSh2cxU
	 Qu3ji9Wz13Ur2XjiQcWIsI43krsc3MkoBrfb0mRpqj4s/ePm4hEkeH0vZCJVhQ0UTZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796766712;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=XJVKUB/MeQDFs7aJ24WgVUkkNFQrlZJZbFsGGN9LUrU=;
	b=gXdHaZyhnPHOs9VQCcT8meRTERcFR3aRQ4of+SDI/IPAH9StAgj4cR5K4rMQ4fqBxXha
	 eAGoInID05NYihrwiv+IBHz1szeafy+XeNrlcwScnb9gm1NTttqvBKG2hfOIm4vgZcXmc
	 kavBhalUUOeG/b8goMe8lXLxq02dIUz+Hq9HjQh26xvXZiR8oany3ziqhMY1WRCsyafiW
	 C952J8eKGoIzYFXccZzW0XTknqnzRBRg8USMKm8l+m1R+Re3BGf+udXRuUb7eJYTxW/ke
	 dM4r0vgHvL0hgDmYzfr6jxOC/ZQgl3QOHeooNO4dnjfDXHYYif7QT1rKQ2rcX0aT3UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eiya7TC0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5299B606A33F
	for <linux-cifs@vger.kernel.org>; Tue,  8 Dec 2026 21:51:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eiya7TC0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF0421F00A07;
	Tue,  8 Dec 2026 21:51:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796766711;
	bh=XJVKUB/MeQDFs7aJ24WgVUkkNFQrlZJZbFsGGN9LUrU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Eiya7TC0vNIzRGbAgL8MWiD7kl4sSVwNuhfYk176zrvh63Ur/Wq+wC3qnV1WY2/mb
	 7+YOZbiIY+3c9ftvH4Ivk9Am/WJoKMNjk1Qwg4wZTj1FtS1TSpqVENF5K3AAB4ORtC
	 6++U0DOaNa9jDYLW8ZJWvu3+oFnNAkfdVTrsQ4U6/kEmJvQYnVbYPsZDwGzmYs5UOT
	 cOI+Sd5G0q8b7rnNvEkAuM+6wu4tcmi3YNhujYX/1G+8Y6KiwvEfrPBGO1gtHWin/Q
	 7zSD4eiQQAgcpZMQcxhP4mhfhp70v/Evhn6bdu/aKzUjICcM18xYeWZTCBqy5LEMBr
	 xWtgT8ReCDFQA==
Message-ID: <sashiko-outbox-257564@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] ksmbd: build a response when the connection state
 stops a request
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Claesson" <andreas@aclaesson.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261208-ksmbd-conn-state-rsp-v5-1-4772b740f4c3@aclaesson.com>
References: <20261208-ksmbd-conn-state-rsp-v5-1-4772b740f4c3@aclaesson.com>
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
Date: Tue, 08 Dec 2026 21:51:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ksmbd: non-atomic credit update in ksmbd_charge_req_credits()
--

commit 4d5ea2038b4f82c0529bbf31994f405d568a72b2
Author: Andreas Claesson <andreas@aclaesson.com>

ksmbd: build a response when the connection state stops a request

This commit builds an SMB2 error response when the connection is exiting or
needs to reconnect, instead of writing STATUS_CONNECTION_DISCONNECTED with
the SMB1 header layout. It also validates and charges signed or encrypted
requests and moves compound response finalization into
smb2_end_compound_rsp().

> diff --git a/fs/smb/server/server.c b/fs/smb/server/server.c
> index 962f12e969ba6..c58d7f4080f53 100644
> --- a/fs/smb/server/server.c
> +++ b/fs/smb/server/server.c

[ ... ]

> @@ -167,6 +160,105 @@ static int ksmbd_set_failed_rsp_credits(struct ksmb=
d_work *work)
>  	return 0;
>  }
> =20
> +/*
> + * A request that was validated has used its MessageId. If it is not
> + * answered through smb2_set_rsp_credits(), take its credits off the tot=
al
> + * here, so that the total stays in step with the sequence window.
> + */
> +static void ksmbd_charge_req_credits(struct ksmbd_work *work)
> +{
> +	struct smb2_hdr *hdr =3D ksmbd_req_buf_next(work);
> +	struct ksmbd_conn *conn =3D work->conn;
> +	unsigned short charge;
> +
> +	if (hdr->Command =3D=3D SMB2_CANCEL)
> +		return;
> +
> +	charge =3D max_t(unsigned short, le16_to_cpu(hdr->CreditCharge), 1);
> +	spin_lock(&conn->credits_lock);
> +	if (charge <=3D conn->total_credits)
> +		conn->total_credits -=3D charge;
> +	spin_unlock(&conn->credits_lock);
> +}

[Severity: Medium]
Can ksmbd_charge_req_credits() race with smb2_validate_credit_charge() on a
concurrent worker and cause valid requests to fail credit validation?

When ksmbd_verify_smb_message() succeeds in ksmbd_conn_state_rsp(),
smb2_validate_credit_charge() adds the charge to conn->outstanding_credits
and stores it in work->credit_charge. If check_sign_req() then fails,
ksmbd_charge_req_credits() subtracts the charge from conn->total_credits.

Because work->credit_charge is not released from conn->outstanding_credits
until a separate credits_lock acquisition at the send label in
__handle_ksmbd_work(), the credits are double-counted in the gap:

CPU0 (Worker 1)                     CPU1 (Worker 2)
ksmbd_conn_state_rsp()
  ksmbd_verify_smb_message()
    smb2_validate_credit_charge()
      outstanding_credits +=3D 1
  check_sign_req() fails
  ksmbd_charge_req_credits()
    lock(credits_lock)
    total_credits -=3D 1
    unlock(credits_lock)
                                    smb2_validate_credit_charge()
                                      lock(credits_lock)
                                      outstanding + 1 > total_credits
                                        <-- spurious credit failure
                                      unlock(credits_lock)
__handle_ksmbd_work() (send:)
  lock(credits_lock)
  outstanding_credits -=3D 1
  work->credit_charge =3D 0
  unlock(credits_lock)

With total_credits of 2 and outstanding_credits of 0, Worker 1 leaves both
at 1 during that window, so Worker 2's valid 1-credit request fails
validation in smb2_validate_credit_charge().

Subtracting work->credit_charge from conn->outstanding_credits and zeroing
work->credit_charge under the same conn->credits_lock hold, as
smb2_set_rsp_credits() does, would keep the update atomic.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-ksmbd-conn=
-state-rsp-v5-1-4772b740f4c3@aclaesson.com?part=3D1
