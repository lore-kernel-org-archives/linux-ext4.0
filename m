Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798426959;
	b=nu12TPCXoQ7CZYizXUiDGffS0T5Bh02zdCg/Awp3txKIM5WSsy4JNn9rCV9bcZbKuf67
	 LYWs59OUve7ClJ/MSxF1NSR6cdvIYgrmZyP4TKst6mcTHPe13i+PM9eVoPx/hJPGUz16I
	 d+MAMlnKOoGyGtYh12DlPAUi2fiO4mSCFppG4FVe4rf17anYf4kK2oX/J/Q0kBiB9WBUZ
	 9DjNZ4pV2Ch3eD6J3GPbCnrKYFUi+gh6RYoLokySfxB8hkg0q8vS/ejcjczDzGAPmFDWN
	 UVcJWBXhH5WSyjeyZZ/0Dza/nPTR1CJ0CK3x2T1Vs6fSdvyN2nUWdAipk708/99+F5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798426959;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Spam-Score:X-Spam-Flag:X-Spam-Level;
	bh=7lhEAzx/gdwqEnl+drpTIJDogkYl8JdUeJ3PG3BgZ5Q=;
	b=E2Cekt7SyGHp4gNt0C9wlwakuGvUunoBp7G4R2gD5pYotKbv83xUQ3pnjsOWv+kTNlxM
	 PiaFcFKVNFxk1iWXY+0EzLgZS7NwEeJ9K68Z+CJQpjfr+uWsQ2fwEQ7KFeKTYbOKcLKPF
	 slCx25EWxpOMkZNU44+1zVHenxtN3D6Pwpelqd0ocpwtDR5nn2zc+60GmGU/BszZw8TmL
	 so68MF0NxkvXet3T8f66qbr1SGB6+CbGeFNSQtjSQ5NyZ0RjXqu+wkYyvqshHPO8O4UgI
	 jYMN61uf8631wXA8nPF/S2/L1+ukihF+U26KTP+ky4PjUnWCKjBQuVN/LJq8VB8ckYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=h63LCkHY;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=h63LCkHY;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 776AD606A684
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:02:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 776AD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=h63LCkHY;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=h63LCkHY
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 2A38821F94
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798426951; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7lhEAzx/gdwqEnl+drpTIJDogkYl8JdUeJ3PG3BgZ5Q=;
	b=h63LCkHYWk0S3Cd2MTgg3yGnJQhHLhvxgibuIkYLDbTXu32NxxlJ9oi57EIYna/LAjDdtz
	xujvRyFBWdS/CRLW+J+whUlTh3gRMMGy5iBF5Zf6oPlOZo7DoJgusKa71dLsWmvPAae4b8
	seB1hq19zCQ2vJLiZSfMK2Kozoev7F4=
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798426951; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7lhEAzx/gdwqEnl+drpTIJDogkYl8JdUeJ3PG3BgZ5Q=;
	b=h63LCkHYWk0S3Cd2MTgg3yGnJQhHLhvxgibuIkYLDbTXu32NxxlJ9oi57EIYna/LAjDdtz
	xujvRyFBWdS/CRLW+J+whUlTh3gRMMGy5iBF5Zf6oPlOZo7DoJgusKa71dLsWmvPAae4b8
	seB1hq19zCQ2vJLiZSfMK2Kozoev7F4=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E6F11132EA
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:02:29 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id AAX+JUHRMWsgZgAAD6G6ig:T3
	(envelope-from <wqu@suse.com>)
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:02:29 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-ext4@vger.kernel.org
Subject: [PATCH 2/2] btrfs: add experimental csum_unit incompat feature
Date: Mon, 28 Dec 2026 13:32:03 +1030
Message-ID: <6bf67b246282b5b99321651bff3a3b68034fe5ae.1798425538.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <cover.1798425537.git.wqu@suse.com>
References: <cover.1798425537.git.wqu@suse.com>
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
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCPT_COUNT_ONE(0.00)[1];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.com:email];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_COUNT_TWO(0.00)[2];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	PREVIOUSLY_DELIVERED(0.00)[linux-ext4@vger.kernel.org];
	RCVD_TLS_ALL(0.00)[]
X-Spam-Score: -11.80
X-Spam-Flag: NO
X-Spam-Level: 

Add the on-disk super block field and incompat feature flag to allow
data checksums at a smaller granularity (csum_unit) than sectorsize,
utilizing the fs_info::csum_unit preparation from the previous commit.

