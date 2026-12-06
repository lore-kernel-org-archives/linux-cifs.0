Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796599688;
	b=FA7wdrUxguDvqc51Jjj7yn9Fgd9T8iWkAiyL5bmVymkTaZICobkQk5KJPWFdFRwhKrPa
	 Crwj7hoR1Hizo7vC5h1V0KYKSLtm9fYO61tT5/AL4OclCP9JiXvet6VNExpnu3/R5ulvI
	 jeg/ozdV36HjZAFgpzRE4WqHMEbcnzo+wxfQ9MYK35C3uHB+b6PIlUb7hbXMiURbyvi1L
	 eapWzB8NmuHQPyIr74evVcq4YNz/PP9mdGB+l5PWbhmhYbe2EygwenhyjfTp+6dF5BbiU
	 4GK5979S6HAFglH97jBBJJ+H9Llt1dhj3jhh5VhPr2WsS6Y1kxbQZYH6IXDqsot/0Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796599688;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=7/mJhvoPzM6Dr3WDgYDF1HTSc4WnI1xh9+tw/OZO3hQ=;
	b=ytdrKBIJcaapG1W1+WX2S3Y4E5cRGbsjF0OOWfQvkTQY0kiMe1V3H/BtGe3h6UES5Aom
	 32gR1CpwkJhimhKOArF0i7LjluHrAiBr9Q7blOKCmRkbrVA3SNuDubd3cPSlWoQFCid+v
	 51DnewmTyI/vfW/Y0/Ij5WUv9NBoNFzD3gF2H5Kia15tO9MXJqSfSyV55KJ5IRFprz57m
	 pEMAOAeyT7qYFxbubINvC7tWRIjIkJUB7GJehd/vXEfRllQ8LeqvhaMkNVP9zmVQnsrYL
	 IRCfjOl/4rD3jSAvx/zFm5ijHEndOw4OfXupWC0DwYliw3IsYnqemet/JQkhzL3HZVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=KFj7FPEl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TgcXc60V;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 603F7606A31F
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 23:28:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 603F7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=KFj7FPEl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=TgcXc60V
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 915117A0146
	for <linux-cifs@vger.kernel.org>; Sun,  6 Dec 2026 18:28:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 18:28:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796599686; x=
	1796686086; bh=7/mJhvoPzM6Dr3WDgYDF1HTSc4WnI1xh9+tw/OZO3hQ=; b=K
	Fj7FPElccRUO5JF3MHp3s2Uu9uNsjOz6fQKbZduPG8mqgd+4rNTwVZ5C3WzsQEi9
	KneKIl/wBpO7GRqRVbp/aTC6jo+aRj7UeTYnvOSVrCAfuoNESPtbEsV1qUsxxnbv
	iXKa8T8+eyIar7z8Ho7ehvRQl4Fh0CdVKfukL1OxGoMGy70rqBYosjQqbgQl+0eM
	YnxPZDYJHX9+yTJKh5PsexYHbvHZBnj7+dYTSWCqPtcJq1mY8M2DAkr4aBG0UUDV
	F50IMlo+i/DYzpjxtEoTMcBs0roKF3l2miZWGDHWiwHpq098fq7/tiUeFezbykws
	fyjhtfnI8G3L9d/Co9ldw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796599686; x=1796686086; bh=7
	/mJhvoPzM6Dr3WDgYDF1HTSc4WnI1xh9+tw/OZO3hQ=; b=TgcXc60V8hYuJrNBe
	o9QGJ+irXI0UIETfHUf+DkqAzK2YxQTv3HM77pbKvULYoLacfLk1anLnW7iKq+r0
	0RIW2jYLH6Ub9KZAVHJJc1nESCBUk32UMApnl53Zrafg09Ynwt9SEpjmES8GIGv0
	G3CziAW0Nf5+AcWdTWtBbn8VAOWQBMZAIVD+FIZG3EDOQ1tYJZwAqPhv0uYew997
	ylHc5gE8QVaMCgrnm0DNkl39XWwwZCqUPxqji2ipjhSIeb5bM4jCZ9imc8GeIviy
	EI2eM7RxJwDfARXmM97WMN3Q4AcCIs3Kk1AQMNsVfRcnQgpG88K97OrEPftfNfj7
	pklPA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796599686; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:JGCbYSEL93fTG5vHUsWNnLtao7LIMhGELmbUQLekc3FWiEk
	7CSkWS0E3RR8TloJ0IQLd58AmIyXxdQLvSC2CsYXT3Abm1NIUp6V3wWUMNL6kky0
	99FPQPEp277AQZDod4u7xOpUxDL9riSZdi3PURMwCPiQBuV09Bk8urPRZCcPRd06
	sdo1kpEBoWnp5te0H/Mmm3MJtTJUvJcXhI8uprlDUL9mlHqAg5XLVvpy0VMyLHr2
	Ey9p6C/vrPxY1pBV4vWsuaVbA3d5lSme6Rcnr6Uviz4/PTQ9NLhsqTP0lV8sX9GO
	Fv4sOX1I9DZEXr0Euy5qBTaBmAOqkYmkiESa9ag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Hr63l1ZC92qEXWFRpXUOemrEIecho3ulpE+GOopWfHo=:BgPTErC02+HWlmgMk6VLc9LKbBDHouOK4kWX5g2stE8=;
