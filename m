Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097769;
	b=BXZPYGdVtj4AMlqbMC3KRKv3o3P3wyn69KCmRCGraS4RRyfh1F3/01mS5XauC/rCvk2I
	 u1uKO/3JY/NLPFFiNGWXS0DJ0PfWGCcwLr2Ig+rsZTj5M4sP6RPUspZLvusXS5ql3wIzj
	 bTUw+am7jRiSN2t4O26ZAjf5dwhagRBVdJkH3F2b4cZkvBfRst0D6tP5J6rZlV+GnCQKL
	 g+jRWhY80SBUPobbwL0pY+R6kQbascy7PA0mddzJLttFI5JumGfFP2ukXvPnIvktzsjCF
	 StdeOdVWkIc7ffJjnEYRzqHcFcFzG3jghOVDt6dUGR25Hmy4l5257EIkGVsvcoD+oEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097769;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=4cj+mktpdiSNDIFBhFhd/Sodqj62vX8bzAGsPmxgTTs=;
	b=efL3OnuHgWYbhuCvIDQkZsga/OHix/YOaV6GvCp/YEGOfH0pkZ74Dflf1cofvVUEW8QL
	 xYedhFjL4hRP/Z311jB7KkWi4fDYQd712x+DPlSjjO6xk0nVFOMS+2wvSZLYskcOrEB0G
	 UCmR+65v0gagSWdZ54+Kb/NT9NIhUAmsX25T/i/JOV7dGNaY3G+YIB4H+A+/eRlCNX2Q+
	 TFUiaimTZP371mwU8U9VDOzcn71PaQC7Iz7CPIZkSX3FHGJKA9kiKD3kpVxg7eYHechjD
	 vwaPgghZjrYlL+H4zK1Cly07J0WfDZOovbwJtnGMr/Q2qqhvqi6FgYRuoS4+csu4pnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OFfFcNni;
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB49606A320
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 07:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB49606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=OFfFcNni
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=4c
	j+mktpdiSNDIFBhFhd/Sodqj62vX8bzAGsPmxgTTs=; b=OFfFcNniXkVeWUiOHc
	ODliD/67VvSaTchmrzuPazVqzjhF7YdCz7ozro0RuXRfXUx+a51nitt3T+CILy91
	QajGOBPK20RINApVHux2SBBKN0UAZS0SAFaKJc59qjcWx4XuIRpnbz1vXOyH+75l
	bVhl32edLbbYIyuIF6pQPZtLI=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wCnb89ZyyxrXXnQQg--.6888S2;
	Thu, 24 Dec 2026 15:35:54 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: linux-ext4@vger.kernel.org
Subject: [PATCH] ext4: reject empty fast-commit delete ranges
Date: Thu, 24 Dec 2026 07:35:53 +0000
Message-Id: <20261224073553.1581745-1-shawnq1@163.com>
X-Mailer: git-send-email 2.34.1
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
X-CM-TRANSID:_____wCnb89ZyyxrXXnQQg--.6888S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Jw4ruw4xXFy7Zw13Cw18uFg_yoWxXw1rpF
	nFkFy0kr45X3ZruF47Jr4xZFnIkw1v93y8Jry3uF9I9F98tr17A3Z2qFy8JF1jqrW8Zws8
	Z3W0ka4UKr4YkFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2oGdUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0Bru-Gssy1qoZQAA3D

A DEL_RANGE tag with a zero length has no blocks to remove, but replay
still computes the final block as fc_lblk + fc_len - 1. For an empty range
starting at block zero, the end wraps and ext4_ext_remove_space() can remove
extents outside the requested range.

Reject empty and overflowing ranges while scanning the fast-commit log and
validate the range again before replay. The KUnit regression builds a valid
TLV sequence with a matching CRC and verifies that the existing extent
remains mapped.

Fixes: 0b5b5a62b945 ("ext4: use ext4_ext_remove_space() for fast commit replay delete range")
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Tested: ext4_fast_commit_test: 12/12; complete ext4 KUnit suite: 563/563; full x86_64 build; checkpatch; git apply --check.
Verification summary: https://gist.github.com/shaos26/334b40307bb9509c1286d94f4cfee6ef