Some extra points to notice:

- BTRFS_IOC_GET_CSUMS will require a dedicated new flag for csum_unit
  feature

  This is to avoid user space to doing incorrect assumption on the csum
  unit (now differ from sectorsize).

  So user space tools relying on this ioctl will need updates.

- BTRFS_IOC_FS_INFO ioctl support
  A new flag BTRFS_FS_INFO_FLAG_CSUM_INFO to query if the fs has csum
  unit feature set, and report the value.

- New sysfs entries
  Including a new feature entry and per-fs csum_unit file.

- Csum unit validation
  Csum unit must be smaller than sectorsize.
  Csum unit larger than sectorsize makes no sense, meanwhile csum unit
  matching sectorsize means there is no need to enable this feature in
  the first place.

Signed-off-by: Qu Wenruo <wqu@suse.com>
---
 fs/btrfs/accessors.h            |  2 ++
 fs/btrfs/disk-io.c              | 20 ++++++++++++++++++--
 fs/btrfs/fs.h                   |  3 ++-
 fs/btrfs/ioctl.c                | 10 +++++++++-
 fs/btrfs/sysfs.c                | 14 ++++++++++++++
 include/uapi/linux/btrfs.h      | 17 +++++++++++++++--
 include/uapi/linux/btrfs_tree.h |  3 ++-
 7 files changed, 62 insertions(+), 7 deletions(-)

diff --git a/fs/btrfs/accessors.h b/fs/btrfs/accessors.h
index 4f35c46bf1a1..363576bc833a 100644
--- a/fs/btrfs/accessors.h
+++ b/fs/btrfs/accessors.h
@@ -889,6 +889,8 @@ BTRFS_SETGET_STACK_FUNCS(super_remap_root_generation, struct btrfs_super_block,
 			 remap_root_generation, 64);
 BTRFS_SETGET_STACK_FUNCS(super_remap_root_level, struct btrfs_super_block,
 			 remap_root_level, 8);
