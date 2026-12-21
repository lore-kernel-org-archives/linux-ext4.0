Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822156;
	b=hpUUuhHWBjmrA0N4TSddAncdsvG1SJy2Y+mXs+aSoiGHmpkwYQLu0zOZTv467XQ6q0jz
	 ncCifo1AU7Dn7+DiqUhvUOOP9dQJobj4R8TTqN1HKWDBYsb1NXEi0cg0K778vj9z93c5g
	 rOOEJPqDmZ2049B/oIQglL0QRcve6iUhG0lHGjyLDxKL/7F/eXtYCHORW/s5GueakvZs/
	 OfJmFCEDt7AenrECfFQXOulBrBdbRovWRSq5+LnKcdC7ZIXHp6KFV5qDggeLkYIfCWMwO
	 NDwi+HCxbYhm/1Ey94Yi3BgEawN3Ey/RcnTmqVUK33y4zpC9QmsIfp2WMLELnlgNa8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822156;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vpv/vmdkfZlrf1D3saWWjYeuL/pXovnQLKBxt2TJGeM=;
	b=m8apxodOIiszjLxBBlzBiYktmqva/UGdoj6BzqAWoN2pEHBQaskDqZwhOsLa/Er6Sfqv
	 9n2o4kq8jN6YXKMvsclUiPtBdBQ0EdNFhdjFGLmMGGUdcMo2gn1tA6pf9VmL+eXyTO9ly
	 syRKEjCRPIyaku3ASfCTcrqTixVVn9YFcQUpJTnVaTlfU61icitrMtsxmPHi/Y3U+L9Bj
	 VfmB9xHswV4WCn2PkBP2Lx7WtiClIIe6ZiXgcpxtPLdM2sd9xnmmQAvDzpxr4olK4M3bs
	 yO8K6pBb5Fozs2vPSYKRLz0flZdsHbEo7qITzPdzu/T7mkl0CrZc1pekK7Xe5Vyuhqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mIca8E93;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B6D5606A31A
	for <linux-ext4@vger.kernel.org>; Mon, 21 Dec 2026 03:02:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B6D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mIca8E93
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797822155; x=1829358155;
  h=from:to:cc:subject:date:message-id:mime-version:
   content-transfer-encoding;
  bh=Vpv/vmdkfZlrf1D3saWWjYeuL/pXovnQLKBxt2TJGeM=;
  b=mIca8E931DAK79Hvros2n/sizzLFN8fkpNo8vI67Yd/E5pFrPhyoAGeO
   05pQOJ8bOHwKfZDKDwYKW4BslGJby6XVfay+GPVWITOd/pgVv5WuvIglT
   kjMz/pxKyS41ATbfYBp/dAq7hECZvCvZOqMECiVbp1WG0DeJ5eO/1DO30
   BJQYW1t60uPuOXLlt8tKtGZOAYqnq0OSfVvs61t3olQqfENgdQEnhjGoX
   z86w4ClNhR3su4v+RL1osfATH2ppb19ZvzdX4xGgxMh0pVUNIQggA2xjL
   13cn340jaYQRuBb0EWJvKQGP9j2oXej4hyaQKXsRYW7wOxW6zWJV6BZjP
   g==;
X-CSE-ConnectionGUID: AC6V9WoeRYCSBAcgJ3+qwg==
X-CSE-MsgGUID: LgefZtoGTk2eINnkgtV0zQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6779544"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6779544"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 19:02:34 -0800
X-CSE-ConnectionGUID: Fwo2moj9TEmuUpnMb37cUQ==
X-CSE-MsgGUID: xRo9vEeeTLmY7HiyzERq9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18803730"
Received: from linux-pnp-server-17.sh.intel.com ([10.239.166.49])
  by orviesa001.jf.intel.com with ESMTP; 20 Dec 2026 19:02:12 -0800
From: Pan Deng <pan.deng@intel.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Tim Chen <tim.c.chen@linux.intel.com>,
	Tianyou Li <tianyou.li@intel.com>,
	Wangyang Guo <wangyang.guo@intel.com>,
	Jiebin Sun <jiebin.sun@intel.com>,
	Zhiguo Zhou <zhiguo.zhou@intel.com>,
	Pan Deng <pan.deng@intel.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH 0/2] jbd2: reduce contention on the transaction counters
Date: Mon, 21 Dec 2026 11:02:30 +0800
Message-ID: <20261221030232.2031714-1-pan.deng@intel.com>
X-Mailer: git-send-email 2.43.5
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Every handle start and stop updates t_updates and t_outstanding_credits
of the running transaction. They share a cache line with t_handle_count,
which every handle start also updates, and with t_expires, which every
handle stop reads. With UnixBench fsbuffer on ext4 on a high core count
system, perf c2c shows this cache line as the most contended one.

Patch 1 moves the two counters to cache lines of their own, and moves
t_expires away from t_handle_count.
Patch 2 packs the two counters into one atomic64_t, so that a handle
start or stop does one atomic operation instead of two.

UnixBench fsbuffer on ext4, two-socket system with 192 cores / 384
threads, Linux 7.4-rc5, median of 20 runs on each kernel:

  patch 1        +5.4%
  patch 1 + 2    +7.3%

Pan Deng (2):
  jbd2: reorder transaction_t fields to reduce false sharing
  jbd2: pack t_updates and t_outstanding_credits into one atomic64

 fs/ext4/fast_commit-test.c |   2 +-
 fs/jbd2/checkpoint.c       |   2 +-
 fs/jbd2/commit.c           |  21 +++---
 fs/jbd2/journal.c          |   2 +-
 fs/jbd2/transaction.c      |  63 ++++++++++--------
 include/linux/jbd2.h       | 128 ++++++++++++++++++++++++++++++-------
 6 files changed, 156 insertions(+), 62 deletions(-)


base-commit: 19cc08c1a6a650f8e54c0461ff198be6448f425d
-- 
2.43.0

