Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797364057;
	b=hkqy1fC5gUnOfYyvPMitSvikhkSy1i88Jvnp7zRU4pOCwceB8yYPCCI+EkropqFc+uT5
	 H1l4g6NIoTuMSRa5htxLM9RigWDmYdumNqYb9N3pFCdZV0IoPxr6sd2tUxUjsSstRsq5f
	 +UXaMnvz2zd/2PFTyUTmQBLbKd/LRgrJuCGAz6mJ/qI2019IhzUR2+ku+g5Uq6vPuzRvK
	 baJlwE2x+ej5MQJ65SFqqHv57pqwgem7N/eUBOO1JLHUwfAl6WtEwTlXhJ+8JyKt/ZhYd
	 fy81Tv3iDNwcOHYjrNvVEBIowHnWtKyEtbdvoNWyiQ2cezvJ6OB6deFsEN7dAgxNN+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364057;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jiZIB9es+7LDmczBhfrnhos7yPuYtJedg8mW990MKmg=;
	b=H2/latJY85bRTTjjNwuKp+z4EWQALlBa8UAsDSVjecUYW+2kT5uXuolRiHwPXoEp5+vU
	 aQYcbLz5dzbQoF/tIdaeohz4Bhlv5us1KA/Czd6GIdKu3D2DfBDe5QazaV/tD0qvvhs3K
	 AVWXBf3gUbQTnpR8ozS1PjDEjTLnz9iII5ieak81VUv8Qm1LiZqImEcoREb8fR2rRpGoC
	 YzbAYpoRHsG7jI39S9QZCQb9lOtK3nki1a+IStQ9YbosgKQJM0HElmqzU5tWS0fZuWArD
	 H8qZDQeK3gdsLEtyHQocnuArLGlhBZDZVNPany19ailJJmcoqwdDv7MQ+DPHS+A/X9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WRLSNGUa;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF85606A6AE;
	Tue, 15 Dec 2026 19:47:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF85606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WRLSNGUa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797364057; x=1828900057;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=jiZIB9es+7LDmczBhfrnhos7yPuYtJedg8mW990MKmg=;
  b=WRLSNGUayJY9NsaTph4K5d607bLRKhcQTDkLzjDOfruiSgL2UZs45hZn
   uplWxSWvPhAkKi47lMTwkGcHSqDHRrbuw43dROYbXRMFjODcVNZlGJLZf
   9G6bMkSlZ1C5SJkXFcJRTv9jlGZnmZED+wmitQ5afIGPH9bGPEUbVdzjc
   esXnOL77aL3c8QW8GERP1gXtWz3yHAkIwrfdSj/HUAXYFj5T/kzkj4QR3
   buILqKEPcVzXHljI+TwHwqj/f6eyerM3uT89n4e5DlAB/XXNhbcUbpgIA
   ywTXkVJsfEeAe4EVaLVjezD9kk6+TLCn81DZdh3nJZG7GylW5wviFNNtx
   A==;
X-CSE-ConnectionGUID: kLQYQVe+RQuk5mQGS904iw==
X-CSE-MsgGUID: uWFtKBO0Tuurph+HblEtYg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6459064"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6459064"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 11:47:36 -0800
X-CSE-ConnectionGUID: BX/+fMitQCqVBdd2n126TA==
X-CSE-MsgGUID: FQ2igqfbR8eotftmsOC3Vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17017468"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 15 Dec 2026 11:47:34 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdYUl-00000000JhP-1JlF;
	Tue, 15 Dec 2026 19:47:31 +0000
Date: Wed, 16 Dec 2026 03:47:17 +0800
From: kernel test robot <lkp@intel.com>
To: Peter Graham <petegeeg@gmail.com>, Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 3/3] smb: client: check read caching and mandatory
 locks in strict splice_read
Message-ID: <20261216033452.IDy1NgkP-lkp@intel.com>
References: <20261213210826.393215f323a91427@gmail.com>
X-Mailing-List: linux-cifs@vger.kernel.org
List-Id: <linux-cifs.vger.kernel.org>
List-Post: <mailto:linux-cifs@vger.kernel.org>
List-Help: <mailto:linux-cifs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-cifs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-cifs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-cifs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213210826.393215f323a91427@gmail.com>

Hi Peter,

kernel test robot noticed the following build errors:

