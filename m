Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190059;
	b=JOxf/QOCALRPqa3TMsxkERmqkM6C7JZ481EnF94Jq4UB24SVGBMObUWF6NC2ApfMn6BL
	 HmSXoiCdX5xGSVRqbxN/Lq/p3EHKhrHWYaIgbnUyqsqW3covOhg7oeaV2qNH7F1QdxF10
	 P6eeOwWQWejALAeoIdgA+I6yYFVzXrQa00zGfELASXL43z/OGB4q5HGj1dP8Of3AteFh0
	 80qNvVv3ANBXCMcdG3PkVe29XM2jIDURgqvRtdxHGoYbo8VBitsJeGmY6d52i3Dn4SFgs
	 tdPqJqGkFxnqXMj0C5k/yNbl6q+qXG35Ahw6+XISXYpvLpp84bFTXWxic9zlLjAVrbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190059;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=vjzwa0d8OWsoQGlx+WPdt75Sw1WCtzc3PO+0jBj8CpA=;
	b=oBvT3GeGXBQk5xHsrYANjaSz0WFe/tjij2X7gAWkUsDr+TywbTz4p2I3ZzRPf1gLF7we
	 LaiqOYTMCDBhUxSIDwDF1m/t0GptFUhe+p1n8+oznqm1uodlapEeYTcazLQnBMaDOqehN
	 kUinfkEVMStUs0vaFTgKn+MfrOEJ6ip9qAYXLunCtnAONIGGpRvI/WTCIA/z9fMh5fA9E
	 f8IWcXresJTwku1ozrLO1LjonPHEc9O8T/NXokhCCm24Y2AkOCTcTn10rsoB31bfxngmR
	 ie6URqg0d3Q+tiqC5itJbXUBgIWuYIJKJ78WtLY1lE/K9Fm5IjreVcJFsgv0WdPeitw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxTdEysx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A6D606A31A
	for <linux-cifs@vger.kernel.org>; Fri, 25 Dec 2026 09:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZxTdEysx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CEE91F000DA;
	Fri, 25 Dec 2026 09:14:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798190059;
	bh=vjzwa0d8OWsoQGlx+WPdt75Sw1WCtzc3PO+0jBj8CpA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZxTdEysxGVXOTsK+u3CR4xsYvJ89d+O17Jziu+q4OIBXdglSgZjTbGshJXfVoNJ5W
	 rUnKpFrhp/nwHfbeQe03X3zGmZvWolBQIpdf3/1e5qsyXhwH+clY8pEoIjvIO16p6X
	 eryVxJT2Uh/K3jMNT0DKUwpOj6y11TChu1vTLzPFTthVFLM4htGMdxVnZmp/0hefHT
	 Ke0dXI70GTaOqbd+fjD7tv5rYu8Zo1EqFJkw/1poJ8GRBAJ3GA4IiQT1tbRJ6Humvk
	 0E091CrliXCkPqRVu/pU8wK+/qI1/9WTUomNEzvPaxaFhzHrK6ox6Re8x9mVtWT2DJ
	 dBjSJ+Zl6daPg==
Message-ID: <sashiko-outbox-288094@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 0/3] smb: client: fix the rights that chmod gives
 with cifsacl
Reply-To: sashiko-reviews@lists.linux.dev
To: "Showta Ishizaki" <zakinko@snowrabbit.org>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261225-cifs-chmod-v4-0-zakinko@snowrabbit.org>
References: <20261225-cifs-chmod-v4-0-zakinko@snowrabbit.org>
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
Date: Fri, 25 Dec 2026 09:14:18 +0000

Sashiko has reviewed this 3-patch series and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225-cifs-chmod=
-v4-0-zakinko@snowrabbit.org