fs/ext4/fast_commit-test.c |   79 ++++++++++++++++++++++++++++++++++++++++++++
 fs/ext4/fast_commit.c      |   26 ++++++++++++++
 2 files changed, 105 insertions(+)

diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
index 07cb9c043cd2c..17295c882dd29 100644
--- a/fs/ext4/fast_commit-test.c
+++ b/fs/ext4/fast_commit-test.c
@@ -2688,6 +2688,84 @@ static void test_fc_replay_ranges_and_end_to_end(struct kunit *test)
 	KUNIT_EXPECT_FALSE(test, (sbi->s_mount_state & EXT4_FC_REPLAY) != 0);
 }
 
+static void test_fc_replay_empty_del_range(struct kunit *test)
+{
+	struct fc_test_ctx *ctx = test->priv;
+	struct super_block *sb = ctx->sb;
+	struct ext4_sb_info *sbi = ctx->sbi;
+	struct inode *file = get_mock_inode(ctx, TEST_FILE1_INO);
+	struct ext4_extent ex = {};
+	struct ext4_ext_path *path;
+	struct ext4_fc_head head = {
+		.fc_tid = cpu_to_le32(10),
+	};
+	struct ext4_fc_add_range add = {
+		.fc_ino = cpu_to_le32(TEST_FILE1_INO),
+	};
+	struct ext4_fc_del_range del = {
+		.fc_ino = cpu_to_le32(TEST_FILE1_INO),
+		.fc_lblk = cpu_to_le32(0),
+		.fc_len = cpu_to_le32(0),
+	};
+	struct ext4_map_blocks map = {
+		.m_lblk = 0,
+		.m_len = 4,
+	};
+	struct ext4_extent *add_ex = (struct ext4_extent *)add.fc_ex;
+	u32 crc = 0;
+
+	ctx->es.s_blocks_count_lo = cpu_to_le32(1024);
+	i_size_write(file, 4 * TEST_BLK_SIZE);
+	ext4_ext_tree_init(NULL, file);
+	ex.ee_block = cpu_to_le32(0);
+	ex.ee_len = cpu_to_le16(4);
+	ext4_ext_store_pblock(&ex, 250);
+	path = ext4_find_extent(file, 0, NULL, 0);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(path));
+	down_write(&EXT4_I(file)->i_data_sem);
+	path = ext4_ext_insert_extent(NULL, file, path, &ex, 0);
+	up_write(&EXT4_I(file)->i_data_sem);
+	KUNIT_ASSERT_FALSE(test, IS_ERR(path));
+	ext4_free_ext_path(path);
+	KUNIT_ASSERT_EQ(test, ext4_ext_check_inode(file), 0);
+
+	memset(ctx->fc_buf_data[0], 0, TEST_BLK_SIZE);
+	sbi->s_fc_bytes = 0;
+	ctx->journal.j_fc_off = 0;
+	KUNIT_ASSERT_TRUE(test,
+			  ext4_fc_add_tlv_test(sb, EXT4_FC_TAG_HEAD,
+					       sizeof(head), (u8 *)&head, &crc));
+	add_ex->ee_block = cpu_to_le32(EXT_MAX_BLOCKS - 1);
+	add_ex->ee_len = cpu_to_le16(1);
+	ext4_ext_store_pblock(add_ex, 250);
+	KUNIT_ASSERT_TRUE(test,
+			  ext4_fc_add_tlv_test(sb, EXT4_FC_TAG_ADD_RANGE,
+					       sizeof(add), (u8 *)&add, &crc));
+	KUNIT_ASSERT_TRUE(test,
+			  ext4_fc_add_tlv_test(sb, EXT4_FC_TAG_DEL_RANGE,
+					       sizeof(del), (u8 *)&del, &crc));
+	KUNIT_ASSERT_EQ(test, ext4_fc_write_tail_test(sb, crc), 0);
+
+	memset(&sbi->s_fc_replay_state, 0,
+	       sizeof(sbi->s_fc_replay_state));
+	KUNIT_ASSERT_EQ(test,
+			ext4_fc_replay_test(&ctx->journal, &ctx->fc_bhs[0],
+					    PASS_SCAN, 0, 10),
+			JBD2_FC_REPLAY_STOP);
+	KUNIT_EXPECT_EQ(test, sbi->s_fc_replay_state.fc_cur_tag, 2);
+	KUNIT_EXPECT_EQ(test, sbi->s_fc_replay_state.fc_replay_num_tags, 0);
+	KUNIT_EXPECT_EQ(test,
+			ext4_fc_replay_test(&ctx->journal, &ctx->fc_bhs[0],
+					    PASS_REPLAY, 0, 10),
+			0);
+
+	KUNIT_EXPECT_EQ(test, ext4_ext_map_blocks(NULL, file, &map, 0), 4);
+	KUNIT_EXPECT_TRUE(test, map.m_flags & EXT4_MAP_MAPPED);
+	KUNIT_EXPECT_EQ(test, map.m_pblk, (ext4_fsblk_t)250);
+
+	ext4_fc_replay_cleanup(sb);
+}
+
 static struct kunit_case fast_commit_test_cases[] = {
 	KUNIT_CASE(test_fc_init_and_eligibility),
 	KUNIT_CASE(test_fc_mark_ineligible),
@@ -2700,6 +2778,7 @@ static struct kunit_case fast_commit_test_cases[] = {
 	KUNIT_CASE(test_fc_replay_regions_and_scan),
 	KUNIT_CASE(test_fc_replay_inode_and_dentries),
 	KUNIT_CASE(test_fc_replay_ranges_and_end_to_end),
+	KUNIT_CASE(test_fc_replay_empty_del_range),
 	{}
 };
 
diff --git a/fs/ext4/fast_commit.c b/fs/ext4/fast_commit.c
index 9beb423b208f8..6a96bcfd792af 100644
--- a/fs/ext4/fast_commit.c
+++ b/fs/ext4/fast_commit.c
@@ -2276,6 +2276,11 @@ static int ext4_fc_replay_add_range(struct super_block *sb, u8 *val)
 	return ret;
 }
 
