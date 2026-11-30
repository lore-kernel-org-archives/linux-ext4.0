Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057097;
	b=xsoeU0SaUkFNfNa/pzFld0AX2cpVR4rW6UhSpHA5D4wO4xW3nXiXszLvoBkagolMXAKD
	 4x26HyAmpl4LkNPqC4oD8JneP0t44lFq6vys+xK7diHMEAE3fvK8ja8zZJm9wktVXXwYp
	 mv+mgbs9dncYfRnCC1GzgIE8JEcrtq3XBYTIpURf6j9R9AHG8M3aJezUelAMRHvPcBI3u
	 VWjm++Rb7/YwJ2LLvgIf4KML3JbqYDu9A7hN+C12MEeph69mMV1/97WNe6XnUe7rRpdvb
	 SGehs12nfNrd3bHjfDi8vWI4lCwj81MbeQwjxV11Ms5Wca+LaFEGrxLWOFdz7Eqwytw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057097;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=vtNT9bP9sB8rOqk15C7t1PHi+XbNGK2leRSnfBzZ5l8=;
	b=1kBixV8xG/TxUuFMMHVXijSWgkfS3SNEtxh+ITv6l5kO8QywU6RLfVHJnhGqyzbzxmn1
	 d2PipPYZZZKs7Rg580ZutZH1WFsbaBOTgCG5PHIGrCihJyX1DRFBlQ43WN3hvDUu7A63Y
	 X72p8d8PwoynSnbMLeZEL/fVVnG+QQPr+8Glk3MAVwYhWQ53Yw3/TaZmwVA+C5eaottyV
	 xjIiuZbS+EQ2kyd847sSRLlePNR6avJpttuN774hOuya4EeJ6NN6KuKeVFcUI5ZfZUyqu
	 7GKpRpyd1fuwsS1tFpEddqyNQG2gMmm6GXeUUqHeF7gPR+mGqeOqnkNtBLHeSRVsRcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wmvcg+QA;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40704606A329;
	Mon, 30 Nov 2026 16:44:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40704606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wmvcg+QA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796057096; x=1827593096;
  h=date:from:to:cc:subject:message-id:references:
   mime-version:in-reply-to;
  bh=vtNT9bP9sB8rOqk15C7t1PHi+XbNGK2leRSnfBzZ5l8=;
  b=Wmvcg+QAbvGRwPjcAiskcXwdeYcTu+zjbzKVys8xUcgp0BRavY+FfW1Z
   lcopqAlA4wD7WyCah8MP8b0F8788pFWpNGHxJSing8QvLlhxUXObn5hKj
   4imVOblURJuNmkeNGnXNAkTUulNfTTUN9hnP7D7NM4kMHx8P9Tj9oqedt
   CdLWNScxr49kSAntwbhV7VIHXCLDZh41qpMltlHNHrZIM2zuaDdZO0yeT
   fF33Lu6NnmNjlS8SIKd8zpXzKXrrGGG5lvCVHxuQ/fjqUvoVVfeOK1h+Q
   9BbIv8OEcJx6AiC6s6ZdByyKCj2QYxhEyQ3T47robGftc52mnPdGr2nXb
   w==;
X-CSE-ConnectionGUID: SNHfh5oNTyWpuyAmADECJA==
X-CSE-MsgGUID: Mo0dfKA8TXuKBuZc38WbpA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4957277"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4957277"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 08:44:56 -0800
X-CSE-ConnectionGUID: gQLSs4O+SoyIzn+P7vxmFg==
X-CSE-MsgGUID: htaJzGQPTHiBCxASZzcegw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="13358644"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 30 Nov 2026 08:44:53 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xY4Uk-00000001bAP-0xn5;
	Mon, 30 Nov 2026 16:44:50 +0000
Date: Tue, 1 Dec 2026 00:44:21 +0800
From: kernel test robot <lkp@intel.com>
To: Edward Adam Davis <eadavis@sina.com>,
	syzbot+68178aa1e39c8606392e@syzkaller.appspotmail.com
Cc: llvm@lists.linux.dev, oe-kbuild-all@lists.linux.dev, djwong@kernel.org,
	jack@suse.cz, krisman@kernel.org, linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
	syzkaller-bugs@googlegroups.com, tytso@mit.edu
Subject: Re: [PATCH] ext4: Add validity checks for the casefold feature
Message-ID: <20261201003713.BSu5NSdv-lkp@intel.com>
References: <20261130110526.116017-1-eadavis@sina.com>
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
In-Reply-To: <20261130110526.116017-1-eadavis@sina.com>

Hi Edward,

kernel test robot noticed the following build errors:

[auto build test ERROR on tytso-ext4/dev]
[also build test ERROR on linus/master v7.4-rc5 next-20261127]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Edward-Adam-Davis/ext4-Add-validity-checks-for-the-casefold-feature/20261130-190526
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tytso/ext4.git dev
patch link:    https://lore.kernel.org/r/20261130110526.116017-1-eadavis%40sina.com
patch subject: [PATCH] ext4: Add validity checks for the casefold feature
config: um-x86_64_defconfig (https://download.01.org/0day-ci/archive/20261201/20261201003713.BSu5NSdv-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project ed93dc8f7a98c7dfdbf6f203bf72e6e9a82cde3e)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201003713.BSu5NSdv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/oe-kbuild-all/20261201003713.BSu5NSdv-lkp@intel.com/

All errors (new ones prefixed by >>):

>> fs/ext4/ioctl.c:1470:13: error: no member named 's_encoding' in 'struct super_block'
    1470 |                      !sb->s_encoding))
         |                       ~~  ^
   1 error generated.


