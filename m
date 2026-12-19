Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662903;
	b=DMD34Amx8zzbNNe6ciommKKdM+Yu76s0zq7b84NpN3aVBY9EKN45fLzUQN7kwDLvThgU
	 4oSiPkkvTHMiUcOQIlH0wGJlIc03gatbaHWW1FGZfuOXDKjMTBh4dBd68J1w47czv+H73
	 2sJL1+dyWQXNCGd/fzusYMtHMQwrKuiUr+jsOUyPilKT13R9MRI8uLj7ryrSVmBfhcHj7
	 k8q4Y6HDYFuYpdQ+jZ5iTBSovX5IDEI6GV+gL8DnD1CJPG0GYOWrS+MTH6motExO94qxU
	 doKDGn9ukcMJL3DRD1/5it5Z6BBGg03dEUOe2G6Ms+j1JSCoGvEbRoRdhUDyUe/A90A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662903;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DndEiODPmzxrM1kCNqRg0JS+IN6A/+0Sqoz+0uN4Umk=;
	b=KlaS8oA9UypyeDzTQ+PQmCLUCRblYQYXdRMYi3WYmS1P3qoC8yOQanCnx7I1dRvS1ngN
	 JdJ3DM0GNwuqQgWwXmiaP+RMR3KX1s4PlwRfc1Wx+yZUygyMmSmYO2Jqx8cok+3/QgZjB
	 eEuqk48diONVDfSToBXwSKAZWguhadITHe5Kdf5SynTnXmQjBHM/nGG2KQOmxfbzYvzno
	 HN2S9RtPORZBR9BtMzXEe919y3qNeCMtxATPPFdmtlIv33sXHeedpLxkgbov1f/nk3cJ0
	 7wayPrmEYvwNjvN342r4EEaPiC/9v12ca6MRh2RUa0gxKO3xGFXuZDd9WrKgRushL+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBJFvj13;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 234FB606A32D
	for <linux-cifs@vger.kernel.org>; Sat, 19 Dec 2026 06:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBJFvj13
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AE511F000D9;
	Sat, 19 Dec 2026 06:48:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797662902;
	bh=DndEiODPmzxrM1kCNqRg0JS+IN6A/+0Sqoz+0uN4Umk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XBJFvj13VDLhQ7Bl1hta8C+6YeCDL1AXeF62hPhYoksAiYuGkSPI+TaarqhOHLZmb
	 MxdY9abyWfxWnMw0anzaM1dvbXR12o+DEZ5HFDUSIKr/K8yx2v8PTffSypAy3X9bv7
	 US4RNd2F/OnA1pk1tAqtYssOsaOoz9lsFGT4GvoRLTZnc++AiTOEl96fJcMreoaaNs
	 vcH/4KWP/wmtN0C/Ai6QG/OKQmQ49iYLsUHEU5pXvhpE/d69uxn2y7CWdg6nXzgNIs
	 fgdu2gNfMJ8UQP3LMg67MA/6H7zgBR1fCMKUFmxbVWtzcSqDGqZd5UdRVLydBuqCes
	 NCgDqpl6ZNGzA==
Message-ID: <sashiko-outbox-279144@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 15/17] smb/server: use small error replies for
 unsupported FSCTLs
Reply-To: sashiko-reviews@lists.linux.dev
To: ChenXiaoSong <chenxiaosong@chenxiaosong.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261219063408.660226-16-chenxiaosong@chenxiaosong.com>
References: <20261219063408.660226-1-chenxiaosong@chenxiaosong.com>
 <20261219063408.660226-16-chenxiaosong@chenxiaosong.com>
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
Date: Sat, 19 Dec 2026 06:48:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] smb/server: incomplete unsupported FSCTL allowlist in
  smb2_ioctl_rsp_bound()
--

commit 37db901daf1838e433955dc7595b891177b2069f
Author: ChenXiaoSong <chenxiaosong@kylinos.cn>

smb/server: use small error replies for unsupported FSCTLs

This commit adds six unsupported FSCTL codes to smb2_ioctl_rsp_bound() so
that ksmbd allocates a small response buffer for their error replies
instead of falling back to the large response buffer.

> diff --git a/fs/smb/server/smb2pdu.c b/fs/smb/server/smb2pdu.c
> index 0de7b5ff156ba..303f2f27f34bf 100644
> --- a/fs/smb/server/smb2pdu.c
> +++ b/fs/smb/server/smb2pdu.c
> @@ -1010,6 +1010,14 @@ static size_t smb2_ioctl_rsp_bound(const struct sm=
b_version_values *vals,
>  	size_t hdr_len =3D offsetof(struct smb2_ioctl_rsp, Buffer);
> =20
>  	switch (le32_to_cpu(req->CtlCode)) {
> +	case FSCTL_DFS_GET_REFERRALS:
> +	case FSCTL_DFS_GET_REFERRALS_EX:
> +	case FSCTL_PIPE_WAIT:
> +	case FSCTL_LMR_REQUEST_RESILIENCY:
> +	case FSCTL_SET_INTEGRITY_INFORMATION:
> +	case FSCTL_SET_REPARSE_POINT:
> +		/* These requests currently return only an SMB2 error. */
> +		return hdr_len;
>  	case FSCTL_GET_COMPRESSION:
>  	case FSCTL_SET_COMPRESSION:
>  	case FSCTL_CREATE_OR_GET_OBJECT_ID:

[Severity: Low]
Can default: in smb2_ioctl_rsp_bound() return hdr_len directly instead of
listing these six codes individually?

All 16 FSCTLs implemented in smb2_ioctl() are already listed in
smb2_ioctl_rsp_bound(), and every other CtlCode only emits an SMB2 error
via smb2_set_err_rsp().  Leaving default: at 0 means other unsupported
FSCTLs, such as FSCTL_DELETE_REPARSE_POINT, still allocate a 4 MiB buffer.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261219063408.6602=
26-1-chenxiaosong@chenxiaosong.com?part=3D15
