Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904784;
	b=bwbV1kba7vMgsC6Fg+vnBIfexOKzi8sJdXGjt/SRcrAPAkb0dLibt02LibAkMQnvywcE
	 SapfTLFzrPhPzRE/uUIDPNJELIKrqjhtkUz6eVZlb2L8zCcuWh7qY3ddF0ZZMcE5kTpJA
	 bDekFVPh53AqtfZOofwiu0q6Q51ISiD47oUGbOs8gxyl/9N3a8OgyNmQaCgH4R6RqZnog
	 92nDdSGQdSljVZ5njz7aaFw57s/cHN7MQaRcu+Hwk6bznmRUcNu2fFFhekBWN9K7PySAx
	 B0B3e5pVztsSb7B+5YasiiLcFU6ITB8yiDmvUjVah4fQymgIUsI78NG5+/IzcaoX+kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xsOocFs2My/3OoTn+EQHw+i4uS4oWjQ+ze1rfVpFS8U=;
	b=KxvVvRPf6wU46bfnK9KXrOGxL4Amln4BPbZ2GacR5RU/FeTOnv7dgEjXg7ZdjjYNuURH
	 NONeIj5xC/aDyJs6ZB8HKwD4taRtPiqQc3ZUikLBtghOR9NgpEEb5gdI94JwQB3qaeH+n
	 S8mPdR2qb+Gwdjw3YekTOfkF12Xfmw7WvhYINrm2c2fpckT5aTrI+i35pWwzEHUMQqv4H
	 XyMqz9y64q4bO7fBkYivWJoNAnJ5zKBWGK09KQYOBu9kqNvT3ESypet68A7xAbsaP6h8y
	 vFRTRRV4GVRP9c1ACaMRzpc+NFDQupDE2lPdDVO69iw4S5VF/rTP3YzFnPIRbYYo2eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxZcfzAA;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1658606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 01:59:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1658606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JxZcfzAA
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce150734d53so127410a12.0
        for <linux-cifs@vger.kernel.org>; Mon, 21 Dec 2026 17:59:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797904783; x=1798509583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xsOocFs2My/3OoTn+EQHw+i4uS4oWjQ+ze1rfVpFS8U=;
        b=JxZcfzAAMv3VVezqqg30YxVVWwdwmwJgO07tQSjE8CF7cSlqbdgQ+r6wKlfjTUh3Il
         k6zXRBt8aZVcPMOThvLRFR9goyzse1N150G4Ax3Cd+bBiT2OP3URrYVWtJTQ84cPJcYF
         MQ48xafz7Mvr4JwM7nSAMKh2SAdU2m71sm+QHeFI3gku2VECXX3qeWV0QH4ewfofz3WR
         ZIMi7ps1RlmPJLMnZrq5Sl085s4oH4CSIUIXA3qSjPcDNv+yTKpdInIRdRqtYBxo0cOg
         hkd8q8ljCKmyqYHlmgPw3OqwJ6UUhycEEkFBgL9rsQeXMEQvzpsN8GWx3jQ6902Rb7ZY
         HB7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797904783; x=1798509583;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xsOocFs2My/3OoTn+EQHw+i4uS4oWjQ+ze1rfVpFS8U=;
        b=KC8vdGUiykfks00vOH5CbsFkEAmoOgcmnl+0h8Hfr7nraTt0ZRRj540vaqSO9ascCk
         DGAiwyyiPO8wvuHztUl13gUsqQ6eu+R0XhPufyodmYjFrU0//jwWexgdLNvtLMYJpmRV
         q1VrnJLkVa6LWdZYPjhT5bWe9ReEXJB8vQsgnuYY8nQEmda4GhnHEwOK61fFCyjJvXaL
         aaPXDnRDEzaNdF8gWo9irm67FnsO6pkwBWDT7ZTzY/yfNhftA3yxVk57Ygn+ZPFi1fxT
         mmHHiEgLLydHkK76ReCAEpr2UMF9fx6+DUg2LJQPLntoj66lBe/SIwkMykJD0nsymzWW
         XfAg==
