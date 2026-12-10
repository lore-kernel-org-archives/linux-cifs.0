Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890050;
	b=ry698bEwz6N/gOSdrmdp1hzaASrAnsekfWG0tsttHu5LTiWGxAs9SrM1EsFzEI+r6BGG
	 0Ty9G4MGXsQ3FclYnc0jf+hMBz6o145HKv0+OK0oJL7he4tZ4EXIpv+yqIollP60xVzxF
	 U1PA1ywgwZntoCKdnliigo+3g62RJWq6YJaqDNtRoEuN4EYQnl6e5meIlkfF0LlpWGys2
	 F44CjwRIi7nMAUFw4BqpvIfRsISV8JRcGtuhbDDoZkLaPJXufrzsecU5M6/t+eLbBu5Z/
	 XIf7iw9DevJY/y+FkM0LknCuSCA7z4fYG7xJNZaazeQ56nZjXqWRYn8chTMDDtck8cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rgrv6pbKgd0GiuFgrjsGUut0AaoDKrSNclovn9Qebgc=;
	b=ukxYxW5JDwllJtI89hLP4lebJGPzqxAwF1+cCBnOS/NkSZ/zjGYFciq2y+cmik5sp+8F
	 FYw9PgHpstjBd5rrnC8r1NazRJvl9aVpXWZP+5h2SSVG+EwN8uKY+8CfcD6s/UN2ygI5m
	 +vZZMdBg9LeFzCqpHHnlgJqdD+BHnu9qsW/Zi/ecSz8EJBAqDd+XMKsU95HYL8KpSj317
	 Xgu3C0ZuQH1BdaEsOtZNsFBv1dQ7FeAzcNkyT6aj1ZqcW3/vqX6OjlDxUlxPghtyWf378
	 sMQKG5CE7RShUxXxE9vQ0/FJ/MC0NNofMCFqePa11TujgqSB/jh5P1EZvDiUbSRcFCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b="Pl52X/Ds";
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12C38606A31A
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:07:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12C38606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=Pl52X/Ds
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4aa5833c263so241123f8f.2
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:07:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796890048; x=1797494848; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rgrv6pbKgd0GiuFgrjsGUut0AaoDKrSNclovn9Qebgc=;
        b=Pl52X/DsE0X/XHLQKFU86H1CrMQyUfCt8SQ+dBPXgurXIjuNyQrp9TpLskGZUZOjuX
         J7rsVOYRfy8pJ5qvVKBDSHR8QHoSeas4azKCGkyae1GHF+gGbmf09DJkbpHQAu9uEo8t
         TOzNjyn0VIwKdC5jDDTCXYGjE9opAOsnsRNEljWYVlXRiw+d6ivVWNI6JSMmOQtD+L14
         IDWqQyg+ltkwvehiDrh54I/noMQP3J0omlEXGpnOgZer6DIMLIoE9Ixvp0OLiy5hXH5h
         fkdNBo7XCM/DAERJcHXiKVSNgQ/tU4N7PIg3dJjNAqfdXbX3aqACvg8vRyexdwQx6DRE
         +pUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890048; x=1797494848;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rgrv6pbKgd0GiuFgrjsGUut0AaoDKrSNclovn9Qebgc=;
        b=k8W1gnQ0AO0YePDSBIcsEv8GShcaLR0qI39htu04dBLXpGuIqAZXCQ6az4Ao6YxIkB
         k4lYx6tFILJAMIl1O1cyG+WBH4wQd4/Wv5NqSLHpsIQfIhiS2p/ooqihG/CAbxVvBga+
         wDXky5zxAgzjYhF/ue1fuqWOZh2KGgoK3ZiiboI02F+junnLG0RnkcntBLeD1nlpipsV
         AWwsx3pGyjE+RMsQZyeqDPggSPT3d8gskxA+wfIjqqUNrkimBDSsZj0JVJAE4oeAGmWG
         LP9ltS25VgMUKzzcTVjUckWMAUMHddMdovqclcauNs9Ad1C/e4Ct4jgkMLCbUzvy2Gon
         T3eg==
X-Forwarded-Encrypted: i=1; AL+hErFrdYIKlnJDHwLnBRmJrAlJEcwmYKyGgacdReYsjs7U/dBqQoTF01nziaoiWVv5S/AJw4AHQfwopHwn@vger.kernel.org
X-Gm-Message-State: AB4q+uGkv44HbYVtQrzqjm8k5Z1WAUUMNLmuxeTbNJie2eLrKgHohWUS
	kX00ScYjMlMxOwGvnWQzYN5P3PEz0uFCNLekMpjDhc5CoaO3KnQUe835UlgA+8Q0QOMg
