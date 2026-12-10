Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796941457;
	b=SSvO5cr+z093D4uGliyBbCCnzpt7O8S9VLMjFLD/V3N4m5Wb+lOSu+6M9y4u5Egw37u7
	 FMNLAOllrBY1N5f2SKE25yIzIxQIt8cKyjlkOD62IQ1ZYHV6erDMgyQvXMhu/RxLHsmgC
	 Oyx/mO+JXhcxIpjpCLQez6M7e0jicyAWsdIzQqasX+idM6RPf9i3EFIKJeEH2spU5Bh4c
	 eTdWLTH2Ci5giKLbzmZ+BnHNuv7/q5TWyIGQOrNM57MPXNR/+oDCpbap2L0FgBGl/OAn/
	 73YrtdZFxLlEKTgaY2rQFBkMGDarul+zNrl2Gwy5Jhr6KsfDG4nsdPWFjyOfzgIH/WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796941457;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=13H8ZTD6fvl8iUDCFbwSBRrBlPqjZp33efR/kKbTI04=;
	b=Vm/QLFMCHTnf+LiWK/OhER4wJV2QMiJlXdYsfpFxiX4UnYrPxFvoldihbDf00Yn8ZChk
	 Or2ek5b5DaKWHfPi9L06CiHq98MABg8v8sfvOw0Z1SPnMTngzn8TZG2HNDOSE/MIqg18f
	 /xZKtEHF+57aiSC+I5fttKjXhehlyxrflM5mlgfsUDX2FOAGMx5DQ21noxTejQrM9cOTi
	 0Y40Wd47a6DqLn+7blcT8BXoxllClhGH+1692Omp0GDGKWL4BtIPNGMhxfYNZVJaNCZmE
	 lBYE34GSqSXN2tcXlt/rh9GebpbohjCMPW0lSlK422n8m4bHv4KmgKYTBqzj3tZ9P0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=P4OPGcK3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Z5NFPInO;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B28606A31D
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 22:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B28606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=P4OPGcK3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Z5NFPInO
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 44E2D7A01FD
	for <linux-cifs@vger.kernel.org>; Thu, 10 Dec 2026 17:24:16 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 17:24:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796941455; x=
	1797027855; bh=13H8ZTD6fvl8iUDCFbwSBRrBlPqjZp33efR/kKbTI04=; b=P
	4OPGcK3awhFCKm0WCY9WrYHPTHwwfAMHS5U1smhhgfmj1ktHiw1L0iiVIJytt8vG
	wXybDxt5L3XXEJGKO6MpR6DTkruCQccs//qG/y+TEz0r0jo+LmzS+ZBmf47DEsvM
	iw+J8B3wSlwedBVGO50SEdoCVPjPUBVbRGIEpl1EA+bGV4VsRMWyP1OUS5bj57X8
	qVM9r1b6Lz2e7uSS7+3bqjzjrVeezgatqcFv3y6J+3b23HZtB3EAW5Zc0uw/YkN4
	fDJb2kbp09hNmjjrPtWDLpQ1yPsjkkYaCBEobXIeQnElzHHle9TGAN1HYJnx9t5C
	Zlv8WDALHSRn6wJ77BoeA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796941455; x=1797027855; bh=1
	3H8ZTD6fvl8iUDCFbwSBRrBlPqjZp33efR/kKbTI04=; b=Z5NFPInORIYBjzlJ+
	4pnSC7HO7Ze6WP2DNZ8+GIaxMyhXM0tGdxiqqZfbE5g2Sr0ClGtkRWorLEJOTT1g
	8s7DSxDaccbhPi/kwwmooNpayh/7TEJDvwCzSvuJnur9nUiLeDEFxqf5jFdjwZmr
	01XVtrk19int8b3wi8wGxjrHlhYPTx97BeCljUsGuwAKhcIDKjqQ9kTCl4E476rG
	wNUuP6LJC1TshgG9ZMEg7u0BHfx/G+iM+ui90F+f9M4+9mNmPrDLt3o3ruNxmyEW
	RIcOWJEX40lcRtS/s9e2jsXP3xmrmVIKtNDHJnTWovsGxm8Ovfk3vhjfz/YpRT4F
	Bb2Hg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796941455; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Y4TkJjECFrWny/TVu9U7CwbovE5VG9tHktWeS5qJqCpq9vk
	Wz32UCMbF0fytReJJcJo83IIUnj5xQiv86XKiod1hD57Yck3ybBgebfIP9AXnG3d
	gZgZUur6KyGRUG2ToUigpM9VNDasq5aP5AZ/haN8cjSM7aZ3HgkDuu2Dic8yzfkx
	ihdXf2azPC/9r/YT4hUWwrGEs4SPVlSA8m7tzXsx1tg3Yy0dhy1oq02Lea/eS03X
	6F6qKoURWLGlWsbYTZev2TJSeN4Drpk88May/LjQVKM0Vs3IHxBUBhY0vRst7EP2
	mR2hXb/fu23Ly2eaLkAx/wPdlif66ohgae81oSQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:m+UPzX8+TFqCnLN0DAgyZkbfYsrjlRne5A1y1m1A1O8=:BFPkMYknVr7YCWt3B5f65W+51B6KNmPmS+QxrgvWl5A=;
