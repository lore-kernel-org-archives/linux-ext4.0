Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528735;
	b=dOy4/f+O225R6LXcmxTQZUhdILgAKc0oSF5HDnNsY3Rzhz6BQ3BV4gm0qgFXgMDV+7/n
	 6oJiglieBYZy52Ls5OnqYfuFMCyDewZ+DDl+Xi+4kVGlB4YdaVe3Qq/CQtYKatyXfxt0d
	 EFPTfeuwaMv1v16sdPeUu0MzJHCsXeitF/MtewxxgSMO/5/92R2j1/RB+MvG3qsswVz4v
	 LElrP8RAzcFx1YaOOOLxDYeHVsnXpkQu8iJrMIGee4hHDnoOPgj4AfIFDnVfKGZRYVBJI
	 Mn8VNiAwHsNusUrycgZbiKjL/+T/YEeKtSA0Q1gxb6O990zDbG+F7UygSX/7GLmnFFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528735;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=p3B7wJJxp+8xLq0F9dgXJAiz4GvJ3R/CVjVkuvPqM6o=;
	b=FvCBZ/9C4S4S9sPCRYJ4BTYY8hF9m9CXKNMNxqQU4avWpLQ0QnP/KVMi1nnKBKhLA4pv
	 l4mABzJB8NmREsOW1QDAQvZZ5dPmT/BJCEnObdAaP6RLMPCXLciEbMDv+8T2qXeAQfYvz
	 vwqlsGqUa9Zt9MYXuziQRgMqa/U1mqfyAjhJKeBmsaaymAVZXr95DNz/XkrHmj1pWew7z
	 YORDEWZh3iMYWhCe9meL+zXDnEArYCCuGbHDALuPicmjZ6GhcH+pM9wlW2dZv/b5u8zRY
	 zLTaFhlleCq0tl9skOjHjOK6ipTMndcASanU1BypB5k/v5iDtLjrD1aP0F2BLIeAvTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BtcH1ZP7;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC5F9606A31F;
	Tue, 29 Dec 2026 07:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC5F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BtcH1ZP7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798528734; x=1830064734;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=p3B7wJJxp+8xLq0F9dgXJAiz4GvJ3R/CVjVkuvPqM6o=;
  b=BtcH1ZP7zHwkWWplvmVhZdQADDZ5dYk8Z4MqgYUco3Bf+KPyC4adG1Wj
   7D/EJWKpDblIdwwFFPP9fNfl9hN27a84szEPwbgeD7549lS3CP22SWBqO
   tOVMkLMzcpkYHhBYK8f8LKCLESVKWOzKhYkDl+rylaE8dUIGGVuoaC4px
   0KplcOaYJGY2OoAmZo8tT+oo1LDC8BnTl0b1TbWass6x4d6+IidfJ16mD
   UN3WdF6nJ6+XAi5XvhqAPsGHf9j/eaYnLdpRK6r+HnO+wdM71O/3qV8pP
   WYPUMKn6LNq6Y/YrCOVSiebClzpjvVsYUsP/HXwBNhYsnVcs6Q0Dut5/g
   Q==;
X-CSE-ConnectionGUID: FkFDiRO5SZK4dn6N+03Lqw==
X-CSE-MsgGUID: wIlc4ZWPReqUGFETvX+wcA==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7058698"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7058698"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 23:18:53 -0800
X-CSE-ConnectionGUID: OYTttznYSCCmjTUYsKYPsA==
X-CSE-MsgGUID: UqfcDlXoSdCY7lZ3eVR6BA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20927196"
Received: from ly-workstation.sh.intel.com (HELO ly-workstation) ([10.239.182.64])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 23:18:51 -0800
Date: Tue, 29 Dec 2026 15:18:47 +0800
From: kernel test robot <yi1.lai@intel.com>
To: Daejun Park <daejun7.park@samsung.com>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
	Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org,
	yi1.lai@intel.com
Subject: [linus:master] [ext4]  06954d44c6:
 fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.works/sec 586.2%
 improvement
Message-ID: <20261229081147.c4a29a9f-lkp@intel.com>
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

kernel test robot noticed a 586.2% improvement of fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.works/sec on:


commit: 06954d44c6d0e8f3c1b0d7961ae217795b734c37 ("ext4: spread files of sibling directories over a flex group") https://git.kernel.org/cgit/linux/kernel/git/torvalds/linux.git master

testcase: fxmark
config: x86_64-rhel-9.4
compiler: gcc-14
test machine: 64 threads 2 sockets Intel(R) Xeon(R) Gold 6346 CPU @ 3.10GHz (Ice Lake) with 256G memory
parameters:

	nr_threads: 2c
	disk: 1SSD
	media: ssd
	test: dbench_client
	fstype: ext4_no_jnl
	directio: directio
	cpufreq_governor: performance


In addition to that, the commit also has significant impact on the following tests:

+------------------+-------------------------------------------------------------------------------------------+
| testcase: change | fxmark: fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.works/sec 76.1% improvement     |
| test machine     | 64 threads 2 sockets Intel(R) Xeon(R) Gold 6346 CPU @ 3.10GHz (Ice Lake) with 256G memory |
| test parameters  | cpufreq_governor=performance                                                              |
|                  | directio=bufferedio                                                                       |
|                  | disk=1SSD                                                                                 |
|                  | fstype=ext4_no_jnl                                                                        |
|                  | media=ssd                                                                                 |
|                  | nr_threads=4                                                                              |
|                  | test=dbench_client                                                                        |
+------------------+-------------------------------------------------------------------------------------------+


