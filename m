Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798365950;
	b=5NQEx6As1mDzLpEYCtzgCzfkhtNCfEl9jIkrp2EphpxnWZT2wYWo9Xz1QfEubu/3FMRN
	 yq5ozszswOOHewgpXDDX3VEi5oELrCZcTgf10a7mNMriihNKHRMDvjbLDHJj+JImiaK9k
	 1GMCABHCbLqCB1wk3gCdlFTkSoOAMbGJdTuuOD5yKsc3HK8Au4Ax+ra34EbDqtdWwG+zv
	 cySESKSMYCIDHrkA52WR1J9khn/SAaHJu0vegpugM4m2EdMI+yvGbSrAgcXLolNPfJArL
	 gR7arxiYofcuAw+Twc072aDP2jKnu5GVJLOIFMX6lD8XulAmCF/woKz6GEagLGYibvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798365950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+5OUdyO+aLjJbIowi0jQxXT/lUPdqdDl8h5Q0CO/9/I=;
	b=elQTEP2TnwQ5oRF0SuiMJXrVGqExx2CkDQk1JMrFS6dn13bXHTmjca/8R68lAk3jx6dV
	 Xz+RVUrQvFc7UV0g/uSDChtVX1CItp0v62SftqBCDfKIf8/EtNsVNsIY3oyeXeZIHRQP1
	 2UfKil0ks6+Q3rDyVD6KA656t0x4ytJ3fpkYMsqf5Kmb/7msxcStQVKqT0nWT4NH0vvTn
	 /hkqTf67D/7tKeYkm8mSgInfM7auCi7gz3b40wxcllg5w9pWnFRXgubOTLwsIXWZVBVTW
	 ZZ4Wbb9fOBLGRwBAcDtWBbihwezcidFcOECt9+pJHKzjU1xZaVdNjDqlg9Pf5mmJcYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="pLX/mekw";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7511C606A323
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7511C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=pLX/mekw
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso2955715b3a.0
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 02:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798365950; x=1798970750; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+5OUdyO+aLjJbIowi0jQxXT/lUPdqdDl8h5Q0CO/9/I=;
        b=pLX/mekwWN2A7ZmZxWHJan+vSJYi+55q1T6UaO1tNY5AA4jnC12t1gty4FujShe+kV
         5G0ByCatI8X1THVclFbbgTdjCuHzpFPmK+wIDR+b+CiyG2S2AdJF9CYs6aEXEJdbCo8b
         QXMos4O+Qo0CTWJ38tem++fApUeAMRJ3GqO69cHmpGSYHxZEu3bDO2ZM/+z0+F5EeyZm
         3TjtJnByxkMD2cwsbNquUh3cEYMhwIGursK2oeM1YDFBIUN0YqtNZFnMzF9tJs+fEcg/
         rnQKbDIS1zv4t7ZYYFPDwS+/8UXXatNMpSiYD51VbdrzJUTXmGBks18G5LrASsLaVizy
         1nYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798365950; x=1798970750;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+5OUdyO+aLjJbIowi0jQxXT/lUPdqdDl8h5Q0CO/9/I=;
        b=p+bWJE3BcJoHbXcirrvOUpy+d2sZf/zzZK1aPkUH+2L/j0bm3h3+pFAlItyfob3HlR
         F7c1Ljo4mR7pRrtvT1nffLjXzoLRDbPNMb7xa7uJulFEqAcQ8jxzoh4kH1hOwKEyJ8GE
         PWcxVpPP0hwiW8KlloV/WiqBUA69e5p8WENZlINIhbDjMi+Plvvjchje08JHU6lOeUos
         PRDx7bE8tInI00dHNbGYTgvV0sUnfCDnpzLnryfM1KQFEJ78bAl2Locor6ugG3su/gaA
         Q4Y5d1PbhPoS+QzR+zP9rn1ZQVmfmTMZBnpS/nFeqY+whmONYtxdcwAtvRBUzxxHlVPi
         MbCw==