X-Gm-Gg: AZFdTZfMv58DRIb6adxUY1YnIO0GbjkS8srAaSuXYAKkffoZAd8R+1c+LSXkkQd+v8+
	+azh93OWcdQJEzElS5bYFsiBtfipO2M+KeBwS0Vr4wbRWHUKXa0PtbCR1bTxiLLoKUu5Z5yOZNr
	Z15XAZbV2yAy6v1Y6H91i8xbOIVwxE4HmD6B8urpTtemrEy6XHwup/laDEqeVJ898f5v8O0D6og
	ay1NraOjzo1qfAC9Hyrj0xXfRntveIRE+NxakWB6/mJujjJJ+i2OoClsEsq2zwRxGQzNDCSCac5
	MrrjWkjNYsfWbi7cRQgmb0t8jcdDujDad6jM0n+VZ71BWajbozaa3FXOVRPbRL2lXsO6zxzuyUo
	8G5HKFavkpVsMQVgWUXiN6kJfwsOsXOkKzqxaFc7J/Tl+RBeNAXLfXE8Romkls/HcpOW/iYItK7
	RluchIKWqgB+KBzAyWebl8tEucrMQoI///pxtSgvZ4dFSESHNjnr4BJEimLKeFmmRb8alJzVnXx
	WkeEFFntX0lJZ2iOs/pi5wAB3ngQ3nj9+6Fu05BLBxU1kbnMjcPRaiQ/BKdWtkanjdYiE0Bx+dl
	j2FHm3n7OkBlVo/NpX7CWCbWP0DewZk5aFtpq+si8IJ/pS/sVlyzP0lUVd8uGiYfTgAU
X-Received: by 2002:a05:6000:186b:b0:4e1:e05c:c1fc with SMTP id ffacd0b85a97d-4e1e05cc4b0mr2488203f8f.53.1796890048398;
        Thu, 10 Dec 2026 00:07:28 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e029c81365sm11671774f8f.52.2026.12.10.00.07.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:07:28 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v5 4/7] ksmbd: require signing on sessions that negotiated encryption
Date: Thu, 10 Dec 2026 09:07:26 +0100
Message-ID: <20261210080726.72339-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-260392@kernel.org>
References: <e7df3b4e2940149cc9a6713e83c906b91346b0c6.1796885680.git.research@rootsys.at> <sashiko-outbox-260392@kernel.org>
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

From: RootSys GmbH Research <research@rootsys.at>

All four compound points reproduce on v5, and they share one cause:
smb2_check_user_session() does not look up the session of an ECHO,
NEGOTIATE or SESSION_SETUP later in a compound, so it runs with the
session of the operation before it.

> Can an unrelated unsigned SMB2_ECHO later in a compound bypass signing
> enforcement by naming a different signing-required session S2?

Yes, it is answered. It carries no data, but it is not what MS-SMB2
3.3.5.17 asks for.

> Can ksmbd_echo_names_sess() return true for a related SMB2_ECHO that no
> longer inherits work->sess?

Yes, [signed ECHO(S1), unsigned ECHO SessionId 0, related unsigned
ECHO] refuses the third one.

> When an unrelated unsigned chained SMB2_ECHO with SessionId 0 is allowed
> to proceed here, does __handle_ksmbd_work() sign its response with the
> earlier command's session key?

Yes, on a session that keeps sess->sign (a 3.1.1 session negotiated
without a cipher, for example): the SessionId-0 ECHO response comes back
signed. This one is new in v5, which answers that ECHO instead of
refusing it.

> Does checking work->sess->sign_required without exempting
> SMB2_SESSION_SETUP_HE reject a valid unsigned chained SMB2_SESSION_SETUP?

Yes. A SESSION_SETUP that comes first has no work->sess and is checked
by smb2_sess_setup() alone; a later one should be too.

The next version fixes these in smb2_check_user_session() rather than in
the gates: an unrelated ECHO later in a compound gets the session it
names, or none, as one that comes first, and ksmbd_echo_names_sess() is
gone. NEGOTIATE, SESSION_SETUP and CANCEL are left out of both the
signing and the encryption check by one helper, which also covers the
chained NEGOTIATE raised on 7/7. Tested on KASAN kernels: the five cases
above behave as described with v5 and are fixed with the change, and
the earlier tests are unchanged. We will send it once v5 has had
review from Namjae and Michail, to avoid two versions in a day.

Thanks,
RootSys GmbH Research
