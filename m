Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795882153;
	b=Rve5CpQZXNKBCGaSyTA9e7VinD+j/aYV+US6yTuu3/mG/LY1mAdF836qXqIVGxZXQYhU
	 E8BlxdXWsHnkHQlgIli+ShDPlj5b3DUFeCNDCuwuc86V1AQv/Clyob0rMr+LCCqWx0SZu
	 LKGoO4Z5sNhzKtts4h7HxopKHPSIjfWZ42X7Zx83gT/DWWk9UiUObZLZdrK4t154A5yh+
	 cRMSWljSEr5/nKhkJWo6GoVDW77kfvFe6goe6XvCrL54RTCNlLuyi40NDuC3etHUSuTJN
	 5HULTMV7LFGkq5DzPI99WnKPd3A/zTYME46YhQwI5lAw3OFQ1vZOGjksEr5kMOZ48xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795882153;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=eTAFF/3usPqrntq7YOx8atdDAkdsjDcOsq/HSIAAuJ0=;
	b=LBYOBfZ3VpzO5tyBQj/COPK6aXQ++GiD5rhRNTrmNkyCkE4AFOjWDpsQPkh/md0ERR3l
	 hntcTlSgNXC5nvATQXYQYdHju2U2cJaOhpC0CJ4qT+UY4FF7FLcYP6Ct7G9tQpx0E9hXh
	 GBWAIdMdrXptDiyNL9WrS3W486XpQwJ3C3n9jj7rzqemPvMdUN63p3294ubHFSid+9VbF
	 FYnf98hy1nfYDGV5Vg2tg5M1TzkXEy6KKqjAalwhvu1kvtM25aCzkrjzm8kiEN1OE2n7R
	 8xGcVZAffNBQh042d7r9AcYn3Tlttkae+yH1nyXHEe/sJiZs83uJsLwzUyqHXwFONjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=VUlJiZfG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=FHkTM8bY;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90CEE606A31C
	for <linux-cifs@vger.kernel.org>; Sat, 28 Nov 2026 16:09:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90CEE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm3 header.b=VUlJiZfG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=FHkTM8bY
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8DD49140028B
	for <linux-cifs@vger.kernel.org>; Sat, 28 Nov 2026 11:09:11 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Sat, 28 Nov 2026 11:09:11 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm3; t=1795882151; x=
	1795968551; bh=eTAFF/3usPqrntq7YOx8atdDAkdsjDcOsq/HSIAAuJ0=; b=V
	UlJiZfGzFC8VfcKoHu7YNUJywQd+moBUov0au/fnEr9mvB2ktjBZKEvORY48Z92/
	M+GDZJsCS4qIuV4Jj88nXIScqGH6U5/EdNbHdOrNcB5ka/rN5ONICp3831cT5wtg
	Xjs+StFcES8m8rvpxxhb82kK5S4CVo7yCAjDLcknUHKYr50TA8pOuK8qEE/lO92c
	+1M8pckqaE+3R+WCbgZDckPrvbF9guMHJ5KZCrBFi/Txl0eOcqgxb+LBAsAz2pT7
	OjwtCugZbvfSIAzqMJM/twO71fiourvj3hADeH/T88ZJAu8uZEAsIFg1u6p05nsR
	C2Hemo9gkW4ygZRSYNHhg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm3; t=1795882151; x=1795968551; bh=e
	TAFF/3usPqrntq7YOx8atdDAkdsjDcOsq/HSIAAuJ0=; b=FHkTM8bYQn1oV6INm
	KlqOMwv9Z6ghT0ftoRJqGSvLAyLTx7KCg4M1bWGrs2QLm3qDxpkdXvDaUpJJ9IhY
	txCyRVT6r+xm6QrqoJZksYzJxvvnvL65B0B+e4eDbeoN0F2a9NAAiCX2c2tQT6xD
	feDY2Z4/clcxfjiK6TK2snaVGBPKkTBhI8SR12OrT30zvua48l5xehtAeJUvXs8X
	IrDuMFy1LKvLyJUNFvSKBpNWvtVV1QND0AZ6Jv/DGQjgTEkUXahxmmBRnBxSbWmk
	Zuyumz8JWjDIDghyEa2dlNQfPlloikDW9TK/PrLfZ5gWfmZvxfqiT2Lt0irzfI43
	GQoAQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795882151; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:P6Wq1MS1KoXT9UVOwhbndOu0FC1+wHmfijlb5S0+hi4IbCT
	/ixj6EPv4cwhi/tXM6DExYbFS8XN/GNi7dh3azaZ4DXR1SsmNBWeByLLeCdLDODl
	87TBE/+49daJbQyLTrG4oZr08jXgId80ZJcjFU1JXnr+rKZ9Sdyk2xYq00lD/TTv
	k8VyL/oga6ThAipa79tIXoJOTSxRz1NO0/pq1ZkEayiCugyYlZ86XTvooGT7uBb5
	ViuXI8B2RFbO0VennZDoTkCu5Y0qxju4Ug0658+L7ga6x5SKFtKoB3aAWZM8Dg87
	SKOwfytBVq0/7+BYxB2ZaPyqoU7ujBM0N4Rkifw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:0DPBXsEiLmaxCo1wH+LJZve3plwiZ5iilhmDrEcVpaA=:z32GUBfM5Nw8SWHbj4nk48JswP2IFQaV/gHCIKo3+8c=;
