Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950905;
	b=tVa1Q/QWu+La3WrEucN8J9ifUfa2wUmFlRjkptvr8R7kiCcCeyvWRkDhwnn0DjUYMHr1
	 /1apXt/LDluNhyUCNzywDB019qkOsT8ddn8zPmNhB7dnE/UczeM41dzm37Ld1dBj+1h9x
	 7A9Bj78UOz1f60vl6YWAGCbw2Ax1ZdHcNYGg8WYu5wQ4K7YMtbzdH9LP5jdgQ/dMPtU3h
	 Km7RvdFBWDBdQFnXLtKeQa0UaziXT5tEMuOqtfkOL+OchO5VoQw1IdYL5TJ0csdcsEoEE
	 76squOpz9uPwef41Y6jmyFejSG00CiGyY4fHGGKP5Alb45wwE3+pFGLCXQNyWH5R1uQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950905;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=YQ3RMjet0jq5d3Ox1+JzUpFizAIkewEyVa3btSrOK2s=;
	b=QDFJEWcuCzkJ580s99mssMeu7S3Oaj71YP5vOFXXIrG9pUAcVBiqGD7fGxY+O86Yey7Z
	 E/pH1LmwbU3OlyYj3W8bosK9UtBu+CVgLTVqtVfwFAG2FxtYShSzAUtLtywcWSPEMv10Z
	 WpXEaTzvHrIet4fvAYYwPsw7u0yQM19a4sMvr4qKx1oJR1fcXAqOr/NeVpZ43uu3UBJq5
	 CxE3OqVuo8Xhc6Mt8rFOaSioY3UL3eVGOdlzrhrcB4zD0wE6L/Utmyv8EsvMraYF8mawP
	 jG8s/Kew8IUYoTp+ahTRUrrHXkr3gy7jihdMmKPlGymJ5KUvZrlTFdQEqf64BMAR9SQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T0upppp/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B115606A31A
	for <linux-cifs@vger.kernel.org>; Tue, 22 Dec 2026 14:48:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T0upppp/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5840B1F000D9;
	Tue, 22 Dec 2026 14:48:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797950905;
	bh=YQ3RMjet0jq5d3Ox1+JzUpFizAIkewEyVa3btSrOK2s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T0upppp/CYxxYs34JEvYhEeibUBjXSjdbUTyp+8dPx22/hi0a/75tIQqfRcTxRfRJ
	 kBRm4W1Gp/kIWyMqgYO+7JP4H6qa2PVYn7yy91HoBGtIFUplbicOzkGyyj6vsVU9mB
	 B0yUR+UGLO2GybF8Taf+SEycfOwxXlXPqjT1Z0gjJezNDjiFPzhGc1ipbS9BnWCvqD
	 gIZGtuAMye/Nlaqc6DgNSrgH8onr48CZHMv0vCcXnX3fZIsRr7iXoBxkCl0qOg2IqO
	 y9kG+Op3n24ngEO3ysrwGkElcEKsmQavDjWr6Smx9j/7qwUjdQndPDjaBscWBVXdOE
	 CqIRdrtBmtCOA==
Received: from johan by xi.lan with local (Exim 4.100.2)
	(envelope-from <johan@kernel.org>)
	id 1xg1A6-0000000GIP7-3Ywr;
	Tue, 22 Dec 2026 15:48:22 +0100
Date: Tue, 22 Dec 2026 15:48:22 +0100
From: Johan Hovold <johan@kernel.org>
To: Alex Sokolov <alex@datanyxsoftware.io>
Cc: security@kernel.org, linux-cifs@vger.kernel.org
Subject: Re: [Security Report] Two Linux ksmbd Vulnerabilities
 (setup_async_work/release_async_work UAF & NULL Deref, and smb2_lock
 Uninterruptible kworker Hang)
Message-ID: <ayqNtrbe4nwzTxvV@hovoldconsulting.com>
References: <CAPR7kgeVObBMO-0jcO_eekD4bTtk=bGAmHUqBcpweYPUG1HNWg@mail.gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAPR7kgeVObBMO-0jcO_eekD4bTtk=bGAmHUqBcpweYPUG1HNWg@mail.gmail.com>

On Tue, Dec 22, 2026 at 09:33:03AM -0500, Alex Sokolov wrote:
> Hi Linux kernel security and ksmbd teams,
> 
> I was auditing fs/smb/server (ksmbd) on torvalds/linux master
> (verified against live master on 2026-12-22) and found two concurrency
> bugs: a slab/stack use-after-free and NULL dereference between
> setup_async_work and release_async_work, and an uninterruptible
> kworker hang in smb2_lock during close/pre-wait cancellation. Both
> patches are attached.

You just sent this to the public linux-cifs list:

	https://lore.kernel.org/linux-cifs/CAPR7kgeVObBMO-0jcO_eekD4bTtk=bGAmHUqBcpweYPUG1HNWg@mail.gmail.com

Just post the two fixes separately (after you have tested them as
required) to the list.

Don't forget to sign-off.

Johan
