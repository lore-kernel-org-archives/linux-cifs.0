Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455591;
	b=04r8xXc474LwVieXJjFyGs3B+aWBX2ZVkJ4tdrUeQ0s+vS2zfT1EfzwZP7KGLQNy3W9c
	 GrFp46rctzNEjZcaDUC0p407QDceHGRvGsn++ruvvuBQ2z9WgnB/7yznFkPddi8N641KC
	 7jUgd/T5pT7uOu/k4NK7fIH39nZ7o6AjQWeRLzjOBMaG1wVR0dhYJPk7F0/YRCf7ceoBB
	 iI/YFdqzx8t2DT9GGeRhw4KwTR8J3kbZ8J+efl9BN/ioQIciGrAsxBM37xx5h+f7wIrPy
	 ntGlBzmW+oIt6+FcqfMuWK2zLu6Z1zltUvZZ6lU1DxZjxnCekk/2Xgr0TTJRuv/wpkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u6gS8uSqSfHv7xTrMH7vYYcIYTYfd8sfaRoycpa+3yI=;
	b=w+Fb2yZjNzY+Udva/sLxU5NcUrDtMjviknegyS58YGORc4rPdJ3GyEscyhnNYGYeBuLc
	 VIFNNWK3VabLwczUc43v7QrI7K6K4UA1KO+ZdtdAYqqALbx8eOytfR/Tnje3/1EjaH/WV
	 q75G5XCDzx7+nbZZDoVAc+TCi1sVGZ53TtlIavWkE39Fa6TPN7/vuUVOH10WJiEhmalPJ
	 ByIc3cxMn4kU8+S1ZaVzeEkkrxIYkvjX7EGtkTQtvNBiH5rWaAYvtB9TwK5r06LIOqQ/A
	 kov5OiC3hMlo2vk+8nbPArIotl9fTzNH15rvsfF+FdegaO8eTEA0dQ6f4dTTFI6Xbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=78researchlab.com;
	spf=none smtp.mailfrom=78researchlab.com;
	dkim=pass header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fxxYDFNE;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1BF6606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 10:59:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1BF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=78researchlab.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=78researchlab-com.20260707.gappssmtp.com header.i=@78researchlab-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=fxxYDFNE
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce48a9322f6so422710a12.1
        for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 02:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=78researchlab-com.20260707.gappssmtp.com; s=20260707; t=1798455590; x=1799060390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u6gS8uSqSfHv7xTrMH7vYYcIYTYfd8sfaRoycpa+3yI=;
        b=fxxYDFNER8M5QfSgIoj0Z7VtU0auu8F6QzQErf3yKSq8Q84z1rV54MOEXzgRjfaYL1
         NRXrZOU4GGi46M0QUjFowwATz3JzWDQWuK9XlfbObzniWJLZWm/S8V9LASaTDn8GbO+t
         NIbD7zS0k7dPKKzl2v4N7XpYRUzAwyO5mOljapor2d7GDv+H5RgZDzNaCKslmP+HE9Y/
         03+wN96t6za5mJ/PVRMSwZA0iNh93NbIfcw7cVbb2Sy4MxFcHdKzvFUqy6wCf8tEqHgR
         eKwEQq9xDiWu84PgMVEvnTRkYCGv/O+w0pdayZFyhY/OTDST0BLSr5xeDWUw6RhUZlzg
         iCvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455590; x=1799060390;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=u6gS8uSqSfHv7xTrMH7vYYcIYTYfd8sfaRoycpa+3yI=;
        b=PPa8QHFaTQ5wcLnuYNR6G12LwplQzg+aNokdZEePUaOcOSIbE6VhGlburB6hJHgSFL
         kUpq6ifHE+QgfYPEJVbuwhrYlYSQRJ8fOOqyCSvvCNeWZSQ7aGTSs7QybJD+KcGk6iM8
         i7TjF+HnS8XCN8yqNkvseNKQnQb3GlsxDWhXXxJqFevVRjxPnah7kPNV9sa4YkwLlJQT
         jRCSlK6I4y8Vt+BN4GSc3QmGmKEizRwJ0Q9cU/3B+pKXIijzl4ITHzmvMG69vlRdCPld
         An9JU/KZmKXyYqFljkD2leGKGr6U9iv2cMNEIo+xTiqM/aA2XMGr8HQ45f1xqj2AUoVS
         Z20A==
X-Forwarded-Encrypted: i=1; AL+hErGNeNhvPOakvgjcZb5imz9LU06+5eXq6/A4M7Q/nC5cuYZTafzPewRsHaRiZhUojqN5jFaGY+AzGUzT@vger.kernel.org
X-Gm-Message-State: AB4q+uGKidf0dPwks5azfxJyH0McyNeXcwhoh31IpIQ4I6WOB2CE0Peb
	sM1JRfvxSmYtLoOfP+scJlKWSxSTJ8kmgWa5ZwkDovD3ZdTdlSqNj6pPVRBEq7VUYs8=
