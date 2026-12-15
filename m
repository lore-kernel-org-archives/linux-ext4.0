Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328692;
	b=uXokwAK7rgYg02Bd2FtqiYt/+CRDvC43ox7zLNpvW2AClKMWZOgpWlmVtZYQh+6GB4dO
	 IzA5DtKjuskk5lnkXrAl+J5E3JTHDnPMzfhubBrPknywje3O5aR1tkKGsFIE+Kdhh315U
	 we68Lh6L83/mJgwecbNfm0H1yz0GEpKcxvb5jskuZgEac+kxpfbFKjVwpY7wFBDuDo/1B
	 SmjCniUkRo8vbNdEFBGazSyteyvIoItN2e3iUqzoBuVR2A2gyi/053kxjqwxFC9SwptKm
	 YaEmwO9d37PBVr0D87+LeNa4jUGWQ9+zXfgiG9zby4LS6mrTjpyTs0BZE0n/UfRzVqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328692;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=bEbKkAUuM2T/BaaXloc/eh9RKEso0lpi7O0ZtoI1q8I=;
	b=oRI6AugJphdgfmAO+nJGVSiwnetLEQuaoKJOMFXW0fLxPtDkTF4mhC5hKTmV0ijVQY02
	 +6IEm4aiZ8eaBhRfHXckimUxxQhm4HpA7IlTSxGjPuGvW3t7f7l8Eb4TpzH5lc0Rckv8f
	 GpgVpppy3GvkYTyz4/NcnVFCTZ5di2Gw8b4z1dWbwrnyRBbeYUIxDzadFB7kEJCkvbxcS
	 //g9cAy0zhm0NzqV2kqU3aJjd0hd6mIHQn7IXmiLy9pAqR9RSzzLWipbqUgB5NR95touD
	 +lCtHjmaPuvvxOV+HOIeu3yrdLue86EyNojJF3dyYny3vRKPSSSXLZXK76IsUoQFS2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B3tRrXft;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45378606A326;
	Tue, 15 Dec 2026 09:58:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45378606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B3tRrXft
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797328682; x=1828864682;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=bEbKkAUuM2T/BaaXloc/eh9RKEso0lpi7O0ZtoI1q8I=;
  b=B3tRrXftuaBK33/wFYaDJ4nQQRWS+fV1ABQpirgIlO60Sf3yVmsU7vX5
   uGB7cPD3rjXBbWSdevMy1/ozrPpH/kgi37myQzixQGmymcf7SrDD/dkDo
   3d24F/CC2LZt99CiJQg6KNBl9XFcPUida0MDSxgOh8qu8cqB5qPDjv8mk
   invNK8svX24of2Q+9jem3crDpKKO5sERcByyso8p/jVr/A5k/lYPPwLEO
   qY/NV0FwayiObzY1FJs94giPEr5M8nXN/o1p0fFLt6pNLZNkRW0nNgO+Q
   f96R5RgVmW/5h+JfvHfDNci0XBQz3VzGOvR31bhkLrv/VqLAVpVtAj9U1
   g==;
X-CSE-ConnectionGUID: hZ62sP/RQsiPLKruvhtr/A==
X-CSE-MsgGUID: KEeZv6h0SvCJJWlNpbzmfw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6345974"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6345974"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 01:58:01 -0800
X-CSE-ConnectionGUID: cNAuvs95SbapDLmOHxIPdA==
X-CSE-MsgGUID: NdAKSMwSTiOi7Hj7f+P8HA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16762038"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 15 Dec 2026 01:57:59 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdPIB-00000000Iit-2HcV;
	Tue, 15 Dec 2026 09:57:55 +0000
Date: Tue, 15 Dec 2026 17:57:30 +0800
From: kernel test robot <lkp@intel.com>
To: Christoph Hellwig <hch@lst.de>, Eric Biggers <ebiggers@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev,
	Al Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>,
	Theodore Ts'o <tytso@mit.edu>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: Re: [PATCH 2/3] fs: use fsverity_bio_complete_in_task for
 buffer_head fsverity processing
Message-ID: <20261215174548.5ReaLLJ5-lkp@intel.com>
References: <20261214144609.436320-3-hch@lst.de>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214144609.436320-3-hch@lst.de>

Hi Christoph,

kernel test robot noticed the following build errors:

[auto build test ERROR on tytso-ext4/dev]
[also build test ERROR on fsverity/for-next fsverity/for-current brauner-vfs/vfs.all linus/master v7.4-rc7 next-20261214]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Christoph-Hellwig/fs-use-fsverity_bio_complete_in_task-for-buffer_head-fsverity-processing/20261214-154541
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tytso/ext4.git dev
patch link:    https://lore.kernel.org/r/20261214144609.436320-3-hch%40lst.de
patch subject: [PATCH 2/3] fs: use fsverity_bio_complete_in_task for buffer_head fsverity processing
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261215/20261215174548.5ReaLLJ5-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215174548.5ReaLLJ5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261215174548.5ReaLLJ5-lkp@intel.com/

All errors (new ones prefixed by >>):

>> fs/buffer.c:365:3: error: call to undeclared function 'fsverity_bio_complete_in_task'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     365 |                 fsverity_bio_complete_in_task(bio);
         |                 ^
   fs/buffer.c:365:3: note: did you mean '__bio_complete_in_task'?
   include/linux/bio.h:391:6: note: '__bio_complete_in_task' declared here
     391 | void __bio_complete_in_task(struct bio *bio);
         |      ^
   1 error generated.


vim +/fsverity_bio_complete_in_task +365 fs/buffer.c

   350	
   351	/*
   352	 * I/O completion handler for block_read_full_folio() - folios
   353	 * which come unlocked at the end of I/O.
   354	 */
   355	static void bh_end_async_read(struct bio *bio)
   356	{
   357		struct buffer_head *bh = bio->bi_private;
   358		struct inode *inode = bh->b_folio->mapping->host;
   359		bool uptodate;
   360	
   361		/* Verify (with fsverity) if needed - needed by ext4. */
   362		if (!bio->bi_status && fsverity_active(inode) &&
   363		    bh->b_folio->index < DIV_ROUND_UP(inode->i_size, PAGE_SIZE)) {
   364			bio->bi_end_io = bh_verity_end_io;
 > 365			fsverity_bio_complete_in_task(bio);
   366			return;
   367		}
   368	
   369		uptodate = bio_endio_bh(bio, &bh);
   370		end_buffer_async_read(bh, uptodate);
   371	}
   372	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
