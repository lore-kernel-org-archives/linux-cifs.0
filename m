Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796893038;
	b=qviyLGOQhviGJIvrIDuhx7mDC/XBidSbkTTwdmWotJ7lwpEJIqkenJ1W8F3zDH689a1B
	 0i/vbcyFtN/6AxfC06iu7xnh93LNSpOaFIF3S1kQ7syKJq3lyK/Ea2KIJbLTPnaxGJpDn
	 9VxMlrvKzxqb/OVWTZLZ1aeQGZbeooiZG8FL3GGjP//QlUD6rN1G2zwY0cFS51PvxonrG
	 FY1bnjhiMUkDzTrfP97Lgjjx5nRKWJEihPVWjhw8LHJ7L5rmoovhFmCgN7OSzkLSTS9Cl
	 BVlWnYYtb2HfTYyAg/a4AcMAR9hctLHNhaf+bGHR4Hd3JA/6sSJQYfAHowYpLxL60CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796893038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LWM8HM48lYOW6FYw6dId0S6BfGKP8CAjju8PkEQc41M=;
	b=C7F6KuUpGBm0UGGNySazkHB4ehpSIeiv4O1+YfKoIeaf66R2u1ccAkfxygYtfqvWgnSa
	 ++olOKeY2LnNb1nMZxdzCC/NlgO+0VYKWyXwScfMXJExuQquPCqggNoJ8DsfNEP1Kkw+C
	 JYOb2z5tCtx08rZGe6jTGi/ePikx2DQfSea0WgGYCgmacVNcmv1VMeyHyxiXd+aiNSnuN
	 3q+D/Ra7tHWD4eZyQjAJ4cgHwYUW6uchv5Tj0HXtRxGnelhwGGypSgQ5zEOc+ymP3y+aP
	 WuGLN1TcckzYs+BKCQz8c+CesqjVo4PE1YV0gpozYVJoRANNFE2XnPPZ917hrQUug+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=Y9LGkCyC;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C90F7606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 08:57:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C90F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=Y9LGkCyC
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc0b273d2dso13885235e9.3
        for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 00:57:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796893036; x=1797497836; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LWM8HM48lYOW6FYw6dId0S6BfGKP8CAjju8PkEQc41M=;
        b=Y9LGkCyCIUjTbj2mIqS9qVuNExdpnPV+zj1ylpKKbsRrL/3Ur4nn2P3Lq5QXrhmgUi
         LRHKSZdSdd2FeM1n5qZNjo93wS4RFvxSuxs1qkhgL7H7Kw6HxGs3GXQoBvGp2h0f3HxT
         yP4njLOzG6E9eiqHFZI+woze1gwSuD3dawJiM8O/Gj6XIGD7eV03mWKPNSH+O3ieqypQ
         1L91mWJlqrD/1t2R7IENcqiWWM2Mj1wppxAI+9Hk7ZXXZzqoxMAHN1RDSVMDAdW3I7sb
         HHgI6oGst2j4nnOY9gQFcmXncZ5dRV1EDKrNcP2BRD1p1a4oaj7dpeBuh9prS9yBLsy7
         fjHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796893036; x=1797497836;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LWM8HM48lYOW6FYw6dId0S6BfGKP8CAjju8PkEQc41M=;
        b=CqI9k9kNlcjFa2ickXBg6XbqUdG+ery77TKu+ZVeTawFId1kZI/IaNvXPXNFgH9nwj
         rjmDgth5dGDODZ0pnHYVV/0pezoFg054qR1+aya9J/4UwdGHp/F7RjJ3nR7QJrhRKZba
         gbmxGk3vy/ryw7Wkoyboq4jKpHYo2PdMO0D2tegsLMuBkoW6iB5mFNnR9k/vVCUZF2hS
         FzEcJTY0QNrszCumbqr4bSByfAzOiFK8PWsYwY1EWvwjU8gfqs9aCctXw1JUh9eFUbqz
         SlMAEWTCqLkHCM0NcpBJgPvFkRgbVF54P0Nkq5sbJcrny7SGiDFUMMdfYezhNfeMoFF4
         ycIQ==
X-Forwarded-Encrypted: i=1; AL+hErHzJc2cqDmbqWTorzNj8hPUO50/dNFwPn7Ieysx/j+W51wCDA/qu4NlcYsxEFsI3ajB+xfs7hNm7kx0@vger.kernel.org
X-Gm-Message-State: APuU4Z+t/uTnVIpYnC4F6TXGf8CPa9M9iIVkqlyt9WYKBdg+2Ivnb6EG
	D3CBAkfpuxqYt/nhds8iXS6WOsH0W+U3pYZccCaQVHdZ+s3YTbpA5OH+omE05Kdfr3dJ
