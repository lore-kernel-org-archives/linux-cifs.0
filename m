Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798531794;
	b=YXZePEYXnQiXo1ClshdhyP6PKnH/i3Fy/C3+BQ/O5l2XAam4hRwas5+RiTkfHNpYU3d+
	 jV8YiO9kqdLMVh2KXWu/+cU7EMKRD2rtgsU4cSPslzyGL6v6Y5hJOx3uJpi7mW2GcMY+/
	 edQK5Z4sJ4D2mPDI0dKttKrYl+7M0aGFGAmA70UCglFF9y02xbc3fwtPuJYqzNLzvCA0p
	 VHz/5yPi/ILksD/kcUaWjzHxuiMKvEvjUjHuqaOOi3NFfuvQm+Ejc8Wix/9ZSi9Oxjl0J
	 vP+m4dIcFX/ekYAiGaJjd7R+/V1tvH1Lgj5W2Of3Ls5k10F2ANtUs26RQmf6bIFVC2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798531794;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=STdx2OwYf1w0FRSLn5cwnG+z0SgvLblFNLfi/FTNTHA=;
	b=0SBr/WErpd8Fli1w2wBXqfyhl+mQfD0a3tDbCzRq94qFsNPEE26nWuBLTobLbsx7YIty
	 9PS3rhKbR3T7h6Bly0KZCMM+U02JHi3z4XhE3qTuLyJ1N7rZlPAu5jmfNODIVuk/rzdWg
	 YNx17azO+9+W0YXUHPFjjnUHvwuUY01Hggh23B53We3Tt5akFQmRKldt9QFXD4XJEyYFp
	 YZw86LWFzxSKytzQgYHVUfi0CwtbdqpxW5ANte8t0SYUWBYQpPefGegL28zQk86RHedoQ
	 5Ay00YYqEQHY7M/Asi109/I3x0oYWmZwGKAL2hGPnNckVxJIHbokttjGGF6za+n+KRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR63HrYC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733A5606A31F
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 08:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WR63HrYC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E99E81F000DB
	for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 08:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798531793;
	bh=STdx2OwYf1w0FRSLn5cwnG+z0SgvLblFNLfi/FTNTHA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=WR63HrYCoZeOX3XSj70z8y8tsar50+X0HtqSwXQ5gB6fPbaGMihzbdfiJDyC5Bw20
	 wXwFsCLIABAUMnLPni1dWeUBX/ZBc59q4Esfz52Nl7OZgyHcmkIit4XA/8bYsR/wUi
	 oLdR4EvmRllwghGQG9U2fg9iwdxQBbGHsr+lHr8S5MidMcNvi3Jr4X8h/Gv098ImlY
	 evZerx8dpzX15ZBzpzghQr7ECDlpqUcXVO3VVnAZmSYL+f6jJ9VG2HBF/5vqQ2ljFJ
	 XpDZWlm2fxPv4r2fmQbxjavUUCuSKXnVrNggBgdL+vZKQHUWxOMLgWGhAjcwcEW2aG
	 UKgkfxrTz6HuA==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c559930c761so758662066b.2
        for <linux-cifs@vger.kernel.org>; Tue, 29 Dec 2026 00:09:53 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErH0CCpAWsDNaXUNyuMGUj2LiwRGUBOfAwvO8y3Yv3z9oKfEbwtFAiFwyQgATX5NWr14czIFFoyRuETS@vger.kernel.org
X-Gm-Message-State: AB4q+uFU7kyq371rgePQlsoyTCjjvQkHAXzl2DC4wKzg7t9KUgrKImli
	FA+RJtF9/QoD/G/dNxBjJGUB9CLFHimvW/cjzuqqiChk/ME7SB45DLyKBGjpzV0Dx9P+njiy6ng
	ZfU2UJ61NZJbJNlCnIBcounvBxqFlx9k=
X-Received: by 2002:a17:906:c14e:b0:c59:a211:74 with SMTP id
 a640c23a62f3a-c59ea8278dfmr1216642466b.31.1798531792573; Tue, 29 Dec 2026
 00:09:52 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261228150332.421597-1-congnt264@gmail.com>
In-Reply-To: <20261228150332.421597-1-congnt264@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Tue, 29 Dec 2026 17:09:39 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8F1YAs5pRRkQ7wUP451GGfuhXOAXH+zxR05x2s1kOtfg@mail.gmail.com>
X-Gm-Features: Aa3M54pw5eLhCCpqWU6_fkVp6qt49o3T9ODakzJVSXInxOMa3EMCvB4-_dM_Hac
Message-ID: <CAKYAXd8F1YAs5pRRkQ7wUP451GGfuhXOAXH+zxR05x2s1kOtfg@mail.gmail.com>
Subject: Re: [PATCH v2] ksmbd: validate startup interface list size and bound
 string parsing
