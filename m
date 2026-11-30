Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796047604;
	b=q3qZbZrz8yz6dBGl+idTMEEADcrAnrlHyVShG1Ae+2fTc0ci0NTnVwKTOyZds2G6VXGX
	 p/TLQ9kq3Px04EsyG0ZmEawhVMm21qM/rnq0Vd7DuvScQEVntIYkCHvVDVyxyScnMaVaP
	 4jVrh/CbT3XL/dRUaQT34dZfG4n7AIjdi157pPm2DjTE0VdomemhQFeGD31I7vJsrFEz3
	 clUevfH/aGMC0hjIegroS2U/UOL+TRQs7t3uqfmfDMK/Pfc1xV9WAo/WA44JpxqNTNrEK
	 S1QOVQPRnEbDGDxLqQDagn2uGctpfwuu1B1RLWntCv8iOoK7wXX2uwZHzkCHd6virDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047604;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=8yRz6GjcPLEGjUancZG/v0vFGDJQxWRS6PwZz2k5xkQ=;
	b=OP/s1tTDSqUX0wBUCW+Ir7KSRROFVTYy1uDrxiutpVuYAABHc3igLqlQ3gf5/rBV8wnx
	 TXtreKV6xk7iHAJjA0HAi5Gi+yTdTYMFadW2ARNWg50o+G/Nc+7T0u2RH3Uw1u8+zUkNS
	 SFcNOplN++Us9hW/FC7N+9l+QCqTBMSsJtvck4ni6Rb9dFBAiDqQGvujUBDpmv1EMEq0C
	 Th09SZ0B1Xn1f2ovjhHQRtbeG2Od1AxnUvZ2Gfx+MvewGVwfEmHNNRuKLWVpEKBX9yjgt
	 C+QgIFDynuWCrCvviL3Ab16+phiDNA6J8FfimoQEebvekYO7FoC6eqkJCwcpsCAFOGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=gfr07hdp;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15811606A31C
	for <linux-cifs@vger.kernel.org>; Mon, 30 Nov 2026 14:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15811606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=gfr07hdp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=8yRz6GjcPLEGjUancZG/v0vFGDJQxWRS6PwZz2k5xkQ=; b=gfr07hdpMdwI4S9bw+Mh8b8+l2
	Ui/Ugts5s9mZpMNjk8A+Iq8lnZcvw8N7XIyw5bYhhmH/ovgrT2tV1u5qx/imgxPiIs/ZaKxHl7GM7
	64d0fYqnu+xP6luY2/qL8vUAn15Vpb0Ob+zyjHjA+Bkt9iJCEcu9Qj3T40/yN2Rl5T+181SLbRmHg
	18/1jdNqHWriRlqb6nI/aZS39dAXMayUqydki5t51kczIQIuEGAm6p8+tUE8rs06JQnEbAWOKct2f
	0g18z/pJOICqmqv+eFQnaO+B5H8l5X/UZS8ltxgNhsg7vKV6DRAT3CLR81zmniavbd8NQkc3PX89o
	noEwoa9g==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xY21Y-00000001IE2-3pOz;
	Mon, 30 Nov 2026 11:06:32 -0300
Message-ID: <192869be85b23b0dfb04e6ddb8959656@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Zhenwen Liang <zhenwenliang@google.com>, Namjae Jeon
 <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, NeilBrown <neil@brown.name>,
 linux-cifs@vger.kernel.org, samba-technical@lists.samba.org
Subject: Re: [PATCH] smb: client: use clear_and_wake_up_bit() for the inode
 flag bits
In-Reply-To: <20261129024654.276556-1-zhenwenliang@google.com>
References: <20261129024654.276556-1-zhenwenliang@google.com>
Date: Mon, 30 Nov 2026 11:06:32 -0300
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Zhenwen Liang <zhenwenliang@google.com> writes:

> cifs_done_oplock_break() clears CIFS_INODE_PENDING_OPLOCK_BREAK with
> clear_bit() and then calls wake_up_bit(). clear_bit() does not return a
> value and is unordered, and wake_up_bit() checks for waiters with a
> lockless waitqueue_active(). The comment on wake_up_bit() requires a full
> barrier after the bit is cleared and before wake_up_bit() is called; the
> comment on waitqueue_active() explains why: without it, the
> waitqueue_active() load can be satisfied before the cleared bit is
> visible. The waiter, wait_on_bit() in cifs_get_writer(), adds itself to
> the wait queue, sets its task state (a full barrier) and then tests the
> bit. The waker can therefore see an empty wait queue while the waiter
> still sees the bit set, and the wakeup is lost. The writer then sleeps in
> TASK_KILLABLE, with no timeout, until it gets a fatal signal or until
> another oplock break completes on the inode.
>
> cifs_get_writer() and cifs_put_writer() clear and wake
> CIFS_INODE_PENDING_WRITERS in the same way, for the wait_on_bit() in
> cifs_oplock_break(). Holding writers_lock does not help there, because
> the waiter does not take it.
>
> Use clear_and_wake_up_bit(), which is clear_bit_unlock(), then
> smp_mb__after_atomic(), then wake_up_bit(). This also makes the clear a
> release operation, which pairs with the acquire semantics of a
> successful wait_on_bit().
> ...

Applied.
