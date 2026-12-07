Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796627637;
	b=nWadKVkGnQIaYt595J+rBOPO7TZxBFRZnwT8X95w2xdA0uXHyx5sE6DG+xsYQXQ+zYyp
	 UvCatLDt4G7sooDCTD/axVxtcMrH/ML3YWateNdgebhTVBZpUqRY/eEByhbIgh2wQU3Uf
	 UhEzEIjekE0gKDPSQxPhqJhYirBS0wrWREWogOMWIylwgEo01MKujmCaed1ADCtZoNDX+
	 O2ICZZtfBhLpCVD6iH+FLlATAsgJClaVA+105HfI7Y46ZIXhTCTuy33Ei6lQBd2Hc4y2t
	 OCaiNntclvQ5nrmsQsT4IvfRRR/CoTKaQ12JJFtP5AqSK/WfGcqoDR40dUQm5sKIQwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796627637;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=gukvrXy6QvQdztFOgxkr+I9pMnxH8Tpkf4aiH+umc0o=;
	b=VtYm7ubIWzNyHVFRYcS3Hjo20NKa3y0JfmQDJgW+rr3iDpT5iNPyF0DcmmBM3x3ucIpV
	 qvYuUY7zHc65kxfwJc/IpshimBltj9L9Hkx1MNnm0fJRuFnif1OJy85BaIoNJlEb/5uBv
	 d8hggWpro5luSzoBmFXSKRVXUrkJja4TW22qBJ1JjtUbnK9gQ9rX8DEziPJ+kQAoGFWlc
	 hyOQrQgNbZYe813o3+bHihyU5DgK20aU3A5p/W+B3WrPpRbw3WK3VU5L69cBAPGmk3ehv
	 bz/YqRs1dgnrxeCxCHafH6lXEdj+pi4BhJUURVCqLpuio6cGQZz1EUDsGmgzmGLkD6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bEsK2TyY;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56C6A606A321;
	Mon,  7 Dec 2026 07:13:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56C6A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bEsK2TyY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796627637; x=1828163637;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=gukvrXy6QvQdztFOgxkr+I9pMnxH8Tpkf4aiH+umc0o=;
  b=bEsK2TyYaAPEC5cS1zc4zcX92s9Bzh/wbMbZfYfw+sfNqXBmeljxMva0
   xd8aZpfJMBhN8JShReMeCQ7z/7E+U0vYO/yk9lhO4/thN1hR13AXNYkRZ
   JlY2vw+vo3b4vv2hTmPc7TwmNoQbcPoXuRs3239sr/D4lqchWXE7sOwVe
   hyOR3Isb+DPQ4VSHmBub7Wyt8mwSxVTKW0D6UjFQTpIUx5rrd45FCPc6E
   gLx2WfXBywKJ4ViRF7PBew2hJdSiW8WPJJUV/70rxdLloH/Ey1V6/dhAQ
   Y7bZYyI1YX6c1pV9yxACn0ckHNbs79r8EdHnBNV7lPg3Q+UMtGEWrIkXx
   w==;
X-CSE-ConnectionGUID: R8AfzCX9S4CtsNiJXMhi8g==
X-CSE-MsgGUID: GOm+dGhpS8C/EKW/AGb10w==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5547221"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5547221"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:13:56 -0800
X-CSE-ConnectionGUID: QFtVuUW3Tlm9gVSIfOQwcQ==
X-CSE-MsgGUID: WgQVqSnjTayB5WfvePMlcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14923489"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:13:54 -0800
Date: Mon, 7 Dec 2026 15:13:50 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Jonas Zhou <jonaszhou@zhaoxin.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Theodore Ts'o <tytso@mit.edu>, Jan Kara <jack@suse.cz>,
	linux-ext4@vger.kernel.org, yi1.lai@intel.com
Subject: [linus:master] [ext4]  2a837444e9:  stress-ng.fiemap.ops_per_sec
 35.9% regression
Message-ID: <202612070849.24682aa9-lkp@intel.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit


Hello,

kernel test robot noticed a 35.9% regression of stress-ng.fiemap.ops_per_sec on:


commit: 2a837444e911ae75e24e71b1c2a32b6d6e1ef8b9 ("ext4: move orphan tracking away from journal state") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

testcase: stress-ng
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 224 threads 2 sockets Intel(R) Xeon(R) (Sapphire Rapids) with 128G memory
parameters:

	nr_threads: 100%
	disk: 1SSD
	testtime: 60s
	fs: ext4
	test: fiemap
	cpufreq_governor: performance


If you fix the issue in a separate patch/commit (i.e. not just a new version of the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <yi1.lai@intel.com>
| Closes: https://lore.kernel.org/oe-lkp/202612070849.24682aa9-lkp@intel.com


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261207/202612070849.24682aa9-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/disk/fs/kconfig/nr_threads/rootfs/tbox_group/test/testcase/testtime:
  gcc-14/performance/1SSD/ext4/x86_64-rhel-9.4/100%/debian-13-x86_64-20250902.cgz/lkp-spr-2sp3/fiemap/stress-ng/60s

commit: 
  291cccad43 ("ext4: set awu_max_opt to awu_max")
  2a837444e9 ("ext4: move orphan tracking away from journal state")

291cccad437eafaf 2a837444e911ae75e24e71b1c2a
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
  50676491 ±  2%     -35.9%   32493870 ±  3%  stress-ng.fiemap.ops
    844741 ±  2%     -35.9%     541709 ±  3%  stress-ng.fiemap.ops_per_sec
   7000909           -11.1%    6224428        stress-ng.time.file_system_outputs
  64244094 ±  2%     -34.8%   41871927 ±  3%  stress-ng.time.involuntary_context_switches
     19872            +2.4%      20342        stress-ng.time.percent_of_cpu_this_job_got
     11900            +2.5%      12195        stress-ng.time.system_time
     53.17 ±  2%     -22.8%      41.05 ±  2%  stress-ng.time.user_time
  15001445 ±  2%     -22.8%   11577210 ±  2%  stress-ng.time.voluntary_context_switches


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

