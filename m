Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798501635;
	b=VfmUgBX7wV8jOjLr+ajdU/OGDXzy5wPYiZzgqfkGYh6At1D2Wr0ccHWb+nNFRiTDLsTv
	 IU4UpOWKZa4y4pTUjEPCVNZv8/H5ORIr+UDksfZ4y/fONdLkfxnIym7iNtHAPAMs3CfKZ
	 YS6HZL2uSUiQJJA/lrKOKR6pmtwXatnFlpHrD9u3bSJpAHahHyRWLSDg1AE5XxTwj869e
	 B0zUspn5CZK/DA11m47FztVWp6wuYLI5GoBJkFhUpC7TzXuzmAuPBaZjfUyQBdu/s6MQO
	 S1jZCHtXGFuTN8Vq2v7/Flyw6Q6Erkts10UVwwVfl3Y50IgojQEc7EcteMP8al90sDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798501635;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=chS02hNfIYeVh7akmcokKWUgSiSMIt637gEWdG/cUW8=;
	b=mKAnXHuopATKRUEtGTEJdvCMs5wcKQ2BHuYth9x15BtL53q6uYTFvI92F0eJoXl8AnKG
	 de/WrXWRVo0OO+2LvfhRWfbncgXqtbNkPyp+3/wfRPaiEWwQY+T03CYYZO5+zbnFnSBHR
	 6Gj/drTMqkLMC2qlcGVoEOR++IDbXGUR4diu019p/orVjxybNITVAiuUOWlzXAPGF7vxm
	 XWtMKoaJ9fp13POG/Z16b78JrXW9+AYgpFHutsd/d9ovu7/DwDsrvldXmxN9z6lm9ka4l
	 64h52USkeuz8kBi9o54J8vhQV5EmbcHf4/gIMktl/7ixCHiJJlyphT8zzADGM/dP87Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.org;
	spf=pass smtp.mailfrom=fastmail.org;
	dkim=pass header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=VAzr0ahN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Z0qJm9Jy;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45094606A31F
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 23:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45094606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.org header.i=@fastmail.org header.a=rsa-sha256 header.s=fm1 header.b=VAzr0ahN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Z0qJm9Jy
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8D1B87A015B
	for <linux-cifs@vger.kernel.org>; Mon, 28 Dec 2026 18:47:14 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Mon, 28 Dec 2026 18:47:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.org; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1798501633; x=1798588033; bh=chS02hNfIYeVh7akmcokK
	WUgSiSMIt637gEWdG/cUW8=; b=VAzr0ahNnv+wuNAjy/ETzxwqDMMt1vI+86ujb
	UAtpExfgIjh9wFIkd8f93OQNdA6xxYWltQPk5tZJ34r5RoL5HdMs/ea6F9owV4t8
	gTsAw6qfjbCl0tCmIUrcMIIl7dplCc+tFY+7NE47tkBL37ofPEPs1wnwvggMxmGd
	LJgzLEkG7ArFuNKlVavIiLUXgwc7NbPzF2yCE3O3ybV0v3KpWLRXMfmtcc+RwC5M
	Uh9tK+75Hodgjeg64n1r+Wfocgz6ZxsYdI5r6lH7AOj9TkxKcwjUuIsoSp68NjwS
	UV4JweeEC+XAQ+VYdoynkb8lQNHCv3mXmXjyPGIT1Dwdg0e1A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798501633; x=1798588033; bh=chS02hNfIYeVh7akmcokKWUgSiSMIt637gE
	WdG/cUW8=; b=Z0qJm9Jyj6z/VDCwRro+XN9A8RWewnkFIrFy3rZHHkRdHqxOPMp
	eP9JTpBz8MC0+NWp2k/l1VmEoMQfD3bPARF4ALN80yvrbe1O00Ufm6xr3DlU4Bcr
	kkvlMkx0oSPMM3QOYOb7ZN/vxPlyaRr2XzYVAl2AbwpIZsfCEkvpeFtauLK69oxz
	VHZk8URqvaq12TnezspdA8jZPduXH3/lKr4x5o+GH/eyCJuaS8bJElg/T+tYzj3S
	/o7JVWI/i/X2i8h+jqF61D/cp4vOQQcQaTjwXTjWyW9ZVVrAK2k976OXjg+WvVTj
	G2dnv8FkDX1J5yn5m6E8KretKx7TLLpXvPw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798501633; d=fastmail.org;
	mf=PGljYkBmYXN0bWFpbC5vcmc+;
	rt=PGxpbnV4LWNpZnNAdmdlci5rZXJuZWwub3JnPg==;
	s=fm1:rsa-sha256:Z1BxQ+k6gDKWRmLsOh3ohMTWtsiYC2rWvAwZstgGNxs+J/Z
	26Lx6giugVJr6E+F7V18PC1ErLgjjihg9QUYohp2WIAtkrkPRM5z3toFyw9nlASv
	+oL2rwGNvqHMcPt/9fVAWJcghVJIk9y7t9ibhV2MxKyQNhxwBgB367EI/dWhLdMH
	Fijou/5TtEyHnRJ8qlDRTgIKHep8vVYt2wwu9TzIvZUGGc+hWClq1ZOx6xxhIWcn
	jAW3bFDbhqE3Ltx0x8mdCpqzyEZidN2jquSP7+R90llr5sYzRAra2Rs3pYzcJZ/1
	oN7rQtbcF2J8BzGaVpUmSLvk4gQqPtUQyDGmVGA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:MrqVi/Wqu98Q+icRQt5OPSBfTUJmhZ0L7ktOvDvhCQw=:nkO6NHW9oZ++Jul308RQScCc1ghGd4zYIwBxIhX6/jk=;