[auto build test ERROR on linux-review/Peter-Graham/smb-client-act-on-a-pending-mapping-invalidation-before-caching-on-open/20261212-212640]

url:    https://github.com/intel-lab-lkp/linux/commits/petegeeg-gmail-com/smb-client-flush-dirty-pages-on-writable-handle-release/20261213-202955
base:   https://github.com/intel-lab-lkp/linux Peter-Graham/smb-client-act-on-a-pending-mapping-invalidation-before-caching-on-open/20261212-212640
patch link:    https://lore.kernel.org/r/20261213210826.393215f323a91427%40gmail.com
patch subject: [PATCH v2 3/3] smb: client: check read caching and mandatory locks in strict splice_read
config: m68k-allmodconfig (https://download.01.org/0day-ci/archive/20261216/20261216033452.IDy1NgkP-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216033452.IDy1NgkP-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216033452.IDy1NgkP-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from include/uapi/linux/posix_types.h:5,
                    from include/uapi/linux/types.h:14,
                    from include/linux/types.h:5,
                    from include/linux/kasan-checks.h:5,
                    from include/asm-generic/rwonce.h:26,
                    from ./arch/m68k/include/generated/asm/rwonce.h:1,
                    from include/linux/compiler.h:394,
                    from include/linux/cleanup.h:5,
                    from fs/smb/client/file.c:11:
   fs/smb/client/file.c: In function 'cifs_strict_splice_read':
   include/linux/stddef.h:8:14: error: passing argument 7 of 'cifs_find_lock_conflict' makes integer from pointer without a cast [-Wint-conversion]
       8 | #define NULL ((void *)0)
         |              ^~~~~~~~~~~
         |              |
         |              void *
   fs/smb/client/file.c:3823:54: note: in expansion of macro 'NULL'
    3823 |                                             0, NULL, NULL, CIFS_READ_OP))
         |                                                      ^~~~
   fs/smb/client/file.c:2235:62: note: expected 'int' but argument is of type 'void *'
    2235 |                         struct cifsLockInfo **conf_lock, int rw_check)
         |                                                          ~~~~^~~~~~~~
>> fs/smb/client/file.c:3821:21: error: too many arguments to function 'cifs_find_lock_conflict'; expected 7, have 8
    3821 |                 if (cifs_find_lock_conflict(cfile, *ppos, len,
         |                     ^~~~~~~~~~~~~~~~~~~~~~~
   fs/smb/client/file.c:2233:1: note: declared here
    2233 | cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
         | ^~~~~~~~~~~~~~~~~~~~~~~


vim +/cifs_find_lock_conflict +3821 fs/smb/client/file.c

  3798	
  3799	ssize_t
  3800	cifs_strict_splice_read(struct file *in, loff_t *ppos,
  3801				struct pipe_inode_info *pipe, size_t len,
  3802				unsigned int flags)
  3803	{
  3804		struct inode *inode = file_inode(in);
  3805		struct cifsInodeInfo *cinode = CIFS_I(inode);
  3806		struct cifs_sb_info *cifs_sb = CIFS_SB(inode);
  3807		ssize_t rc;
  3808	
  3809		if (!CIFS_CACHE_READ(cinode))
  3810			return copy_splice_read(in, ppos, pipe, len, flags);
  3811	
  3812		rc = netfs_start_io_read(inode);
  3813		if (rc < 0)
  3814			return rc;
  3815	
  3816		if (cifs_sb_flags(cifs_sb) & CIFS_MOUNT_NOPOSIXBRL) {
  3817			struct cifsFileInfo *cfile = in->private_data;
  3818			struct cifs_tcon *tcon = tlink_tcon(cfile->tlink);
  3819	
  3820			down_read(&cinode->lock_sem);
> 3821			if (cifs_find_lock_conflict(cfile, *ppos, len,
  3822						    tcon->ses->server->vals->shared_lock_type,
  3823						    0, NULL, NULL, CIFS_READ_OP))
  3824				rc = -EACCES;
  3825			else
  3826				rc = filemap_splice_read(in, ppos, pipe, len, flags);
  3827			up_read(&cinode->lock_sem);
  3828		} else {
  3829			rc = filemap_splice_read(in, ppos, pipe, len, flags);
  3830		}
  3831		netfs_end_io_read(inode);
  3832		return rc;
  3833	}
  3834	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
