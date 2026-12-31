Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712886;
	b=5YFclusmbyHeS6Rb+6mJzLS4LAGjvuaeRbskWHvPD9o12eirntSjeRTt07/sjrAy9sU1
	 h3Nl2hI/6pqRqzBAbxvTqobpMpBdQcwDvIiwPQce/cphHaZkygCXaCSKfOVIurmBQ3728
	 WYqpOB/Es/96u0jKSUZBMCLqUPTYhymnPT048rpLoHBdgnNkZnCjaRbsfe3pTa3xQRQbh
	 NnIu0C6Q47BfWWtR7JuhXTwN39rDZzCRCJrN/lUzuRBEZP4kmL8RGecpvbY+PaMArLWOI
	 4ijOI09KxOoe72fNF+e3hy0ZKCFgHUA5xSAaSSH9CRWlrlfrGD8FQhWG/u+2yfrmVLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=35GnlGuflTMtOxbz1cwavb0n1huRMqOVYqcYPpzQ/Ic=;
	b=4YgmDUvlgScXpzPzri1bQCaYelSOWX2OzJUV7im/GSvYVkv52yUUPwMDOY7KVaC8nBAZ
	 TtaLmV/LmkXYWYs+aows7cWqSUQlirFVAhfRhE53Rpf4BCuJz2sD12cP0jlOpVpacV6Yc
	 TxSvKXd37yfZdJbOk6HG0AkBGpDLLwi0EwRCSMXQHw1zeNwrhMGAK8Kzta6WtDzgfPvDM
	 0vgzCD17jHJ0B4dQppkOWjEOT7FtLudzN8C0+1GhMjzEHQKWhXdn7Xk/dItz6CeWNniLF
	 HnFDJlrNP4Yu8usFWzoTKkemA0zY72iRvnFxsNCWPYf7RUtFzBl0U6JlFz2hABOBk+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dU2WBOH0;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C6D3606A685
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 10:28:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C6D3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=dU2WBOH0
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3bbf7ca2ef8so3306655a91.1
        for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 02:28:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798712885; x=1799317685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=35GnlGuflTMtOxbz1cwavb0n1huRMqOVYqcYPpzQ/Ic=;
        b=dU2WBOH0mcSZ1EQen6S/Dv6/DUQhxqUCnlxHYbSiAdKVyXe/WnbFj5zP4bpBClLD6B
         fyUs3GsTvp2cMuDnkCVgx+gbVgkV+rwsygrgJCfvgbSXhaSC3r+LJ+t8hrHs+eoJpPBd
         iwinUeT+eheJuidiMDkY3iHys3Ibs66od9rfSDzOOhB4bRO4zfI8JSa+oSHYiXeExDsa
         KwLde4TTr4aE2o2CKvyH+sH2m+f5qWxAUl56sV0UtTzl6F90mwaqhX6zvBTWHuegVBjm
         J2z3Op2RAcd0UvgboM1qExRvLP6fD2L9vOzSfrDgKsYAWNdhOJ2K9vo2Om+LfgWapozr
         EBYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712885; x=1799317685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=35GnlGuflTMtOxbz1cwavb0n1huRMqOVYqcYPpzQ/Ic=;
        b=OYjQZWfid6gphtY9gU9bFUZq4lLCPoalpo6e2H88Pr8txN/wKZ4dtNPt5quSAnSh5K
         Acz/IjdIHByiA7UtWivvOKz4GQlnvHuiOSLC/xpxKLoFciI7Gy78UQZM5LXAIcXG+nQS
         hq5bGTvkxxxZDs+kmURb2Z7+wWyYjF39g9aqwnuUxRWU0CX1BgI9uX6U/437DCAfEydV
         9SiguuN9wAQL6tWAHdGLvbiOw9ECyDt+Ig5fX4bPb3xSZy1B0JfY40kJsZhHG9/6oBJY
         vOXMGB3AFmxpFTbGg6mxUMfao7g2iZEqauhuMnDvHEly7m01EJTgniozTnejlx6GxGec
         8/OA==
