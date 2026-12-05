Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796502412;
	b=0TeVOG/g7sC8T6ASmtTyejSnxGUwtSa2R3os97DCg3T06j3B3pORF+h/WECWjwsQg1ar
	 0bEQDmEysMsizdjGRZPGexInJez0Nfc9iRQa5Sl/tkYNugmVfBELx7z1emc/xFE+C7sqz
	 oMiCfPQuAZ7nA5aR5YFrGgFsKbAckunV7a4/W4fpy2JFlAR9gOAhnDFCWcEtV3wVoMtil
	 jK/Bn+NjFGcvL4Lt3kTl4ZMak4gfWc0lBH5b67geeeI/t/H0mghVu7SPu+MYPTeT0qAH0
	 7lLerqzmK7ONlAEnYiajSlCV6eI9HXz1yQZW0nnB5/wvK+i7jWIOqgXS3/ZbUvccFZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796502412;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=JTSwKzxhnVoyvk/Vteoj7DwBaI51XmwMP5c6vGmHvrE=;
	b=DXguiwU2fab4rBiaySRkYkmwJ7bLfQ85zFhmhpynawVF8Ednve8nTg9yEgky+M+IWkfY
	 IMc15mcZoUSxqsLMD1U+91h5dJ/gYa8qwEhIKqhv5oW4cvPeynjLx0ab7s9vu7gVigKwY
	 XsDxogMoUFUHiKJpjWAFBG3txhLFhZP15d3dyw9ko25pZIMzbD+1gDG4ACFS9S3Fcy1uW
	 7XMC3nv8k+3RpZhV82wE4zuPSBTscqe0uy957vJt1G1AT+htw2eh/2GtYv0agIO66qOXJ
	 qKyxbEf/1+/mla3EZz2kNtWqTKu8xPsf1PyDeYcryAZrgn0/nqlfx6xN5TDAhUxiZ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG+dMV1X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1058606A31F;
	Sat,  5 Dec 2026 20:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NG+dMV1X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 689171F00936;
	Sat,  5 Dec 2026 20:26:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796502411;
	bh=JTSwKzxhnVoyvk/Vteoj7DwBaI51XmwMP5c6vGmHvrE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=NG+dMV1XoAi7pEzyLtjagzSxHajikLxzZGz/4TtqtPhXnM9JLKsuKL9OvzBDqBON9
	 qM1gDCfl1clOjK8o6rqEQb/Ubb7dlZ5IQnKzKGtAl0zCSMX31ymok4Zr7f9XtI96ko
	 kj5v3IEPrTcLNcO2mGrN+TYBHzZL+WPaEgvt2/cns3gwXZgNn6F6Ruyoo0dDp0AuBu
	 G3XhWf1FBoQZ5VBlZtdWfIZM0YnkhGFpuN9yXhOoTZY8/fTzNrYkA/6PkbNtYwCzPw
	 VnyZRS1+CgOCL5M4j5xgwUTfaUj6poFDLW+lFAVSVEInjjmQIxkquyDVyz27IyuVcJ
	 uLrIViB+sa2bQ==
Received: by pali.im (Postfix)
	id 488D9A1B; Sat,  5 Dec 2026 21:26:48 +0100 (CET)
Date: Sat, 5 Dec 2026 21:26:48 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7.3 0/9] Various changes
Message-ID: <20261205202648.aypn4qd6voqsjueb@pali>
References: <20261026222600.17323-1-pali@kernel.org>
 <CAKYAXd84MA0R+3Xd-SPq4jWqcQR7+Wu5voHAJWKOmVzdhwkRYw@mail.gmail.com>
 <20261120133100.skp7fow2tenxbgo5@pali>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261120133100.skp7fow2tenxbgo5@pali>
User-Agent: NeoMutt/20180716

PING?

On Friday 20 November 2026 14:31:00 Pali Rohár wrote:
> Paulo, do you have any comments for patches 1-7?
> 
> On Thursday 29 October 2026 09:49:45 Namjae Jeon wrote:
> > On Tue, Oct 27, 2026 at 7:26 AM Pali Rohár <pali@kernel.org> wrote:
> > >
> > > Rebased changes on top of the v7.3.
> > > No functional change, just fixed 3 oneliners from Sashiko.
> > > Link to previous: https://lore.kernel.org/linux-cifs/20260825230622.24617-1-pali@kernel.org/
> > >
> > > Pali Rohár (9):
> > >   cifs: Remove code for querying FILE_INFO_STANDARD via
> > >     CIFSSMBQPathInfo()
> > >   cifs: Remove cifs_backup_query_path_info() and replace it by
> > >     cifs_query_path_info()
> > >   cifs: Fix validation of EAs for WSL reparse points
> > >   cifs: Validate presence of EA $LXMOD for WSL reparse points
> > >   cifs: Check if server supports EAs before trying to set it for WSL
> > >   cifs: Extend ->set_EA() callback to allow operate on reparse point
> > >   cifs: Create native Window socket file compatible also with WSL
> > >     subsystem
> > For patches 1–7:
> > 
> > Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
> > 
> > Paulo, Let me know your thoughts.
> > 
> > Thanks.
> > 
> > >   cifs: Add support for parsing WSL symlinks in version 1 format
> > >   cifs: Add support for creating WSL symlinks in version 1 format
> > >
> > >  fs/smb/client/cifsglob.h   |  10 +-
> > >  fs/smb/client/cifsproto.h  |   1 +
> > >  fs/smb/client/cifssmb.c    |  43 ++++---
> > >  fs/smb/client/fs_context.c |  11 +-
> > >  fs/smb/client/fs_context.h |   3 +-
> > >  fs/smb/client/inode.c      |  98 +-------------
> > >  fs/smb/client/link.c       |   3 +-
> > >  fs/smb/client/reparse.c    | 257 ++++++++++++++++++++++++++++++++-----
> > >  fs/smb/client/smb1ops.c    |  11 +-
> > >  fs/smb/client/smb1proto.h  |   4 +-
> > >  fs/smb/client/smb2ops.c    |   6 +-
> > >  fs/smb/client/xattr.c      |   3 +-
> > >  fs/smb/common/fscc.h       |   5 +-
> > >  13 files changed, 287 insertions(+), 168 deletions(-)
> > >
> > > --
> > > 2.20.1
> > >