X-ME-Sender: <xms:hu8Va3rpV2A3EQDD_K-6CU3oD4MK2vm8pIY0PknyckjC63vZ-LB6Mw>
    <xme:hu8Va7oik34UuWODy8VtwUr8xYlngs0FSF7wqcxpeCjFPZ8MwCdBZI1owjZYjBAW8
    1BGUDjv1GkJp6Ucy4SKu266WElqISMLzcnMjo724hkkc-p0SoQ72Q>
X-ME-Received: <xmr:hu8Va61zj42NUtQds83Mypx8nurYHCBrCno4jIwN38hUM6DSGCHiMAG7uAWd7udJ>
X-ME-Proxy-Cause: dmFkZTF78IWubXXtWpwmcM0O8gukovEEt+3/wZnKuFoQ1+I9H+1gtlgGPBlqaHnlOME0ij
    8ENIhvNHNGbM2ntkdeKDoQMpTTVM1NSzW11ciIiqRkrY5ztYtN5rVxSjn9sq57aJVrrwPh
    UZHKTwaT2hazs5zwuO/AEZNRiZois+tJh/SaxxU5zekkahlHo4wp4U4IPnzmjPJzCr4aQ6
    VFHNfOi1q2cc9Lsq2+EvU1rSIDKBcnw8lEMRMnOvLDVBw6Vh+wrftOlSUq74FhPWEZGG/t
    /7zsh64JXRLnxkz+GnUYF77nknt478Jq0ZD6CHOS6Klt3zZru7W1AiD0VJXLgkwPqxFjql
    RKy6FsEQprgg3WGj3URy3E32qVhJO8NRRc3F6zeBim784j3O8CoJLAtZo+4VQlRm4OVs2S
    3Obd7nMy6GgXUf7fsYTzHMvYj+i6VuWtnrxjHXVxPJ9jHmUdjUE0T0yZskVX0ShtU7qqk6
    D8ytO2s0bBM87I51/M41XmHUpCqemoNO332utFYml2nFm28ncxSHLQtTYnridUWKaQJXsE
    WjZvzCugMxUvchT/5HKiYpId+DzRMxoRnS+38ZvpjT+1LbPxJbIErV8XKgER43NqJb0OLG
    x9JE9kBaTk4uve0cRXcxZHpSY5V6UA4aSiTFH7hx7gG4SXa3IKhR8r2yAz6w