X-Forwarded-Encrypted: i=1; AL+hErFSf8z029MfRPWENPf0oTWSlWJ0SPmvQ4VKJlCSFP3P2aA4lwnfFmbUtTOHM8Owwz83uCmrEcr3ORO9@vger.kernel.org
X-Gm-Message-State: AB4q+uGHkC3OyC/vwvjLGJBWxmE4nx/gfVkIYTLyThkR2rVXvj2p3hzk
	dhsmeWGAG8OYb7DQXdfPmSO+96Zo7B6fuEqf89ymg/pSf9PQ/41NahX4Onfh/cgFLXc=
X-Gm-Gg: AZFdTZdOYcWkotnTBTsde+hlJCHq9i3nLgkpCvwIcPxiDm5YITsAkWweXUiuZJGSjT1
	PCTgxsOJ5A1PXr0rLRAx99DnlHu9KFS4y/abQoRmYF/AMD1PHVYxPSXF21kp+/eaz1Wm4OAJQjF
	Fwh62ZRUeMCfm5o/YzV91oZKMg37lqlzAJyFXwwYE4u1GJPcTDrr9l2wNWEHqxNn394EiWKabWO
	WmVetDT9pjByP83jQQ9eX2N7mdrdhC+QH/qMI+lbckbY/qiwZhUNTsvhp7XXcKuna/Ys/4dnsmD
	jzqNMwm7XidZ3puNUkA8G6Ochubvl18vxM2HgEozKZ/nm9K6yPS0h4VpAYiICNxb4uLQS+4l8/3
	Tg/DZZfw9fi+6hSrAjPv1V2Y1YLCML1IOuVKTYKa8yZliSC1hcA8InhmnV8YY854LkR4EOHh52w
	SkrbGrAoC2Hyk4Fw4PJQ29PvSAnfJ+0c8bab/075x4aTM67nolRQNWthdxTaoXgWICvkJOtP5WD
	596xlBu3wehMv0/pek2L23V+vQnsU5BPzr4cUSrX0L+CnXMpGfLUZ6sxQjGrwUotdoOFt3s6c80
	BOQqvG7ewsPG1JB4tZQLzGf0bVVMwyXz8aJV/vRgOpgLgXa7sc2iWlB+
X-Received: by 2002:a17:90b:1fc7:b0:3bb:8c11:c7ad with SMTP id 98e67ed59e1d1-3bbbbbcb534mr21956475a91.63.1798712885120;
        Thu, 31 Dec 2026 02:28:05 -0800 (PST)
Received: from localhost ([116.132.239.219])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm65075188a91.0.2026.12.31.02.28.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:28:04 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: tytso@mit.edu,
	linux-ext4@vger.kernel.org
Cc: vlad@drpetric.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	yi.zhang@huawei.com,
	ojaswin@linux.ibm.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] ext4: do not zeroout unwritten extents during end-IO conversion
Date: Thu, 31 Dec 2026 18:27:55 +0800
Message-Id: <20261231102756.2988662-2-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261231102756.2988662-1-sunjunchao@bytedance.com>
References: <20261231102756.2988662-1-sunjunchao@bytedance.com>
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

In ext4_convert_unwritten_extents_endio(), ext4_split_convert_extents()
enables EXT4_EXT_MAY_ZEROOUT whenever the extent is within eof_block.
On split failure (e.g. -ENOSPC), ext4_split_extent_zeroout() zeros all
blocks outside @map on disk and marks the entire extent written.

This causes silent data corruption: under dioread_nolock writeback
(buffer_head or iomap), adjacent unwritten extents from separate io_ends
are merged by ext4_ext_insert_extent(); parallel aligned DIO writes also
share an unwritten extent under shared i_rwsem.  If one end-IO fails to
split and falls back to zeroout, it overwrites another io_end's or DIO's
already-written/in-flight data with zeros and marks the whole extent
written, so the second end-IO succeeds silently.