+static bool ext4_fc_del_range_is_valid(ext4_lblk_t start, u32 len)
+{
+	return len && (u64)start + len <= EXT_MAX_BLOCKS;
+}
+
 /* Replay DEL_RANGE tag */
 static int
 ext4_fc_replay_del_range(struct super_block *sb, u8 *val)
@@ -2289,6 +2294,8 @@ ext4_fc_replay_del_range(struct super_block *sb, u8 *val)
 	memcpy(&lrange, val, sizeof(lrange));
 	cur = le32_to_cpu(lrange.fc_lblk);
 	remaining = le32_to_cpu(lrange.fc_len);
+	if (!ext4_fc_del_range_is_valid(cur, remaining))
+		return -EFSCORRUPTED;
 
 	trace_ext4_fc_replay(sb, EXT4_FC_TAG_DEL_RANGE,
 		le32_to_cpu(lrange.fc_ino), cur, remaining);
@@ -2548,6 +2555,25 @@ static int ext4_fc_replay_scan(journal_t *journal,
 			ret = JBD2_FC_REPLAY_CONTINUE;
 			fallthrough;
 		case EXT4_FC_TAG_DEL_RANGE:
+			if (tl.fc_tag == EXT4_FC_TAG_DEL_RANGE) {
+				struct ext4_fc_del_range lrange;
+				ext4_lblk_t start;
+				u32 len;
+
+				memcpy(&lrange, val, sizeof(lrange));
+				start = le32_to_cpu(lrange.fc_lblk);
+				len = le32_to_cpu(lrange.fc_len);
+				if (!ext4_fc_del_range_is_valid(start, len)) {
+					ext4_debug("Scan phase, invalid DEL_RANGE, blk %lld\n",
+						   bh->b_blocknr);
+					ret = JBD2_FC_REPLAY_STOP;
+					break;
+				}
+			}
+			state->fc_cur_tag++;
+			state->fc_crc = ext4_chksum(state->fc_crc, cur,
+						    EXT4_FC_TAG_BASE_LEN + tl.fc_len);
+			break;
 		case EXT4_FC_TAG_LINK:
 		case EXT4_FC_TAG_UNLINK:
 		case EXT4_FC_TAG_CREAT:

