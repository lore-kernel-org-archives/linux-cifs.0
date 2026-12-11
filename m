Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797006568;
	b=3JLI17kaby1nUfnI+SAg3r3O0GUcy0GYvW1jJhBknIlkHnqI3xdwtLMqid8892N+Ays7
	 u7SMXIcjWQ1O5UpK1jh6Q13qoPec6AGmw4tuXmn+EsoL2Td+t4f577aNVDWC4684ucJYG
	 DxqV2BKDLUWV+AqpwPziwErwRmdGfQuImm/dsa5hnw1YP3XDUfiM/9P7S1brG995Rjj+n
	 7krp5WhDoKLpZcx+YWSkDPTnmEMrg1GOU1SxkgHK6AL98ltrfbOoiQqAyZskUvJAIjsvU
	 rjL7wgzhO8IHtO7DLYKmdQ2zP/Jtd8r0da5dDzAtqygva8uOMjCQaGvYiQyR+tUNXwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006568;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=J1QbIm/c5eYEszd9MT3o+LLWTM0ewvc2xje61nE17vk=;
	b=jYgoTnfNlj3s3v0Lon7WvQXLY5cYh9EpMd7F37aGFiyEcbQqIX9IBK2vI/TbB80IYFXl
	 SSmM3fjWyPh1AXSNSGIK9KAa5sBycmtd/UKLGtMcWpK6SVWck5RR7J5bIspF1U5USQBuC
	 2gNsSt5jKNwHzaz6Ys3Q+RMUZx+2XNLI+RE8WfzMcMgBoflAlowglXlde7G0R2PM4fWkQ
	 4xkxTGy7SfWgMsPAwjdj+XIcBjVH0F9m+ExAP8thAYg7KdfzKnY50vGy7ZN21iFdOlxw2
	 jwe0pfhn9WJPXpRY0Oh5JRj+JYCZWn1Msx5zt5FssUt8xCNE44t69C1t+FmaWE6u5IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opD6wHDV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26534606A327
	for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 16:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26534606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=opD6wHDV
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f3f8e00920so4882955ad.1
        for <linux-cifs@vger.kernel.org>; Fri, 11 Dec 2026 08:29:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797006567; cv=none;
        d=google.com; s=arc-20260327;
        b=BaEuwBtkUeRcQ7aiBynVSJ49jlzy9m+1JpZpJ99K48pPkdGvddkTInKfoa9JTZnCWd
         iXj1eRJr+83E9XLJKmlW5d6cM5KcYcItBJ5UklYoLaiUfXyhjXzX+krXngcEKHxhG9b8
         FM3iAqgwRR8HLdGJhMHhOEPO4ype8S1tghCWjfPtiNloRLeL4AeCEHeQT7Lo6jmbI+wG
         9Wig5Hik7pxwQkyk/n3V9fDihWbGy3mce+HKkflGec+wUfv9I0uvZ4iP/Ee/4pwVS0AU
         CLv7i+nYazGc+0XayxWAT+KO9EKnSsbhWDOobBsvx5qVc06o0lESXsmBmetR55kFodNb
         lLew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=J1QbIm/c5eYEszd9MT3o+LLWTM0ewvc2xje61nE17vk=;
        fh=7etsEiyzMXJM7rFzBDDemBmJ6zoVjQkDJ25JwJ6ttFc=;
        b=PqBDtKmyPGnuNtqQpgar5doPiiX7xUVbOaepSuY3UUXIv21onbNDe3XaebqjWJv4sz
         hrp6+Unj925WRkoh1lot+RAe86khRQLnSnPcGMf9jgObv4GQvOuYtfq24ZzpSOfxi1fM
         w10TVKZXcBWPBT2b1M9j1vbJNiirZQyQ0hOzDwpfk7GoGhxo76uH19i/KSe8RvKdCKKL
         GKb3UhW81+wJpTLjAJZfaSN7xOJlSYEFTs1K6Di/rx+zJJQdsApNIcqvVBAGlx4FVaoH
         o+ud7LAXzn4ft/EkB691C9nSruBrLcAcAmcUlqcheqL/lCHo4Erhmxg0cfSGvPLTxwFA
         /bmA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797006567; x=1797611367; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=J1QbIm/c5eYEszd9MT3o+LLWTM0ewvc2xje61nE17vk=;
        b=opD6wHDVe+ugZGEHT/qDJu07nI9zXxXacY5QSq2Cmb9m6zcHk26m1/HLMExHx/iBHI
         MlyBOp59U2sa69sq/lSzNAzo22AfFSBfar9Wj/yoXsZQVrbx1HfH5DC8ux501F35dkGl
         3oH6mQpCIaloi0Va3ebbr/FO6YcL0meFpqf8VxrpBveHJROJbGyoeqywBI/WnAjGkV8p
         x1UikPFfOLZTZE8VGa+d0fzD+ejGtoFB8e+NHSTlbqhFNpVHfLTuSnczEjSOJ+Jlq6Gr
         6bHqFWZ10F08H7L/sqScUu5dDR6sjDbV6JukWkPG4xJ/Ik2ZHixJtSHeSJS4LVaNY4Zu
         X+MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006567; x=1797611367;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=J1QbIm/c5eYEszd9MT3o+LLWTM0ewvc2xje61nE17vk=;
        b=SuS/6xMBMZSm+g0pNpxAGdUkLCR+EAo5mjVHTzaTQY6sqcbUQqZYVZlGNVb9sJQCl2
         y98j8xlQTwcZLPBSSAuWgpNQ//59f9uwFAtjVxtPKkhomnRdVf/22oWeQFbsObfRY2N6
         F2vNUpnUZf4rQGOJ7uipU7lwUMikeOQ9nQFLfphimMU513cRlQ1xIsePPiDq7nOaGfDj
         3bks4XpccJf0mU+nvpy1yWD+4gAf7iQ6uXbUMsvBFhmDxK0j/Vj980jRpyKnGA+2tPPk
         0cyjVnU1QP7O0J+LMVP2HVz2d5o1FrgXj+KHVpsNPfnHyH4T5wfc636vcX8lL/l34y+H
         ysxg==