End-IO only holds i_data_sem and cannot distinguish empty fallocate
blocks from adjacent live io_end or DIO data in the extent tree without
adding cross-range tracking across buffered and direct I/O.  Instead,
pass an explicit allow_zeroout flag to ext4_split_convert_extents() and
disable zeroout in ext4_convert_unwritten_extents_endio().  A genuine
split failure now returns an error (recorded via mapping_set_error() for
writeback, or returned to DIO) rather than silently corrupting adjacent
data, while pre-IO and written-to-unwritten (ZERO_RANGE) callers keep
their existing behavior.

Reported-by: Vlad Petric <vlad@drpetric.com>
Closes: https://lore.kernel.org/linux-ext4/CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com/
Fixes: dee1f973ca34 ("ext4: race-condition protection for ext4_convert_unwritten_extents_endio")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/extents.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261ee5c..1c048c75a82c 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -43,7 +43,8 @@
 					due to ENOSPC */
 static struct ext4_ext_path *ext4_split_convert_extents(
 	handle_t *handle, struct inode *inode, struct ext4_map_blocks *map,
-	struct ext4_ext_path *path, int flags, unsigned int *allocated);
+	struct ext4_ext_path *path, int flags, unsigned int *allocated,
+	bool allow_zeroout);
 
 static __le32 ext4_extent_block_csum(struct inode *inode,
 				     struct ext4_extent_header *eh)
@@ -3808,7 +3809,8 @@ ext4_ext_convert_to_initialized(handle_t *handle, struct inode *inode,
 
 fallback:
 	path = ext4_split_convert_extents(handle, inode, &split_map, path,
-					  flags | EXT4_GET_BLOCKS_CONVERT, NULL);
+					  flags | EXT4_GET_BLOCKS_CONVERT, NULL,
+					  true);
 	if (IS_ERR(path))
 		return path;
 out:
@@ -3852,7 +3854,8 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
 					struct inode *inode,
 					struct ext4_map_blocks *map,
 					struct ext4_ext_path *path,
-					int flags, unsigned int *allocated)
+					int flags, unsigned int *allocated,
+					bool allow_zeroout)
 {
 	ext4_lblk_t eof_block;
 	ext4_lblk_t ee_block;
@@ -3880,9 +3883,11 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
 
 	/*
 	 * It is only safe to convert extent to initialized via explicit
-	 * zeroout only if extent is fully inside i_size or new_size.
+	 * zeroout if the caller allows it and the extent is fully inside
+	 * i_size or new_size.
 	 */
-	split_flag |= ee_block + ee_len <= eof_block ? EXT4_EXT_MAY_ZEROOUT : 0;
+	if (allow_zeroout && ee_block + ee_len <= eof_block)
+		split_flag |= EXT4_EXT_MAY_ZEROOUT;
 
 	/*
 	 * pass SPLIT_NOMERGE explicitly so we don't end up merging extents we
@@ -3968,8 +3973,12 @@ ext4_convert_unwritten_extents_endio(handle_t *handle, struct inode *inode,
 	ext_debug(inode, "logical block %llu, max_blocks %u\n",
 		  (unsigned long long)ee_block, ee_len);
 
+	/*
+	 * Never zeroout during end-IO: blocks outside @map may hold live data
+	 * from another io_end or parallel direct I/O write.
+	 */
 	return ext4_split_convert_extents(handle, inode, map, path, flags,
-					  NULL);
+					  NULL, false);
 }
 
 static struct ext4_ext_path *
@@ -4000,7 +4009,7 @@ convert_initialized_extent(handle_t *handle, struct inode *inode,
 		  (unsigned long long)ee_block, ee_len);
 
 	path = ext4_split_convert_extents(handle, inode, map, path, flags,
-					  NULL);
+					  NULL, true);
 	if (IS_ERR(path))
 		return path;
 
@@ -6533,7 +6542,7 @@ struct ext4_ext_path *ext4_split_convert_extents_test(handle_t *handle,
 			unsigned int *allocated)
 {
 	return ext4_split_convert_extents(handle, inode, map, path,
-					  flags, allocated);
+					  flags, allocated, true);
 }
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_split_convert_extents_test);
 
-- 
2.39.5

