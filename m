Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805381;
	b=mo5CO2eyGTDt3IouPWXflRaMHkf5FOdvcFAhcdxbcODWJWRCaap41mFClKq0KVEVE3pM
	 I81p9Aa2h5DAUd7eaoL21ZAk8R7AHx0qG+KSZap/wgqctL8C27wu2huyB4SEirUU4TZHD
	 GmfB9FSCw8UJfZ8l1O7nhQHJuRW7hPfuNJ6R4o9flhWPsSqxhzhXLJpvRKZVGwUFJQTTh
	 HpBkUnAJjUzxvo5WgxlhMlQjkTMwtvfALnHlrQsY9HCUuSSt+WXl/vgvIAiGoI7re8YhE
	 nhx5WlqnX4VhS9/xb+3nM4A4v42tzxEObZzYdi3Ud7BiHBFCG+eMehNnKzmzrN1wKUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4nDGAN123nE9R7RVY4ITcR1R8ptv2a06wABICeqRzoQ=;
	b=bcTi+sN+gOMdAVxFBwPol5iTj42VFBmqENkKQVSqJsxC/beLAEZDEpRXgh2aiRij8Dil
	 l5A6AIdd8u3FzXTaC3YswWDbAAiBLxMLqHKePmWN45/8S708X2veoq73W9fSFpfNDs00n
	 HUgY1ofPeDKTanQ1VDBKxQjgVGN3egJDgvy6N4STMv7ZD1VURTVo3teG6NaUU7qP5Qb/O
	 d/q0RNjL6y7PTOdBbQGzbIG+9J0GCbXrRXhGYZp6mWcBNSUSynlfezBxfFeh+UrxkdPUR
	 lzhCh6DXr6KGSx0PAlhtYP1fE5TyFqybMG0Hln/Mo6//IF1Uu62U1lkJ5wl278fKCpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rootsys.at;
	spf=pass smtp.mailfrom=rootsys.at;
	dkim=pass header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=hFPsYKTQ;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F82E606A32F
	for <linux-cifs@vger.kernel.org>; Wed,  9 Dec 2026 08:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F82E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=rootsys.at
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rootsys.at
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rootsys.at header.i=@rootsys.at header.a=rsa-sha256 header.s=google header.b=hFPsYKTQ
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso357629f8f.2
        for <linux-cifs@vger.kernel.org>; Wed, 09 Dec 2026 00:36:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rootsys.at; s=google; t=1796805379; x=1797410179; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4nDGAN123nE9R7RVY4ITcR1R8ptv2a06wABICeqRzoQ=;
        b=hFPsYKTQNzERITHGJjmyKFcMM6glmF53RfalW/3/TsU07MRvVIfYxQ4dvumOVlP6h+
         qOA9ry5PkTrzcg4nAKBZiRdWfqWdW9kYWzuypdFBTAROvORaHPHHl0FXrnNg7Uh18sO8
         jHy1vVjKf5mWjLPu8bs47fsklTJlEvDvMntsdsYdkFc07hUpcelF51yCsiFQuQwhQRJu
         CdEo6TP0dyc7HfGGKj1vfqBVuHC7tDAkg7yfB7/6Wq0dEEW+6hCL0gZ+T4rdv1JEe+Vq
         yptzVQhbZJNb5FPXjtRSwlrfjoh1OKFjLHlJRvIhayOCWZ+viYc3sM2zOq39vArUP81Y
         yGUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796805379; x=1797410179;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4nDGAN123nE9R7RVY4ITcR1R8ptv2a06wABICeqRzoQ=;
        b=iBCaQ+CEeUKAcilX6lUc11D9oj0RbiDbQsCBExH+2VAbNn5/V1HTiqN9hmOTcHajBg
         /cjYSVSYxJw9xTGt92s/xv6Rer1jw3+HRCGPZEmO+nAWNrKsZwanGizkDrPp+nB6jF4I
         QQVik8j+t0JgSeMMfYG09J33RLd3X7HK6urEvY/GnQWADFAnl+SOgqkFX9nB91CJUiUj
         w8P7bSHSuygnNR9y++gLGyJNig/BH7d1g1DLUeVjZjmyKstAWt/Z7GiwAgVydVV4KFGi
         qA30iehUWkjXioz7tFxWK4hsifTqKvbrk4E+4jkwyqHlTUuou45PYJkVGKO4nv4rOxBO
         PIzA==