X-ME-Sender: <xms:AfUyayP1wCS2ErZm8c5ZLmv-Dt1PIgnSt-Juz7xCphgCeS7JBMJziw>
    <xme:AfUya9i4ddC6URY_MZWgOg9i8SbPNlULgNy34YEn1tI38p_h_4Bz5CUdc08ar6W_A
    N-5n3kh5qiLhkpKt9zu_shPBqv2vlaFYsP7HDTWCZct5G30VayzlhPYsw>
X-ME-Received: <xmr:AfUya9v897AoSUUOd8B936MsbCYZLhUEaILjtp660H-jWsbdEqRiqKdhQgDzOzY4>
X-ME-Proxy-Cause: dmFkZTFYZzWwNR4tiwfrmOiuDsAqZEfC+2/u7JWm9nyyMGTLrm3wXDHeEvjvMRHhi2ZYrz
    fzk6gGwmItJpCDx6hs/07aw+twTsF2S7qg/GzCPldRCQ9ZhoY3ReozFhr6kz4V1PHyqfbt
    ejDe4Z3GPbJr4r+zqUjeRQ704/s2hqdim0/DqZlFPpavXTdFxi4CQsN/j1rcYwWMlLeVfz
    ubMTP4LbbVfG/A8AS9iXmpPjdIp6idhvERO7YsFCITtzKP2wQkQ7d/6/7Mbyn+m2/cinTD
    Q+p/PMMxph3PHQgj134yQybS9Ko9C71nq70MFkcOtu+WMrgYECPR2DxECVoZ61ilE9Cddq
    BTIcIDy4fYWYRyPMxU/ck2gcavBoyoTymjrvQ5iWuxOqgcl7vjm8oRR7lbS1160UHXAi40
    EM0Fuy1t0HvJ4Evfcgm0I3XxX3a6srWloc1p7XN7TEJ9T0Yk6OAtX5nyTic6vgRdFJ7k57
    rSDgCi+aGwsrZ5KaCX1HyZ7zbl6I+Xvr4UQgHDKocJsJ8xK9ncDJuYlgmF9+JdQujef9jx
    HBsowGfyKrf0S4FFD3o9NXtL8b4QgUPzzwySDVXvWCaS7GhX92JNC+XiYOL8Pl8GXXix6z
    B5aHsEY9OqtnvFbEpOKhrGCi8fcLtWkCXN1ojDfy7yRlm6ncEYJdztpNN1Iw