X-Gm-Message-State: AB4q+uGMsT4S89JK5J0LNC+fW3oF0yrCmERMJakJJhMR09VRHUMKws98
	zvOU1IJsPJX/Bf2wAYGvr2Cmy91K9jASXGiCfJMiN1UblULU7BUc8zPthGhY8JTpbzMdQQ6cLvO
	zpP7CyV4=
X-Gm-Gg: AZFdTZfu4jSP38aAMRexEdd/t5R+I6OlA7uFJOlvbjYolgOawhZChKEcASxGPOIp+gB
	g/5JrSQvgdic5H7pxRrotmWgFD5TVd8hMzJ0z56o6aKuSFHBkCxSTazSTkXQvpGb6jROaSGOE/6
	PYMk4K1N0lO6NZmGe3lxUC/AeDj2DRMHaTiWmWb4lXi1kNFS6M47MXoT7Zo8rs+f37VjQxGEaHr
	TcO4mG5tv4HVmVhztKAu5dkXd5o+/gtevQTwzSt4sJ35fKaahW8p41qsC0v9F3T9X+hKF4suCOS
	w9/lFsxUQP4MqC337VSR0ugScWUHOlg3IUXJHo+mtVEaEU5GFGLCdSc61SH+hcIjCNKPZtQhsw6
	vmBAd4x3WWWkop5+GD7xk1kZcCdMaiyOXruRQu7TTQWlMIIUJoQORAxGiho0U7PIMGQS1szW+8k
	cz6bkIO7DFKrdVUaJNfG1Rj5zAWT2qtCZihEMTOMC9k5+9mZ53CVbKLgJ8fIynDDhbVIB78YuX2
	yELkzCbkEB6sER/E3L/Vyjprs56kD/c6MGVLzVE/QIHAvYXqc6nWNt8wPdxxX4sy1EZGf+XsZGE
	inTnZAwPmJAbpApiEV6/9PmlrRLxPMTWPCd2Y1q8MV95jsGS+ekmc8WqW2Nhji0UA233rFlL59u
	9lPo3D5rTzwW4W3KOSRzOJnnokp1VihsMRENP
X-Received: by 2002:a05:6a00:850:b0:899:74d0:8a58 with SMTP id d2e1a72fcca58-8f274dc250cmr14601911b3a.55.1798365949879;
        Sun, 27 Dec 2026 02:05:49 -0800 (PST)
