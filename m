Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797814359;
	b=WQrXMHCTg7vcaU8t50zyMbdhf8bs4gFgQljaIoZOqm/e1JtLev8X4O7OV5SBl8Uy19rV
	 aRZDGpBnXu7DNYur2+qQh/giNc7cCZ7QV/QTkuRLkHXkFr+CzjSgAx7hoLeLtCEJzGaZR
	 8aFBBPf8gOic2S3QIRArQA03VTQq77GyG6uAdiU0rWM/iEvKRjr2+Cgsi4KIyHgxVsmMd
	 ckHIDLhU6u7tSEhkfKr46BMVWqfMhJo7bujnqKwBFm9+kYaNOxD6FVyEkxbwsHY6EfTID
	 fJh02d7MnhyUs24ZmUByl63+dYwkaYrFuW12iOY+950aKsYNXkhi7Vc780Ptg+m553g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797814359;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=c2sbW8RyQ9ZvxjwdQNOf+JJwqnYnwxtP1pk954RkuTY=;
	b=ACC7KZsdJmbMWF21ZUY3a1VxnMRDEYMQQxkXlPQ5SCiBrv3jbSxCCx/+MFUKb43PqgtO
	 lHOY0irH8vwHB2VDMhvcFESTGYGChvTSHOOpsfJl8KQ2arFGigvqahpmPKlQTKiZXAsqu
	 Frif13k2XDxp0mS6xCP9hhV9TBp7TMINBYzkt8O+xEB7JBbsZNWRMCn5SdLBbT2N206FC
	 9uqVM3ID+4foRW2FEAmIlA/RJAuYA9/+03s0ZHUvQZHG7GCz3veqPcQR+hvmQ27FGw9Hd
	 3qrxLmLATBjYVnq+5al+D7EMaUVjNHVwjpXqtxU0wWG5CLV4+snkTbvXuU5Z2HcvqGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaKMx5pJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C28C606A32F
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 00:52:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KaKMx5pJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58D6A1F000DD
	for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 00:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797814359;
	bh=c2sbW8RyQ9ZvxjwdQNOf+JJwqnYnwxtP1pk954RkuTY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KaKMx5pJuDQT0dxZW6Sx1Pmo0eFvQB5JUr8iKxlmoGQLY8OLODqCGNG4xfeNazF8e
	 +loaFNENELaMSuDp6812dKPqgCho8Bz7kE+cKKzQ7P8+YhGajL7BAuOhryvirBlCEt
	 ahw9riHRHxKBp121tUlJsrN4H708Sd1h6YFS+ekEvk4pai9upKAYFCO+vi599Q+0TA
	 gYNy8nM8lv5xve04nObT37YKQob32a3go/x+WeTK1YFa7eBQLq9Cn0talNUJ46+sHr
	 6tysLLQJHb1UscQbW9FKt0Ucquncym6d8EuzaY1uy/bKKpfsjk8/nk+ZCSNPuWHxkX
	 aAi1BJkomRwHw==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c567aacc198so640471166b.3
        for <linux-cifs@vger.kernel.org>; Sun, 20 Dec 2026 16:52:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRWzh0fB8CI6Z0Udd24UevdJe0cEWC1MBOaH7R/JxXt5oQToZJW6pCjf/lYIJZ6ughpQfi6cwh5dQx@vger.kernel.org
X-Gm-Message-State: AB4q+uFrMzSUIfTtmEYwPmNbvkcbS8ZM6chLr0EN8Q8dMzfQ8AvphmLU
	ozKu9SCcvnybLWJbKUCWHAL5YoF3hwYb6LILHXfbja1tFc8PAluKqhBhpcIqqwj+tFJBno8U1AB
	3GtaK7LjIX4ragrAL8aKRKHzI3Eq+Nts=
X-Received: by 2002:a17:907:a0c9:b0:c55:7bd0:6418 with SMTP id
 a640c23a62f3a-c599c6566cfmr307299166b.22.1797814358003; Sun, 20 Dec 2026
 16:52:38 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-ksmbd-conn-state-rsp-v7-1-a1773b3e0479@aclaesson.com>
