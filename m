Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798456063;
	b=4YodufSJM0GUdaOK8XiBRyNssoeB7AsrvTK6/tRJjuII/GRW2YbD1f0zneh/203oh/Nn
	 3KvdCmHvMwjpXLS4Tp/vnGak6+KCJ1hLvLMc9t4frlDLvPk09GIA1tcEOoLERWixoal/o
	 4UP2C7drXjEqueHBWxbeOjgGwYql4wFX+VJpq/swXsKxfdsUDkN3t6dNLHkIVYa4X/e2f
	 nkBAGeyOpphv4klkPTWmGXdUS2l3ZDFVYoOAxlZkFYgFGMHhZ19BHntgWIH5XB64+oAZ6
	 SAnyypfdPqD8uTFz+gTh7nSSdYN7ZoEVp76Uo4VMeapofF2FffJzqe3UpyACDrKMwFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798456063;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=x0AONNKIRrosxm9qtU4BUH7MfiKmrwlZJ9tCzbSLN0Y=;
	b=uw2tBKCCB+9Ht6vUPD0pi8rCEbKD1QxPWtrXXl5SPnf5u2sPK9blBihf189ijjWRLWWC
	 fgwBlUIjPLyCtpEw7H+krWMoPTT70kA0xgldwKi0REmFDukGew/vxcf9VEuYpHoo1Fuc/
	 tskYI+xfA+BhHXZsS7AxRuIVuhYKke5uy1R8b5FcgITT9knWuaBD4eS8WzhmXxlsfmT7z
	 M2OBV4Ha37OT6wMsofDYQ3+DW5M7M3CHVENDRmJJPil29sPZdRliXAs9hyJerUFp/YFwN
	 uYWrzXVBeKLb/bK7srkrxl9q876yCw/K1GPWabB/rHPXoAupfO0LFFXra2G8L/z0yeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fryhOlTP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0166E606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 11:07:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fryhOlTP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8836A1F000D9;
	Mon, 28 Dec 2026 11:07:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798456062;
	bh=x0AONNKIRrosxm9qtU4BUH7MfiKmrwlZJ9tCzbSLN0Y=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=fryhOlTPojwWYiV3PsP80WYAUX2pXnxkOINwMPbzI7oPyClzWAgdqLBGNyaNdGNDH
	 k/4BEBAm7GY+mHv/Goh2lI/ynqWb/UEVTOIBYF93+AyuE+N11g/Q+lwCAzavEaoPpT
	 m9/Ws1DOF577xiaVkCNn/aKTug0+gc3WbKqe8Zkr7fL1evCTudPXpNfy5Lj+fzPVm1
	 HJP+m/sXNiKeDXNYiJFnE2UqcEucYqI4JFRDT6n51kvXIgWAtUw4U1aNo/WXwCRWLv
	 GkrD5UkgvWwe8lf2pjN6dZn9yrBUzvd9hEq0sYAOZMatwiu9ukvkgq4wFHLk47oDpF
	 ZxdEMdEs/f89A==
Message-ID: <sashiko-outbox-290273@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ksmbd: do not queue the reply of a failed tree connect
 twice
Reply-To: sashiko-reviews@lists.linux.dev
To: "Michail Andreas Michalopoulos" <mike.michalo@gmail.com>
Cc: linux-cifs@vger.kernel.org
In-Reply-To: <20261227233530.85880-1-mike.michalo@gmail.com>
References: <20261227233530.85880-1-mike.michalo@gmail.com>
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
Date: Mon, 28 Dec 2026 11:07:42 +0000

> smb2_tree_connect() adds a tree connect response to the iov of the work
> even if it is going to fail. smb2_set_err_rsp() then adds the same buffer
> once more as an error response, so the reply that is sent has two copies
> of the SMB2 header.
>=20
> Encryption works in place on the buffers of the iov. This one is encrypted
> twice, and the client cannot decrypt the reply. If the reply is signed, t=
he
> signature covers both copies, and the client cannot verify it. For a share
> that does not exist, smbclient reports NT_STATUS_DECRYPTION_FAILED or
> NT_STATUS_ACCESS_DENIED instead of NT_STATUS_BAD_NETWORK_NAME.
>=20
> Add the tree connect response only if the tree connect succeeds.
>=20
> Fixes: e2b76ab8b5c9 ("ksmbd: add support for read compound")
> Cc: stable@vger.kernel.org
> Signed-off-by: Michail Andreas Michalopoulos <mike.michalo@gmail.com>

Sashiko has reviewed this patch and found no issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227233530.8588=
0-1-mike.michalo@gmail.com?part=3D1