Received: from sookie.adilger.int (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24629fbafsm17802871b3a.53.2026.12.27.02.05.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 02:05:49 -0800 (PST)
From: Andreas Dilger <adilger@dilger.ca>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [RFC PATCH v2 05/12] ext4: declare the credits of block mapping handles
Date: Sun, 27 Dec 2026 03:03:15 -0700
Message-ID: <20261227100543.692846-6-adilger@dilger.ca>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261227100543.692846-1-adilger@dilger.ca>
References: <20261227100543.692846-1-adilger@dilger.ca>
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

Compute ext4_meta_trans_blocks() with struct ext4_tcred.  It sizes,
through ext4_chunk_trans_blocks() and ext4_chunk_trans_extent(), the
handles of the write, page_mkwrite, writeback, direct I/O,
fallocate, zero, collapse and insert range, unwritten extent
conversion, inline data conversion and extent move paths.  The
superblock, inode and quota are counted once, and
EXT4_META_TRANS_BLOCKS() no longer adds 6 credits for xattr blocks,
which mapping blocks does not change.  The block tree estimate moves
to ext4_tcred_extents(), and ext4_index_trans_blocks() is removed.

Size the handle of a DAX write fault with ext4_chunk_trans_blocks()
for the pages of the fault, instead of EXT4_DATA_TRANS_BLOCKS().

Credits requested and blocks dirtied, measured as for chown:

  handle                     before   after   dirtied
  ------                     ------   -----   -------
  writeback                      45      41         5
  unwritten extent conversion    42      38         0
  direct write, 1MiB             45      41         2
  fallocate, 1MiB                45      41         2

The data paths gain little: they still allow for an extent tree of
EXT4_MAX_EXTENT_DEPTH, as writeback can change the tree after the
credits are declared.

Signed-off-by: Andreas Dilger <adilger@dilger.ca>
---
 fs/ext4/file.c  |  3 ++-
 fs/ext4/inode.c | 47 +++++++++++------------------------------------
 2 files changed, 13 insertions(+), 37 deletions(-)

diff --git a/fs/ext4/file.c b/fs/ext4/file.c
index fbe55721f0..2d1e44a260 100644
--- a/fs/ext4/file.c
+++ b/fs/ext4/file.c
@@ -852,8 +852,9 @@ static vm_fault_t ext4_dax_huge_fault(struct vm_fault *vmf, unsigned int order)
 		file_update_time(vmf->vma->vm_file);
 		filemap_invalidate_lock_shared(mapping);
 retry:
+		/* DAX needs the block size to be the page size */
 		handle = ext4_journal_start_sb(sb, EXT4_HT_WRITE_PAGE,
-					       EXT4_DATA_TRANS_BLOCKS(sb));
+				ext4_chunk_trans_blocks(inode, 1U << order));
 		if (IS_ERR(handle)) {
 			filemap_invalidate_unlock_shared(mapping);
 			sb_end_pagefault(sb);
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 2818462ced..84fbd21960 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -7443,14 +7443,6 @@ int ext4_file_getattr(const struct mnt_idmap *idmap,
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_file_getattr);
 
-static int ext4_index_trans_blocks(struct inode *inode, int lblocks,
-				   int pextents)
-{
-	if (!(ext4_test_inode_flag(inode, EXT4_INODE_EXTENTS)))
-		return ext4_ind_trans_blocks(inode, lblocks);
-	return ext4_ext_index_trans_blocks(inode, pextents);
-}
-
 /*
  * Calculate number of credits needed in a transaction to:
  *   * Allocate data blocks from @alloc_extents different groups - note that
@@ -7459,40 +7451,23 @@ static int ext4_index_trans_blocks(struct inode *inode, int lblocks,
  *   * Allocate metatadata (extent tree blocks, indirect blocks) to store
  *     pointers to @pextents data extents having @lblocks in total.
  *   * Modify extent tree / indirect block tree, inode, superblock, quota
- *     tracking, xattr blocks
+ *     tracking
+ *
+ * The blocks are declared as in ext4_tcred_extents(), so that bitmaps
+ * and group descriptors are bounded by the size of the filesystem.
  */
 int ext4_meta_trans_blocks(struct inode *inode, int lblocks, int pextents,
 			   int alloc_extents)
 {
-	ext4_group_t groups, ngroups = ext4_get_groups_count(inode->i_sb);
-	int gdpblocks;
-	int idxblocks;
-	int ret;
+	struct ext4_tcred tc;
 
-	/*
-	 * How many index and leaf blocks need to touch to map @lblocks
-	 * logical blocks to @pextents physical extents?
-	 */
-	idxblocks = ext4_index_trans_blocks(inode, lblocks, pextents);
+	ext4_tcred_init(&tc, inode->i_sb);
+	ext4_tcred_inode(&tc, NULL, inode);
+	ext4_tcred_quota_inode(&tc, inode, EXT4_TCRED_QUOTA_UPDATE);
+	ext4_tcred_extents(&tc, inode, max(lblocks, 0), max(pextents, 0),
+			   max(alloc_extents, 0));
 
-	/*
-	 * Now let's see how many group bitmaps and group descriptors need
-	 * to account
-	 */
-	groups = idxblocks + alloc_extents;
-	gdpblocks = groups;
-	if (groups > ngroups)
-		groups = ngroups;
-	if (groups > EXT4_SB(inode->i_sb)->s_gdb_count)
-		gdpblocks = EXT4_SB(inode->i_sb)->s_gdb_count;
-
-	/* bitmaps and block group descriptor blocks */
-	ret = idxblocks + groups + gdpblocks;
-
-	/* Blocks for super block, inode, quota and xattr blocks */
-	ret += EXT4_META_TRANS_BLOCKS(inode->i_sb);
-
-	return ret;
+	return ext4_tcred_total(&tc);
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_meta_trans_blocks);
 
-- 
2.43.0