X-ME-Sender: <xms:jiYba3M56iYNdi0V698nnU8riiEJ7P00omXvixlKxX7OjSFMwESKzQ>
    <xme:jiYba0PMKbBs0xXsyGYQsXXiGGULx46wMP1bEatPPILXD8wrRwhchwvFRXKIgLR_x
    RiCDu99ozTQxAlPUgjzcJmyA1ZfSTKosR-hsVYHQwqaBfjaqlM5w4Y1>
X-ME-Received: <xmr:jiYba4gGWOKC8j4pPQ98pQVVDeJIxe1MG1uprhZbKyoA7KfvhUwxb9lPzWKrCH_9>
X-ME-Proxy-Cause: dmFkZTFL2LN7Q+8ypbB7GLHbErRDhMIpNTbXt+Ll/ksp2+3K0Bdcs4pWyn/G4T1If26EA2
    roq6D7tW1jAQoB5mynoSqzl0nO9Zq4QYeU5ExopHwpMBTR6AdkPfgyfAAo5MnELIWt8I2Z
    tQeuj18fLDPIDolVf58s2u4TKEziblLBCQwm8V7Rz+BDPEkJz5IgWVAkfa/bQRDbnYwNqc
    qvErCk2uGHlE8MPuuvhb/wYFvCcg2Pu79ev1oxx2wr7f8MM5jV6P4DFt5SLn00LsnHKgso
    wvCo45ZnTJZ1q39lVhmkLKZRkn/xtK31JRggRJ59gcbvbh+2B6vdhDC4xL8+Zy/HZiTlUh
    jur3p1VmB3TuPVUooD54O2LBm6DcESkNVwoewXt9MiIlTMDCffgiw9owXGdyQd8Uohr5FT
    1Aj9gilibKAl4eqlKPbM2xtaNypKEOQEMa6QKSCvYNzUpypaFtWItnlq0F5YGicVaLgm2u
    ZgKETJcdAuoWIWll7Rpeg25hXTTjqrB5ZsySWWYfXEqEK1KqPPPAoo9eJMDqMEwflOHEe3
    7JDPF0RG65s6lS/CoQVjDqcJWq5lmtp3CmtMA9+HRQemIGObCf2RcrhW4H/KlSngMpzuma
    cjISMHPwwL0VPbr+/Wwwe76mvsyb/UC/JOWZ6IbDAd6pfgTZyp7QVX6p6Dmg
X-ME-Proxy: <xmx:jiYbaxtmaPnzyyOBmbBAFbGdoUovLO3Gr-_wQ5WWjPwrvO3HZmZQrg>
    <xmx:jiYba-SPyM-nEeXMe28aQB99Fk-XzEBEUcQp1KD4XFu8KzLCCMWX_w>
    <xmx:jiYba917KVouJesUX7GzLtzDnPP-SBcZG7EyRf-aujb62A_8Udy8hQ>
    <xmx:jiYba7umiPJ07zWVSKBDJ1Jq9mIy0Hd9Cj4DoSESUSgAQ15xy1MIWg>
    <xmx:jyYba2CKWZky8kXsiDu3QygKrg3a7KdTQ2JcE0iS-KDUcUD07kysQpx0>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 17:24:13 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Shawn Shao <shawnq1@163.com>
Cc: linkinjeon@kernel.org,
	senozhatsky@chromium.org,
	tom@talpey.com,
	chenxiaosong@chenxiaosong.com,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: Re: [PATCH] ksmbd: honor DACL denials on explicit opens
Date: Thu, 10 Dec 2026 16:24:05 -0600
Message-ID: <20261210222405.2970385-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261210052926.439685-1-shawnq1@163.com>
References: <20261210052926.439685-1-shawnq1@163.com>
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

On Thu, Dec 10, 2026 at 05:29:26AM +0000, Shawn Shao wrote:
> @@ -1842,8 +1843,11 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
>  	if (strict) {
>  		access_bits &= granted;
>  	} else {
> -		access_bits |= FILE_READ_ATTRIBUTES | READ_CONTROL |
> -			WRITE_DAC | DELETE;
> +		access_bits |= smb_parent_derived_rights(conn, path, uid,
> +							 authenticated,
> +							 granted & ~access_bits);
> +		if (is_owner && !owner_rights)
> +			access_bits |= READ_CONTROL | WRITE_DAC;
>  	}

Does this make an owner's MAXIMUM_ALLOWED open fail when the POSIX ACL
entry for a group whose gid equals the owner's uid decides it?

The maximal block earlier in the function still gives the owner
FILE_READ_ATTRIBUTES and DELETE, and granted keeps them. The POSIX ACL
entry then replaces access_bits and jumps to check_access_bits. This
branch no longer adds those two rights back, so granted & ~access_bits
is not zero.

> @@ -1624,7 +1624,8 @@ int smb_check_perm_dacl(struct ksmbd_conn *conn, const struct path *path,
>  			obj_deny = true;
>
>  		if (!compare_sids(&sid_owner_rights, &ace->sid)) {
> -			owner_rights = true;
> +			if (!(ace->flags & INHERIT_ONLY_ACE))
> +				owner_rights = true;
>  			if (!is_owner)
>  				goto next_ace;
>  		}

Can an ACE that is not for OWNER RIGHTS take away the owner's implicit
rights here?

compare_sids() compares only the sub-authorities both SIDs have, so an
ACE for S-1-3-4-777 also sets owner_rights. The owner then loses the
implicit WRITE_DAC.

Thanks,
Ian