In-Reply-To: <20261218-ksmbd-conn-state-rsp-v7-1-a1773b3e0479@aclaesson.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 21 Dec 2026 09:52:25 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-+iezgU0NBcGmxwKZV6tmKiwa3B_VL4UtFyqnrgKxHsQ@mail.gmail.com>
X-Gm-Features: Aa3M54qsbV9KLEnlFzZ0AU8eOG3TXjnLGCKFpQUXPlcQnlVDLC3hUO9uV2WICIU
Message-ID: <CAKYAXd-+iezgU0NBcGmxwKZV6tmKiwa3B_VL4UtFyqnrgKxHsQ@mail.gmail.com>
Subject: Re: [PATCH v7] ksmbd: build a response when the connection state
 stops a request
To: andreas@aclaesson.com
Cc: ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	Sergey Senozhatsky <senozhatsky@chromium.org>, linux-cifs@vger.kernel.org, 
	Tom Talpey <tom@talpey.com>, Ian Bridges <icb@fastmail.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> +/*
> + * The connection state stops this request before it is validated. Answer
> + * it with STATUS_CONNECTION_DISCONNECTED.
> + *
> + * A request that is signed or encrypted is validated, and a signed one has
> + * its signature checked, against its session, which must be valid and the
> + * one named in the request. Then the request has used its MessageId, so it
> + * is charged and granted credits like any other request, and the response
> + * is signed, or encrypted by the caller.
> + *
> + * Any other request is not validated and not charged, and its response is
> + * not signed. The response ends the work, so it carries the credits that
> + * the earlier commands of a compound were granted.
> + *
> + * A single request that is signed or encrypted, or whose session requires
> + * signing or encryption, gets no response if it could not be verified. This includes a
> + * SESSION_SETUP, which has no session here. A later command of a compound
> + * is still answered: the previous response already points to a next one,
> + * and dropping the message would also drop the responses to the commands
> + * before it.
> + */
> +static void ksmbd_conn_state_rsp(struct ksmbd_work *work)
> +{
> +       struct ksmbd_conn *conn = work->conn;
> +       struct ksmbd_session *sess = work->sess;
> +       bool signed_req = false, charged = false, verified = false;
> +       struct smb2_hdr *hdr;
> +
> +       if (conn->ops->is_sign_req)
> +               signed_req = conn->ops->is_sign_req(work,
> +                                                   conn->ops->get_cmd_val(work));
> +
> +       /*
> +        * Pairs with smp_store_release() in smb2_sess_setup(): the keys are
> +        * set before the session becomes valid.
> +        */
> +       if (sess && smp_load_acquire(&sess->state) == SMB2_SESSION_VALID &&
> +           (work->encrypted ? sess->enc : signed_req)) {
> +               u64 sess_id;
> +
> +               hdr = ksmbd_req_buf_next(work);
> +               sess_id = le64_to_cpu(hdr->SessionId);
> +               if ((sess_id == sess->id || sess_id == ULLONG_MAX) &&
> +                   !ksmbd_verify_smb_message(work)) {
> +                       charged = true;
> +                       verified = work->encrypted ||
> +                                  conn->ops->check_sign_req(work);
> +               }
> +       }
> +
> +       if (!verified && !work->next_smb2_rcv_hdr_off &&
> +           (signed_req || work->encrypted ||
> +            (sess && smb2_sess_needs_protection(sess))))
> +               work->send_no_response = 1;
> +       else
> +               conn->ops->set_rsp_status(work, STATUS_CONNECTION_DISCONNECTED);
SMB2 CANCEL must not be answered. This path bypasses smb2_cancel() and
pins a reply. Please suppress the response for a standalone CANCEL
here.
> +
> +       if (verified && !work->send_no_response) {
> +               if (!ksmbd_set_failed_rsp_credits(work)) {
> +                       charged = false;
> +               } else {
> +                       verified = false;
> +                       if (!work->next_smb2_rcv_hdr_off)
> +                               work->send_no_response = 1;
> +               }
> +       }
> +       if (charged)
> +               ksmbd_charge_req_credits(work);
> +
> +       if (work->send_no_response || !conn->ops->set_rsp_credits)
> +               return;
> +
> +       smb2_end_compound_rsp(work);
> +       hdr = ksmbd_resp_buf_curr(work);
> +       hdr->CreditRequest = cpu_to_le16(work->credits_granted);
> +       if (verified && !work->encrypted)
> +               conn->ops->set_sign_rsp(work);
> +}
> +