vim +1470 fs/ext4/ioctl.c

  1404	
  1405	static int ext4_validate_tune_sb_params(struct super_block *sb,
  1406						struct ext4_tune_sb_params *params)
  1407	{
  1408		struct ext4_sb_info *sbi = EXT4_SB(sb);
  1409		struct ext4_super_block *es = sbi->s_es;
  1410		int enabling_casefold = 0;
  1411	
  1412		if (strnlen(params->mount_opts, sizeof(params->mount_opts)) ==
  1413		    sizeof(params->mount_opts))
  1414			return -E2BIG;
  1415	
  1416		if ((params->set_flags & ~TUNE_OPS_SUPPORTED) != 0)
  1417			return -EOPNOTSUPP;
  1418	
  1419		if ((params->set_flags & EXT4_TUNE_FL_ERRORS_BEHAVIOR) &&
  1420		    (params->errors_behavior > EXT4_ERRORS_PANIC))
  1421			return -EINVAL;
  1422	
  1423		if ((params->set_flags & EXT4_TUNE_FL_RESERVED_BLOCKS) &&
  1424		    (params->reserved_blocks > ext4_blocks_count(sbi->s_es) / 2))
  1425			return -EINVAL;
  1426		if ((params->set_flags & EXT4_TUNE_FL_DEF_HASH_ALG) &&
  1427		    ((params->def_hash_alg > DX_HASH_LAST) ||
  1428		     (params->def_hash_alg == DX_HASH_SIPHASH)))
  1429			return -EINVAL;
  1430		if ((params->set_flags & EXT4_TUNE_FL_FEATURES) &&
  1431		    (params->set_flags & EXT4_TUNE_FL_EDIT_FEATURES))
  1432			return -EINVAL;
  1433	
  1434		if (params->set_flags & EXT4_TUNE_FL_FEATURES) {
  1435			params->set_feature_compat_mask =
  1436				params->feature_compat &
  1437				~le32_to_cpu(es->s_feature_compat);
  1438			params->set_feature_incompat_mask =
  1439				params->feature_incompat &
  1440				~le32_to_cpu(es->s_feature_incompat);
  1441			params->set_feature_ro_compat_mask =
  1442				params->feature_ro_compat &
  1443				~le32_to_cpu(es->s_feature_ro_compat);
  1444			params->clear_feature_compat_mask =
  1445				~params->feature_compat &
  1446				le32_to_cpu(es->s_feature_compat);
  1447			params->clear_feature_incompat_mask =
  1448				~params->feature_incompat &
  1449				le32_to_cpu(es->s_feature_incompat);
  1450			params->clear_feature_ro_compat_mask =
  1451				~params->feature_ro_compat &
  1452				le32_to_cpu(es->s_feature_ro_compat);
  1453			params->set_flags |= EXT4_TUNE_FL_EDIT_FEATURES;
  1454		}
  1455		if (params->set_flags & EXT4_TUNE_FL_EDIT_FEATURES) {
  1456			if ((params->set_feature_compat_mask &
  1457			     ~EXT4_TUNE_SET_COMPAT_SUPP) ||
  1458			    (params->set_feature_incompat_mask &
  1459			     ~EXT4_TUNE_SET_INCOMPAT_SUPP) ||
  1460			    (params->set_feature_ro_compat_mask &
  1461			     ~EXT4_TUNE_SET_RO_COMPAT_SUPP) ||
  1462			    (params->clear_feature_compat_mask &
  1463			     ~EXT4_TUNE_CLEAR_COMPAT_SUPP) ||
  1464			    (params->clear_feature_incompat_mask &
  1465			     ~EXT4_TUNE_CLEAR_INCOMPAT_SUPP) ||
  1466			    (params->clear_feature_ro_compat_mask &
  1467			     ~EXT4_TUNE_CLEAR_RO_COMPAT_SUPP) ||
  1468			    (params->set_feature_incompat_mask &
  1469			     EXT4_FEATURE_INCOMPAT_CASEFOLD &&
> 1470			     !sb->s_encoding))
  1471				return -EOPNOTSUPP;
  1472	
  1473			/*
  1474			 * Filter out the features that are already set from
  1475			 * the set_mask.
  1476			 */
  1477			params->set_feature_compat_mask &=
  1478				~le32_to_cpu(es->s_feature_compat);
  1479			params->set_feature_incompat_mask &=
  1480				~le32_to_cpu(es->s_feature_incompat);
  1481			params->set_feature_ro_compat_mask &=
  1482				~le32_to_cpu(es->s_feature_ro_compat);
  1483			if (params->set_feature_incompat_mask &
  1484			    EXT4_FEATURE_INCOMPAT_CASEFOLD) {
  1485				enabling_casefold = 1;
  1486				if (!(params->set_flags & EXT4_TUNE_FL_ENCODING)) {
  1487					params->encoding = EXT4_ENC_UTF8_12_1;
  1488					params->set_flags |= EXT4_TUNE_FL_ENCODING;
  1489				}
  1490				if (!(params->set_flags &
  1491				      EXT4_TUNE_FL_ENCODING_FLAGS)) {
  1492					params->encoding_flags = 0;
  1493					params->set_flags |=
  1494						EXT4_TUNE_FL_ENCODING_FLAGS;
  1495				}
  1496			}
  1497			if (params->set_feature_compat_mask &
  1498			    EXT4_FEATURE_COMPAT_DIR_INDEX) {
  1499				uuid_t uu;
  1500	
  1501				memcpy(&uu, sbi->s_hash_seed, UUID_SIZE);
  1502				if (uuid_is_null(&uu))
  1503					generate_random_uuid((char *)&sbi->s_hash_seed);
  1504				if (params->set_flags & EXT4_TUNE_FL_DEF_HASH_ALG)
  1505					sbi->s_def_hash_version = params->def_hash_alg;
  1506				else if (sbi->s_def_hash_version == 0)
  1507					sbi->s_def_hash_version = DX_HASH_HALF_MD4;
  1508				if (!(es->s_flags &
  1509				      cpu_to_le32(EXT2_FLAGS_UNSIGNED_HASH)) &&
  1510				    !(es->s_flags &
  1511				      cpu_to_le32(EXT2_FLAGS_SIGNED_HASH))) {
  1512	#ifdef __CHAR_UNSIGNED__
  1513					sbi->s_hash_unsigned = 3;
  1514	#else
  1515					sbi->s_hash_unsigned = 0;
  1516	#endif
  1517				}
  1518			}
  1519		}
  1520		if (params->set_flags & EXT4_TUNE_FL_ENCODING) {
  1521			if (!enabling_casefold)
  1522				return -EINVAL;
  1523			if (params->encoding == 0)
  1524				params->encoding = EXT4_ENC_UTF8_12_1;
  1525			else if (params->encoding != EXT4_ENC_UTF8_12_1)
  1526				return -EINVAL;
  1527		}
  1528		if (params->set_flags & EXT4_TUNE_FL_ENCODING_FLAGS) {
  1529			if (!enabling_casefold)
  1530				return -EINVAL;
  1531			if (params->encoding_flags & ~SB_ENC_SUPP_MASK)
  1532				return -EINVAL;
  1533		}
  1534	
  1535		return 0;
  1536	}
  1537	

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
