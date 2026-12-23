Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798041339;
	b=ZcOM2qyYevf5NWeILRrELvzGbo7Luh85qmcEKbS9rJu70BVfYhBUz44CjQeOqJFNX9g6
	 Jv/BtTpufg0p1OHbPko8SnI+xkAUYUlbU6cnj5G6HfMN1Vorc8skleWjvKWjA2sNddYL7
	 U6LCMuOvWPNbzzEEqWYEC9HtWbETrAJPvcFNAlDGJ9QGb0uqmZT+SFbRfg4dgPNeFrsWs
	 TCvL4Y4s7yAscr7dAy5CCxtZAre8Uc0in2gsTKExKZJn9KsSKctGvorbJ4EB63pK3GKhT
	 EPjgmtBfi4Fgds9GpIKMa7nURDYt0BIIFYo28cS8cSfwHqNJjf1YeUsU7rnP0VrUiBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798041339;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=xwSiMT9945FK0WLTqaG6jInYoq64SYGedpKBRwR4jNU=;
	b=cao/8BCBmz8VbGR50x4GnPSQjW7f1d41g9XMikhfERfh89ZsBddmBwULVydEaAH12mEt
	 /hfn7n/nxs1sSFezPm0sh+Sp3bdKU+QMBh/Plu6DRPcD95h+dZa2IXYBieImdd/NZs3be
	 AaceRUAvPAlrJXvO6Y2H7vRw35/yksdmg86f8F7at6tcQY5UFjHvx63vcr+jfQZa71Gu7
	 ta54IclISLQe3HOVJpRZBLpbFLE6IzMPiPxCcBtQBpbm4FyA6ZcLtt3OVB2Hkj4VYGwfi
	 M04H0FyDnvkY91DpAWmjh/D0alXQKG+pPWJkbf4V96ZYmN8X6m/QVw+2YbK2aEYE8ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FuQmp4ob;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A67F606A31F;
	Wed, 23 Dec 2026 15:55:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A67F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FuQmp4ob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798041338; x=1829577338;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=xwSiMT9945FK0WLTqaG6jInYoq64SYGedpKBRwR4jNU=;
  b=FuQmp4obZSdnvdxBJvjkP4brOWWoiTfpcpnXm32b/sCDRJ2D8HhvSOPU
   G3Fw2FTfU3/fsly4tUfUJ1Yz8FF8P3953ysJwtRDMqqr1D+w21LWocj58
   eDQu1I1MpQON8PrkQnZu99F1wd1y45dlCOC4cyJVx95spXgHP59tba1oU
   kIeq4TY4yMaHXNo5+q+jERJ+fD0P3pcild9lR0n0SbKsGqwbjEdd6NyE7
   oXom8Wo1kSu3BItGMwEN+XRA2ArOYodquC2cPir1fwUsDgvE0z51V1BBG
   2/5DKibnFUIQWnusGoNbegvPkn2MjP5ocbB0yRrLm5yIulN3rdpGDaEsm
   A==;
X-CSE-ConnectionGUID: FhDrCNtjT6ab3EmZtmzbcw==
X-CSE-MsgGUID: 0lxCrn53TGaXTSQWZ42ZoA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7020218"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7020218"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 07:55:37 -0800
X-CSE-ConnectionGUID: VSEElH2PTaelrxbtCG7e3A==
X-CSE-MsgGUID: BJtgfwfFRmWG2QBy/yk6XA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="16482645"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa001.fm.intel.com with ESMTP; 23 Dec 2026 07:55:35 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgOgd-000000006WJ-3y8y;
	Wed, 23 Dec 2026 15:55:31 +0000
Date: Wed, 23 Dec 2026 23:54:57 +0800
From: kernel test robot <lkp@intel.com>
To: Xing Ma <maxing.lan@bytedance.com>, Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: oe-kbuild-all@lists.linux.dev, Zhang Yi <yi.zhang@huawei.com>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>, linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] ext4: add KUnit coverage for fast commit tracking
 races
Message-ID: <20261223234952.YZazPiO1-lkp@intel.com>
References: <20261222113706.1478467-5-maxing.lan@bytedance.com>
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
In-Reply-To: <20261222113706.1478467-5-maxing.lan@bytedance.com>

Hi Xing,

kernel test robot noticed the following build warnings:

[auto build test WARNING on aceadbccd428fb8e6593b27a3091d961f80225d1]

url:    https://github.com/intel-lab-lkp/linux/commits/Xing-Ma/jbd2-ext4-clear-ongoing-flags-while-holding-s_fc_lock/20261222-113707
base:   aceadbccd428fb8e6593b27a3091d961f80225d1
patch link:    https://lore.kernel.org/r/20261222113706.1478467-5-maxing.lan%40bytedance.com
patch subject: [PATCH v4 4/4] ext4: add KUnit coverage for fast commit tracking races
config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261223/20261223234952.YZazPiO1-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261223/20261223234952.YZazPiO1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261223234952.YZazPiO1-lkp@intel.com/