X-Gm-Gg: AZFdTZe0LXqAiHGrBwO7w4orwd38Rsia0jKytPh7PFjUfGr4FHzifEg1aSubyj6DW1z
	xPhEVeQah6bYRjqrV0+Y5moU+YiuyFv38+XgH/B7oSaxufb7SLViM04ZxWqJ+8ErRDudPapLLje
	hqdzf/Uiec620eB/qnzNo53pOBOsPPnCMEh/rfYfsf6JiFkoxcKMpltWtQOXMAEJinpQ1voy8XQ
	9oswpqFaMS19CzDO/mSMSD9tK03k3xTqCnPoseuHT6BvEJNj7BfDQ3mjcwWIkwzi1hS+Pai1rLy
	A6OIvAULEeLvJXccWCSoqHwnex+FLXhrWJaS9+QzW/2zIgP36rzKRiKyxEZJInQiV/I3tmed9ij
	5pbDV/Cm3+yjhjejqRLSYfi/N3xbbg+joOD/2d3MQ6Wjl0QRGgQPnpEeDYXS9He8IxifFGod6/K
	1U0HYqBuUAnVe2oQj6Tbxgx9yQxzHM2B4MOqRPnqevlAw4hPcsJUprrhTGccbVUntvNnWh+Gxp0
	Wo+uHE3cAxBU8NZyES/3s/+1ASbTS1YbTv4bZDh7M3lUge9QtcQg9FHmtNkP5ExYhPq1LCokxcq
	+6K4kOFx8uggQ9rA3fJLfskToXpLK03ENjWPtE3ynwlKvCPPydeDcoxGgN1XwCZ92QnQ
X-Received: by 2002:a05:600c:8b85:b0:4bb:a5e1:74ac with SMTP id 5b1f17b1804b1-4bc0ece5c06mr94184825e9.4.1796893036257;
        Thu, 10 Dec 2026 00:57:16 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a00f463sm48837715e9.4.2026.12.10.00.57.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 00:57:15 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: sashiko-bot@kernel.org
Cc: RootSys GmbH Research <research@rootsys.at>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v6 4/7] ksmbd: require signing on sessions that negotiated encryption
Date: Thu, 10 Dec 2026 09:57:14 +0100
Message-ID: <20261210085714.21646-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <sashiko-outbox-260558@kernel.org>
References: <183ba3f2d512a724c11eba9b7d3c66faaa2676ed.1796889999.git.research@rootsys.at> <sashiko-outbox-260558@kernel.org>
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

All three compound points reproduce on v6. The ECHO change in v6 was
wrong: ksmbd runs a compound in the session of its first command, and
an ECHO that switches work->sess in the middle breaks that.

> Does switching work->sess on an unrelated chained SMB2_ECHO without
> releasing and clearing work->tcon allow a later command in the compound
> to hijack the previous session's tree connection?

Yes. With a share whose only valid user is tester, tester's session S1
connected to it as T1, and victim's session S2 on the same connection
connected only to IPC$, [CREATE(S1, T1), ECHO(S2), CREATE(S2, T1)]
creates the second file with victim's uid on v6. Without the series the
second CREATE fails with STATUS_INVALID_PARAMETER.

The same works through a SESSION_SETUP instead of the ECHO already
without the series: [CREATE(S1, T1), SESSION_SETUP(S2, NTLM NEGOTIATE),
CREATE(S2, T1)] creates the file with victim's uid on ksmbd-for-next
1779a66b47d8, because smb2_sess_setup() installs S2 in work->sess and
leaves work->tcon alone.

> Does clearing or replacing work->sess on an unrelated mid-compound
> SMB2_ECHO also break later unrelated commands on the original session?

Yes, [CREATE(S1, T1), ECHO SessionId 0, CREATE(S1, T1)] fails the
second CREATE with STATUS_INVALID_PARAMETER on v6 and creates it
without the series.

> Can allowing an unsigned chained SMB2_SESSION_SETUP through
> ksmbd_req_in_sess() cause smb2_sess_setup() to sign an error response
> with the preceding session's key?

Yes, on a session that keeps sess->sign, [signed ECHO(S1), unsigned
SESSION_SETUP naming an unknown session] gets
STATUS_USER_SESSION_DELETED signed with S1's key on v6; without the
series the SESSION_SETUP is refused with an unsigned
STATUS_ACCESS_DENIED.

The next version goes back to keeping work->sess for an ECHO later in a
compound:

- smb2_check_user_session() refuses an ECHO later in a compound that
  names a session other than work->sess, with STATUS_INVALID_PARAMETER
  as for any other command, unless its SessionId is 0 or ULLONG_MAX;
- an unrelated ECHO with SessionId 0 is left out of the signing and
  encryption checks, and its response is not signed with work->sess;
- smb2_sess_setup() drops the session of the command before it unless
  the SESSION_SETUP names that session, so a failed one is no longer
  answered with that session's key, and drops work->tcon whenever
  work->sess changes.

With that, the cases above give STATUS_INVALID_PARAMETER at the ECHO,
STATUS_INVALID_PARAMETER for the CREATE after the SESSION_SETUP, both
files created for ECHO SessionId 0, and an unsigned
STATUS_USER_SESSION_DELETED.