+BTRFS_SETGET_STACK_FUNCS(super_csum_unit, struct btrfs_super_block,
+			 csum_unit, 32);
 
 /* struct btrfs_file_extent_item */
 BTRFS_SETGET_STACK_FUNCS(stack_file_extent_type, struct btrfs_file_extent_item,
diff --git a/fs/btrfs/disk-io.c b/fs/btrfs/disk-io.c
index e2234f1e4621..9466e5a96703 100644
--- a/fs/btrfs/disk-io.c
+++ b/fs/btrfs/disk-io.c
@@ -2537,6 +2537,19 @@ int btrfs_validate_super(const struct btrfs_fs_info *fs_info,
 		return -EINVAL;
 	}
 
+	if (btrfs_super_incompat_flags(sb) & BTRFS_FEATURE_INCOMPAT_CSUM_UNIT) {
+		const u32 csum_unit = btrfs_super_csum_unit(sb);
+
+		if (unlikely(!is_power_of_2(csum_unit) ||
+			     csum_unit < BTRFS_MIN_BLOCKSIZE ||
+			     csum_unit >= sectorsize)) {
+			btrfs_err(fs_info,
+				  "invalid csum_unit %u for sectorsize %u",
+				  csum_unit, sectorsize);
+			return -EINVAL;
+		}
+	}
+
 	/* Root alignment check */
 	if (unlikely(!IS_ALIGNED(btrfs_super_root(sb), sectorsize))) {
 		btrfs_err(fs_info, "tree_root block unaligned: %llu",
@@ -3536,8 +3549,11 @@ int __cold open_ctree(struct super_block *sb, struct btrfs_fs_devices *fs_device
 	fs_info->nodesize_bits = ilog2(nodesize);
 	fs_info->sectorsize = sectorsize;
 	fs_info->sectorsize_bits = ilog2(sectorsize);
-	fs_info->csum_unit = sectorsize;
-	fs_info->csum_unit_bits = ilog2(sectorsize);
+	if (btrfs_fs_incompat(fs_info, CSUM_UNIT))
+		fs_info->csum_unit = btrfs_super_csum_unit(disk_super);
+	else
+		fs_info->csum_unit = sectorsize;
+	fs_info->csum_unit_bits = ilog2(fs_info->csum_unit);
 	fs_info->block_min_order = ilog2(round_up(sectorsize, PAGE_SIZE) >> PAGE_SHIFT);
 	/*
 	 * For HIGHMEM, a large folio cannot be mapped in one go, breaking a lot
diff --git a/fs/btrfs/fs.h b/fs/btrfs/fs.h
index 2be634a63c77..a5b201f30fbe 100644
--- a/fs/btrfs/fs.h
+++ b/fs/btrfs/fs.h
@@ -327,7 +327,8 @@ enum {
 	(BTRFS_FEATURE_INCOMPAT_SUPP_STABLE |	\
 	 BTRFS_FEATURE_INCOMPAT_RAID_STRIPE_TREE | \
 	 BTRFS_FEATURE_INCOMPAT_EXTENT_TREE_V2 | \
-	 BTRFS_FEATURE_INCOMPAT_REMAP_TREE)
+	 BTRFS_FEATURE_INCOMPAT_REMAP_TREE |	\
+	 BTRFS_FEATURE_INCOMPAT_CSUM_UNIT)
 
 #else
 
diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 1a5c404b5794..124e4f8250ce 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -2818,6 +2818,11 @@ static long btrfs_ioctl_fs_info(const struct btrfs_fs_info *fs_info,
 		fi_args->flags |= BTRFS_FS_INFO_FLAG_METADATA_UUID;
 	}
 
+	if (flags_in & BTRFS_FS_INFO_FLAG_CSUM_UNIT) {
+		fi_args->csum_unit = fs_info->csum_unit;
+		fi_args->flags |= BTRFS_FS_INFO_FLAG_CSUM_UNIT;
+	}
+
 	if (copy_to_user(arg, fi_args, sizeof(*fi_args)))
 		return -EFAULT;
 
@@ -5371,8 +5376,11 @@ static int btrfs_ioctl_get_csums(struct file *file, void __user *argp)
 		return -EINVAL;
 	if (args.offset + args.length < args.offset)
 		return -EOVERFLOW;
-	if (args.flags != 0)
+	if (args.flags & ~BTRFS_GET_CSUMS_FLAG_CSUM_UNIT)
 		return -EINVAL;
+	if (btrfs_fs_incompat(fs_info, CSUM_UNIT) &&
+	    !(args.flags & BTRFS_GET_CSUMS_FLAG_CSUM_UNIT))
+		return -EOPNOTSUPP;
 	if (args.buf_size < sizeof(struct btrfs_ioctl_get_csums_entry))
 		return -EINVAL;
 
diff --git a/fs/btrfs/sysfs.c b/fs/btrfs/sysfs.c
index 6903eb6b37a4..f8cd30b6730c 100644
--- a/fs/btrfs/sysfs.c
+++ b/fs/btrfs/sysfs.c
@@ -188,6 +188,8 @@ BTRFS_FEAT_ATTR_INCOMPAT(extent_tree_v2, EXTENT_TREE_V2);
 BTRFS_FEAT_ATTR_INCOMPAT(raid_stripe_tree, RAID_STRIPE_TREE);
 /* Remove once support for remap tree is feature complete. */
 BTRFS_FEAT_ATTR_INCOMPAT(remap_tree, REMAP_TREE);
+/* Remove once support for csum unit is feature complete. */
+BTRFS_FEAT_ATTR_INCOMPAT(csum_unit, CSUM_UNIT);
 #endif
 #ifdef CONFIG_FS_VERITY
 BTRFS_FEAT_ATTR_COMPAT_RO(verity, VERITY);
@@ -221,6 +223,7 @@ static struct attribute *btrfs_supported_feature_attrs[] = {
 	BTRFS_FEAT_ATTR_PTR(extent_tree_v2),
 	BTRFS_FEAT_ATTR_PTR(raid_stripe_tree),
 	BTRFS_FEAT_ATTR_PTR(remap_tree),
+	BTRFS_FEAT_ATTR_PTR(csum_unit),
 #endif
 #ifdef CONFIG_FS_VERITY
 	BTRFS_FEAT_ATTR_PTR(verity),
@@ -1030,6 +1033,16 @@ static ssize_t btrfs_sectorsize_show(struct kobject *kobj,
 
 BTRFS_ATTR(, sectorsize, btrfs_sectorsize_show);
 
+static ssize_t btrfs_csum_unit_show(struct kobject *kobj,
+				    struct kobj_attribute *a, char *buf)
+{
+	struct btrfs_fs_info *fs_info = to_fs_info(kobj);
+
+	return sysfs_emit(buf, "%u\n", fs_info->csum_unit);
+}
+
+BTRFS_ATTR(, csum_unit, btrfs_csum_unit_show);
+
 static ssize_t btrfs_commit_stats_show(struct kobject *kobj,
 				       struct kobj_attribute *a, char *buf)
 {
@@ -1440,6 +1453,7 @@ static const struct attribute *btrfs_attrs[] = {
 	 */
 	BTRFS_ATTR_PTR(, nodesize),
 	BTRFS_ATTR_PTR(, sectorsize),
+	BTRFS_ATTR_PTR(, csum_unit),
 	BTRFS_ATTR_PTR(, clone_alignment),
 	BTRFS_ATTR_PTR(, quota_override),
 	BTRFS_ATTR_PTR(, metadata_uuid),
diff --git a/include/uapi/linux/btrfs.h b/include/uapi/linux/btrfs.h
index b6f196bfa600..d84bfd931544 100644
--- a/include/uapi/linux/btrfs.h
+++ b/include/uapi/linux/btrfs.h
@@ -272,6 +272,8 @@ struct btrfs_ioctl_dev_info_args {
 #define BTRFS_FS_INFO_FLAG_GENERATION			(1 << 1)
 /* Request information about filesystem metadata UUID */
 #define BTRFS_FS_INFO_FLAG_METADATA_UUID		(1 << 2)
+/* Request information about filesystem csum unit size */
+#define BTRFS_FS_INFO_FLAG_CSUM_UNIT			(1 << 3)
 
 struct btrfs_ioctl_fs_info_args {
 	__u64 max_id;				/* out */
@@ -286,7 +288,8 @@ struct btrfs_ioctl_fs_info_args {
 	__u64 flags;				/* in/out */
 	__u64 generation;			/* out */
 	__u8 metadata_uuid[BTRFS_FSID_SIZE];	/* out */
-	__u8 reserved[944];			/* pad to 1k */
+	__u32 csum_unit;			/* out */
+	__u8 reserved[940];			/* pad to 1k */
 };
 
 /*
@@ -338,6 +341,13 @@ struct btrfs_ioctl_fs_info_args {
 #define BTRFS_FEATURE_INCOMPAT_SIMPLE_QUOTA	(1ULL << 16)
 #define BTRFS_FEATURE_INCOMPAT_REMAP_TREE	(1ULL << 17)
 
+/*
+ * Data checksums are computed at a smaller granularity (csum_unit) than
+ * sectorsize.  The csum_unit size is stored in the super block and must be a
+ * power of 2 in [BTRFS_MIN_BLOCKSIZE, sectorsize).
+ */
+#define BTRFS_FEATURE_INCOMPAT_CSUM_UNIT	(1ULL << 18)
+
 struct btrfs_ioctl_feature_flags {
 	__u64 compat_flags;
 	__u64 compat_ro_flags;
@@ -1129,6 +1139,9 @@ struct btrfs_ioctl_get_csums_entry {
 	__u32 reserved;
 };
 
+/* Input flags for struct btrfs_ioctl_get_csums_args::flags. */
+#define BTRFS_GET_CSUMS_FLAG_CSUM_UNIT			(1ULL << 0)
+
 struct btrfs_ioctl_get_csums_args {
 	/* In/out: file offset in bytes. */
 	__u64 offset;
@@ -1136,7 +1149,7 @@ struct btrfs_ioctl_get_csums_args {
 	__u64 length;
 	/* In/out: buffer capacity / bytes written. */
 	__u64 buf_size;
-	/* In: flags, must be 0 for now. */
+	/* In: flags, see BTRFS_GET_CSUMS_FLAG_*. */
 	__u64 flags;
 	/* Out: entries of type btrfs_ioctl_get_csums_entry + csum data */
 	__u8 buf[];
diff --git a/include/uapi/linux/btrfs_tree.h b/include/uapi/linux/btrfs_tree.h
index 28229a19ee24..b14cd06e02a4 100644
--- a/include/uapi/linux/btrfs_tree.h
+++ b/include/uapi/linux/btrfs_tree.h
@@ -724,9 +724,10 @@ struct btrfs_super_block {
 	__le64 remap_root;
 	__le64 remap_root_generation;
 	__u8 remap_root_level;
+	__le32 csum_unit;
 
 	/* Future expansion */
-	__u8 reserved[199];
+	__u8 reserved[195];
 	__u8 sys_chunk_array[BTRFS_SYSTEM_CHUNK_ARRAY_SIZE];
 	struct btrfs_root_backup super_roots[BTRFS_NUM_BACKUP_ROOTS];
 
-- 
2.98.0