X-Gm-Gg: AZFdTZfCRnxLiHJ33TJavJ8Blghw0YPfhDRerxSm+IxOb9qs1/vCGnVVVzHyAGb4Vhn
	2LHSv/Ojk23KCEnVLhjG9GYicOm0t9ZkjbND0LscRQCDIORtpVlcFOY3PmFEYIYwRVbKJTdvUNa
	44anuE+s6TGaQ6efmmXxH17BqapK1nzjmb2UI++kTookGMyx4xEalVz0hRRQzJ5WhwHi5Cbo+jP
	ubQ/B2SKo1C1CLdV3tat3SOXeFzJ221GG3YszpnWrzSCmtLt8o05KEw/kXNkWnZ8UiibYsYF77b
	6vRRQSkGQyMopsNcm9AnkF48imu45CCZsLY/HqKLruPwGwPdTf6GSCv9J8f+mfVLY8FmgoLIxgr
	Qi+uDiWiGL2L001303Mkgr1BpXBBZ4BQdSc5TN8rkYv/IGpQ1GSh1ImDlSFcrckNzVvmIe/vt7u
	wewnbhwai0fWMgzNQbRfOKFoLHF3MG0fQA5ZOQJwmH1x2VzRVL7LasqKtJfVMgMOc40KztUXksv
	Nm4fI8Yxe1CqmW7LnOrOFVVpVd/TWhHL08bj1zCBrviLYlaQn+WOwic/qyLzJgx0Mxbi+isP+zu
	WWjDGiYTgPrt69Uhv6wIItLnRdg5uWSVUNlzFazd6uHIZRmYJzlayWxCPEE4H9w7Mf9IUZ587kL
	7gFXXDeuLQMp+3no46Js6dQ==
X-Received: by 2002:a17:90b:274b:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3bbbb7c6b95mr17485763a91.49.1798455589832;
        Mon, 28 Dec 2026 02:59:49 -0800 (PST)
Received: from Dellsktop.tail980dc7.ts.net (mail.purplehound.io. [59.15.227.117])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb830e7970sm40476452a91.15.2026.12.28.02.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 02:59:49 -0800 (PST)
From: Yonghun Shin <choam2426@78researchlab.com>
To: Ian Bridges <icb@fastmail.org>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v2] ksmbd: bound the request buffers held per connection
Date: Mon, 28 Dec 2026 19:59:37 +0900
Message-ID: <20261228105937.482-1-choam2426@78researchlab.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261226025026.2696864-1-icb@fastmail.org>
References: <20261226025026.2696864-1-icb@fastmail.org>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Fri, Dec 25, 2026 at 08:50:26PM -0600, Ian Bridges wrote:
> The test results below are from ksmbd-for-next at 77633aa6d1cd, with
> and without this patch.

Hi Ian,

Thank you for testing v2 this carefully. None of the six behaviours
is intended. I reran your cases on ksmbd-for-next be8a00e8dd1c (KVM
guests, raw SMB2 client, 3 runs per case, with and without v2).

> Is it intended that the limit for buffers that are already held changes
> with the connection state?

No. Reproduced: with 200 waiting CHANGE_NOTIFY requests, the second
SESSION_SETUP of the new login got no response within 15 s, and
ECHOs on either session got none within 10 s (3 of 3). Without v2
all of them succeeded. The limit should not depend on the connection
state.

> Is it intended that the end of one session can now drop the WRITEs of
> another one?

No. Reproduced: two of four 4 MiB WRITEs were stored and the
connection was closed (3 of 3). Without v2, a 4 MiB WRITE sent on
that connection after the other session ended makes the server close
the connection with the same "PDU length ... exceeded" message (3 of
3), because the PDU size check follows the connection state. v2
widens that from WRITEs sent after the end to WRITEs not yet read.

> How should the flush and the acknowledgment get through when the
> requests at the limit are waiting for them?

With v2 they cannot. Reproduced with 4 MiB WRITEs over SMB 2.1 (the
maximum write size in my setup): the flush was done after about
35 s, the acknowledgment failed with STATUS_INVALID_OPLOCK_PROTOCOL
and the first 8 KiB held the old data (3 of 3). I do not see how
they can get through while the connection is not read.

> Is the full ksmbd_conn_alive() check needed inside the condition?

No. From reading the code, you are right; the condition must only
use checks that cannot sleep. I did not get a warning on a related
path (connections that only negotiated, older than 45 s) and did not
try multichannel.

> Does a finished request have to count while it waits to send its
> response?

Reproduced: two of nine WRITEs were stored and the connection was
reset after about 5 s (3 of 3); without v2 all 15 requests
succeeded. A finished request should not have to count, but with the
reads stopped its buffer would then have to be freed before the
send, not only uncharged.

> Can this happen, or is there something that prevents it?

I did not test SMB Direct. From the code I agree that it can happen:
segments that are not read keep their receive buffers, and the send
path can wait for credits with srv_mutex held.

I had a v3 draft that counts waiting CHANGE_NOTIFY and LOCK requests
against a separate limit. It passes the first case as tested, but
the second, third and fifth still fail with it (3 of 3 each), and
the fourth and sixth are unchanged. The third and the sixth come
from the approach itself: a held request may wait for a later
message on the same connection, and on SMB Direct the server can
only keep sending while it keeps reading, because reading is what
reposts its receive buffers. So I do not think that stopping the
reads of a connection can be made to work, and I will not send v3 in
that form.

A direction that does not stop reading, which I have not written or
tested yet:

- Run the checks that the worker runs today (that the length in the
  transport header matches the SMB2 message, the credit charge and
  the sequence window) in the receive loop, before the request is
  queued, and read only the SMB2 header before allocating the full
  buffer. The requests in my tests for v2 that ran the server out
  of memory all carried more data than their SMB2 messages describe
  (the compressed ones after decompression). I do not know yet how
  to handle compounds, whose later headers sit behind the earlier
  bodies, and encrypted requests, which can only be checked after
  decryption.
- Keep a strict limit only for connections that have not
  authenticated yet, where no request waits for a later message.

With that, a connection could still hold 64 KiB per credit (512 MiB
with the default smb2 max credits), and it adds no limit across
connections.

Namjae, Tom: would that direction be acceptable, or would you prefer
another one?

Thanks,
Yonghun