Details are as below:
-------------------------------------------------------------------------------------------------->


The kernel config and materials to reproduce are available at:
https://download.01.org/0day-ci/archive/20261229/20261229081147.c4a29a9f-lkp@intel.com

=========================================================================================
compiler/cpufreq_governor/directio/disk/fstype/kconfig/media/nr_threads/rootfs/tbox_group/test/testcase:
  gcc-14/performance/directio/1SSD/ext4_no_jnl/x86_64-rhel-9.4/ssd/2c/debian-13-x86_64-20250902.cgz/lkp-icl-2sp8/dbench_client/fxmark

commit: 
  6025f9d156 ("ext4: check return value of blkdev_issue_flush() when starting a fast commit")
  06954d44c6 ("ext4: spread files of sibling directories over a flex group")

6025f9d156cfb6cd 06954d44c6d0e8f3c1b0d7961ae
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
     61.39 ± 16%    +223.9%     198.84 ± 11%  fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.iowait_sec
      1.60 ± 16%    +224.4%       5.18 ± 11%  fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.iowait_util
      9.18 ±  3%    +127.9%      20.92 ±  3%  fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.irq_sec
      0.24 ±  3%    +128.2%       0.54 ±  3%  fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.irq_util
      1.80 ±  6%    +178.4%       5.00 ±  2%  fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.softirq_sec
      0.05 ±  6%    +178.8%       0.13 ±  2%  fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.softirq_util
      1813           -15.8%       1526        fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.sys_sec
     47.18           -15.7%      39.77        fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.sys_util
     54.76 ±  6%    +238.8%     185.55 ±  4%  fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.user_sec
      1.42 ±  6%    +239.3%       4.83 ±  4%  fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.user_util
      2036 ± 13%    +586.2%      13975 ±  5%  fxmark.ssd_ext4_no_jnl_dbench_client_32_directio.works/sec
  86054582 ±  9%    +371.3%  4.055e+08 ±  4%  fxmark.time.file_system_outputs
     15066 ±  6%    +219.2%      48094 ±  4%  fxmark.time.involuntary_context_switches
      2647            -8.9%       2410        fxmark.time.percent_of_cpu_this_job_got
      1810           -15.9%       1522        fxmark.time.system_time
     37.34 ±  9%    +334.2%     162.16 ±  4%  fxmark.time.user_time
   1330164 ±  9%    +362.5%    6151456 ±  4%  fxmark.time.voluntary_context_switches


***************************************************************************************************
lkp-icl-2sp8: 64 threads 2 sockets Intel(R) Xeon(R) Gold 6346 CPU @ 3.10GHz (Ice Lake) with 256G memory
=========================================================================================
compiler/cpufreq_governor/directio/disk/fstype/kconfig/media/nr_threads/rootfs/tbox_group/test/testcase:
  gcc-14/performance/bufferedio/1SSD/ext4_no_jnl/x86_64-rhel-9.4/ssd/4/debian-13-x86_64-20250902.cgz/lkp-icl-2sp8/dbench_client/fxmark

commit: 
  6025f9d156 ("ext4: check return value of blkdev_issue_flush() when starting a fast commit")
  06954d44c6 ("ext4: spread files of sibling directories over a flex group")

6025f9d156cfb6cd 06954d44c6d0e8f3c1b0d7961ae 
---------------- --------------------------- 
         %stddev     %change         %stddev
             \          |                \  
     18.08 ±  5%     +44.1%      26.05        fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.iowait_sec
      0.47 ±  5%     +44.1%       0.68        fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.iowait_util
      3.50 ±  4%     +38.7%       4.86 ±  2%  fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.irq_sec
      0.09 ±  4%     +38.7%       0.13 ±  2%  fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.irq_util
      1.09 ±  4%     +12.5%       1.23 ±  4%  fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.softirq_sec
      0.03 ±  4%     +12.5%       0.03 ±  4%  fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.softirq_util
    190.52           -15.5%     160.96        fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.sys_sec
      4.96           -15.5%       4.19        fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.sys_util
     46.98 ±  2%     +39.1%      65.34        fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.user_sec
      1.22 ±  2%     +39.1%       1.70        fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.user_util
      3123 ±  5%     +76.1%       5499        fxmark.ssd_ext4_no_jnl_dbench_client_4_bufferedio.works/sec
  87526074 ±  4%     +60.1%  1.402e+08        fxmark.time.file_system_outputs
     12058 ±  5%     +67.6%      20214        fxmark.time.involuntary_context_switches
    309.33            -4.8%     294.33        fxmark.time.percent_of_cpu_this_job_got
    186.70           -15.5%     157.73        fxmark.time.system_time
     29.93 ±  3%     +61.1%      48.22        fxmark.time.user_time
   1285349 ±  4%     +60.2%    2058738        fxmark.time.voluntary_context_switches


Disclaimer:
Results have been estimated based on internal Intel analysis and are provided
for informational purposes only. Any difference in system hardware or software
design or configuration may affect actual performance.


-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki


