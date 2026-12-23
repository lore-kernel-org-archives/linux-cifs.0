Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797990843;
	b=ZHCWFDzItTtiVGoi50QRtU+82Ne1feTDR2HdAFDZrXFdf2x46wLpLq4RszoJfhwEmtlg
	 AywWj/yD9vxizaYrdEq7EZPBJ5Ufm5vVhfKWbseXHkgZT22tJ4CKR+lZ+RR1dVDfNYWWB
	 JADsOR1ZgxReTY/EHHVHZJ7wbIgyC9Jdul6+53kNTahJB/kj1dhCvx26Up0swk9rK1fIR
	 uau1S/usHoGjHGoK7sk9xKXHUPCdHXmKS2wlhq44AwUTa9NBr9oaZSwShE4UCxhACBn3e
	 6tUrOizxeZBPaqp8RlWT/dicx7KtQOZxVzW5k6+Xx+RmWSzXH5gBTtExMlxDiyPnQxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797990843;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=94GRH1hqr3PVeifOKiWBLsAAqGQSDan+epSLKgQih8g=;
	b=30/CjKfNBk2/jRFlMksAJsp3KDmyEJ7U4bpwn3Wf1zRJvzqHWKNRLbObMsPZtChnZx9X
	 pwtaTTRt3yZZxu0jyddXYHMk6OgMEQ+IuxdhLZG8SrqQeEzrwHWT3ppbWsK/BcUDoCWz2
	 lUe02uYu+LqC/TuhwO0UMLxUVhVendh+ePyejEX89Upe84lSIEqotT35fDIh4PVV8IKoQ
	 ii2M9/UGkV+Mfp55aQEcnTTiU3voATzEsJzwVqJ7HGc/a07FLa/6Q7o5onWZJSdWVZ7qg
	 quj7bUL4Sqykr1H+fCdiByIgrbNX0NfNv6pJmL0ndiAOhN+w+KPuNyJ4n1EFjMbRtHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KatfBrBh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA41606A334
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KatfBrBh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A79491F000E7
	for <linux-cifs@vger.kernel.org>; Wed, 23 Dec 2026 01:54:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797990842;
	bh=94GRH1hqr3PVeifOKiWBLsAAqGQSDan+epSLKgQih8g=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KatfBrBhPeTXQkpOc320ZDyD2WJfIlV2az23y5N4SF72U1I1EIQbf/RwoIY9AQRx4
	 s4OJZXO/m2uRxE+J9qjdFzNC1T2WWtjJCylqK70jmfMaQfgNzj0axsqHeUX7lhbB5B
	 xVIkDS1ecjDNvw384fj+6aEjCLA4QgMAPn30+P3sWTC+N/E8ezDx/SuzO/GzmsRloO
	 EX89u6L+1OaYVwR6jyR4xtxdmB5X/Ik6VXEDzCyCIRKAWyz5qUaL68Xw1ltR12iXWS
	 1nUIZ23paD7wrmK695rrnKp12CwxtW77xOmbx49KKI52gdxPV+v0r+t0gHa0Ozk2qZ
	 qJzeZr0Wmap6A==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d3aed79e43so1337961a12.3
        for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 17:54:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRF+BTYa/FMA/9dfKxMFjQnYBjf/LtJ/tApW9nbDjtt6QaIXnGbtL7ggobDrkWJnhUnb6Fi/WtYNlx@vger.kernel.org
X-Gm-Message-State: AB4q+uGrlN6lLHvg2vjF3hrj9r8ErW92UhAFMahGRpG+bl+r2f5fDsAa
	vYE3OmOkflOKX+aixVz+juz6vW3eKMRFdWICqzvX+fPZhHHLsZdE9PwWnHGPi8ZvpQueDiDz5+c
	rC8jx5Ssm3J/I/z0DOyNzyC3PeKu+G34=
X-Received: by 2002:a05:6402:2410:b0:6d1:c8a5:cad1 with SMTP id
 4fb4d7f45d1cf-6d2ffda14e8mr2319871a12.26.1797990841324; Tue, 22 Dec 2026
 17:54:01 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221-ksmbd-conn-state-rsp-v8-1-a9e23753d541@aclaesson.com>
In-Reply-To: <20261221-ksmbd-conn-state-rsp-v8-1-a9e23753d541@aclaesson.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Wed, 23 Dec 2026 10:53:48 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9pxrX7AeBpu74=Y+k+GfOabHZZ72UzeiCjVxnaPQojHA@mail.gmail.com>
X-Gm-Features: Aa3M54obEDY4NY87BLNfdAhf9EIldI8KpKKiARxjnmjXgPVuN7FBpk3UYOtqd5k
Message-ID: <CAKYAXd9pxrX7AeBpu74=Y+k+GfOabHZZ72UzeiCjVxnaPQojHA@mail.gmail.com>
Subject: Re: [PATCH v8] ksmbd: build a response when the connection state
 stops a request
To: andreas@aclaesson.com
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Ian Bridges <icb@fastmail.org>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Content-Type: text/plain; charset="UTF-8"

> +static void ksmbd_conn_state_rsp(struct ksmbd_work *work)
> +{
> +       struct ksmbd_conn *conn = work->conn;
> +       struct ksmbd_session *sess = work->sess;
> +       bool signed_req = false, charged = false, verified = false;
> +       struct smb2_hdr *hdr;
> +
> +       if (!work->next_smb2_rcv_hdr_off &&
> +           conn->ops->get_cmd_val(work) == SMB2_CANCEL_HE) {
> +               work->send_no_response = 1;
> +               return;
> +       }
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
This can reply to a valid unsigned, unencrypted request without
consuming its MessageId. If the transport stays up after
KSMBD_SESS_NEED_RECONNECT, the client won't reuse that MID, but it
remains available in the server's sequence window. That can pin
seq_low and eventually prevent further credit grants. The old state
check also skipped MessageId validation, so this need not hold up this
patch. Could you address it in follow-up patch by validating and
accounting for requests we can safely respond to, or closing the
transport if we cannot do that?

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
Signed but unencrypted ECHO can reach here even when
Session.EncryptData is set. Since the send path only encrypts replies
when work->encrypted is set, the new error response goes out in
plaintext. The old path did not pin a response in this case. Please
make sure we either encrypt the new error response or don't send it.

> +}
> +
>  #define SERVER_HANDLER_CONTINUE                0
>  #define SERVER_HANDLER_ABORT           1
>
> @@ -188,8 +293,10 @@ static int __process_request(struct ksmbd_work *work, struct ksmbd_conn *conn,
>         bool signed_req;
>         int ret;
>
> -       if (check_conn_state(work))
> -               return SERVER_HANDLER_CONTINUE;
> +       if (check_conn_state(work)) {
> +               ksmbd_conn_state_rsp(work);
> +               return SERVER_HANDLER_ABORT;
If this is not the last command, the rest of the compound goes
unanswered. If the transport stays up, cifs.ko waits for the remaining
MIDs before checking the status of the response we did send. The old
path could already leave compound requests unanswered, so this need
not be fixed in this patch either. In follow-up patches, could we
return errors for the remaining commands that require a reply, or
close the transport if we cannot do so? SMB2 CANCEL itself should not
get a reply in the compound requests.

Thanks.