X-Forwarded-Encrypted: i=1; AL+hErHIY2cqi74ZhYzyjI2oYOOjO9OH48jQiuXYxF1NtILExUXomG+Isj/Cto2MxAmPGvyxzmEIG4Uvr+9n@vger.kernel.org
X-Gm-Message-State: AB4q+uGgnEh/vjXrUeh+t6IYH3MnlmGcF1nADzRYAoQAZNJuoMNxgvh3
	vzmYVVs3HtOm47zNKuI9UycRIw2ggfdS754rntJgfpJMgINQF7MJapQg85y1AbfTtdH4fTs+yBg
	MYsqcn+iwmMq4tNGzmOsO05ZoYj64ris4naaSZg==
X-Gm-Gg: AZFdTZexws5iZm1OeYQvLRqwmqjQliBWR7p0uGiC0mh+sP8eKzpm1ww0eLi0V82S8yN
	I3w15b2owkIf45mwNQMI4VsrX3Kt/PEFI8fuGPaZdnyp8rJFO/u1KJYL4WowzzR1KjAl0i5dsDV
	twEPfj6+9B8EHkK21AgSzklxBUHFi8rULo4ZbXzaaT4qVlLBsyvPoSXd4DM2RhswB6uiCODXA6n
	+KymonJ5gxWSFL+QzI+N4IA8E3GOxjrPNoVo0R0uRt70c2kZ67E9vLKfg9Oxaotaj+/WEzbbwJk
	PsT6tFJsUUMyAgdHjRNwN0E1FpK25Fui2QZ47gJmdOSYOkYEECoR/xNOno3QWBziAwqyXny8OPa
	oX50j2gUYvMC+r5AQDYkEZe38X2KUtqJ/4B51KsslI/7mfsUXov52NzSn8JQghn17bGlG8Ka9YY
	p2RzrGFwYfH2tmQA==
X-Received: by 2002:a17:903:24b:b0:2f0:8a06:cba4 with SMTP id
 d9443c01a7336-2f485728277mr15674075ad.17.1797006567288; Fri, 11 Dec 2026
 08:29:27 -0800 (PST)
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: taigo nakajima <noppe18@gmail.com>
Date: Sat, 12 Dec 2026 01:29:07 +0900
X-Gm-Features: Aa3M54oH00lGUkiaT0mlTj9geXcpu7HzhMkvUDEHzc-hL-ZgA0TyS1-_NhtRQgM
Message-ID: <CA+wkgVBwKfDNz1fC=wsX12f5aXqwsLO0h0OUuGEzFHhZeEwMmg@mail.gmail.com>
Subject: [RFC] ksmbd: validate negotiate info on SMB 2.1 connections too
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>, Tom Talpey <tom@talpey.com>, 
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>, linux-cifs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