All warnings (new ones prefixed by >>):

   fs/ext4/fast_commit-test.c: In function 'test_fc_commit_paths':
>> fs/ext4/fast_commit-test.c:2806:1: warning: the frame size of 1304 bytes is larger than 1280 bytes [-Wframe-larger-than=]
    2806 | }
         | ^


vim +2806 fs/ext4/fast_commit-test.c

f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2355  
97211e479963e7a Theodore Ts'o 2026-11-05  2356  static void test_fc_commit_paths(struct kunit *test)
97211e479963e7a Theodore Ts'o 2026-11-05  2357  {
97211e479963e7a Theodore Ts'o 2026-11-05  2358  	struct fc_test_ctx *ctx = test->priv;
97211e479963e7a Theodore Ts'o 2026-11-05  2359  	struct super_block *sb = ctx->sb;
97211e479963e7a Theodore Ts'o 2026-11-05  2360  	struct ext4_sb_info *sbi = ctx->sbi;
97211e479963e7a Theodore Ts'o 2026-11-05  2361  	struct inode *file1 = get_mock_inode(ctx, TEST_FILE1_INO);
97211e479963e7a Theodore Ts'o 2026-11-05  2362  	struct ext4_inode_info *ei1 = EXT4_I(file1);
97211e479963e7a Theodore Ts'o 2026-11-05  2363  	struct ext4_fc_tl tl;
97211e479963e7a Theodore Ts'o 2026-11-05  2364  
97211e479963e7a Theodore Ts'o 2026-11-05  2365  	/* 1) Already-committed TID is skipped (-EALREADY) */
97211e479963e7a Theodore Ts'o 2026-11-05  2366  	ctx->journal.j_commit_sequence = 10;
97211e479963e7a Theodore Ts'o 2026-11-05  2367  	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
97211e479963e7a Theodore Ts'o 2026-11-05  2368  	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_skipped_commits, 1UL);
97211e479963e7a Theodore Ts'o 2026-11-05  2369  
97211e479963e7a Theodore Ts'o 2026-11-05  2370  	/* 1b) JOURNAL_FAST_COMMIT disabled delegates to jbd2_complete_transaction */
97211e479963e7a Theodore Ts'o 2026-11-05  2371  	clear_opt2(sb, JOURNAL_FAST_COMMIT);
97211e479963e7a Theodore Ts'o 2026-11-05  2372  	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
97211e479963e7a Theodore Ts'o 2026-11-05  2373  	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_skipped_commits, 1UL);
97211e479963e7a Theodore Ts'o 2026-11-05  2374  	set_opt2(sb, JOURNAL_FAST_COMMIT);
97211e479963e7a Theodore Ts'o 2026-11-05  2375  
97211e479963e7a Theodore Ts'o 2026-11-05  2376  	/* 1c) jbd2_fc_begin_commit failure (ts_tid == 0 -> -EINVAL) records FAILED */
97211e479963e7a Theodore Ts'o 2026-11-05  2377  	ctx->journal.j_commit_sequence = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2378  	ctx->journal.j_commit_request = 10;
97211e479963e7a Theodore Ts'o 2026-11-05  2379  	ctx->journal.j_stats.ts_tid = 0;
97211e479963e7a Theodore Ts'o 2026-11-05  2380  	ctx->journal.j_running_transaction = NULL;
97211e479963e7a Theodore Ts'o 2026-11-05  2381  	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
97211e479963e7a Theodore Ts'o 2026-11-05  2382  	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_failed_commits, 1UL);
97211e479963e7a Theodore Ts'o 2026-11-05  2383  	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_ineligible_commits, 1UL);
97211e479963e7a Theodore Ts'o 2026-11-05  2384  	ctx->journal.j_stats.ts_tid = 1;
97211e479963e7a Theodore Ts'o 2026-11-05  2385  	ctx->journal.j_running_transaction = &ctx->running_txn;
97211e479963e7a Theodore Ts'o 2026-11-05  2386  	sbi->s_fc_stats.fc_failed_commits = 0;
97211e479963e7a Theodore Ts'o 2026-11-05  2387  	sbi->s_fc_stats.fc_ineligible_commits = 0;
97211e479963e7a Theodore Ts'o 2026-11-05  2388  
13f8331aba2e648 Xing Ma       2026-12-22  2389  	/* 2) Ineligible transaction falls back to full commit */
97211e479963e7a Theodore Ts'o 2026-11-05  2390  	ctx->journal.j_commit_sequence = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2391  	ctx->journal.j_commit_request = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2392  	ctx->running_txn.t_tid = 10;
97211e479963e7a Theodore Ts'o 2026-11-05  2393  	ext4_fc_mark_ineligible(sb, EXT4_FC_REASON_XATTR, &ctx->handle);
97211e479963e7a Theodore Ts'o 2026-11-05  2394  	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
97211e479963e7a Theodore Ts'o 2026-11-05  2395  	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_ineligible_commits, 1UL);
13f8331aba2e648 Xing Ma       2026-12-22  2396  	ctx->running_txn.t_fc_ineligible = false;
13f8331aba2e648 Xing Ma       2026-12-22  2397  	ctx->handle.h_fc_ineligible = 0;
97211e479963e7a Theodore Ts'o 2026-11-05  2398  
97211e479963e7a Theodore Ts'o 2026-11-05  2399  	/* 3) Data flush failure (-EIO) clears FLUSHING_DATA and falls back */
97211e479963e7a Theodore Ts'o 2026-11-05  2400  	ctx->journal.j_commit_sequence = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2401  	ctx->journal.j_commit_request = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2402  	ctx->running_txn.t_tid = 10;
97211e479963e7a Theodore Ts'o 2026-11-05  2403  	ext4_fc_track_inode(&ctx->handle, file1);
97211e479963e7a Theodore Ts'o 2026-11-05  2404  	WRITE_ONCE(ei1->jinode->i_flags, JI_WRITE_DATA);
97211e479963e7a Theodore Ts'o 2026-11-05  2405  	ctx->submit_inode_data_err = -EIO;
97211e479963e7a Theodore Ts'o 2026-11-05  2406  	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
97211e479963e7a Theodore Ts'o 2026-11-05  2407  	KUNIT_EXPECT_FALSE(test,
97211e479963e7a Theodore Ts'o 2026-11-05  2408  			   ext4_test_inode_state(file1, EXT4_STATE_FC_FLUSHING_DATA));
97211e479963e7a Theodore Ts'o 2026-11-05  2409  	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_failed_commits, 1UL);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2410  	KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
97211e479963e7a Theodore Ts'o 2026-11-05  2411  	WRITE_ONCE(ei1->jinode->i_flags, 0);
97211e479963e7a Theodore Ts'o 2026-11-05  2412  	ctx->submit_inode_data_err = 0;
97211e479963e7a Theodore Ts'o 2026-11-05  2413  
97211e479963e7a Theodore Ts'o 2026-11-05  2414  	/* 4) Snapshot ES miss (-EAGAIN) records INELIGIBLE status and falls back */
97211e479963e7a Theodore Ts'o 2026-11-05  2415  	ctx->journal.j_commit_sequence = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2416  	ctx->journal.j_commit_request = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2417  	ctx->running_txn.t_tid = 10;
97211e479963e7a Theodore Ts'o 2026-11-05  2418  	ext4_fc_track_range(&ctx->handle, file1, 0, 1);
97211e479963e7a Theodore Ts'o 2026-11-05  2419  	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
97211e479963e7a Theodore Ts'o 2026-11-05  2420  	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_ineligible_commits, 3UL);
97211e479963e7a Theodore Ts'o 2026-11-05  2421  	/* Failed commits count does not increment on -EAGAIN */
97211e479963e7a Theodore Ts'o 2026-11-05  2422  	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_failed_commits, 1UL);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2423  	KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
97211e479963e7a Theodore Ts'o 2026-11-05  2424  
97211e479963e7a Theodore Ts'o 2026-11-05  2425  	/* 5) jbd2_fc_wait_bufs I/O failure (-EIO) records FAILED status */
97211e479963e7a Theodore Ts'o 2026-11-05  2426  	ctx->journal.j_commit_sequence = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2427  	ctx->journal.j_commit_request = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2428  	ctx->running_txn.t_tid = 10;
97211e479963e7a Theodore Ts'o 2026-11-05  2429  	ctx->journal.j_fc_off = 0;
97211e479963e7a Theodore Ts'o 2026-11-05  2430  	sbi->s_fc_bytes = 0;
97211e479963e7a Theodore Ts'o 2026-11-05  2431  	ext4_fc_track_inode(&ctx->handle, file1);
97211e479963e7a Theodore Ts'o 2026-11-05  2432  	ctx->fail_fc_wait_bufs = true;
97211e479963e7a Theodore Ts'o 2026-11-05  2433  	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
97211e479963e7a Theodore Ts'o 2026-11-05  2434  	KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_failed_commits, 2UL);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2435  	KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
97211e479963e7a Theodore Ts'o 2026-11-05  2436  	ctx->fail_fc_wait_bufs = false;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2437  	KUNIT_EXPECT_EQ(test, ctx->fallback_cleanup_calls, 4U);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2438  	KUNIT_EXPECT_EQ(test, ctx->fallback_tid_mismatches, 0U);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2439  	KUNIT_EXPECT_EQ(test, ctx->fallback_missing_full_flag, 0U);
97211e479963e7a Theodore Ts'o 2026-11-05  2440  
97211e479963e7a Theodore Ts'o 2026-11-05  2441  	/*
97211e479963e7a Theodore Ts'o 2026-11-05  2442  	 * 6) Two consecutive successful fast commits in the same TID, with an
97211e479963e7a Theodore Ts'o 2026-11-05  2443  	 *    external journal device (j_fs_dev != j_dev) triggering cache flush.
97211e479963e7a Theodore Ts'o 2026-11-05  2444  	 */
97211e479963e7a Theodore Ts'o 2026-11-05  2445  	ctx->journal.j_commit_sequence = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2446  	ctx->journal.j_commit_request = 9;
97211e479963e7a Theodore Ts'o 2026-11-05  2447  	ctx->running_txn.t_tid = 10;
97211e479963e7a Theodore Ts'o 2026-11-05  2448  	ctx->journal.j_fc_off = 0;
3fdc628f77746e9 Xing Ma       2026-12-22  2449  	ctx->journal.j_fc_running_tid = 0;
3fdc628f77746e9 Xing Ma       2026-12-22  2450  	ctx->journal.j_fc_committed_tid = 0;
97211e479963e7a Theodore Ts'o 2026-11-05  2451  	sbi->s_fc_bytes = 0;
97211e479963e7a Theodore Ts'o 2026-11-05  2452  	ctx->journal.j_fs_dev = &ctx->ext_jdev;
97211e479963e7a Theodore Ts'o 2026-11-05  2453  	ctx->fc_flush_calls = 0;
97211e479963e7a Theodore Ts'o 2026-11-05  2454  
97211e479963e7a Theodore Ts'o 2026-11-05  2455  	down_write(&ei1->i_data_sem);
97211e479963e7a Theodore Ts'o 2026-11-05  2456  	ext4_es_insert_extent(file1, 0, 2, 200, EXTENT_STATUS_WRITTEN, false);
97211e479963e7a Theodore Ts'o 2026-11-05  2457  	up_write(&ei1->i_data_sem);
97211e479963e7a Theodore Ts'o 2026-11-05  2458  	ext4_fc_track_range(&ctx->handle, file1, 0, 1);
97211e479963e7a Theodore Ts'o 2026-11-05  2459  
97211e479963e7a Theodore Ts'o 2026-11-05  2460  	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
3fdc628f77746e9 Xing Ma       2026-12-22  2461  	KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid, 1ULL);
97211e479963e7a Theodore Ts'o 2026-11-05  2462  	KUNIT_EXPECT_EQ(test, ctx->fc_flush_calls, 1U);
97211e479963e7a Theodore Ts'o 2026-11-05  2463  	KUNIT_EXPECT_PTR_EQ(test, ctx->last_flushed_bdev, &ctx->ext_jdev);
97211e479963e7a Theodore Ts'o 2026-11-05  2464  	KUNIT_EXPECT_EQ(test, sbi->s_fc_bytes, (unsigned int)TEST_BLK_SIZE);
97211e479963e7a Theodore Ts'o 2026-11-05  2465  
97211e479963e7a Theodore Ts'o 2026-11-05  2466  	/* Block 0 starts with EXT4_FC_TAG_HEAD */
97211e479963e7a Theodore Ts'o 2026-11-05  2467  	memcpy(&tl, ctx->fc_buf_data[0], EXT4_FC_TAG_BASE_LEN);
97211e479963e7a Theodore Ts'o 2026-11-05  2468  	KUNIT_EXPECT_EQ(test, le16_to_cpu(tl.fc_tag), (u16)EXT4_FC_TAG_HEAD);
97211e479963e7a Theodore Ts'o 2026-11-05  2469  
97211e479963e7a Theodore Ts'o 2026-11-05  2470  	/* Second fast commit in the same TID (block 1 starts with INODE, not HEAD) */
97211e479963e7a Theodore Ts'o 2026-11-05  2471  	ext4_fc_track_inode(&ctx->handle, file1);
97211e479963e7a Theodore Ts'o 2026-11-05  2472  	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
3fdc628f77746e9 Xing Ma       2026-12-22  2473  	KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid, 2ULL);
97211e479963e7a Theodore Ts'o 2026-11-05  2474  	KUNIT_EXPECT_EQ(test, sbi->s_fc_bytes, (unsigned int)(2 * TEST_BLK_SIZE));
97211e479963e7a Theodore Ts'o 2026-11-05  2475  	memcpy(&tl, ctx->fc_buf_data[1], EXT4_FC_TAG_BASE_LEN);
97211e479963e7a Theodore Ts'o 2026-11-05  2476  	KUNIT_EXPECT_EQ(test, le16_to_cpu(tl.fc_tag), (u16)EXT4_FC_TAG_INODE);
97211e479963e7a Theodore Ts'o 2026-11-05  2477  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2478  	/*
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2479  	 * 7) Real leader ext4_fc_commit() concurrent with two waiters:
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2480  	 *    - A leader thread enters ext4_fc_commit() for file1 and pauses in
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2481  	 *      ext4_fc_issue_flush(); while ongoing, file2 is tracked onto
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2482  	 *      FC_Q_STAGING and two waiters block in jbd2_fc_begin_commit().
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2483  	 *    - When the leader completes, neither waiter skips; one runs a
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2484  	 *      follow-up fast commit writing file2's INODE/TAIL/CRC, and the
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2485  	 *      second skips with -EALREADY only after that follow-up finishes.
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2486  	 */
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2487  	{
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2488  		struct inode *file2 = get_mock_inode(ctx, TEST_FILE2_INO);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2489  		struct fc_waiter_ctx *workers;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2490  		struct task_struct *t[3] = {};
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2491  		int cleanup_before = atomic_read(&ctx->fc_cleanup_calls);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2492  		unsigned int bytes_before = sbi->s_fc_bytes;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2493  		unsigned int followup_blk = ctx->journal.j_fc_off + 1;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2494  		u64 base_tid = ctx->journal.j_fc_running_tid;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2495  		struct ext4_fc_tl tail_tl;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2496  		struct ext4_fc_tail tail;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2497  		__le32 fc_ino;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2498  		u32 crc;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2499  		size_t tail_off;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2500  		unsigned long deadline;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2501  		int i;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2502  		bool leader_flushed, ready = false, followup_flushed = false;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2503  		bool timed_out = false;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2504  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2505  		workers = kunit_kcalloc(test, 3, sizeof(*workers), GFP_KERNEL);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2506  		KUNIT_ASSERT_NOT_NULL(test, workers);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2507  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2508  		init_completion(&ctx->flush_entered);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2509  		init_completion(&ctx->allow_flush);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2510  		ext4_fc_track_inode(&ctx->handle, file1);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2511  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2512  		for (i = 0; i < 3; i++) {
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2513  			workers[i].test = test;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2514  			workers[i].journal = &ctx->journal;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2515  			workers[i].tid = 10;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2516  			workers[i].ret = -EINVAL;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2517  			init_completion(&workers[i].done);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2518  			t[i] = kthread_create(fc_commit_waiter,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2519  					      &workers[i], "fc_work_%d", i);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2520  			if (IS_ERR(t[i])) {
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2521  				while (--i >= 0)
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2522  					kthread_stop_put(t[i]);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2523  				KUNIT_ASSERT_FALSE(test, true);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2524  			}
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2525  			get_task_struct(t[i]);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2526  		}
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2527  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2528  		WRITE_ONCE(ctx->gate_flush, true);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2529  		wake_up_process(t[0]);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2530  		leader_flushed = wait_for_completion_timeout(&ctx->flush_entered,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2531  							     5 * HZ);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2532  		if (leader_flushed) {
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2533  			/* Queue file2 onto FC_Q_STAGING during leader FC */
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2534  			ext4_fc_track_inode(&ctx->handle, file2);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2535  			KUNIT_EXPECT_FALSE(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2536  					   list_empty(&sbi->s_fc_q[FC_Q_STAGING]));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2537  			wake_up_process(t[1]);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2538  			wake_up_process(t[2]);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2539  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2540  			deadline = jiffies + 5 * HZ;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2541  			while (fc_waitq_count(&ctx->journal.j_fc_wait) < 2 &&
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2542  			       time_before(jiffies, deadline))
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2543  				usleep_range(500, 1000);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2544  			ready = fc_waitq_count(&ctx->journal.j_fc_wait) == 2;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2545  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2546  			/* Release only the leader so the follow-up pauses too */
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2547  			reinit_completion(&ctx->flush_entered);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2548  			complete(&ctx->allow_flush);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2549  		} else {
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2550  			WRITE_ONCE(ctx->gate_flush, false);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2551  			complete_all(&ctx->allow_flush);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2552  		}
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2553  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2554  		if (leader_flushed && ready) {
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2555  			followup_flushed =
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2556  				wait_for_completion_timeout(&ctx->flush_entered,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2557  							    5 * HZ);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2558  			deadline = jiffies + 5 * HZ;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2559  			while (followup_flushed &&
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2560  			       !fc_waitq_count(&ctx->journal.j_fc_wait) &&
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2561  			       !completion_done(&workers[1].done) &&
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2562  			       !completion_done(&workers[2].done) &&
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2563  			       time_before(jiffies, deadline))
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2564  				usleep_range(500, 1000);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2565  			KUNIT_EXPECT_EQ(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2566  					fc_waitq_count(&ctx->journal.j_fc_wait), 1);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2567  			KUNIT_EXPECT_FALSE(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2568  					   completion_done(&workers[1].done));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2569  			KUNIT_EXPECT_FALSE(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2570  					   completion_done(&workers[2].done));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2571  		}
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2572  		complete_all(&ctx->allow_flush);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2573  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2574  		for (i = 0; i < 3; i++) {
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2575  			if ((i == 0 || leader_flushed) &&
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2576  			    !wait_for_completion_timeout(&workers[i].done,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2577  							 5 * HZ)) {
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2578  				timed_out = true;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2579  				write_lock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2580  				WRITE_ONCE(ctx->journal.j_flags,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2581  					   ctx->journal.j_flags | JBD2_ABORT);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2582  				write_unlock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2583  				wake_up(&ctx->journal.j_fc_wait);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2584  			}
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2585  			kthread_stop_put(t[i]);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2586  		}
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2587  		WRITE_ONCE(ctx->gate_flush, false);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2588  		if (timed_out) {
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2589  			write_lock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2590  			WRITE_ONCE(ctx->journal.j_flags,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2591  				   ctx->journal.j_flags & ~JBD2_ABORT);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2592  			write_unlock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2593  		}
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2594  		KUNIT_ASSERT_TRUE(test, leader_flushed);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2595  		KUNIT_ASSERT_TRUE(test, ready);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2596  		KUNIT_ASSERT_TRUE(test, followup_flushed);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2597  		KUNIT_ASSERT_FALSE(test, timed_out);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2598  		KUNIT_EXPECT_EQ(test, workers[0].ret, 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2599  		KUNIT_EXPECT_EQ(test, workers[1].ret, 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2600  		KUNIT_EXPECT_EQ(test, workers[2].ret, 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2601  		KUNIT_EXPECT_EQ(test, workers[1].committed, base_tid + 2);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2602  		KUNIT_EXPECT_EQ(test, workers[2].committed, base_tid + 2);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2603  		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_running_tid,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2604  				base_tid + 2);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2605  		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2606  				base_tid + 2);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2607  		KUNIT_EXPECT_EQ(test, atomic_read(&ctx->fc_cleanup_calls),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2608  				cleanup_before + 2);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2609  		KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2610  		KUNIT_EXPECT_EQ(test, sbi->s_fc_bytes,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2611  				bytes_before + 2 * TEST_BLK_SIZE);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2612  		KUNIT_EXPECT_TRUE(test, list_empty(&EXT4_I(file2)->i_fc_list));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2613  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2614  		/* Verify follow-up block carries file2's INODE and TAIL TLVs */
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2615  		KUNIT_ASSERT_LT(test, followup_blk,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2616  				(unsigned int)TEST_MAX_FC_BUFS);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2617  		memcpy(&tl, ctx->fc_buf_data[followup_blk],
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2618  		       EXT4_FC_TAG_BASE_LEN);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2619  		KUNIT_EXPECT_EQ(test, le16_to_cpu(tl.fc_tag),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2620  				(u16)EXT4_FC_TAG_INODE);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2621  		KUNIT_ASSERT_LE(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2622  				(size_t)(2 * EXT4_FC_TAG_BASE_LEN +
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2623  					 le16_to_cpu(tl.fc_len) +
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2624  					 sizeof(tail)),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2625  				(size_t)TEST_BLK_SIZE);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2626  		KUNIT_ASSERT_EQ(test, le16_to_cpu(tl.fc_len),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2627  				sizeof(fc_ino) + EXT4_GOOD_OLD_INODE_SIZE +
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2628  				TEST_EXTRA_ISIZE);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2629  		memcpy(&fc_ino,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2630  		       ctx->fc_buf_data[followup_blk] + EXT4_FC_TAG_BASE_LEN,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2631  		       sizeof(fc_ino));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2632  		KUNIT_EXPECT_EQ(test, le32_to_cpu(fc_ino),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2633  				(u32)TEST_FILE2_INO);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2634  		memcpy(&tail_tl,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2635  		       ctx->fc_buf_data[followup_blk] + EXT4_FC_TAG_BASE_LEN +
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2636  		       le16_to_cpu(tl.fc_len),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2637  		       EXT4_FC_TAG_BASE_LEN);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2638  		KUNIT_EXPECT_EQ(test, le16_to_cpu(tail_tl.fc_tag),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2639  				(u16)EXT4_FC_TAG_TAIL);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2640  		KUNIT_ASSERT_GE(test, (size_t)le16_to_cpu(tail_tl.fc_len),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2641  				sizeof(tail));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2642  		tail_off = 2 * EXT4_FC_TAG_BASE_LEN + le16_to_cpu(tl.fc_len);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2643  		KUNIT_ASSERT_EQ(test, tail_off + le16_to_cpu(tail_tl.fc_len),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2644  				(size_t)TEST_BLK_SIZE);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2645  		memcpy(&tail, ctx->fc_buf_data[followup_blk] + tail_off,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2646  		       sizeof(tail));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2647  		crc = ext4_chksum(0, ctx->fc_buf_data[followup_blk],
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2648  				  tail_off + offsetof(struct ext4_fc_tail, fc_crc));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2649  		KUNIT_EXPECT_EQ(test, le32_to_cpu(tail.fc_crc), crc);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2650  		KUNIT_EXPECT_EQ(test, le32_to_cpu(tail.fc_tid), 10U);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2651  	}
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2652  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2653  	/*
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2654  	 * 8) Fallback edge cases:
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2655  	 *    - Already-committed journal with no running transaction returns 0
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2656  	 *      without advancing j_fc_committed_tid or leaking ongoing flags.
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2657  	 *    - Aborted journal propagates -EIO without leaving ONGOING set,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2658  	 *      both with j_running_transaction present and when it is NULL.
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2659  	 */
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2660  	{
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2661  		u64 committed_before = ctx->journal.j_fc_committed_tid;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2662  		u64 running_before = ctx->journal.j_fc_running_tid;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2663  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2664  		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10), 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2665  		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_running_tid,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2666  				running_before + 1);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2667  		ctx->journal.j_commit_sequence = 10;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2668  		ctx->journal.j_running_transaction = NULL;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2669  		KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit_fallback(&ctx->journal), 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2670  		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2671  				committed_before);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2672  		KUNIT_ASSERT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2673  		KUNIT_ASSERT_EQ(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2674  				ctx->journal.j_flags & JBD2_FAST_COMMIT_FALLBACK,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2675  				0UL);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2676  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2677  		/* Aborted fallback with running transaction still present */
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2678  		ctx->journal.j_commit_sequence = 9;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2679  		ctx->journal.j_running_transaction = &ctx->running_txn;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2680  		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10), 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2681  		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_running_tid,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2682  				running_before + 2);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2683  		write_lock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2684  		WRITE_ONCE(ctx->journal.j_flags,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2685  			   ctx->journal.j_flags | JBD2_ABORT);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2686  		write_unlock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2687  		KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit_fallback(&ctx->journal),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2688  				-EIO);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2689  		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2690  				committed_before);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2691  		KUNIT_ASSERT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2692  		KUNIT_ASSERT_EQ(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2693  				ctx->journal.j_flags & JBD2_FAST_COMMIT_FALLBACK,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2694  				0UL);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2695  		write_lock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2696  		WRITE_ONCE(ctx->journal.j_flags,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2697  			   ctx->journal.j_flags & ~JBD2_ABORT);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2698  		write_unlock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2699  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2700  		/* Aborted fallback with j_running_transaction == NULL */
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2701  		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10), 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2702  		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_running_tid,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2703  				running_before + 3);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2704  		write_lock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2705  		WRITE_ONCE(ctx->journal.j_flags,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2706  			   ctx->journal.j_flags | JBD2_ABORT);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2707  		write_unlock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2708  		ctx->journal.j_running_transaction = NULL;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2709  		KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit_fallback(&ctx->journal),
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2710  				-EIO);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2711  		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2712  				committed_before);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2713  		KUNIT_ASSERT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2714  		KUNIT_ASSERT_EQ(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2715  				ctx->journal.j_flags & JBD2_FAST_COMMIT_FALLBACK,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2716  				0UL);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2717  		write_lock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2718  		WRITE_ONCE(ctx->journal.j_flags,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2719  			   ctx->journal.j_flags & ~JBD2_ABORT);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2720  		write_unlock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2721  		ctx->journal.j_running_transaction = &ctx->running_txn;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2722  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2723  		/*
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2724  		 * Normal FC ending while a full commit is already pending
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2725  		 * (JBD2_FULL_COMMIT_ONGOING set without FALLBACK): clears only
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2726  		 * FAST_COMMIT_ONGOING, advances j_fc_committed_tid, and keeps
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2727  		 * JBD2_FULL_COMMIT_ONGOING set for the waiting full commit.
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2728  		 */
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2729  		KUNIT_ASSERT_EQ(test, jbd2_fc_begin_commit(&ctx->journal, 10), 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2730  		write_lock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2731  		WRITE_ONCE(ctx->journal.j_flags,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2732  			   ctx->journal.j_flags | JBD2_FULL_COMMIT_ONGOING);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2733  		write_unlock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2734  		KUNIT_EXPECT_EQ(test, jbd2_fc_end_commit(&ctx->journal), 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2735  		KUNIT_EXPECT_EQ(test, ctx->journal.j_fc_committed_tid,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2736  				ctx->journal.j_fc_running_tid);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2737  		KUNIT_EXPECT_EQ(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2738  				ctx->journal.j_flags & JBD2_FAST_COMMIT_ONGOING,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2739  				0UL);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2740  		KUNIT_EXPECT_NE(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2741  				ctx->journal.j_flags & JBD2_FULL_COMMIT_ONGOING,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2742  				0UL);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2743  		jbd2_fc_clear_commit_ongoing(&ctx->journal, 1);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2744  		KUNIT_ASSERT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2745  	}
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2746  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2747  	/*
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2748  	 * 9) Aborted journal propagates -EIO directly from ext4_fc_commit()
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2749  	 *    even when j_running_transaction is NULL, and concurrent waiters
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2750  	 *    handle full-commit tid boundaries and journal abort wakeups.
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2751  	 */
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2752  	write_lock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2753  	WRITE_ONCE(ctx->journal.j_flags, ctx->journal.j_flags | JBD2_ABORT);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2754  	write_unlock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2755  	ctx->journal.j_running_transaction = NULL;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2756  	KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), -EIO);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2757  	write_lock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2758  	WRITE_ONCE(ctx->journal.j_flags, ctx->journal.j_flags & ~JBD2_ABORT);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2759  	write_unlock(&ctx->journal.j_state_lock);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2760  	ctx->journal.j_running_transaction = &ctx->running_txn;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2761  	test_fc_commit_waiter_edges(test, ctx);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2762  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2763  	/*
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2764  	 * 10) Handleless eviction via ext4_fc_del_evict() on a create-only
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2765  	 *     inode (tracked solely on i_fc_dilist) racing during data flush
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2766  	 *     marks the transaction ineligible under s_fc_lock and cancels
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2767  	 *     fast commit as INELIGIBLE before snapshotting.
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2768  	 */
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2769  	{
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2770  		struct inode *dir = get_mock_inode(ctx, TEST_DIR_INO);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2771  		struct inode *subdir = get_mock_inode(ctx, TEST_SUBDIR_INO);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2772  		struct dentry d_parent, d_sub;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2773  		unsigned long commits_before = sbi->s_fc_stats.fc_num_commits;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2774  		unsigned long inelig_before = sbi->s_fc_stats.fc_ineligible_commits;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2775  		unsigned long failed_before = sbi->s_fc_stats.fc_failed_commits;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2776  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2777  		ctx->journal.j_commit_sequence = 9;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2778  		ctx->journal.j_commit_request = 9;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2779  		ctx->running_txn.t_tid = 10;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2780  		ctx->running_txn.t_fc_ineligible = false;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2781  		init_mock_dentry(&d_parent, NULL, "dir", dir, sb);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2782  		init_mock_dentry(&d_sub, &d_parent, "evicted_dir", subdir, sb);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2783  		ext4_fc_track_create(&ctx->handle, &d_sub);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2784  		KUNIT_EXPECT_TRUE(test, list_empty(&EXT4_I(subdir)->i_fc_list));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2785  		KUNIT_EXPECT_FALSE(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2786  				   list_empty(&EXT4_I(subdir)->i_fc_dilist));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2787  
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2788  		ext4_fc_track_inode(&ctx->handle, file1);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2789  		WRITE_ONCE(ei1->jinode->i_flags, JI_WRITE_DATA);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2790  		ctx->evict_on_submit_data = subdir;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2791  		KUNIT_EXPECT_EQ(test, ext4_fc_commit(&ctx->journal, 10), 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2792  		KUNIT_EXPECT_TRUE(test,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2793  				  list_empty(&EXT4_I(subdir)->i_fc_dilist));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2794  		KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_num_commits,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2795  				commits_before);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2796  		KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_ineligible_commits,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2797  				inelig_before + 1);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2798  		KUNIT_EXPECT_EQ(test, sbi->s_fc_stats.fc_failed_commits,
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2799  				failed_before);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2800  		KUNIT_EXPECT_FALSE(test, jbd2_fc_commit_ongoing(&ctx->journal));
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2801  		WRITE_ONCE(ei1->jinode->i_flags, 0);
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2802  		ctx->running_txn.t_fc_ineligible = false;
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2803  	}
f34fbb4fd7bb3c0 Xing Ma       2026-12-22  2804  
97211e479963e7a Theodore Ts'o 2026-11-05  2805  	ctx->journal.j_fs_dev = &ctx->bdev;
97211e479963e7a Theodore Ts'o 2026-11-05 @2806  }
97211e479963e7a Theodore Ts'o 2026-11-05  2807  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