To: Cong Nguyen <congnt264@gmail.com>
Cc: Steve French <smfrench@gmail.com>, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000009d63150663c1506c"

--0000000000009d63150663c1506c
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026 at 12:03=E2=80=AFAM Cong Nguyen <congnt264@gmail.com> =
wrote:
>
> handle_startup_event() passes the KSMBD_EVENT_STARTING_UP netlink payload
> to ipc_server_config_on_startup() without checking that req->ifc_list_sz
> fits within nla_len(attr) - sizeof(*req) or that a non-empty interface
> list is NUL-terminated. In addition, ksmbd_tcp_set_interfaces() parses
> ifc_list with unbounded kstrdup() and strlen(), which reads past the end
> of the netlink attribute if ifc_list_sz exceeds the attribute payload or
> if the list is not NUL-terminated.
>
> Validate req->ifc_list_sz against the netlink attribute length and verify
> that the last byte of a non-empty interface list is NUL in
> ipc_server_config_on_startup(). Also bound interface name parsing in
> ksmbd_tcp_set_interfaces() with strnlen() and kstrndup().
>
> Verified in QEMU: a KSMBD_EVENT_STARTING_UP message with an oversized
> ifc_list_sz or a non-NUL-terminated interface list is accepted before the
> fix and rejected with -EINVAL after.
>
> Fixes: 0626e6641f6b ("cifsd: add server handler for central processing an=
d tranport layers")
> Cc: stable@vger.kernel.org
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>
I have directly updated this patch and please check the attached
patch. Let me know if you find some problem in the patch.
Applied it to #ksmbd-for-next.
Thanks!

--0000000000009d63150663c1506c
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0001-ksmbd-validate-interface-list-at-startup.patch"
Content-Disposition: attachment; 
	filename="0001-ksmbd-validate-interface-list-at-startup.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_my8fdcbl0>
X-Attachment-Id: f_my8fdcbl0

RnJvbSBhOGQxOGQ3NWFmZTMzYmRhMjFkZjgwY2U1MWVhOTUzZGE4ODIzNzZmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBDb25nIE5ndXllbiA8Y29uZ250MjY0QGdtYWlsLmNvbT4KRGF0
ZTogTW9uLCAyOCBEZWMgMjAyNiAyMjowMzozMiArMDcwMApTdWJqZWN0OiBbUEFUQ0hdIGtzbWJk
OiB2YWxpZGF0ZSBpbnRlcmZhY2UgbGlzdCBhdCBzdGFydHVwCgpUaGUgbmV0bGluayBwb2xpY3kg
Y2hlY2tzIG9ubHkgdGhlIGZpeGVkIHBhcnQgb2YgdGhlIHN0YXJ0dXAgcmVxdWVzdC4Ka3NtYmRf
dGNwX3NldF9pbnRlcmZhY2VzKCkgY2FuIHJlYWQgcGFzdCB0aGUgZW5kIG9mIHRoZSBhdHRyaWJ1
dGUgaWYKaWZjX2xpc3Rfc3ogZXhjZWVkcyB0aGUgcmVtYWluaW5nIHBheWxvYWQgb3IgdGhlIGxh
c3QgaW50ZXJmYWNlIG5hbWUKbGFja3MgaXRzIHRlcm1pbmF0aW5nIE5VTC4KCkNoZWNrIHRoYXQg
dGhlIGludGVyZmFjZSBsaXN0IGZpdHMgaW4gdGhlIGF0dHJpYnV0ZSBhbmQgdGhhdCBub25lbXB0
eQpsaXN0cyBlbmQgaW4gTlVMIGJlZm9yZSBjaGFuZ2luZyB0aGUgc2VydmVyIGNvbmZpZ3VyYXRp
b24uCgpGaXhlczogMDYyNmU2NjQxZjZiICgiY2lmc2Q6IGFkZCBzZXJ2ZXIgaGFuZGxlciBmb3Ig
Y2VudHJhbCBwcm9jZXNzaW5nIGFuZCB0cmFucG9ydCBsYXllcnMiKQpDYzogc3RhYmxlQHZnZXIu
a2VybmVsLm9yZwpTaWduZWQtb2ZmLWJ5OiBDb25nIE5ndXllbiA8Y29uZ250MjY0QGdtYWlsLmNv
bT4KU2lnbmVkLW9mZi1ieTogTmFtamFlIEplb24gPGxpbmtpbmplb25Aa2VybmVsLm9yZz4KLS0t
CiBmcy9zbWIvc2VydmVyL3RyYW5zcG9ydF9pcGMuYyB8IDE1ICsrKysrKysrKysrLS0tLQogMSBm
aWxlIGNoYW5nZWQsIDExIGluc2VydGlvbnMoKyksIDQgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0
IGEvZnMvc21iL3NlcnZlci90cmFuc3BvcnRfaXBjLmMgYi9mcy9zbWIvc2VydmVyL3RyYW5zcG9y
dF9pcGMuYwppbmRleCA0YjM3ZjUwNTc4OWIuLjA0ODIwZThiZTczNyAxMDA2NDQKLS0tIGEvZnMv
c21iL3NlcnZlci90cmFuc3BvcnRfaXBjLmMKKysrIGIvZnMvc21iL3NlcnZlci90cmFuc3BvcnRf
aXBjLmMKQEAgLTMxNSwxMCArMzE1LDE3IEBAIHN0YXRpYyBpbnQgaGFuZGxlX3Jlc3BvbnNlKGlu
dCB0eXBlLCB2b2lkICpwYXlsb2FkLCBzaXplX3Qgc3opCiAJcmV0dXJuIHJldDsKIH0KIAotc3Rh
dGljIGludCBpcGNfc2VydmVyX2NvbmZpZ19vbl9zdGFydHVwKHN0cnVjdCBrc21iZF9zdGFydHVw
X3JlcXVlc3QgKnJlcSkKK3N0YXRpYyBpbnQgaXBjX3NlcnZlcl9jb25maWdfb25fc3RhcnR1cChz
dHJ1Y3Qga3NtYmRfc3RhcnR1cF9yZXF1ZXN0ICpyZXEsCisJCQkJCXNpemVfdCBzeikKIHsKIAlp
bnQgcmV0OwogCisJaWYgKHN6IDwgc2l6ZW9mKCpyZXEpIHx8IHJlcS0+aWZjX2xpc3Rfc3ogPiBz
eiAtIHNpemVvZigqcmVxKSkKKwkJcmV0dXJuIC1FSU5WQUw7CisJaWYgKHJlcS0+aWZjX2xpc3Rf
c3ogJiYKKwkgICAgS1NNQkRfU1RBUlRVUF9DT05GSUdfSU5URVJGQUNFUyhyZXEpW3JlcS0+aWZj
X2xpc3Rfc3ogLSAxXSAhPSAnXDAnKQorCQlyZXR1cm4gLUVJTlZBTDsKKwogCWlmICghbWVtY2hy
KHJlcS0+bWluX3Byb3QsICdcMCcsIHNpemVvZihyZXEtPm1pbl9wcm90KSkgfHwKIAkgICAgIW1l
bWNocihyZXEtPm1heF9wcm90LCAnXDAnLCBzaXplb2YocmVxLT5tYXhfcHJvdCkpIHx8CiAJICAg
ICFtZW1jaHIocmVxLT5uZXRiaW9zX25hbWUsICdcMCcsIHNpemVvZihyZXEtPm5ldGJpb3NfbmFt
ZSkpIHx8CkBAIC00NDAsMTAgKzQ0NywxMCBAQCBzdGF0aWMgaW50IGhhbmRsZV9zdGFydHVwX2V2
ZW50KHN0cnVjdCBza19idWZmICpza2IsIHN0cnVjdCBnZW5sX2luZm8gKmluZm8pCiAKIAkJcHJf
ZXJyKCJSZWNvbm5lY3QgdG8gYSBuZXcgdXNlciBzcGFjZSBkYWVtb25cbiIpOwogCX0gZWxzZSB7
Ci0JCXN0cnVjdCBrc21iZF9zdGFydHVwX3JlcXVlc3QgKnJlcTsKKwkJc3RydWN0IG5sYXR0ciAq
YXR0ciA9IGluZm8tPmF0dHJzW2luZm8tPmdlbmxoZHItPmNtZF07CisJCXN0cnVjdCBrc21iZF9z
dGFydHVwX3JlcXVlc3QgKnJlcSA9IG5sYV9kYXRhKGF0dHIpOwogCi0JCXJlcSA9IG5sYV9kYXRh
KGluZm8tPmF0dHJzW2luZm8tPmdlbmxoZHItPmNtZF0pOwotCQlyZXQgPSBpcGNfc2VydmVyX2Nv
bmZpZ19vbl9zdGFydHVwKHJlcSk7CisJCXJldCA9IGlwY19zZXJ2ZXJfY29uZmlnX29uX3N0YXJ0
dXAocmVxLCBubGFfbGVuKGF0dHIpKTsKIAkJaWYgKHJldCkKIAkJCWdvdG8gb3V0OwogCQlzZXJ2
ZXJfcXVldWVfY3RybF9pbml0X3dvcmsoKTsKLS0gCjIuMjUuMQoK
--0000000000009d63150663c1506c--
