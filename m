Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.106
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442847;
	b=TiPIKKlTF/UlmZxowPHJwsP55ubPY2xGyS70JznLX8jYD7PPdFw8fjQ7Ob2J7lZfN3kg
	 rB2Lb5T5sI5F/eXdCN66+Kqf+kgUpXCaF6ik0vVGjf1w3e0naZcm6khR0DD2Cm8WEt6u8
	 c7pmi/pgd4NgICVKCDR2OC2SoA29z2AULMZjNdzW7+sqwcE18r0fF3lmF8/qJtfGnh/mM
	 0blB0IuaISk+cnewSlZlNPYdjMQ9K39/gQ/hLue8nRJahTYno7xFVCtQ9jit0F8Y7WnCw
	 uEB309q4SZg8VEQxdgBXyjWS1e/JJMRKD07mYNiWfhXzV/aqYEDO4LbOViWOA1jk74A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442847;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:Date:Message-ID:
	 In-Reply-To:References:To:Cc:Subject:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=D4Ohocj4AheAXIvk7UL1FiaeIUMnW8+OPDNDfiRbwr0=;
	b=K/7FPhGg/A8lnt6UXtdfBJzei7ky+dTfWFW+5cQcnOKfhULHv38RM82dQf6GqpewpRpU
	 /4rKjjeolEyPbcpWsJFtR4HExMAYzPnGS9DFkmhCR2V1ensAaT2/vCRnAwMUG0Aa0BFe7
	 V4iHshqVEpm9RKoCcdrx9IxcEJBTy/GDzPG0+mlnhV/OdNyp4qNvMoKvINVotNBi9Zc4N
	 lidm1VR3tiGgpIr0sMQJ2mwgOgCU59aivgPLXv30nebT3EDUPVi2IzhIGz/QEKi0lvlhp
	 +HKZvAE/ARgYrGTJHuwBVnqtENyxYdYSH6RPYcnsooqU79tIl4gb8ATTL6cHKdqyIpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=aclaesson.com;
	spf=pass smtp.mailfrom=aclaesson.com;
	dkim=pass header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=fbwi2xNm;
	arc=none smtp.remote-ip=109.224.244.106
Received: from mail-244106.protonmail.ch (unknown [109.224.244.106])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CAAF606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 07:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1CAAF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=aclaesson.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=aclaesson.com header.i=@aclaesson.com header.a=rsa-sha256 header.s=protonmail2 header.b=fbwi2xNm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=aclaesson.com;
	s=protonmail2; t=1798442842; x=1798702042;
	bh=D4Ohocj4AheAXIvk7UL1FiaeIUMnW8+OPDNDfiRbwr0=;
	h=From:Date:Message-ID:In-Reply-To:References:To:Cc:Subject:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=fbwi2xNmU+3jgKrEJc9hImfL8ygzw/quRVC3STo4TaN4HFBDJ12L+H/VbYvm+t3VE
	 x/nNkMGLMdwH/HdATr2FzyLsQOCeNTBK7YCVMSFoJO1WTYTDMBBKvX7DRSmeomAnRz
	 YkZBk60Sxb4TgJ1gxyhUSLfZqxSjS5is8lGsecPNTOwcSm2UIDmoBS80vZ063onvx1
	 GvuiJ7+vlWZowmYD1vGPIez8ZvHDDRIl88FiH2l7eRUr5f05t80BJJXcHqdmI9InWP
	 Oxyq8MpkdHiK80dNpyCJaW7PlrwtsWc7LhYiuJv1iPHpC4ENuBku8PlZ9gHIINyMCW
	 tgpfzEn1HFpkA==
X-Pm-Submission-Id: 4jySbD0K7Nz1DDrM
From: Andreas Claesson <andreas@aclaesson.com>
Date: Mon, 28 Dec 2026 07:27:19 +0000
Message-ID: <179844283932.1528888.10509850676530633066@aclaesson.com>
In-Reply-To:
 <272125caa30a17a4e28bc9802bb33d377fdda908.1796976892.git.research@rootsys.at>
References: <cover.1796976892.git.research@rootsys.at>
 <272125caa30a17a4e28bc9802bb33d377fdda908.1796976892.git.research@rootsys.at>
To: RootSys GmbH Research <team@rootsys.at>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
 Michail Andreas Michalopoulos <mike.michalo@gmail.com>,
 Ian Bridges <icb@fastmail.org>, Sergey Senozhatsky <senozhatsky@chromium.org>,
 Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
 linux-cifs@vger.kernel.org, RootSys GmbH Research <research@rootsys.at>
Subject: Re: [PATCH v8 3/7] ksmbd: treat a request as encrypted only for the
 session that encrypted it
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

On Fri, 11 Dec 2026 09:20:48 +0100, RootSys GmbH Research wrote:
> The response to an encrypted request was encrypted only if work->sess
> had sess->enc set, and with the key and nonce counter of work->sess,
> while the transform header names the session of the first operation.

This also covers an ECHO later in an encrypted compound after a LOGOFF,
for which smb2_check_user_session() drops work->sess. Without this
patch, the encrypted compound [READ, LOGOFF, ECHO] gets its whole
response, including the data that the READ returns, in plaintext.

I applied 1/7 to 3/7 on ksmbd-for-next (d22e11cbcd39), together with my
conn-state v11, and ran my reproducer three times. All four responses of
[READ, LOGOFF, ECHO] are now encrypted, and the READ data no longer goes
out in plaintext. [READ, ECHO] and [READ, LOGOFF] are answered
encrypted, as before. KASAN reported nothing.

Tested-by: Andreas Claesson <andreas@aclaesson.com>

Thanks,
Andreas