X-ME-Proxy: <xmx:AfUya5hsHFv4927VFtzh1bbZrgPcKSxHQlhthB0gXcAoelivCX4odQ>
    <xmx:AfUya7ak6JwcZU2szPHeokhUXx_PbuECzq6gytccXmdCbH3JKqbBiQ>
    <xmx:AfUyawYd1FfzqE7IstwIYGG4qroZPgikEHGFOpx4fa7BQvWbsWCBeQ>
    <xmx:AfUya4worICi2uT46M9XdrcrNAsuSq6epY9EoWye7U6FIjzBD8DiCA>
    <xmx:AfUyaxwupbkaIlB_C0OMmNjURmG0jBBSxa8IO9INdXTzFi8De7ZTkzYG>
Feedback-ID: ib53e4b78:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 18:47:12 -0500 (EST)
From: Ian Bridges <icb@fastmail.org>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Stefan Metzmacher <metze@samba.org>,
	Paulo Alcantara <pc@manguebit.org>,
	Tom Talpey <tom@talpey.com>,
	linux-cifs@vger.kernel.org,
	samba-technical@lists.samba.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Ian Bridges <icb@fastmail.org>
Subject: [PATCH 0/3] smb: smbdirect: fix the error paths after ib_post_send()
Date: Mon, 28 Dec 2026 17:47:04 -0600
Message-ID: <20261228234707.4104440-1-icb@fastmail.org>
X-Mailer: git-send-email 2.47.3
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

This series fixes what happens after ib_post_send() fails. Namjae asked
for it in the review of the send queue sizing patch [1].

Patch 1 stops ksmbd from posting RDMA READs that siw can't start, as the
client accepts none. These led to an error for work requests that were
queued.

Patch 2 waits for the device before the memory of a chain is freed, as
ib_post_send() can fail after it queued a part of it. It also refuses
RDMA transfers without data, which older kernels can request.

Patch 3 fixes a small race in the negotiation of the client that turned
up in the same code.

Two cases stay as they are. siw can also return an error for queued work
requests if no CPU is left for its TX thread. And ocrdma refuses the work
request that ib_drain_sq() posts, so nothing is drained there.

This series was developed with LLM assistance.

It was tested on ksmbd-for-next at 07903b99249a with KASAN, with ksmbd
and cifs.ko in one VM. Errors were forced with test changes in rxe and
siw, at the first work request and in the middle of a chain. The
connection is closed then and the client reconnects. Without the series
KASAN reports use-after-frees in the middle of a chain, and with siw for
a client that accepts no RDMA READs. With it there are none. Writes over
RDMA still work with siw for a client that uses MPA v1 and sends no
depth, and with rxe for a client that sends a depth of 0. A transfer
without data was tested on v7.2 with the new helper. The race of patch 3
was shown with an added delay and two VMs. Parallel reads and writes
without errors work with rxe and siw.

Nothing was tested on RDMA hardware.

[1] https://lore.kernel.org/linux-cifs/CAKYAXd_iVKD4nrV=ky6=TAsE4YzL3quG8D3KjkwukO0Vxe=xaA@mail.gmail.com/

Ian Bridges (3):
  smb: smbdirect: don't post RDMA READs that siw can't start
  smb: smbdirect: drain the send queue if ib_post_send() fails
  smb: smbdirect: arm the negotiate timer before the receive is posted

 fs/smb/smbdirect/accept.c     | 14 +++++++
 fs/smb/smbdirect/connect.c    | 20 +++++----
 fs/smb/smbdirect/connection.c | 79 ++++++++++++++++++++++++++++++++---
 fs/smb/smbdirect/internal.h   |  3 ++
 fs/smb/smbdirect/mr.c         | 12 +++---
 fs/smb/smbdirect/rw.c         | 23 +++++++++-
 fs/smb/smbdirect/socket.c     | 19 ++++++---
 include/linux/smbdirect.h     |  2 +-
 8 files changed, 145 insertions(+), 27 deletions(-)


base-commit: 07903b99249a80f02d4d1c1dbe410569e1ee6d5a
-- 
2.47.3