I would like to propose a hardening change to how ksmbd handles
FSCTL_VALIDATE_NEGOTIATE_INFO. I noticed this while writing an SMB
client and reading the ksmbd source with AI assistance, so I am
treating it as public. It is not an urgent issue: exploiting it takes
an on-path attacker, message signing stays intact, and requiring
encryption avoids it completely. I do not have a reproducer and have
not tested a patch.

Current behavior (torvalds/linux master at 07aa4b02beee):

1. In fs/smb/server/smb2pdu.c, smb2_ioctl() around line 12027 rejects
   the request before validation on anything below SMB 3.0:

       case FSCTL_VALIDATE_NEGOTIATE_INFO:
           if (conn->dialect < SMB30_PROT_ID) {
               ret = -EOPNOTSUPP;
               goto out;
           }

   The "out:" path maps -EOPNOTSUPP to STATUS_NOT_SUPPORTED. Because
   ksmbd's minimum dialect is SMB 2.1 (ksmbd_min_protocol() in
   fs/smb/server/smb_common.c returns SMB21_PROT), every SMB 2.1
   connection gets a signed STATUS_NOT_SUPPORTED without checking the
   client's dialect list, even when ksmbd itself supports SMB 3.x.

2. In fsctl_validate_negotiate_info() around line 11532, a mismatch on
   dialect, ClientGUID, SecurityMode, or Capabilities returns -EINVAL
   (a signed STATUS_INVALID_PARAMETER) and leaves the connection open.

Downgrade scenario:

1. A client offers 2.1, 3.0, 3.0.2, and 3.1.1, signs messages, and
   uses encryption whenever the server advertises it.
2. An on-path attacker strips 3.0, 3.0.2, and 3.1.1 from the client's
   NEGOTIATE request.
3. ksmbd selects SMB 2.1. If the share has encryption enabled ("desired")
   rather than mandatory, the session runs without encryption because
   SMB 2.1 has none.
4. The client sends a signed FSCTL_VALIDATE_NEGOTIATE_INFO with the
   dialects it originally offered. ksmbd replies with a signed
   STATUS_NOT_SUPPORTED.
5. A signed STATUS_NOT_SUPPORTED is also what a genuine SMB 2.x-only
   server returns (MS-SMB2 3.3.5.15 specifies it for an unsupported
   FSCTL, and Microsoft's "SMB3 Secure Dialect Negotiation" post notes
   that clients accept it when signed). The client cannot tell this
   downgrade apart from a server configured for SMB 2.1 only, so the
   session continues unencrypted. Traffic can be read by the attacker,
   though signing still prevents tampering.

Samba does not have this gap. In source3/smbd/smb2_ioctl_network_fs.c
(samba-team/samba master at ca797a1250a7), fsctl_validate_neg_info()
only skips validation when "server max protocol" is 2.02 or lower,
noting in a comment that two-phase negotiate starts at SMB 2.10. On a
mismatch it sets *disconnect = true and returns NT_STATUS_ACCESS_DENIED,
following MS-SMB2 3.3.5.15.12 ("If no dialect is matched, or if the
value is not equal to Connection.Dialect, the server MUST terminate
the transport connection and free the Connection object").

Proposal:

(a) Run fsctl_validate_negotiate_info() on SMB 2.1 connections too
    (for instance, checking conn->dialect < SMB21_PROT_ID instead of
    SMB30_PROT_ID, which dates back to the initial import in
    e2f34481b24d "cifsd: add server-side procedures for SMB3").
    smb2_handle_negotiate() already records ClientGUID, SecurityMode,
    and Capabilities across dialects, and ksmbd_lookup_dialect_by_id()
    honours the configured min/max protocol, so a ksmbd instance
    limited to SMB 2.1 max would still validate cleanly.

(b) On a mismatch in fsctl_validate_negotiate_info(), terminate the
    transport connection as MS-SMB2 3.3.5.15.12 requires (and return
    STATUS_ACCESS_DENIED, as Samba does), rather than returning
    -EINVAL on a live connection and relying on the client to drop the
    downgraded session. I am not sure of the preferred way to tear
    down the connection from the ioctl path in ksmbd, so I am sending
    this as an RFC rather than a patch.

As a minor spec-compliance note, MS-SMB2 3.3.5.15.12 also states that
the server must terminate the connection if
FSCTL_VALIDATE_NEGOTIATE_INFO arrives when Connection.Dialect is 3.1.1,
whereas ksmbd currently runs validation. That has no downgrade impact
since 3.1.1 uses preauth integrity, so I only mention it in case you
touch this path.

Workaround until then: set SMB3 encryption to mandatory, or raise the
minimum protocol to SMB 3.0.

Thanks,

Taigo Nakajima
