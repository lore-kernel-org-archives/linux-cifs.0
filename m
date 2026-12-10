Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884356;
	b=whwy8s+bgsru+OOeLU789rLDJ8gHACberfoMNtuxKNCIcnYRydikwGsPUVdN02Y2ybkA
	 88DagEUOEJUaRoCJNmX8uLagxyt4MN0Me7SIVqbztdJQKG67H8nAmP0+mjTH9/6zMQlK8
	 d6aoMqz0jnPSKEPMRC1/ICM7S7kBBtApWph7JGtMZJKS8I0iJc4IsUQP6+JgnoyG8PeDC
	 fct7flRdktyHcCKnCA2p66rlG8iaV9BhEaF0FdUyADA01sSX0/igSvQ5w7tRx/axU4+Kr
	 fFJmVDSib6HLn4Z7BC5mvIT72uS5wRW4a05bBeo1phToyOpEjaq9nCOEwoH1RKkNJug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884356;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=H+izQ0J/3b+PJeFHkkbvwJNYthCEhL96O1ijNQxlySA=;
	b=bTOG7FoGhBSMjCNYxttHH2VzLjKGmD3xYYBqiHjEfNRWmbo5K4ntOM5Gc0Uz5CVsUx72
	 0HFc093V774aiUgzxlusSZMW6qOxpe6KpZCtYTk0j7HC8o5eF9wi5UkQRRokX89QoD4yo
	 A2rg0GC3mr700jJj8Ftla79lgxZ/HRSvdNqlo5eMYw3/1AM2hGy738PSB2djYWPdNbCvS
	 6C0p9nT3/hzOdHiKZgupZgbss82LXMeNFd5aMN8bho/RBgDIEI7Cvbg8lIs4bpssiUJMj
	 nwEKLvDHrDV74nF0Rr11qVxvYXZUj59U0rX9e2DXOG3GafN7Pt0he5TWDxIEdfSWQdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=MpDfBWPp;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB102606A323
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 06:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB102606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=MpDfBWPp
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso1273354f8f.3
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 22:32:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796884354; x=1797489154; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H+izQ0J/3b+PJeFHkkbvwJNYthCEhL96O1ijNQxlySA=;
        b=MpDfBWPpL0rSG4AsgU2h8cvDfB8g69L4QpK3uoFQJC3k7w5UUnzLR4m+KknfxoIunP
         4T9tasPr9fVhqxF5cEfIBv29GENLLaRggRfEUTIrJlKuDB2pImYcZ6NU2L+vN3Z2GRC0
         SsFvm4Ofd+OlPiAAIhitKipd3bunLnW89Hmvjlk6qfBcUDXDgLhJJ3GkP0B0c5hhg0Fb
         MRZ+VYBxxe92MtGALHvzlkBdnjmDca3VJSdJmm7VpO9s/AMVuYhYrSwFqB6acE+QmDAj
         EpxFoXbEKqfqJBEmmEmF+PkriM9JZLhV5E2+J3WA3g3YogaIzT9C8wLlIb+HsJOOnqdL
         Y1mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884354; x=1797489154;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H+izQ0J/3b+PJeFHkkbvwJNYthCEhL96O1ijNQxlySA=;
        b=gM9VX5pQmqsn+UinOijfYGthXqTsvPR9sXmHqoJOeet5ofA9rDw/5A3zWImxAyM+4p
         L4o20nPKmgd0vi8oAVT7IgBYTLkf4x8NT2uU4oUPwc0mDiCy69RVGo9RVBBJdxwfgSsr
         YTeM28ed2nLfRLTsKD7NN2UAaRru37I0vAHn1lWnHynUKwJZEiPSX2JInTettB6iOQZ6
         0fl52hqZTCKZHy+Nxfj/NFhzse1hLCagSGTUlI3yrKe0oSVripNwJH3JiHNT7bSDVyBj
         1gh3WNzGYsPMkwppj6FurfcAyvvY53Khr+kWGWI2BwHfyNQrQMSJ4s3TlalcY5ZIl625
         COlw==
X-Forwarded-Encrypted: i=1; AL+hErGzKSDAD0U+9ix7lOXdaJvRsvK3afCYMgPVybY68AzZd1JTmsiHch3uQ9pUWf4d8+6NpIfaUiQsNtLk@vger.kernel.org
X-Gm-Message-State: AB4q+uFKyPMzriCrLDsRA1rrMRz3ZYpwBI8ncfPDcJTJ+1s+jS5Bpak9
	Ij+xmAIS283ppdqb3GpIDgQwYJscP7eeCLhAnFsxnM1+aD12lqsAfIk7TK3L9226P5Kf/A7Jjje
	5H+gKd/xy
