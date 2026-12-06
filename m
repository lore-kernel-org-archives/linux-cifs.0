Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592260;
	b=rUGxuasFfzLp55b/+vrPHSd1rzPrutkLAcmEOBhTYsETqA6BvH2JAbrua/PBqLWUne4J
	 pLsPcIuo6RBJEalZRBZTXnU7n47xidn2fNAs2phidt14T3s2RkTn4g70FuzJoIEEBqThK
	 NYM5E1XOfRnqdb1LLqd0+9tL1eEaQF1U0zyZLR1npK28JK+zTCA8GWDwJBpX6TLFhg9At
	 E0EsxhqI7hdZkvYKkJxb/9EX+s1bnpv9V13alxIXpJPzegUqoxqr5ksCg+In7UWDCH3qS
	 1WrtE+Gwn9wbORqO97xi/3PcZZ1JtI739LgeHhbu2rkbTOXFMLxxDTxhWuS601GEVPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592260;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=qtyQ3PdwtKqk4PzmfYMDrAHAsEejmAj+F58z9t8ktoc=;
	b=g1OQNAKzUzaqXJgfEaOMPRdACzjm8fhBAGPDxkFXSyYUd7ZdC3SZOXpEiKipabuPNnej
	 QHte3PJ5Upz3fEEj0zBFRv1GifI9zTg/MXoUi9pM+aeoyRIfmmpxmO38N8Pv+iaXfbjkR
	 7RDAq1JPoAQJRBIuR20NGYOlg/b/PmZIV1FOAkupVTTK3Wg3x29CLrfaQYPuxP0jR75KU
	 7I96hWprGUBI3VtdDIpVZI0/HscysNxVzN2+GbEupoBx7fhuL0UqtPYtNWuuXN78l41Je
	 n5oCLv/O5o/l0hyp8hCQ+1nLbQSik4IourB+557R+Zzx9C3M2zfP12KgMB8scHXdPog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZumWueb5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0CDA606A31F;
	Sun,  6 Dec 2026 21:24:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZumWueb5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 47B081F00A17;
	Sun,  6 Dec 2026 21:24:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796592259;
	bh=qtyQ3PdwtKqk4PzmfYMDrAHAsEejmAj+F58z9t8ktoc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZumWueb5Q0KS/Ftf+w5z2IYlRgvhapmVARjSmZD/ig1D8StwEu3jwpQjc3BzglVx2
	 L/pFNI8+2QttXZUXhdR0ynD1jskZGIfxgyaTZl+9wwLJBkKj/2oA/t0g/tB8rJvh83
	 IRQj8JXmraBpxhaU1rrR+9ZuyjzJmkOdvUyuDUQDci/wBoBtnqpmWVDeketqkW/lz8
	 DOh7a1LsQ6X+b6mZl2bZJs8QyQX0kthtqtaMWXerz/5zqTp6rdr8SgOVFDaTVf/U7X
	 rz5bBGnvaAvw6WQ114QwIPpOC30U/Bd/1b8Pi29HR30zmE7gVnP1NmZTQRC5Tw8ObJ
	 Ltq4UBKknytlQ==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	diego@bynar.io,
	pc@manguebit.org,
	dhowells@redhat.com,
	sfrench@samba.org,
	smfrench@gmail.com,
	ronniesahlberg@gmail.com,
	sprasad@microsoft.com,
	tom@talpey.com,
	bharathsm@microsoft.com,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 6.18.y] smb: client: reject short or out-of-range FIND response parameters
Date: Sun,  6 Dec 2026 16:23:58 -0500
Message-ID: <2026-12-06-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205-smb-find-618b-v1-1-b8acf63d948a@certik.com>
References: <20261205-smb-find-618b-v1-1-b8acf63d948a@certik.com>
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

> Reject a response whose parameter area is smaller than the response
> parameters or extends past the received length

Queued for 6.18, thanks.

-- 
Thanks,
Sasha
