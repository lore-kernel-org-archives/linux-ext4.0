Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797396929;
	b=CvJX2EO6af6sA0r4DLz+cob0qmYJNqei6AJ9mS6SJ2Sh+bDkIxIXgZyxlhXKkA6WS6M1
	 ULPAye6tagGkCyIFAIXbSVPFthk3KC2nR4XvcW8aKVAgHiZV/bJSECLSrwxmjIwCRB0Xp
	 JcFDBrATtqpsahNfeuKGA08PKHQyrxP5QC3wPDlr4AAHnUroZBUX0LqyjzqCgvVVib+II
	 sJ3QZDFUGol2IgMrgwhybsXbtgo4fluwspHPURc5O3fl5f927vn1yBgCEpx8N9wWJsj8f
	 Obcp/9w+wtvy8vGQoN6f1b4WlTJDDOj/SOQo98tR4+NJXfQXf/AuI9uSPr193wogOwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797396929;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=ZAW2ahsRfFWFh9bfd/3v3rYIm+uh//R3UBgal0NPnSY=;
	b=NBvQNB7OevQbepUI3KL5p73mQqkInU58Kd2/GfpKGIi/GvqXyDiWO8mzq5l/ox0AVYQY
	 W2DfWIrCncYoxctsMiBk/DFLEzQXNfgU67ECChuEQqVSAkSwwtc3/fZUbuuo334+v/9Sw
	 VPhG98hCdh/Os5aZNQoEWNNMMrrV1X9EftWsC0FBfYwlop3YKxENR8F8sloVOXTWyX0M4
	 C5FdhOiUFh/47GEaaIk4yKurSXIakTRezEnjGNtX6vdg/m9UfQ6+CsrI71atV3arYyerI
	 JBG1QmHlYaSwO4cVXfzQYmuVVl4BvSTknib1FdhgAy6Dy8s/OWGm95iPCTiXxumpnbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O5I5MMNv;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 460EF606A31D;
	Wed, 16 Dec 2026 04:55:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 460EF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O5I5MMNv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797396928; x=1828932928;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=ZAW2ahsRfFWFh9bfd/3v3rYIm+uh//R3UBgal0NPnSY=;
  b=O5I5MMNv82Rfx+wU1uSyk4bExcgpBreVdUxuLWnCSlb4sqFF0CujRtga
   1LpR4xAgo18nb9FwGhiiJjoVvrZL2R9RsI/6rHVG6FOWSi3kNutLPPBMo
   EqeCj4eG+Sg66dt0Dd8tzgdIuKGIph8Lo0jGzI3DR5HwslwxwH7dHEeGB
   +LnscGN54mAnQ7KnVkSYflz+irqGCU3EQJteRYoI6a9YW6tMfr3Y+0T+H
   XqDRwhrXgkDoPWSXlwGthfq/mQg0xjHgcOqUOey6UwGpZIBpfdoDurc5H
   a9FX9JqQ6No0ElxwzYUSFRfQOfsEWlphqw2ss+tfnbvCxxtgUdkzJBjt5
   Q==;
X-CSE-ConnectionGUID: 0cIANdKqS+CRzsp3gixSFQ==
X-CSE-MsgGUID: j6AdbsF6RW2UOXiP+igHTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6347760"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6347760"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 20:55:27 -0800
X-CSE-ConnectionGUID: T9QlophMRcWoeUIxvTup/w==
X-CSE-MsgGUID: uy1eU0oUQ7mWfT4lmSd+Nw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="18868466"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa012.fm.intel.com with ESMTP; 15 Dec 2026 20:55:24 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdh2v-00000000KP1-3OVT;
	Wed, 16 Dec 2026 04:55:21 +0000
Date: Wed, 16 Dec 2026 12:55:11 +0800
From: kernel test robot <lkp@intel.com>
To: Christoph Hellwig <hch@lst.de>, Eric Biggers <ebiggers@kernel.org>,
	Christian Brauner <brauner@kernel.org>
Cc: oe-kbuild-all@lists.linux.dev, Al Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>, Theodore Ts'o <tytso@mit.edu>,
	Andrey Albershteyn <aalbersh@kernel.org>,
	linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: Re: [PATCH 2/3] fs: use fsverity_bio_complete_in_task for
 buffer_head fsverity processing
Message-ID: <20261216124545.tbhrMl2F-lkp@intel.com>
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
config: x86_64-buildonly-randconfig-1000-20261215 (https://download.01.org/0day-ci/archive/20261216/20261216124545.tbhrMl2F-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216124545.tbhrMl2F-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261216124545.tbhrMl2F-lkp@intel.com/

All errors (new ones prefixed by >>):

   fs/buffer.c: In function 'bh_end_async_read':
>> fs/buffer.c:365:17: error: implicit declaration of function 'fsverity_bio_complete_in_task'; did you mean 'bio_complete_in_task'? [-Wimplicit-function-declaration]
     365 |                 fsverity_bio_complete_in_task(bio);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                 bio_complete_in_task


vim +365 fs/buffer.c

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
