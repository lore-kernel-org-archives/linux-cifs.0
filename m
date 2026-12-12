Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=143.255.12.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797034072;
	b=PNjm9SJYLEU3Pab19b947G8H+9pbcCb/VUovNMEQ4x8orpm91XKTV9ek6VvgskP1LzzJ
	 1kkqvnvOYT1zqMw217amPWu1vejzJVpTBNNIsrZ3J9NZpjJbrD+TO7jKiH5l3LJiLawfS
	 YB0IaFhcd9qoJgJ00HnieXRkmnHxfp2gmrxTFLxIZCpbtGjoIY50s3aythvdp00TmGNgG
	 vMmgz3KjO0qHmFplfA4zAEOGb3HTGAEdU07ONK3XY5OUksp1k/TC5EWobY300TwBhGeql
	 BhIyieMPyiAruVjYrMC+sFpOyqFZZBWTMsKlRI1J4y0quj+91N9XH82cNixKOlrPojQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797034072;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:Date:MIME-Version:Content-Type;
	bh=DGR4kjrhiomncS0tALWRjiYZA/E2YwMRRIWk0JF1nm0=;
	b=ZUwK/80AHpb3asX5PaB8vXlEp3VMOduf2zbCmxNAXfA6pF91bRu7lrtJmdOvmULBj8LX
	 ZCr736zijmaWpB+yq9UDcbwxfe4b/VsiC8gqakN49VFTrlX8lYJOLo6pdRPFJx9WJ67s1
	 p3nC4ayv2Ysa3jAJMwxirBJ1jqJFDFNHITLuDVtRbjrA0BW2V2rftQq3fYBrYfg7IiqfX
	 P/mupAssCeX4rGaQbviSmOeknHAt6S8jBZX5zqS8f1go+BykGufobDydbHG+Wjl1CRftp
	 usT5Ipg0UA731+0STSiJkAzbp//80a7WUa9CRSP7kMugf8Vi9xauJexH1y8bcfgC3FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=manguebit.org;
	spf=pass smtp.mailfrom=manguebit.org;
	dkim=pass header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=wn4sBJkw;
	arc=none smtp.remote-ip=143.255.12.172
Received: from mx1.manguebit.org (mx1.manguebit.org [143.255.12.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A627606A31A;
	Sat, 12 Dec 2026 00:07:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A627606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=manguebit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=manguebit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=manguebit.org header.i=@manguebit.org header.a=rsa-sha256 header.s=dkim header.b=wn4sBJkw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=manguebit.org; s=dkim; h=Content-Type:MIME-Version:Date:References:
	In-Reply-To:Subject:Cc:To:From:Message-ID:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=DGR4kjrhiomncS0tALWRjiYZA/E2YwMRRIWk0JF1nm0=; b=wn4sBJkwhBwBTosMYQgXrQl4nF
	Hq1ZLu2NlPEFEnSZrzb0upjGqI9/AipT28vGQVPJSfqVXYz+1lnV8+iHoTvp2YUi+wdUD+7l22pYK
	AsC+iZTC2V/62tOENFY58cgCwUuqR3T6d2N4s3JtV5Opc4fkkC7kon9BKhAX9NQA+GOymD+L2aG7D
	X41KpNOjbvYyGXTPn2KnpOebf04QejZgwy/Eq2RUGLWyq3WLaTqOcxR2oKB7m3d/sHbxhHRAay6SE
	ne/1YmaNPO5selDsCh80nM1zcseGd6s7ANR449k94xI6+mGKkTmmLOKiWX9mw4ItUHCDsM/CP/q9h
	JzbWBqqA==;
Received: from pc by mx1.manguebit.org with local (Exim 4.100.1)
	id 1xcAeN-00000000IUs-1bbW;
	Fri, 11 Dec 2026 21:07:43 -0300
Message-ID: <6078fdb9696bac0dd8e080e60b2b4ae5@manguebit.org>
From: Paulo Alcantara <pc@manguebit.org>
To: Siddharth Chintamaneni <sidchintamaneni@gmail.com>
Cc: Ronnie Sahlberg <ronniesahlberg@gmail.com>, Shyam Prasad N
 <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, Bharath SM
 <bharathsm@microsoft.com>, Allen Pais <apais@microsoft.com>, Rachel Menge
 <rachelmenge@linux.microsoft.com>, Hardik Garg
 <hargar@linux.microsoft.com>, Siddharth Chintamaneni
 <sidchintamaneni@gmail.com>, Gillian Laming <glaming@microsoft.com>,
 linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/2] smb: client: fix cached-dir and deferred-close
 unmount races
In-Reply-To: <20261130181159.93456-1-sidchintamaneni@gmail.com>
References: <20261130181159.93456-1-sidchintamaneni@gmail.com>
Date: Fri, 11 Dec 2026 21:07:43 -0300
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

Siddharth Chintamaneni <sidchintamaneni@gmail.com> writes:

> While investigating the cifs_kill_sb() unmount busy-dentry race fixed in
> "smb: client: fix busy dentry and inode on unmount from late oplock
> break" [1], I wrote a static analysis tool with AI assistance to scan
> for the same teardown pattern where objects are moved off shared lists
> and locks are dropped before their underlying dentry references are
> released.
>
> That scan identified two more unmount races in cifs_kill_sb(), both of
> which I reproduced in QEMU where cifs_kill_sb() reaches
> generic_shutdown_super() while dentries are still in use:
>
> - Patch 1 walks cfids->dying under cfids->cfid_list_lock in
>   close_all_cached_dirs(), filters both cfids->entries and cfids->dying
>   for dentries belonging to cifs_sb, and holds cifs_sb->outstanding_rreq
>   across dput(dentry) in smb2_close_cached_fid() so dentries for dying
>   or concurrently closed cached directories are dropped before
>   kill_anon_super() runs.
> - Patch 2 counts cancelled deferred-close handles in
>   cifs_sb->outstanding_rreq while they sit on a local stack list before
>   _cifsFileInfo_put() completes in cifs_close_deferred_file(),
>   cifs_close_all_deferred_files(), and
>   cifs_close_deferred_file_under_dentry().
> ...

Applied.
