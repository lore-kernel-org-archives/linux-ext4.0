Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796105652;
	b=HvicIQl9i+3wpMAGZeB7LGt8NsRSPaJwXBndW7JfAXGMHfUX8R/3WkR4F7quOqRdR8pB
	 PBnO1NOLaiIxXarF20rZZ7kvBKa1FzgZnFotDjpDMkK6BOC9pQqkXFa/dD5g41zNVNr1n
	 7iN3URVoqpBRy0pxAz2kbDMe8podkD/pkepHFvzxtp7SEfxgHH5XtL9fO4UF2DacPA+M4
	 UxLdhVfUyEv08UJqOhZy3lyj2FrqyQd3IM2Cl5v9YbrN2pVxaFgHc/0EWUe/HjLhw95+9
	 xFsSUe4Lh994LwsyRsd9BJ2VCNeIWH16AsoUrlbWROZICgREbIPZ6FPAM9MEET+3+iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796105652;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=+ZsQX3qm15/ESwxVzKRBbrkpNVMN+TregQsE5wdvlKc=;
	b=NVxb0pN4XRvBfFs9rJyRaRrijNEQzq7L6HhbsVZxHK8ePEhQCsMxFWAp+G/MBNyRdEQc
	 enLMJMukJjWCADdRgQ5zD58rW1dDCwFh1Sa5bns0bx68XOdPh3WgQgSBn6iKaoPweRsaS
	 UGK40U1lzslM1xHuYdT5XQBVfUtRPAMmL5MkAvhy8eQAyeLVsiD72L3Aa6uSSWQb1kzUH
	 guxJZ5Dh23z+BFa/xFWpxz/PY5RXpIH6q+3stajlILw0Hcp+5CYmypTT0X8iIYn9UDJoY
	 YjLLlcN/zzOsShfiB+ANJ/UdOoRaSTnrnYrlgQCD54acYlV0gNBXyo9BzKs3Iktimrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FWgW4emv;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C003606A320;
	Tue,  1 Dec 2026 06:14:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C003606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FWgW4emv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796105652; x=1827641652;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=+ZsQX3qm15/ESwxVzKRBbrkpNVMN+TregQsE5wdvlKc=;
  b=FWgW4emv5RrefQxtqRPuI7WxhD7DvkxiqeX/iVhl1388PsKGeJ9KuRp8
   6PPBj//qGakaztK9xyDycJhg2lCCdPxegaoAXQZ5WxQHbnRvjK1EQYj4w
   pga4xgKcn7k9Kr+uCcT0ek3Z9KHF8CCtm+1KWY4c4tT1jbrHcw7Th5Km+
   U7NvhmMs1Vg91AlFSh1NZxYAs/XseM46Az/DPcV99O2YLW9ICnZIrh6EI
   xlAvKXkwsSxDLMLV0uIfmIIl+o62oAVCOlv7BVvQDrNSlFGUD72v1Yg6Z
   b2h4uqnBrZojaqvZYavtJrzVykPwoH3R19ROa+xi6vfEu/chCiHzaH+FT
   g==;
X-CSE-ConnectionGUID: hLpc6S74Qde2XBYBkkOjHQ==
X-CSE-MsgGUID: Q54d5at7RIqPHWhWo56tMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4871841"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4871841"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 22:14:11 -0800
X-CSE-ConnectionGUID: BgYlEMSsQy+Mr9VHwdGERA==
X-CSE-MsgGUID: WK6VxEknT9+Pv/26DzslSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13376382"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 30 Nov 2026 22:14:08 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYH7t-00000001cFt-3OCR;
	Tue, 01 Dec 2026 06:14:05 +0000
Date: Tue, 1 Dec 2026 14:13:54 +0800
From: kernel test robot <lkp@intel.com>
To: Xing Ma <maxing.lan@bytedance.com>, linux-ext4@vger.kernel.org
Cc: oe-kbuild-all@lists.linux.dev, Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>, Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Harshad Shirwadkar <harshadshirwadkar@gmail.com>,
	Xin Yin <yinxin.x@bytedance.com>,
	Xing Ma <maxing.lan@bytedance.com>, stable@vger.kernel.org
Subject: Re: [PATCH 3/3] ext4: keep tracking newer transactions while older
 tid is fc-ineligible
Message-ID: <20261201135934.3nyhX0Cn-lkp@intel.com>
References: <20261130163819.13819-4-maxing.lan@bytedance.com>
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
In-Reply-To: <20261130163819.13819-4-maxing.lan@bytedance.com>

Hi Xing,

kernel test robot noticed the following build warnings:

[auto build test WARNING on aceadbccd428fb8e6593b27a3091d961f80225d1]

url:    https://github.com/intel-lab-lkp/linux/commits/Xing-Ma/ext4-do-not-skip-fast-commit-for-updates-queued-during-ongoing-commit/20261201-003817
base:   aceadbccd428fb8e6593b27a3091d961f80225d1
patch link:    https://lore.kernel.org/r/20261130163819.13819-4-maxing.lan%40bytedance.com
patch subject: [PATCH 3/3] ext4: keep tracking newer transactions while older tid is fc-ineligible
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261201/20261201135934.3nyhX0Cn-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201135934.3nyhX0Cn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201135934.3nyhX0Cn-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> fs/ext4/fast_commit.c:232:13: warning: 'ext4_fc_eligible' defined but not used [-Wunused-function]
     232 | static bool ext4_fc_eligible(struct super_block *sb)
         |             ^~~~~~~~~~~~~~~~


vim +/ext4_fc_eligible +232 fs/ext4/fast_commit.c

b7b80a35fb51319 Ye Bin    2022-09-16  231  
0f5f14f334c85ef NeilBrown 2026-03-20 @232  static bool ext4_fc_eligible(struct super_block *sb)
0f5f14f334c85ef NeilBrown 2026-03-20  233  {
0f5f14f334c85ef NeilBrown 2026-03-20  234  	return !ext4_fc_disabled(sb) &&
0f5f14f334c85ef NeilBrown 2026-03-20  235  		!(ext4_test_mount_flag(sb, EXT4_MF_FC_INELIGIBLE));
0f5f14f334c85ef NeilBrown 2026-03-20  236  }
0f5f14f334c85ef NeilBrown 2026-03-20  237  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