X-Forwarded-Encrypted: i=1; AL+hErHqcaHC2lnzdY8Zx9EhUM2JSyfMxYOk8Tv0bEeFIQ9zFv37NttsgzsbEOdiLrstjLVTx+a3f61Wl8C6@vger.kernel.org
X-Gm-Message-State: AB4q+uEE95pab2k7UWIbR/dpdXNEV8Kcj9axV6ib3DUynE0hgTKyXtGH
	d5XBRSc8RExV70FH8wht9qc1V8JRBI2+FU9eUtVL4PrFCdUab5TtohC7E14CKJmhtvQ=
X-Gm-Gg: AZFdTZcMkSmFKmzE/XT4bMFguAdYx1OJ7hI6R1beWVG3CmoKcpQMfWPOCFaaP37Ixku
	qfDldNyINU8JhyNBGvxc0fCcUi0w/8WYj4weNJAYY6NQ3Qlyj3yz4AkPymvQk4gJpLsSoiejAfT
	EYOjK8BwDaIpU5Rozp6MuDSCImH14KJJ0Cju+X4wdAKQgnqYc6eDTnz4KSkXdWwOrTTr66OBz42
	hX5dQGMLM4XncRZKrhubiySfAhqwCkr4IZt4dm+zWmkSQKW4hkAJ3JrJMB8JUmF87XdzAc05ihH
	+OYkbPKu+rhk+O8r/5TVrPgQ1uOmOUa7bkKcP2Hz2pCwWMX9Y42s1HpS6KjBHOQk59Uvq9kTNV+
	1enrzIFZCFSID3elYcCnAjB5/EDpD/aeNJtUVfqtft/g2tX7LQEVhw0BTcJNeYbALCtpCmtLgat
	+kvZfldse8M8nXCvSnUeMU/qsGktODJgqn7+5z4Y3g0xGgxZ63fvkNXEfXg54PrB+a+HRoBxHQ2
	Ak32Qb7rtDxZxPpWVYN/FG7GhiemW5LHIWLIit4aiJUu02ZlQYAgGO5juMm1ZOCuu7PB0nZ0Vka
	U59iMy/ilvNK0VayinNQePfinTe64NAoMpFpk9xnwL1SrKgtZjtfQGYD71lAwuiOmaRbRwzNrf2
	ZEtbagTL9e2NXEPZqp5HsY8CX5FmYk0QmFUSy5BQDR52Mg1Y4SI2UFs0=
X-Received: by 2002:a17:90b:3941:b0:3b9:b659:5621 with SMTP id 98e67ed59e1d1-3bbbb9d8990mr437964a91.58.1797904782931;
        Mon, 21 Dec 2026 17:59:42 -0800 (PST)
Received: from Dangel ([119.67.6.144])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm7205245a12.21.2026.12.21.17.59.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 17:59:42 -0800 (PST)
From: Hyeonwoo So <sid753855@gmail.com>
To: linkinjeon@kernel.org
Cc: senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	security@kernel.org,
	Hyeonwoo So <sid753855@gmail.com>
Subject: [PATCH v2 0/1] ksmbd: fix SUID/SGID injection via SD_BUFFER create context
Date: Tue, 22 Dec 2026 10:59:08 +0900
Message-ID: <20261222015909.1215-1-sid753855@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221051409.1009-1-sid753855@gmail.com>
References: <20261221051409.1009-1-sid753855@gmail.com>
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

v2:
 - Rebased onto kernel.org ksmbd-for-next HEAD (commit 14be9d75aaad
   ("ksmbd: do not overwrite a delivered ipc response")).
   v1 was based on the GitHub mirror which has a different code
   structure (smb2_create_file_acl() wrapper exists only there),
   so the patch could not be applied to the kernel.org tree.

smb2_create_sd_buffer() unconditionally passes posix_open=true to
set_info_sec(), allowing any authenticated SMB2 client to inject
SUID/SGID/sticky bits on newly created files via the SD_BUFFER
create context, even without negotiating POSIX extensions.

Tested on kernel.org ksmbd-for-next (commit 14be9d75aaad):
 - Without POSIX extensions: SUID bits applied (vulnerable)
 - With patch: SUID bits rejected for non-POSIX sessions

Hyeonwoo So (1):
  ksmbd: restrict POSIX mode ACEs to actual POSIX open contexts

 fs/smb/server/smb2pdu.c | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

-- 
2.53.0

