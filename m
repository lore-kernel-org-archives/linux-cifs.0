Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798271795;
	b=KEUVK1CEAqHBJn/5xnynCDoIL6TAc9+0ZODy+TE3vtBiMJq5BWGiV5z5zXujv/MESwD2
	 +UMK1s3KrEqWG/JFW9GFxc/FH+7suKRX+5QQgxopq47JZTXH2iuVRjLPMHAWWD2FS2MnH
	 obTBMwcgon60Zyn1w6qkV6SK/LnWloHFtU6LdK0td7o3g/QiERTghUc4XsJnBlpgLY5Xj
	 D33dqmsp6lyS3LxAGiUZeoRGsorWUOjh33sNdQivlfZ/l1yyJzGMCZ2BWFvrG1fuJR64Y
	 /1uifdBZXrYUBHJmG6XhxaKS6fiGbOCsffkWHomV/+1ldSGX3li4mYRA8OgZqoG9/cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798271795;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Message-ID:
	 In-Reply-To:References:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=pRfJrWopyW2kChtnRB/84BdQ87k92nrGFgKjt0hDuYo=;
	b=oRuMSHzDR0/Dn9fX44vfmL0HDVLjZH0BpJ24JWIHrl97HLKrg5N3yz+O6OM49RGGLlFU
	 OIi+le06/gpwxCqLpuWm83rWcsSIrv/JwQND/sho99aYwv8o2PyUYOeq0BpRuW+tyRJSs
	 MnP8lzOG16ZIB9F+w36+kQhigKQi6CR9Nxh/mbD11518sHn0DSVBmKOOtX1YxiooSbno6
	 CpVhJsXMQthj/7lXlHXWBH3e+GmeTOkhvNJXz7db7ONOKKBQJ6b2hdZWC1sbEgSka8tz2
	 5a68e2TU3t9ycpezor60gsI/W1sCLZ9MHVY/DMhQjCgW7Iu4DO7oYs82qdTp7JETTBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aclaesson.com;
	spf=pass smtp.mailfrom=aclaesson.com;
	dkim=pass header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=StQm4Vsq;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (mail-244106.protonmail.ch [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87A88606A31A;
	Sat, 26 Dec 2026 07:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87A88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=StQm4Vsq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aclaesson.com;
	s=protonmail2; t=1798271791; x=1798530991;
	bh=pRfJrWopyW2kChtnRB/84BdQ87k92nrGFgKjt0hDuYo=;
	h=From:Date:Message-ID:In-Reply-To:References:To:Cc:Subject:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=StQm4Vsqi6Jow8eP6emJrM+6pWx6rH+cKZf5HjkFHwH2OBZQLQaLEEeQ8porjZJdx
	 thg3hr2Gbj3PmrpP9DX7cJtRld0o2wRynu6UfblEN8jxxNkjURhyjosKTi93vOYdfB
	 gcyF2E7CBN6BKdtxookVdLtmOyNnOocvG+e6lH573Rh88usj1mA3Ptd2ImmXMynb6N
	 vBMIGd/Lr+9AwI9nivrrc8ZhH9bY+XWzIYM5PXGPIMrmkgqwSLTeb8GKpr/ZaUr/4Y
	 OJnuFke4PHLDbpm6rSTxRnOpdIZvvVXT/sCKmebeYjVjdNkVjSczNSDYKbvHFTW4xP
	 OAFzfmU3vZNCQ==
X-Pm-Submission-Id: 4jxFKm1j39z2SgdV
From: Andreas Claesson <andreas@aclaesson.com>
Date: Sat, 26 Dec 2026 07:56:27 +0000
Message-ID: <179827178738.1386268.16531540916144866288@aclaesson.com>
In-Reply-To: <sashiko-outbox-288701@kernel.org>
References: <20261226-ksmbd-conn-state-rsp-v11-1-bb2f61fc3d60@aclaesson.com>
 <sashiko-outbox-288701@kernel.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org,
 Ian Bridges <icb@fastmail.org>, Sergey Senozhatsky <senozhatsky@chromium.org>,
 Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
 RootSys GmbH Research <team@rootsys.at>
Subject: Re: [PATCH v11] ksmbd: build a response when the connection state
 stops a request
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, 26 Dec 2026 06:30:35 +0000, sashiko-bot@kernel.org wrote:
> Can a later command of an encrypted compound send the whole compound
> response in plaintext if work->sess is NULL or lacks encryption keys?

It can, but not because of this patch, and not only on a connection
that is going away.

For an ECHO later in a compound, smb2_check_user_session() drops
work->sess when the session is no longer valid, and
__handle_ksmbd_work() then does not encrypt the response of the whole
compound. No race is needed. On a session with encryption, the
encrypted compound [READ, LOGOFF, ECHO] gets its whole response,
including the data that the READ returns, in plaintext, while
[READ, ECHO] and [READ, LOGOFF] are answered encrypted. I tested that
on the current ksmbd-for-next with this patch applied. The connection
stays good there, so the code that this patch changes does not run.

The RootSys patch "ksmbd: treat a request as encrypted only for the
session that encrypted it" [1] encrypts the response with the session
that decrypted the request instead of work->sess. That covers this
case, and with it the response built here would be encrypted as well,
so I would rather not add a separate check to this patch. I can test
[1] with the reproducer if that helps.

[1] [PATCH v8 3/7], Message-ID:
<272125caa30a17a4e28bc9802bb33d377fdda908.1796976892.git.research@rootsys.at>

Thanks,
Andreas
