Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427311;
	b=zDIojq/1fCuuBrRPL0MdfvFkhEzoIafMNA4qqxW+Eu4mY2AuQLZCayK6Cz1BdjijKAT0
	 oQe5SR54WMhV5Em3ZgLh6I4GC31vJWADzSFauLPl0PDsmUVeHTYH/pBy3WsMGV4yHl1S+
	 B1xDYSAXfaPcd3SFWCLf08OuEEz+KIJ4Jk2520WRxbDnxXvxgfQ6wlpfxkYK3mcrE6NJW
	 aGkXentr6FEnO/mCAQc5GuDRwgtOgq0LLnYQrRsRsvuXsjhvgPDtt2M3NOFpkz07mmqdP
	 LKZQ6oM7ypxlIt+qtrV62Q1mYrogQytsDjSUwJVrMDcrCFOXnkCEQTWi8RgDkY9xJKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427311;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=EHhKkRrxl6u7/kXzCxmENS9ihhsiFSORYEY03NDW/WY=;
	b=1PJETbmvYcdiWu7EmehY40uC9ADC7kq4/E4rIdu3tyZDDDmQxAxCR5MmhpT5pjtKJVES
	 eNg3/ZdB4PgoDl8Zex50HzsMPfyFlt+afQu3oxAA5rnB/CLAAZsPaYgsIFW65FgXigslV
	 XQvusR/Hr0fqE7meLzNgt7bJaIKw1FzwsLVFINbV7H34UnVzxcyI9UkZoR4KVF3juYSng
	 LhUW66BrRJoCVlX/vRzs0Nb5s7N1pYDDz6YFZ1lLdd/X2jlVkQYL52TSIBQERDweRj0JW
	 nNqP79JxvSw2PpCh5E+PVStCJBm656enDds6oTUvHl0fpeYTyratU2fWZfFs65b2xew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=aoDopbCX;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=aoDopbCX;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0322606A68C
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0322606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=aoDopbCX;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=aoDopbCX
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 10E982203E
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798427309; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EHhKkRrxl6u7/kXzCxmENS9ihhsiFSORYEY03NDW/WY=;
	b=aoDopbCXNroY616IR5VlH3S46G680YEtCjHkVROihruKHdF+EgDaKSmiEOKHDbMpH2bBlk
	eTaxAlV4tewFlbQ0kqwy4OrsxExUqPvFzdromQkxHNLRvZdwZy0H3eKiPo0DhDrSL31/ve
	ECguwrKT6IkHSUJhz+yMkgEbnTcEytg=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=aoDopbCX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798427309; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=EHhKkRrxl6u7/kXzCxmENS9ihhsiFSORYEY03NDW/WY=;
	b=aoDopbCXNroY616IR5VlH3S46G680YEtCjHkVROihruKHdF+EgDaKSmiEOKHDbMpH2bBlk
	eTaxAlV4tewFlbQ0kqwy4OrsxExUqPvFzdromQkxHNLRvZdwZy0H3eKiPo0DhDrSL31/ve
	ECguwrKT6IkHSUJhz+yMkgEbnTcEytg=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id D9425132EA
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:27 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EyajNqfSMWtwawAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:27 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-ext4@vger.kernel.org
Subject: [PATCH 2/2] btrfs-progs: add experimental csum_unit incompat feature and mkfs support
Date: Mon, 28 Dec 2026 13:38:05 +1030
Message-ID: <42dfa9ba6304269f95cdf24796e991d7eda2f81a.1798426948.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798426948.git.wqu@suse.com>
References: <cover.1798426948.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.com:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	PREVIOUSLY_DELIVERED(0.00)[linux-ext4@vger.kernel.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 10E982203E
X-Spam-Flag: NO

Add the on-disk super block csum_unit field, incompat feature flag,
validation, dump-super printing, and mkfs support for the experimental
csum_unit feature:

- UAPI and accessors: add __le32 csum_unit to struct btrfs_super_block,
  btrfs_super_csum_unit() stack accessors, BTRFS_FEATURE_INCOMPAT_CSUM_UNIT
  (gated by EXPERIMENTAL), and BTRFS_FS_INFO_FLAG_CSUM_UNIT.
- Super block validation and open (disk-io.c, rescue-chunk-recover.c):
  when CSUM_UNIT is set, validate csum_unit is a power of 2 in
  [4K, sectorsize) and initialize fs_info->csum_unit from the super block.
- Print and features (print-tree.c, fsfeatures.c): print CSUM_UNIT flag
  and csum_unit field in dump-super, register csum-unit feature.
- mkfs (mkfs/main.c, mkfs/common.c, mkfs/common.h): add experimental
  --csum-unit SIZE option (and -O csum-unit defaulting to 4K), reject
  use with -r/--rootdir for now.
---
 cmds/rescue-chunk-recover.c     |  5 ++++-
 common/fsfeatures.c             |  9 +++++++++
 kernel-shared/accessors.h       |  2 ++
 kernel-shared/ctree.h           |  3 ++-
 kernel-shared/disk-io.c         | 16 +++++++++++++++-
 kernel-shared/print-tree.c      |  3 +++
 kernel-shared/uapi/btrfs.h      |  6 +++++-
 kernel-shared/uapi/btrfs_tree.h |  3 ++-
 mkfs/common.c                   |  2 ++
 mkfs/common.h                   |  1 +
 mkfs/main.c                     | 31 +++++++++++++++++++++++++++++++
 11 files changed, 76 insertions(+), 5 deletions(-)

diff --git a/cmds/rescue-chunk-recover.c b/cmds/rescue-chunk-recover.c
index 4be5a5d19d8b..04d14d4e7568 100644
--- a/cmds/rescue-chunk-recover.c
+++ b/cmds/rescue-chunk-recover.c
@@ -1486,7 +1486,10 @@ open_ctree_with_broken_chunk(struct recover_control *rc)
 	fs_info->sectorsize = btrfs_super_sectorsize(disk_super);
 	fs_info->nodesize = btrfs_super_nodesize(disk_super);
 	fs_info->stripesize = btrfs_super_stripesize(disk_super);
-	fs_info->csum_unit = fs_info->sectorsize;
+	if (btrfs_fs_incompat(fs_info, CSUM_UNIT))
+		fs_info->csum_unit = btrfs_super_csum_unit(disk_super);
+	else
+		fs_info->csum_unit = fs_info->sectorsize;
 
 	ret = btrfs_check_fs_compatibility(disk_super, OPEN_CTREE_WRITES);
 	if (ret)
diff --git a/common/fsfeatures.c b/common/fsfeatures.c
index e0045fd114dd..2039f4721f10 100644
--- a/common/fsfeatures.c
+++ b/common/fsfeatures.c
@@ -259,6 +259,15 @@ static const struct btrfs_feature mkfs_features[] = {
 		VERSION_NULL(default),
 		.desc		= "remap tree (logical-to-logical block address mapping layer)"
 	},
+	{
+		.name		= "csum-unit",
+		.incompat_flag	= BTRFS_FEATURE_INCOMPAT_CSUM_UNIT,
+		.sysfs_name	= "csum_unit",
+		VERSION_TO_STRING2(compat, 7,4),
+		VERSION_NULL(safe),
+		VERSION_NULL(default),
+		.desc		= "data checksum unit smaller than sectorsize"
+	},
 #endif
 	/* Keep this one last */
 	{
diff --git a/kernel-shared/accessors.h b/kernel-shared/accessors.h
index 23d7fd4a622b..29ede4ddfdc4 100644
--- a/kernel-shared/accessors.h
+++ b/kernel-shared/accessors.h
@@ -960,6 +960,8 @@ BTRFS_SETGET_STACK_FUNCS(super_remap_root_generation, struct btrfs_super_block,
 			 remap_root_generation, 64);
 BTRFS_SETGET_STACK_FUNCS(super_remap_root_level, struct btrfs_super_block,
 			 remap_root_level, 8);
+BTRFS_SETGET_STACK_FUNCS(super_csum_unit, struct btrfs_super_block,
+			 csum_unit, 32);
 
 /* struct btrfs_file_extent_item */
 BTRFS_SETGET_STACK_FUNCS(stack_file_extent_type, struct btrfs_file_extent_item,
diff --git a/kernel-shared/ctree.h b/kernel-shared/ctree.h
index 1ee2c2b114cb..9df962bcc754 100644
--- a/kernel-shared/ctree.h
+++ b/kernel-shared/ctree.h
@@ -100,7 +100,8 @@ static inline u32 __BTRFS_LEAF_DATA_SIZE(u32 nodesize)
 	 BTRFS_FEATURE_INCOMPAT_EXTENT_TREE_V2 |	\
 	 BTRFS_FEATURE_INCOMPAT_RAID_STRIPE_TREE |	\
 	 BTRFS_FEATURE_INCOMPAT_ENCRYPT |		\
-	 BTRFS_FEATURE_INCOMPAT_REMAP_TREE)
+	 BTRFS_FEATURE_INCOMPAT_REMAP_TREE |		\
+	 BTRFS_FEATURE_INCOMPAT_CSUM_UNIT)
 #else
 #define BTRFS_FEATURE_INCOMPAT_SUPP			\
 	(BTRFS_FEATURE_INCOMPAT_SUPP_STABLE)
diff --git a/kernel-shared/disk-io.c b/kernel-shared/disk-io.c
index 6b01fe5f7f03..ddf0d539c274 100644
--- a/kernel-shared/disk-io.c
+++ b/kernel-shared/disk-io.c
@@ -1694,7 +1694,10 @@ static struct btrfs_fs_info *__open_ctree_fd(int fp, struct open_ctree_args *oca
 	fs_info->sectorsize = btrfs_super_sectorsize(disk_super);
 	fs_info->nodesize = btrfs_super_nodesize(disk_super);
 	fs_info->stripesize = btrfs_super_stripesize(disk_super);
-	fs_info->csum_unit = fs_info->sectorsize;
+	if (btrfs_fs_incompat(fs_info, CSUM_UNIT))
+		fs_info->csum_unit = btrfs_super_csum_unit(disk_super);
+	else
+		fs_info->csum_unit = fs_info->sectorsize;
 	fs_info->csum_type = btrfs_super_csum_type(disk_super);
 	fs_info->csum_size = btrfs_super_csum_size(disk_super);
 
@@ -1937,6 +1940,17 @@ int btrfs_check_super(struct btrfs_super_block *sb, unsigned sbflags)
 		error("invalid sectorsize: %u", btrfs_super_sectorsize(sb));
 		goto error_out;
 	}
+	if (btrfs_super_incompat_flags(sb) & BTRFS_FEATURE_INCOMPAT_CSUM_UNIT) {
+		const u32 csum_unit = btrfs_super_csum_unit(sb);
+
+		if (!is_power_of_2(csum_unit) ||
+		    csum_unit < SZ_4K ||
+		    csum_unit >= btrfs_super_sectorsize(sb)) {
+			error("invalid csum_unit %u for sectorsize %u",
+			      csum_unit, btrfs_super_sectorsize(sb));
+			goto error_out;
+		}
+	}
 	if (btrfs_super_total_bytes(sb) == 0) {
 		error("invalid total_bytes 0");
 		goto error_out;
diff --git a/kernel-shared/print-tree.c b/kernel-shared/print-tree.c
index 69107ee5105a..d9c55c77c20b 100644
--- a/kernel-shared/print-tree.c
+++ b/kernel-shared/print-tree.c
@@ -1972,6 +1972,7 @@ static struct readable_flag_entry incompat_flags_array[] = {
 	DEF_INCOMPAT_FLAG_ENTRY(RAID_STRIPE_TREE),
 	DEF_INCOMPAT_FLAG_ENTRY(SIMPLE_QUOTA),
 	DEF_INCOMPAT_FLAG_ENTRY(REMAP_TREE),
+	DEF_INCOMPAT_FLAG_ENTRY(CSUM_UNIT),
 };
 static const int incompat_flags_num = ARRAY_SIZE(incompat_flags_array);
 
@@ -2282,6 +2283,8 @@ void btrfs_print_superblock(struct btrfs_super_block *sb, int full)
 	printf("total_bytes\t\t%llu\n", btrfs_super_total_bytes(sb));
 	printf("bytes_used\t\t%llu\n", btrfs_super_bytes_used(sb));
 	printf("sectorsize\t\t%u\n", btrfs_super_sectorsize(sb));
+	if (btrfs_super_incompat_flags(sb) & BTRFS_FEATURE_INCOMPAT_CSUM_UNIT)
+		printf("csum_unit\t\t%u\n", btrfs_super_csum_unit(sb));
 	printf("nodesize\t\t%u\n", btrfs_super_nodesize(sb));
 	printf("leafsize (deprecated)\t%u\n",
 	       le32_to_cpu(sb->__unused_leafsize));
diff --git a/kernel-shared/uapi/btrfs.h b/kernel-shared/uapi/btrfs.h
index 7144f3ba07b9..3017916b2c04 100644
--- a/kernel-shared/uapi/btrfs.h
+++ b/kernel-shared/uapi/btrfs.h
@@ -295,6 +295,8 @@ _static_assert(sizeof(struct btrfs_ioctl_dev_info_args) == 4096);
 #define BTRFS_FS_INFO_FLAG_GENERATION			(1U << 1)
 /* Request information about filesystem metadata UUID */
 #define BTRFS_FS_INFO_FLAG_METADATA_UUID		(1U << 2)
+/* Request information about filesystem csum unit size */
+#define BTRFS_FS_INFO_FLAG_CSUM_UNIT			(1U << 3)
 
 struct btrfs_ioctl_fs_info_args {
 	__u64 max_id;				/* out */
@@ -309,7 +311,8 @@ struct btrfs_ioctl_fs_info_args {
 	__u64 flags;				/* in/out */
 	__u64 generation;			/* out */
 	__u8 metadata_uuid[BTRFS_FSID_SIZE];	/* out */
-	__u8 reserved[944];			/* pad to 1k */
+	__u32 csum_unit;			/* out */
+	__u8 reserved[940];			/* pad to 1k */
 };
 _static_assert(sizeof(struct btrfs_ioctl_fs_info_args) == 1024);
 
@@ -362,6 +365,7 @@ _static_assert(sizeof(struct btrfs_ioctl_fs_info_args) == 1024);
 #define BTRFS_FEATURE_INCOMPAT_ENCRYPT		(1ULL << 15)
 #define BTRFS_FEATURE_INCOMPAT_SIMPLE_QUOTA	(1ULL << 16)
 #define BTRFS_FEATURE_INCOMPAT_REMAP_TREE	(1ULL << 17)
+#define BTRFS_FEATURE_INCOMPAT_CSUM_UNIT	(1ULL << 18)
 
 struct btrfs_ioctl_feature_flags {
 	__u64 compat_flags;
diff --git a/kernel-shared/uapi/btrfs_tree.h b/kernel-shared/uapi/btrfs_tree.h
index b4532237d996..b6986fc5c18b 100644
--- a/kernel-shared/uapi/btrfs_tree.h
+++ b/kernel-shared/uapi/btrfs_tree.h
@@ -726,9 +726,10 @@ struct btrfs_super_block {
 	__le64 remap_root;
 	__le64 remap_root_generation;
 	__u8 remap_root_level;
+	__le32 csum_unit;
 
 	/* Future expansion */
-	__u8 reserved[199];
+	__u8 reserved[195];
 	__u8 sys_chunk_array[BTRFS_SYSTEM_CHUNK_ARRAY_SIZE];
 	struct btrfs_root_backup super_roots[BTRFS_NUM_BACKUP_ROOTS];
 
diff --git a/mkfs/common.c b/mkfs/common.c
index 8ff038a0c09f..4632a0a5ae5e 100644
--- a/mkfs/common.c
+++ b/mkfs/common.c
@@ -502,6 +502,8 @@ int make_btrfs(int fd, struct btrfs_mkfs_config *cfg)
 	if (free_space_tree)
 		btrfs_set_super_cache_generation(&super, 0);
 	btrfs_set_super_compat_ro_flags(&super, cfg->features.compat_ro_flags);
+	if (cfg->csum_unit)
+		btrfs_set_super_csum_unit(&super, cfg->csum_unit);
 
 	if (extent_tree_v2)
 		btrfs_set_super_nr_global_roots(&super, 1);
diff --git a/mkfs/common.h b/mkfs/common.h
index d08a5fd87203..832432d643b6 100644
--- a/mkfs/common.h
+++ b/mkfs/common.h
@@ -78,6 +78,7 @@ struct btrfs_mkfs_config {
 	u32 nodesize;
 	u32 sectorsize;
 	u32 stripesize;
+	u32 csum_unit;
 	u32 leaf_data_size;
 	struct btrfs_mkfs_features features;
 	/* Size of the filesystem in bytes */
diff --git a/mkfs/main.c b/mkfs/main.c
index 49b009967494..937e0ee6c8e8 100644
--- a/mkfs/main.c
+++ b/mkfs/main.c
@@ -457,6 +457,7 @@ static const char * const mkfs_usage[] = {
 	OPTLINE("-s, --sectorsize SIZE", "data block size (default 4K, may not be mountable by current kernel if CPU page size is different)"),
 #if EXPERIMENTAL
 	OPTLINE("","experimental: 2K (needs experimental subpage support for 2K on x86_64)"),
+	OPTLINE("--csum-unit SIZE", "experimental: data checksum unit size smaller than sectorsize"),
 #endif
 	OPTLINE("-O, --features LIST", "comma separated list of filesystem features (use '-O list-all' to list features)"),
 	OPTLINE("-L, --label LABEL", "set the filesystem label (maximum length 255)"),
@@ -1534,6 +1535,7 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
 	bool nodesize_forced = false;
 	u32 sectorsize = 0;
 	u32 stripesize = 4096;
+	u32 csum_unit = 0;
 	u64 metadata_profile = 0;
 	bool metadata_profile_set = false;
 	u64 data_profile = 0;
@@ -1567,6 +1569,7 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
 			GETOPT_VAL_INODE_FLAGS,
 			GETOPT_VAL_COMPRESS,
 			GETOPT_VAL_REFLINK,
+			GETOPT_VAL_CSUM_UNIT,
 		};
 		static const struct option long_options[] = {
 			{ "byte-count", required_argument, NULL, 'b' },
@@ -1600,6 +1603,7 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
 #if EXPERIMENTAL
 			{ "param", required_argument, NULL, GETOPT_VAL_PARAM },
 			{ "num-global-roots", required_argument, NULL, GETOPT_VAL_GLOBAL_ROOTS },
+			{ "csum-unit", required_argument, NULL, GETOPT_VAL_CSUM_UNIT },
 #endif
 			{ "help", no_argument, NULL, GETOPT_VAL_HELP },
 			{ NULL, 0, NULL, 0}
@@ -1774,6 +1778,9 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
 			case GETOPT_VAL_REFLINK:
 				do_reflink = true;
 				break;
+			case GETOPT_VAL_CSUM_UNIT:
+				csum_unit = arg_strtou64_with_suffix(optarg);
+				break;
 			case GETOPT_VAL_HELP:
 			default:
 				usage(&mkfs_cmd, c != GETOPT_VAL_HELP);
@@ -2024,6 +2031,27 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
 		features.compat_ro_flags &= ~BTRFS_FEATURE_COMPAT_RO_BLOCK_GROUP_TREE;
 	}
 
+	if ((features.incompat_flags & BTRFS_FEATURE_INCOMPAT_CSUM_UNIT) &&
+	    !csum_unit)
+		csum_unit = SZ_4K;
+
+	if (csum_unit) {
+		if (source_dir) {
+			error("the option --csum-unit and -r are incompatible for now");
+			ret = 1;
+			goto error;
+		}
+		if (!is_power_of_2(csum_unit) ||
+		    csum_unit < SZ_4K ||
+		    csum_unit >= sectorsize) {
+			error("invalid csum unit %u, expect power of 2 in range [%u, %u)",
+			      csum_unit, (u32)SZ_4K, sectorsize);
+			ret = 1;
+			goto error;
+		}
+		features.incompat_flags |= BTRFS_FEATURE_INCOMPAT_CSUM_UNIT;
+	}
+
 	if (opt_zoned) {
 		const int blkid_version =  blkid_get_library_version(NULL, NULL);
 
@@ -2259,6 +2287,7 @@ int BOX_MAIN(mkfs)(int argc, char **argv)
 	mkfs_cfg.nodesize = nodesize;
 	mkfs_cfg.sectorsize = sectorsize;
 	mkfs_cfg.stripesize = stripesize;
+	mkfs_cfg.csum_unit = csum_unit;
 	mkfs_cfg.features = features;
 	mkfs_cfg.csum_type = csum_type;
 	mkfs_cfg.leaf_data_size = __BTRFS_LEAF_DATA_SIZE(nodesize);
@@ -2559,6 +2588,8 @@ raid_groups:
 		printf("Node size:          %u\n", nodesize);
 		printf("Sector size:        %u\t(CPU page size: %lu)\n",
 		       sectorsize, sysconf(_SC_PAGESIZE));
+		if (csum_unit)
+			printf("Csum unit:          %u\n", csum_unit);
 		printf("Filesystem size:    %s\n",
 			pretty_size(btrfs_super_total_bytes(fs_info->super_copy)));
 		printf("Block group profiles:\n");
-- 
2.98.0

