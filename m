Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798031624;
	b=m8pA502P+IOBtdQUSQ9PYcFUMrgQxeujgPIgh/7UDavlDPSDDMrJHIVPWUl1/ktsgLYs
	 xNorkE+mMGYtC+nz/pUFJmy5TO9S4Nw+XpYsnAt6c7j8wnzR2MFF5qZBEtXdZyg31qAw5
	 74Jq5zMSwIUrfzl5tYy/2Thsuk8I5RJ2DdOmu6lEXFP3tcqq7vhwtS5bIxQOBK1P80J58
	 YYaqr/+WnvH1gzYXB8avSYcntIYKNxCe615XD6evm+OmNqC/xLB30C0vP8rwQj4c3ywdt
	 goGBrdDyiYW/YcB3oowJROQXoBKFueTxCEZiszGEBAGtHZ2ftnNqDjh7w78Oa0PPHgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798031624;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:User-Agent;
	bh=6DDrZOqk0P/f78lWJi+J400a9uFG+gCOx0d+pzweOPI=;
	b=PVxqNWsB4zbPV99K6U8rS/eN0bEYh15Zf3mjKk+noFBEWfatfl9XF1FkkKB7pN3XdQJY
	 18Xz3bL/edY4tPrbyCWYfb0orkL+9ZIKNnpOWLoKSDHSVMDrieY2Yr5HqTGhrlVZwtEP3
	 NB7r7qyketht4xonznIP6RD/cq6PFGvLQFi+92suOWCBdz0VI5r0Z3Hsfwvn4StJkl2O/
	 aCBu222iOfGGlMgcl6XtRL06Yqo7YRGOXYOd+flJLuJOMGBjKdJAMtov0IEBzDBVAeBzA
	 CJoZ7KMVEABd+EG5Jep27iM1QJiQeDjeLIkgYxe2LXPAB9DvxmlvSQpahmkuqSzoY5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4Mhqlyn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EF0E606A333;
	Wed, 23 Dec 2026 13:13:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4Mhqlyn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8F221F000E4;
	Wed, 23 Dec 2026 13:13:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031624;
	bh=6DDrZOqk0P/f78lWJi+J400a9uFG+gCOx0d+pzweOPI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e4Mhqlyn7tZoTLM/oDfZf9B1yrPSOPuUHkTP2DW+woWNgjlIMMS7YEu8NWHe350Fv
	 v8B1zzfnw5es2mDyE/Wx5ywpygWwCRjpG4DFbs6Vv7U7Xc7l/N+VMXkDHPOXU8SDUw
	 F5r6DFmVV1ihc7Yem2KW2zqgZZpHL2CU1tIvu1D7vf2orCVsDIbfaJfgbnpySvy7lM
	 9KkiBdZ+Ur3s69+MVCVoZNu8x4s/0eS3yJGNGxi8SpxNc8MYPqWOIukI59yWivM2fr
	 /eAHl4/blQifGDFL6qerZ4CJX8cAr8yg22duWCEQcxdGGxI1x6TTrR0Wea55mMH6HI
	 KCyF/loOOF1hA==
Received: by pali.im (Postfix)
	id 90D443D4; Wed, 23 Dec 2026 14:13:40 +0100 (CET)
Date: Wed, 23 Dec 2026 14:13:40 +0100
From: Pali =?utf-8?B?Um9ow6Fy?= <pali@kernel.org>
To: Paulo Alcantara <pc@manguebit.org>, Namjae Jeon <linkinjeon@kernel.org>
Cc: linux-cifs@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v7.3 0/9] Various changes
Message-ID: <20261223131340.dwcuvppiil4hxu2z@pali>
References: <20261026222600.17323-1-pali@kernel.org>
 <CAKYAXd84MA0R+3Xd-SPq4jWqcQR7+Wu5voHAJWKOmVzdhwkRYw@mail.gmail.com>
 <20261120133100.skp7fow2tenxbgo5@pali>
 <20261205202648.aypn4qd6voqsjueb@pali>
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
In-Reply-To: <20261205202648.aypn4qd6voqsjueb@pali>
User-Agent: NeoMutt/20180716

PING?

On Saturday 05 December 2026 21:26:48 Pali Rohár wrote:
> PING?
> 
> On Friday 20 November 2026 14:31:00 Pali Rohár wrote:
> > Paulo, do you have any comments for patches 1-7?
> > 
> > On Thursday 29 October 2026 09:49:45 Namjae Jeon wrote:
> > > On Tue, Oct 27, 2026 at 7:26 AM Pali Rohár <pali@kernel.org> wrote:
> > > >
> > > > Rebased changes on top of the v7.3.
> > > > No functional change, just fixed 3 oneliners from Sashiko.
> > > > Link to previous: https://lore.kernel.org/linux-cifs/20260825230622.24617-1-pali@kernel.org/
> > > >
> > > > Pali Rohár (9):
> > > >   cifs: Remove code for querying FILE_INFO_STANDARD via
> > > >     CIFSSMBQPathInfo()
> > > >   cifs: Remove cifs_backup_query_path_info() and replace it by
> > > >     cifs_query_path_info()
> > > >   cifs: Fix validation of EAs for WSL reparse points
> > > >   cifs: Validate presence of EA $LXMOD for WSL reparse points
> > > >   cifs: Check if server supports EAs before trying to set it for WSL
> > > >   cifs: Extend ->set_EA() callback to allow operate on reparse point
> > > >   cifs: Create native Window socket file compatible also with WSL
> > > >     subsystem
> > > For patches 1–7:
> > > 
> > > Reviewed-by: Namjae Jeon <linkinjeon@kernel.org>
> > > 
> > > Paulo, Let me know your thoughts.
> > > 
> > > Thanks.
> > > 
> > > >   cifs: Add support for parsing WSL symlinks in version 1 format
> > > >   cifs: Add support for creating WSL symlinks in version 1 format
> > > >
> > > >  fs/smb/client/cifsglob.h   |  10 +-
> > > >  fs/smb/client/cifsproto.h  |   1 +
> > > >  fs/smb/client/cifssmb.c    |  43 ++++---
> > > >  fs/smb/client/fs_context.c |  11 +-
> > > >  fs/smb/client/fs_context.h |   3 +-
> > > >  fs/smb/client/inode.c      |  98 +-------------
> > > >  fs/smb/client/link.c       |   3 +-
> > > >  fs/smb/client/reparse.c    | 257 ++++++++++++++++++++++++++++++++-----
> > > >  fs/smb/client/smb1ops.c    |  11 +-
> > > >  fs/smb/client/smb1proto.h  |   4 +-
> > > >  fs/smb/client/smb2ops.c    |   6 +-
> > > >  fs/smb/client/xattr.c      |   3 +-
> > > >  fs/smb/common/fscc.h       |   5 +-
> > > >  13 files changed, 287 insertions(+), 168 deletions(-)
> > > >
> > > > --
> > > > 2.20.1
> > > >