X-Forwarded-Encrypted: i=1; AL+hErGYoibR5rSaSavWvd4FqSvyR2xb7oenBVczLdWv7MUzf4NxM4E8b/u7nLtrotRbe9pX8xJ05cthSM0w@vger.kernel.org
X-Gm-Message-State: AB4q+uHjEGfdFKtIHGUB+ElGa7p7VCC+UsjWYj2Xyj0oRBIi8Bc+SbdL
	n7/3itvPXZ/On3jUWLg0Wy1nstsN379Y+nvox/Rn6ZIGYtnA7JiWYUzVkEY9zeXZu5dd
X-Gm-Gg: AZFdTZeDBuP23w1EaH59Gr1wMixGo6SjYdT/GVUkUHddhjVmnbCF1dbirdBoXQYCzBo
	2QeU9nF0yIbwcJbzakJwaGHR7f4lXOzyiDMx0k4WMddpk0xnLWudOuH43WtxI0kZkEFc7OwaGt5
	tNKiuw5cZABwisMnR5cWELA7dyNAKMHCxuSc5oWGcNkRipGKp3X5MNuY1K9IX/o3+4BstOT1mym
	sfPVSS/ogqbG5KoS/IexY6+TQru2XhhsTRY3oijq/5eO7Ef2l6dfOhojly6k31+t/gtr9h/gRXp
	77skRqrIkZ57+GA3DvCDF4ySi3/qp47VDA9naM5qi9rOQir9aHddoESufPlDhq+ThZIUg91zTxu
	zIR3rYyYzXBcS6rpkmPhsOk6wtJW8SbsEDJD18QDfD8OZjv18y0Pu4IqmRrpus7DHx4ASRLaRtr
	ihYA5Dq1J2WpHPRjexXud0tslIjwHi3F4GvQFUC9+HAEJwhrLW8mOIiLFPzgd/ccXW1o66Mh7I3
	OThfKeis10caMpTndiB7XAUHc//ajAzOv46YE8KfNLQu5aO6DMg0aUUWcMeZFwI0r/RvXF65eJn
	k9XQzP/6L/FfH9c7iZuJ/rA9q66boPrPCW1L5Zratoc+l9DG1bFLJzp8CDpNeHRJ0C5h
X-Received: by 2002:a05:6000:2b8e:b0:492:3176:3d64 with SMTP id ffacd0b85a97d-4e03fba2dbamr2401411f8f.8.1796805379480;
        Wed, 09 Dec 2026 00:36:19 -0800 (PST)
Received: from rootsys.at (clnet-p065-070.ikbnet.co.at. [83.175.65.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e028671555sm4432281f8f.25.2026.12.09.00.36.18
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 00:36:19 -0800 (PST)
From: RootSys GmbH Research <team@rootsys.at>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: RootSys GmbH Research <research@rootsys.at>,
	Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
	Ian Bridges <icb@fastmail.org>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org
Subject: Re: [PATCH v3 0/5] ksmbd: enforce mandatory signing and encryption on requests
Date: Wed,  9 Dec 2026 09:36:17 +0100
Message-ID: <20261209083617.50685-1-team@rootsys.at>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <CAKYAXd_Oosp7h9H+OoYetPDZjKcjiyFehBoo4xMi6oAqwEDOyA@mail.gmail.com>
References: <cover.1796365947.git.research@rootsys.at> <CAKYAXd_Oosp7h9H+OoYetPDZjKcjiyFehBoo4xMi6oAqwEDOyA@mail.gmail.com>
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

On Sun, Dec 6, 2026 at 3:33 PM Namjae Jeon <linkinjeon@kernel.org> wrote:
> Please check sashiko's review comments.
>
> https://sashiko.dev/#/patchset/cover.1796365947.git.research%40rootsys.at

Thanks. We went through all of them and sent v4:
https://lore.kernel.org/linux-cifs/cover.1796796235.git.research@rootsys.at/

The compound point on 4/5 was the important one: a related
SESSION_SETUP in a compound encrypted with one session's key let the
rest of the compound run in the session it authenticated. We
reproduced it on ksmbd-for-next with and without v3, under mandatory
encryption and under mandatory signing: a user relaying another user's
NTLM authentication in such a compound created a file with the other
user's uid. New patch 3 accepts an encrypted request only for the
session whose key encrypted it. New patch 2 reads the session state
with acquire semantics. Unsigned CANCELs are now left to smb2_cancel()
as MS-SMB2 3.3.5.16 says, which also removes the CANCEL points on 4/5.
The ECHO check, the order of credits and status on a refusal, and
smb3_encryption_negotiated() changed too. The v4 cover letter goes
through each point.

Sashiko also asks about the Signed-off-by. As we wrote to Michail on
v1, RootSys GmbH Research is the security research team of RootSys
GmbH in Innsbruck, Austria, and research@rootsys.at is the team's
address. If the tree needs an individual's name there, please let us
know.

Thanks,
RootSys GmbH Research
