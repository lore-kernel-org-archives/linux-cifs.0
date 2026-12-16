Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797380659;
	b=k0cm2uNGSYr6O2W2K/4Tiih8v3nH8JVIcds0dma3WOJ0ZkOZLdHnWYS5HmxvRm5fXxbw
	 5v1FcBApLAv3XdeU97Pvk1dyH2w8NQ7Jjq0d4qChIohOyK3tOOjbzurl9BgO2YMkkuHHP
	 h3ccfYlQPsA2E/ykfa5CzQWoGKoh2Ci8aH3H4JRrwsHXU8DMBuXsda2aEPFuE8JNB3Tf7
	 d9c9p0u39/yzlyxEjdGj5lFkDrshOepkM7JdxAtdPT5f7H4bdQ0PZmNiUJ07e428gL9io
	 HNvVzaiMzJr3Uc5KwuRTdCgks/jCMluZNVZ48higGuSRHjvefpO9urVL/TLsflH8ptw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797380659;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=s9nTWNZZceXRtL8f7yoTrBS5vREcvNLvlEr/s8fLCaQ=;
	b=g/r6t9JJhY2U1fsko2WVfVjePOpIXdjCMT0zRy8afgtBuIVatL00LOG2S9AHrpeU9TUD
	 XwGySd2mHxOZjzujM6zLpk5NMGEdFgPhSqlas4XNYMYBozuDzoxgzNW4XvxSlBm2fp4do
	 LkaR81e1g56MO9/TDmIe40QdezAKmI6sETiMeGw3cJjZFfm7VNlNZcIfLxaV7VOzUpHG1
	 lrw0Ao8GG8cL8YQcdjUBfeyvBxpnCxo72pWEH/hWSjVHAJkzJFaGAjeCnAZd8GbiOkNEK
	 mvM+ImjPJRR9g7uBoDWGTlQXDInNcfOq8+9YGVG1xLgvJ3aIF5wrrpVOJVfw257JYKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=buKeCvwJ;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21D6C606A31D;
	Wed, 16 Dec 2026 00:24:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21D6C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=buKeCvwJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797380659; x=1828916659;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=s9nTWNZZceXRtL8f7yoTrBS5vREcvNLvlEr/s8fLCaQ=;
  b=buKeCvwJXysUJb24FDPKmrROM0JZVbqYLoOgmgU136AibKCR3lKxA3aG
   PMBtYqyZGL5A5mYcVgcOYBIg4UyhSzLKuzhCfK+G/4Zv9uOmhwLOXJG1Q
   U4LrhW54cS4v40kmIuXOTGobwWfwqcD8cOK9n0CBDlyiCC8g49T6t7YL9
   w520MJXWq9pXPoYTlzz16rymIaEh7a9tKB60KCWkepUCvfYlDg76OA6lf
   Qsobth6wfKnKgU/2W5zq+siwdrb1c9c+X7OlHqk9XP5n7yEPKahuwqEb+
   ZGuPUHoEsKrVPUe1+NkJ2ppoIBE3fZ8KKSlgddLczB9jJsguAgsTVRuRN
   w==;
X-CSE-ConnectionGUID: itjVffHRRDiivjqDR/C8AA==
X-CSE-MsgGUID: pD+sIvurSsK1MuRPS2D1Dw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6475555"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6475555"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 16:24:17 -0800
X-CSE-ConnectionGUID: iFnjc96cQEm/uG5/JhyjYg==
X-CSE-MsgGUID: jGQV3BRuRV60RPhbqZMaYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="17379866"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 15 Dec 2026 16:24:14 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdcoV-00000000K47-34Hj;
	Wed, 16 Dec 2026 00:24:11 +0000
Date: Wed, 16 Dec 2026 08:23:13 +0800
From: kernel test robot <lkp@intel.com>
To: Peter Graham <petegeeg@gmail.com>, Paulo Alcantara <pc@manguebit.org>,
	Namjae Jeon <linkinjeon@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Ronnie Sahlberg <ronniesahlberg@gmail.com>,
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>,
	Bharath SM <bharathsm@microsoft.com>, linux-cifs@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 3/3] smb: client: check read caching and mandatory
 locks in strict splice_read
Message-ID: <20261216081209.QR4J5kqd-lkp@intel.com>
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
config: x86_64-rhel-9.4-rust (https://download.01.org/0day-ci/archive/20261216/20261216081209.QR4J5kqd-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216081209.QR4J5kqd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216081209.QR4J5kqd-lkp@intel.com/

All errors (new ones prefixed by >>):

>> fs/smb/client/file.c:3823:25: error: too many arguments to function call, expected 7, have 8
    3821 |                 if (cifs_find_lock_conflict(cfile, *ppos, len,
         |                     ~~~~~~~~~~~~~~~~~~~~~~~
    3822 |                                             tcon->ses->server->vals->shared_lock_type,
    3823 |                                             0, NULL, NULL, CIFS_READ_OP))
         |                                                            ^~~~~~~~~~~~
   fs/smb/client/file.c:2189:22: note: expanded from macro 'CIFS_READ_OP'
    2189 | #define CIFS_READ_OP    1
         |                         ^
   fs/smb/client/file.c:2233:1: note: 'cifs_find_lock_conflict' declared here
    2233 | cifs_find_lock_conflict(struct cifsFileInfo *cfile, __u64 offset, __u64 length,
         | ^                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    2234 |                         __u8 type, __u16 flags,
         |                         ~~~~~~~~~~~~~~~~~~~~~~~
    2235 |                         struct cifsLockInfo **conf_lock, int rw_check)
         |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   1 error generated.


vim +3823 fs/smb/client/file.c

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
  3821			if (cifs_find_lock_conflict(cfile, *ppos, len,
  3822						    tcon->ses->server->vals->shared_lock_type,
> 3823						    0, NULL, NULL, CIFS_READ_OP))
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