X-ME-Sender: <xms:pvwKa7AvxvGc-aTGrGM3twVUS-dU9BnQFlI-GGaWSZaSj2hc-OoavA>
    <xme:pvwKa5_IPd9Qs3WAk3IgXNmzpjopO5q9avD15sZMxs5GuC47Yw5vKLh1qRG2swR57
    3FK9hJ38jmMaMd8rxhy-Mu7ir-n7n0mKXkgjdT0Ay_Ad8EbBd5d6p37>
X-ME-Received: <xmr:pvwKa3C1Dkj_dmL8UTt8kb1nTShui8xZckkg8stLvhDjzUI5-RGjkVVZ6vIdFKsV>
X-ME-Proxy-Cause: dmFkZTGbj1JLfyvxptyc3q8oCdGuHYpr68nJjaqoqKDIAo5Yyd8q/LYl9bAm4BmYW0ExSZ
    DHvnUC1/QUGdVhgrCmFOxuPDovVjqpSACeB+PPfcWNj1+nPMdxdSFSx1GEmewOjcSwXsjB
    YibA+fCTxo9mHpDS/XhIWcYpv+E8EbQPLaMYqQ3Nzbr4yy70QNRo4a21i4mXXdBv6Cfc9r
    nUSSZH/rHgZRb3loRfYaeOE3Wdf+bXexQJpNR0MfF0Cy62tuyeiR4PcvYU8TEokDZyuAtR
    SfE8fu3T+mDZFgBjhciSBY450c99v88piP/VtQ6cVTApRavTs2psxf+iklfxo4YSkrgfNG
    gVYP6HCcWSp1OjId9A+utDabhqDZvAT5s1rkJN2HxVQWUNYVW8PQ5Vdb1SjhYi5DqqXMY0
    pJLrKTaADge2AdU9lCUIXMpD2MZDNc9+uyVIKtW4/9Nmir71jvRfAIiKQUd9JZU8BihB3c
    YU/Kg8fzHQho6LyNmB85fcif1IrwY7NA+mJLVR8CsxIowr9bh7oSbgXVuSdOc4SlPDKC3d
    0V/0bz3EIzy3K+RMByQ1Xla9JbSSdDSVm0C8Qf+O6qGTzDFYlE3dLCnWziWHVpkyEqDBAN
    lgZrs9cnbWczco3SSEyzsCh6OwocLJgQlMHeq8+yr3JwQtP3IxQWnVnaCmLw
X-ME-Proxy: <xmx:pvwKa-Sv-64xCC75tBFW69j6EZPl4e_ZDm_HrGVwcFVxgQ3BeDsEtA>
    <xmx:pvwKa-vakA7iaLgrvPh7bfbnfos_oiQv1Tyg6L3Hvy9UV4DJMmlaQg>
    <xmx:pvwKa63OCAEHfvrnolNpn90eBcEv6h4NzPRvPpNqGYSKQSy5rwXNBA>
    <xmx:pvwKa_VxueZ2nTJ14osshcki6hHtZIloU_OX-9_SeiZIOHvhEg2BXg>
    <xmx:p_wKa4HePikZDz22s9nrUweixqSTwVWsOdYwRKWzGDIifRtFcwWQ-7kL>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 28 Nov 2026 11:09:10 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH v2 0/2] ksmbd: decode and encode security descriptors in one place
Date: Sat, 28 Nov 2026 10:09:01 -0600
Message-ID: <20261128160901.1790415-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125133430.1177754-1-icb@fastmail.org>
References: <20261125133430.1177754-1-icb@fastmail.org>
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

On Wed, Nov 25, 2026 at 7:34 AM Ian Bridges <icb@fastmail.org> wrote:
> 2. The decoder accepts Revision 1 for an SD and for a SID, and
>    AclRevision 2 or 4 for an ACL. It refuses any other value. Today no
>    walk refuses another value, and the SD is stored and used. The
>    revision says which layout follows.

Hi Namjae,

This rule has an effect that I did not know about when I sent the
series. smbcacls sends AclRevision 3 when it builds an ACL from the
command line. With the series applied, a set with -S fails.

	$ smbcacls //server/share file -S 'ACL:S-1-1-0:ALLOWED/0x0/0x1'
	ERROR: security descriptor set failed: NT_STATUS_INVALID_PARAMETER

It worked before the series, so this is a regression for that tool.
-a and -M still work on a file that has a DACL, because they send back
the ACL that the server returned.

MS-DTYP 2.4.5 allows only revision numbers of 2 and 4 on the wire, so
from my perspective this is an issue with smbcacls. Samba's server does
not check the field. I have not tested what a Windows server does with
revision 3 in a set.

I see two ways to handle it in ksmbd.

1. Keep refusing revision 3, as the specification says, and I will
   report the bug to Samba.
2. Update ksmbd to accept revision 3 in a set and store the ACL with
   revision 2. The ACE layouts do not depend on the revision, so this
   changes no bounds check. ksmbd would still never store or return a 3.

My preference is the first, but it is a regression for that tool, so it
is your call. I will send the ksmbd patch if that's your preferred
route.

Thanks,
Ian