X-Gm-Gg: AZFdTZdcB8jd4FXg0tCH/10Cc8QotvC/TJjEVJ7Mz8Faaoe/bxwijAfT8FguR1k9VZz
	EAbpUAhH3JiOeC3apuqw6Go2Cb9bDNXpfGD8u4G3xRspdxbLFLyqyVIlf+fNMgSPdHPqkKwKKPs
	riIoAM+QkNPD1ze7f/T6J9r3WN6fdqxsiaPsSNfWK1r2thWaYFzq8igzlJ3la7X38VmoLznnuc8
	Sz4EnTveExY/bWp70pZfL+Msg+05iNFbX5GP0jxoLimJusYjkUYdpo+Z5uKFljfJ0e1V0+ulFTZ
	ixWzzYt+xBfjh4cqakiQhxAdizSlwDDC/avPp4ri1A92BagBEfeX2/eUCqta6rN6YbwhtCAp18w
	rwR8vMb72n0LvUUSxU/LmD7oeg7oRiaXomskFPEWsoNfPj6p8OOPeJztaHsBgMiBv7sI9DNjqvF
	7ylQzO/uA+g4p7vvmsY95WZJ5B7mImPnKcCyXfgTMj51mDYZCF0bWPU6xzokum3eyqh8UH4N7pW
	R264uEusvhU4wk73IF/Di9Zwfmn6Pi9IaQNLQaWpnJbbAvgkG4uvVNz0HC+vfgI5F4b1ChkNQiL
	egsESZiU2kXNWWuAR/TU9znvdiMV6Ynq/gRFSyeKXGtcKS63GaP5sisutj5UBnZogCSzaQ==
X-Received: by 2002:a05:6000:2007:b0:4a6:9f2f:414b with SMTP id ffacd0b85a97d-4e049abfc1emr7773957f8f.32.1796884354063;
        Wed, 09 Dec 2026 22:32:34 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671715sm10046165f8f.27.2026.12.09.22.32.33
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 22:32:33 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Michail Andreas Michalopoulos <mike.michalo@gmail.com>
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v4 0/7] ksmbd: enforce mandatory signing and encryption on requests
Date: Thu, 10 Dec 2026 07:32:32 +0100
Message-ID: <20261210063232.87762-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <B06217D7-C73F-4453-9527-C5CFCA57AC49@gmail.com>
References: <cover.1796796235.git.research@rootsys.at> <B06217D7-C73F-4453-9527-C5CFCA57AC49@gmail.com>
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

Hi Michalis,

thanks a lot for testing v4 this thoroughly.

> 1) 3/7: after LOGOFF(A) and a failing SESSION_SETUP in one compound,
> user B's session gets A's old id and its TREE_CONNECT succeeds on v4
> (3.0.2). The CREATE after it fails, so no file access, but the check
> can be passed by another session. Comparing session pointers, as
> Sashiko suggests, should fix it.

Agreed. In v5 the work holds a reference to the session whose key
decrypted the request, taken when the transform is decrypted, and
smb2_sess_encrypted_req() compares that session with the one it is
asked about instead of comparing SessionIds.

> 2) 4/7: a guest login with SIGNING_REQUIRED in SESSION_SETUP now gets
> ACCESS_DENIED on TREE_CONNECT, even with the default configuration
> (works on base). Under mandatory signing, a guest that only sends
> SIGNING_ENABLED still gets an unsigned session. Guest should follow
> one rule regardless of what the client advertises.

Agreed. MS-SMB2 3.3.5.5.3 sets Session.SigningRequired from the
client's SIGNING_REQUIRED bit even for a guest, but a guest or
anonymous session has no key the client could sign with. Samba drops
the signing requirement for guest and anonymous sessions ("force no
signing" in smbd_smb2_auth_generic_return()) and refuses a guest only
when encryption is required. v5 does the same: ntlm_authenticate() and
krb5_authenticate() no longer set sess->sign or sess->sign_required for
a guest or anonymous session, whatever the client sends, so a guest
gets an unsigned session under mandatory signing as on base, and 6/7
still refuses guests under mandatory encryption.

> 3) 4/7: a standalone unsigned ECHO with the session's id is answered
> on base and refused on v4 under mandatory signing. The compound case
> is refused on base too.

The standalone case is intended. MS-SMB2 3.3.5.17 verifies the session
of an ECHO that is signed, or that is not encrypted and has a non-zero
SessionId, and 3.3.5.2.4 fails an unsigned request on a session with
SigningRequired with STATUS_ACCESS_DENIED. 7/7 treats a plaintext ECHO
on a session that must encrypt the same way. Sashiko's compound case is
different: an unrelated ECHO with SessionId 0 after a signed request
names no session, but work->sess is still the earlier one. v5 applies
the ECHO rule of 7/7 to the signing check too, so that ECHO is
answered, and one that names the session is still refused.

> Also worth noting in 6/7: SMB 2.1 clients are refused under mandatory
> encryption (cifs vers=2.1 mounts work on base, EACCES on v4).

That one is intended: 2.1 cannot encrypt, and MS-SMB2 3.3.5.5 fails the
SESSION_SETUP with STATUS_ACCESS_DENIED when encryption is required and
the client cannot encrypt. On base the vers=2.1 mount works because it
gets a plaintext session under "smb3 encryption = mandatory", which is
one of the things the series fixes. The 6/7 changelog will say so
explicitly.

On the Signed-off-by, which Sashiko raised again on v4: thanks for the
note on the v3 thread, we will sort it out before v5.

Thanks,
RootSys GmbH Research