X-ME-Proxy: <xmx:hu8Va5GsNbLjHPFBZVZQqXv9nG4G-xndvfy8MVXC6TjDGWD14x_-Ig>
    <xmx:hu8Va1EQVHDD9pwo2mgLq5e95h2q_WsjZge8peEhWYicGjCQV119OA>
    <xmx:hu8Va86Y09XoH9fra1kcnQ55O0tdfFUqpXtipZy6uYe7rLa-yJ2u-g>
    <xmx:hu8Va6z4Zi-h5SnRzorscTf0YFsdqV7hS2L5Xhc5HTnp_hLazgXmcw>
    <xmx:hu8Va4OtRy-MgnMQ4N1iROkthXbObNUz5BekDj-mz9Zso-vcoNJNKrQ1>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:28:05 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sergey Senozhatsky <senozhatsky@chromium.org>,
	Tom Talpey <tom@talpey.com>,
	ChenXiaoSong <chenxiaosong@chenxiaosong.com>,
	Gael Blivet <gael.blivet@gmail.com>,
	linux-cifs@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>,
	stable@vger.kernel.org
Subject: [PATCH v3 3/4] ksmbd: create a named stream only if it is still missing
Date: Sun,  6 Dec 2026 17:27:49 -0600
Message-ID: <20261206232750.2157914-4-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261206232750.2157914-1-icb@fastmail.org>
References: <20261206232750.2157914-1-icb@fastmail.org>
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

An open that may create a named stream looks up the xattr of the stream
and writes the xattr when it is missing. The write does not check that
the xattr is still missing. It sets an empty value, and it replaces an
xattr that another open created since the lookup.

So when two opens create the same stream at once, the second empties
the stream of the first, even after data was written to it. Both opens
are also handled as the open that created the stream, and both get the
write access that a new stream implies. The AFP_AfpInfo stream that an
open synthesizes on a Time Machine share can be reset in the same way.

Write the xattr with XATTR_CREATE. If the xattr exists by then,
continue as an open of an existing stream. An open that must create the
stream then fails with STATUS_OBJECT_NAME_COLLISION, as it does when
the lookup finds the stream.

Fixes: e2f34481b24d ("cifsd: add server-side procedures for SMB3")
Fixes: eaff8e924f60 ("ksmbd: synthesize empty AFP_AfpInfo xattr on first probe")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Bridges <icb@fastmail.org>
---
v3: New patch.

 fs/smb/server/smb2pdu.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
index 73d65b98e389..7e7a5f5d9b81 100644
--- a/fs/smb/server/smb2pdu.c
+++ b/fs/smb/server/smb2pdu.c
@@ -3774,7 +3774,11 @@ static noinline int smb2_set_stream_name_xattr(const struct path *path,
 			};
 			rc = ksmbd_vfs_setxattr(idmap, path, xattr_stream_name,
 						(void *)afpinfo_empty,
-						sizeof(afpinfo_empty), 0, true);
+						sizeof(afpinfo_empty),
+						XATTR_CREATE, true);
+			/* Created since the lookup, with this name */
+			if (rc == -EEXIST)
+				return 0;
 			return rc < 0 ? rc : 0;
 		}
 		ksmbd_debug(SMB, "XATTR stream name lookup failed: %d\n", rc);
@@ -3788,7 +3792,11 @@ static noinline int smb2_set_stream_name_xattr(const struct path *path,
 	if (!test_tree_conn_flag(fp->tcon, KSMBD_TREE_CONN_FLAG_WRITABLE))
 		return -EACCES;
 
-	rc = ksmbd_vfs_setxattr(idmap, path, xattr_stream_name, NULL, 0, 0, true);
+	rc = ksmbd_vfs_setxattr(idmap, path, xattr_stream_name, NULL, 0,
+				XATTR_CREATE, true);
+	/* Created since the lookup, with this name */
+	if (rc == -EEXIST)
+		return fp->cdoption == FILE_CREATE_LE ? -EEXIST : 0;
 	if (rc < 0) {
 		pr_err("Failed to store XATTR stream name :%d\n", rc);
 		/* smb2_open() reports -EPERM as a sharing violation */
-- 
2.47.3

