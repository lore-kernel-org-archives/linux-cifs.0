Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.82.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795969342;
	b=K7ewkOJ/5e/TF/04DbX9O4oWqiZ0wotxr7lWkKafcqSWtk+cD3V4vU1WXNLBrslaeVqH
	 738aJohqjzT2f7om+3j/astE52VT3QRpxdlA/i+nUGKeJz6TXFhX2XE6xX8xCEANkWoIK
	 4UvT1t5Frv6II4U4DP8ec0ZgVTAhVHzlCuU2bJqWxtAOjgr8VYA8yQ9JMbJ1xGt4V2+KD
	 svrkodLp5/JMgei7x60IC21X1qADeoUklExR9bdwHd3PdzzelcMfZMyNv2IqPrn7epi5t
	 tG+eP3OXnFgZIBYh/n6C2Qnz/a+CNJa0MoNdRK+WeccuBkmIoW4Lt4CJ3vDgFvu3WEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795969342;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=ZP554w0DMWFcoi7qSLByw8fPC+pkmEGozYO8o4zDlvM=;
	b=erOj/0diZg7zwFe7pWWZZN38DZHuIJvH+G92t1CoHRs10IMQFdIbxR3WpZZV4s73fsmh
	 Jn1Ao+lm434tDiKIu1fqJmRFq90CMCL8eiR9pv26VXULqD7YF04bcdjmly4XBDhvrjYJw
	 efnK9NnCwRhH4PZjm4jJmdYPwCvvVEfIHgPoWdGlrvNjsA4Nf5U5Fas5QW3FpMIv9uGil
	 63ITTMo/zkZJuYmlAbe54thPT4WDb3JZ6mmKbXmCvZbFh/idNXmVmS2RuBsDZ5dXUyoJo
	 TE1RvWniwk29l/w7KdR4tcj/bYwUX76u2guBCKUVe92VZh5g83nkuuXU3M5cMlAwg+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samba.org;
	spf=pass smtp.mailfrom=samba.org;
	dkim=pass header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=XkPxKt6R;
	arc=none smtp.remote-ip=144.76.82.148
Received: from hr2.samba.org (hr2.samba.org [144.76.82.148])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C334A606A31C;
	Sun, 29 Nov 2026 16:22:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C334A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=samba.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samba.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=XkPxKt6R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org;
	s=42; h=From:Cc:To:Date:Message-ID;
	bh=ZP554w0DMWFcoi7qSLByw8fPC+pkmEGozYO8o4zDlvM=; b=XkPxKt6RrX9++MULSgHagdh3QA
	Q4ZSeyWSxrr2lYYJdT9sp8solVR9eZCNsEmViItUaFffRJsB6Z3klQkHBPY8YVHP3aSfXUmgfRJba
	//lVtAgY6eyJ6a2d5OuKb3RtnSmaJSmMKBJAJG/s3PgH0jIvo3SxIY1nfRJvncpi3EMvtXDbvbNxk
	SyR6bhvtdJaMirumqmQ28dJjBc8pegX+52DLph5ZvyS7XniuxqnWimLIaZkkYMmw+Ba7FWtVvpGUd
	vdJMYblD0SdSinPWwHR8MYYJszCw5WNoKCPGzCIXZgQDg43yfUzuzpuP1AFO3O+69cjvtPXHJ9pkd
	4VptWLcsvwy668zdJXNCg5jKcoyrwNVPH2aEUdxlfwzzuMOJgXJu2SGlflDQIR00YOsFd9aB1Rq5s
	lnO9LKTH9+a9LYGa8XeQb/MNaXL7+iXv2f6YpfXQ4+F0kY7NdEz+4bs7AWcVHoSJSx2hOciD4hkh7
	wz3KnL6dVDS6nVFNv7he13hz;
Received: from [127.0.0.2] (localhost [127.0.0.1])
	by hr2.samba.org with esmtpsa (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
	(Exim)
	id 1xXhfP-00000001t5p-25l2;
	Sun, 29 Nov 2026 16:22:19 +0000
Message-ID: <9922875e-da86-4a54-9d5a-55f996526feb@samba.org>
Date: Sun, 29 Nov 2026 17:22:19 +0100
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 00/16] smb: smbdirect: urgent fixes for teardown races,
 sends and MR invalidation
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>,
 Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
 Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
 samba-technical@lists.samba.org, stable@vger.kernel.org
