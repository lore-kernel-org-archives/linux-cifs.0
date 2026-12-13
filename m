Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182772;
	b=bt6P15W76CV7+PmMGHAfWaOdvI0bPEQTZiL0POisUfVxie3ZuvQrTea2QeMe+cj+M3UV
	 bxWFDWST/DVhmpAGC1bAOvmL8H/+UURhRzkbjpmpK971ewb/YQVZbjZ+7ykU9fwuAOXrS
	 4O+wrWlAWE5bumqODMYdXQqxM/cE54NH23QcQ9BH7aqbh53guRzj6PQ7F32LNO/XLnWIy
	 fHDjrR97gLUCTrcdhc3R/ZveySN8TNw/I/7MYfhYYcCSaDeNjc6Yq0pnQxAInFyZHVpyI
	 N/zQ6BBESyOBA0HcifIqWrsbsxRRO2yaULMiJkfnsdysOX6P1CWx4PhU/hNLZ19+RuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182772;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=2Wc9jqLdMThj+onvS8tBfCsdaIlydMjOm38vN7UZDRY=;
	b=ND1QfUPHQcMl3b7bQVs1Q1uU5x0jcBnCN9dnbbPlJMKsy+2Ihad5KGES5uREOFsgtZIc
	 OLTEF6kUxXyUBZRx3gI1buWyxpDGSfAIcBJZMEvU+XB2ha10p6wG+ACUnHJDUr3GTLty5
	 IBj8vPLBSBnbG4CADxhm19kqsLcaPnDIWmC9FxDBPF1vn0FCkryMI6c76Co0iNksUWfgb
	 Iw8Ag0bSk/ljxG1xMYJdyC7E4I8iJFrwj+eF6BWSb6vomDjPX34zCXWyU5Rh6SMp1lPBs
	 1JY2NkzvRfbeiK9/vZ5fT88wFBJb/W3SHKmc9XshDhNf2UTJ5kmVK3EwHYCxckren1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fh85KjPU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4C1606A334;
	Sun, 13 Dec 2026 17:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fh85KjPU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F0B31F01563;
	Sun, 13 Dec 2026 17:26:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182772;
	bh=2Wc9jqLdMThj+onvS8tBfCsdaIlydMjOm38vN7UZDRY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fh85KjPUXkReg0oAnQeCCX0QMYi4yeBl9DOU+YUZbRwCTJN/DRYTqWbct16aP9t2J
	 5SgZeHFhItZXsHYcjVKu/+rNyHLrWz06ry0D1fsSAByjR4AyqFV7EgSD9woRN9EINX
	 eDjJKFkjzXtAJa1FquBQg3YQ5UIuAbwf7AhfwMi6c3EFXgwjZFBw0iEvonHEpz31LQ
	 m1rjayap4ALqb93RXZeBNgGm6lLL9xqLGhLtL3sLfSSH8rQJnWd8/0HqDp1VTRnIEi
	 wf6H78Jb2Ho/z+U38ed1+bJDOpbf9OzVyzihhjpZ8UBDDl14lXbegFmT9NuwwbawDY
	 FfSTwL8EFHHqA==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	pc@manguebit.org,
	sfrench@samba.org,
	linux-cifs@vger.kernel.org,
	sorenson@redhat.com,
	Namjae Jeon <linkinjeon@kernel.org>,
	Lee Seong Hyeon <ihopenre@gmail.com>
Subject: Re: [PATCH 6.12.y] smb: client: fix UAF and buffer leak in cifs_check_trans2() for malformed secondary T2
Date: Sun, 13 Dec 2026 12:25:49 -0500
Message-ID: <2026-12-13-1-daily-reply-0007@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212181712.59062-1-ihopenre@gmail.com>
References: <20261212181712.59062-1-ihopenre@gmail.com>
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

> commit 730d0bb19507b9e19c2fe5343109ac618e2fbce5 upstream.

Queued for 6.12, thanks.

-- 
Thanks,
Sasha
