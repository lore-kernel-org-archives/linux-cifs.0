Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798162853;
	b=sFSzr1ewS3kop/FD/TWB39jskLlPfemkXwf8wGmRVToU3qjNT5+b+QmjCyG72DOLVaRE
	 O46HqBXin9dJwPeFm2bW+etgZKfVB2d4SNnSk2iHkYgD3mMNgJj3VIP2fEL3YDpUTDvzP
	 dZR0PtVQ5NMtDi3lDZfjbX01VWm8uov4yoF9hE9YyjcfaZ6E0jn06Nz5HcN+5fqe8xAZL
	 NrQw8Qc5vE27K7vNgTV5WU1ytNfqvuyblstaxQwOqmgHl/WLj8UBGeKO7TBkHOJlWgMso
	 L+UBwQIuDVH/fzGY/I6e8Aw+5N42ZBsdSidCwGp8uYtlks1PbRUVKJskfGI+azeFrQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798162853;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Wa4gOnDnfC6FxD5MeFGo90AjxPccEjPh+SoQtvVNJyI=;
	b=OBhh34lR+eSOgfTbU6YKkUnMJPT1er3pRVjteww1Qy8a84FnjXUzrHTkYoVOJvyCB7tm
	 xFBkzIBKzHHYsSqgFhalF2QyH0cMWyCMGE8kpAbyKrKPf+aNbu7BBdhANUl3/cqi+lden
	 VRUOMrbfAvyY9d681JBobh6m5Y+5M3H3MbL+Hs2o3uRuoR19AIm1kHd5ASj/XNpC/SVS+
	 8hylshbRnVsmzYqn4EE5GFD9E5BY1MFeg36zv+EOZYQU9mTSNOFMYTINWkFPqe9TxPLnB
	 kmUa9EcUS4N/1XMcRjRf5nXkmN/uIFCLl6zjLIw9HRQ9NwgngtlWVglpheti44/oqnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="SI1/XvYl";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40DFF606A321
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 01:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SI1/XvYl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C942F1F000DB;
	Fri, 25 Dec 2026 01:40:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798162852;
	bh=Wa4gOnDnfC6FxD5MeFGo90AjxPccEjPh+SoQtvVNJyI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SI1/XvYlmRbeXRqllM0VBMrGge2ILf8H/T7uFmIqEZdzTVvGIJEGg1wQmDh9Fi75+
	 7eKILgGW6nDZAXgEklPi98QdsnvM8ByDC6TGb2eyQRkdwfLHvEtQIS+08lNC3RkXhQ
	 SqkW/Rp3QUOFXRXBrudBnRN9YRRGbQjFzTsn2UpAYAq0RjMxefnF1YNT4g+EDtB5Tf
	 dqWQYb7pUVXcHS8PgNPbkWwBt3ZoWTHZhMFNtSrf6nZ09HCbLkUXfKWBAFRyeW1Ogg
	 CDn1Bj0jb1/9/sVH4OgZJWR/wSWI4XQRuiAww4fd35iHGsM8IC0zrvg2oRHS1TFUJh
	 +vzbLJRFBsALw==
Message-ID: <sashiko-outbox-287825@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 0/3] smb: client: fix the rights that chmod gives
 with cifsacl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225-cifs-chmod-v3-0-zakinko@snowrabbit.org>
References: <20261225-cifs-chmod-v3-0-zakinko@snowrabbit.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 25 Dec 2026 01:40:52 +0000

Sashiko has finished reviewing this 3-patch series:

- Patches 1 and 3: no issues found.
- Patch 2 ("smb: client: give FILE_DELETE_CHILD only to those wh..."): 1
  potential issue (1 Medium)

A detailed review has been sent as a separate reply to patch 2.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cifs-chmod=
-v3-0-zakinko@snowrabbit.org