References: <cover.1795891083.git.metze@samba.org>
 <dfdfec72333bab5b299b082f9bfdb4ea@manguebit.org>
Content-Language: en-US
From: Stefan Metzmacher <metze@samba.org>
In-Reply-To: <dfdfec72333bab5b299b082f9bfdb4ea@manguebit.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Am 29.11.26 um 17:03 schrieb Paulo Alcantara:
> Stefan Metzmacher <metze@samba.org> writes:
> 
>> Hi Namjae, hi Paulo,
>>
>> these are fixes for fs/smb/smbdirect:
>>
>>    - Don't register MRs or post sends on a connection that is being
>>      torn down concurrently (NULL pointer dereferences of mr->mr and
>>      sc->ib.qp, reported by Sashiko).
>>
>>    - Handle errors of smbdirect_iter_to_sgt(), an incomplete sg table
>>      was registered before.
>>
>>    - A send credit leaked if the wait for a recv credit to grant
>>      failed, so all following sends waited until the connection was
>>      torn down.
>>
>>    - After an error in the middle of a PDU, the fragments built so far
>>      were still posted, so the peer appended the next PDU to the
>>      incomplete one. Now the connection is torn down instead, also
>>      for smbd_send() of the client.
>>
>>    - If the peer didn't invalidate a remotely invalidated MR, e.g.
>>      because of an error in the server, the client also skipped the
>>      local invalidation, so the peer kept access to the memory.
>>      smbdirect now tracks the remote invalidations itself.
>>
>>    - The LOCAL_INV of an MR reused the cqe of the REG_MR and
>>      overwrote its done handler, so a not yet polled REG_MR completion
>>      finished the invalidation too early and the MR went back to the
>>      ready list while the LOCAL_INV was still outstanding. Now the
>>      LOCAL_INV has its own cqe.
>>
>>    - INIT_[DELAYED_]WORK() in the connect and accept code reset the
>>      disable count of the work items, so a disable from a concurrent
>>      teardown was lost and e.g. the idle timer could be queued again
>>      after the socket was freed. Now the teardown sets first_error
>>      and disables the work items under a new lock and they are only
>>      activated under that lock while first_error is still 0.
>>
>>    - SMBDIRECT_CHECK_STATUS_{WARN,DISCONNECT}() warned about a status
>>      changed by a concurrent teardown, e.g. when the waiter of a
>>      connect was interrupted by a signal (reported by syzbot).
>>
>>    - An IB_WR_REG_MR or IB_WR_LOCAL_INV posted after a status check
>>      that raced with smbdirect_socket_destroy() could miss the drain
>>      of the QP, its completion then used the mr after it was detached
>>      from the socket (reported by Sashiko).
>>
>>    - The error paths of smbdirect_connection_send_single_iter() gave
>>      back credits without waking up the waiters and didn't give back
>>      the receive credits granted in the message that wasn't sent
>>      (reported by Sashiko).
>>
>>    - The connect and accept code checked the status and then set the
>>      status of the next step, a concurrent teardown in between was
>>      overwritten, so rdma_disconnect() could be skipped and
>>      rdma_accept() was called for a socket being torn down. A listener
>>      being torn down could still accept new connections (reported by
>>      Sashiko).
>>
>>    - The DMA address of the first page was used as iova of our MRs and
>>      sent to the peer as offset of the buffer descriptor, without an
>>      IOMMU these are physical addresses. Now only the offset within
>>      the first page is kept in the low 24 bits, the bits above up to
>>      bit 55 are random and the top byte stays 0. This also avoids irdma
>>      rejecting an MR ending exactly at 2^64 (IRDMA_AE_AMP_TO_WRAP),
>>      which happens with an IOMMU allocating the first 64-bit IOVA
>>      range at the very top.
> 
> Looks good:
> 
> Reviewed-by: Paulo Alcantara <pc@manguebit.org>

Thanks! It seems there are more things sashiko found, I'll post a v4
later.

metze
