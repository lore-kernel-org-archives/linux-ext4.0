Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464623;
	b=bbdmKsH/SEmqvKr87UmjMniNyKP3tcBeDEnEAqIBnRoncqWNx1CTgVAxvqzxfoxgjgne
	 13zsRZBeI5A5YcmXIOBvVNsWfCnaDYa9tdRjwhtBUMEvPL4T63ofyzlfnpSopX/tw/LID
	 q+d+j6586zdOHhBz99cYIfTmaiGylDHkcvqNGmlt53N5UdHBaj7oZpOqOpZrOCQvVMLNh
	 k+bmNDcSs70hr+Q8r8/yov/iUsA5yLyIvYDm4d3wCIv3nMWEtoe2MDGGd+qRJPi0vSqQP
	 O4RyxQo6LrV8MMss+DxwWWGZTqY1rf/vFckOLWeat/e71p9BiryfWmVCwZ4qOiyJL7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464623;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=CB57qEEF6DCdYqQr1jQfpbheAdz9VsgADlSgqPLIQPo=;
	b=fFxovbAETYfOCrzVRBuqSlYg5G5SD219VgrwbzQsxBaG8gbflpgj3irFcZJRRgGqTKZ1
	 TIJrr2UDTpQ9C+YTh+gUO3aaFYrFlxpT8KciOJ6/NTNKaloZQHiRms2Wbg+idJUbr75U+
	 QcME0fNGawYtpYksUlTkPVvJTSm8vWyeuUm+7PzQjz6nCmAR1peG/gG+zB6f10sZpVpJk
	 3t56O7ionKgBu4JQsTbt84Aio8cSAV4XuvS9m2USGpOPv7sIORJmajnSzBJF+rsmBSG87
	 TRF6tD2cwQ+VoHmqYPp3FjhLM/aTexPH4JXNQsrEX7tTzONKtP+1BIN33cxXhhHNz/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bxYWn9QU;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F39CD606A322
	for <linux-ext4@vger.kernel.org>; Sat,  5 Dec 2026 09:57:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F39CD606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bxYWn9QU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464623; x=1828000623;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=CB57qEEF6DCdYqQr1jQfpbheAdz9VsgADlSgqPLIQPo=;
  b=bxYWn9QUr7fA7cUhpy+9hy7fbiiwl+WDteZtjbIcntBuVUg49W0zv22T
   UEqjfYaS1x6c6kF+Wn1Ia7wM/njnRFsjd1QfxBAmOgwVVE4aTSHpo57Kh
   bgLW7DK47NWotLxXO06Nz3yFUfHDK29uQ2GHgtJArfcJ+7WxotU7JGIkH
   Xeuc7Zzbt3LD60ok/2voZMLGvREzb3qmMunH1objwT6viNgioGSOiMnEm
   EqawNCmK4+1I9Dheg+nsVC0yUbv01SJuO+RADZunWhuIFTdzpmqHtCFxf
   /24K0ECc5c2wk4ab/LgZip69Xzk+KCrzbxxJmZWQs3vDyK/rxlSLDBhEj
   Q==;
X-CSE-ConnectionGUID: Y82wbVzTSVqOasQMVJ3omg==
X-CSE-MsgGUID: nkP8R2HySfGUa0KBQVc2ew==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5357635"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5357635"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:57:03 -0800
X-CSE-ConnectionGUID: C+6qdC41SQ+hgweUMBlVjw==
X-CSE-MsgGUID: KJ9W00AaQwSJLxvU6zkU1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14059278"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 05 Dec 2026 01:57:01 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmVl-00000001m4X-38xx;
	Sat, 05 Dec 2026 09:56:57 +0000
Date: Sat, 5 Dec 2026 17:55:58 +0800
From: kernel test robot <lkp@intel.com>
To: Shawn Shao <shawnq1@163.com>, tytso@mit.edu
Cc: oe-kbuild-all@lists.linux.dev,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>, linux-ext4@vger.kernel.org
Subject: Re: [PATCH] ext4: check fsnotify permissions before MOVE_EXT
Message-ID: <20261205170004.DDiEANEH-lkp@intel.com>
References: <20261204140055.832696-1-shawnq1@163.com>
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
In-Reply-To: <20261204140055.832696-1-shawnq1@163.com>

Hi Shawn,

kernel test robot noticed the following build errors:

[auto build test ERROR on tytso-ext4/dev]
[also build test ERROR on linus/master v7.4-rc5 next-20261204]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Shawn-Shao/ext4-check-fsnotify-permissions-before-MOVE_EXT/20261204-140054
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tytso/ext4.git dev
patch link:    https://lore.kernel.org/r/20261204140055.832696-1-shawnq1%40163.com
patch subject: [PATCH] ext4: check fsnotify permissions before MOVE_EXT
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261205/20261205170004.DDiEANEH-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205170004.DDiEANEH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261205170004.DDiEANEH-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: fs/ext4/ext4.ko: symbol 'fsnotify_pre_content' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
