Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755165;
	b=iErvshgzppX0lXfSXSYRWCx28a6scG7cSfPGryhjMcW9hE37bMqKZx8JU2y52w38Iq2D
	 z1TPRiZKoYQTcbIlgslbo/1vUQxy93v1bUsQFufJoYLlE8Z0Hl3srFybFh5/5APv2Cr+Q
	 gVUx7T5R0M1GMNwun8SKLYW3Kth64gAaqXzSvCILellKKH4p2HfUMLQB5JrdG0Ra36P+J
	 Y5ilY46x8vA67lLKKgLE23zx/4z0FhohuyIAKi9b1ZPWqvljYYrKGeDfoOQ7+aFDZOJN9
	 HV24luHU2PXFgd3gSUi3LUAwMaTgmDbleRtIUf/jnErmT3YKcCg4t9yZcGHmykwd7yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=/X7d+QEtsQq7hwhzWB9/c9kJVv0LsiK0pf//z+4e6f0=;
	b=IyD3sxd09FMP9SxcjOMQha9wzByF+ZhX/0xIxlhN/ocxYq6gODlQ+RUuxzhMFO6xBO82
	 RbJgo0mV5C8xe2QWPbcULlOQqMz2xYRAKY/Tsu8+dZy71b7HvapNPmNJWQmY4Qyq+IHKV
	 g5dXA055lrMF/eHyT55ZQ4YpFHAwQSQ92YzeXzxC4J+CYOJoiAaP2GxI+wDYXXU+F9gya
	 HJNKysowuVrlwqV3MJwpUKaQmnDF3qH5QtbxRPWptatRVjrqNsfd5RJLQsw9ZF7g7GYYI
	 Bl+SUPzFeV/HYjx6erHw60eZbx5hewdyWYNloXpJUiauSvOmDIePZRFU7nhvjwlPS3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5rkQ7nG;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2B9606A31D
	for <linux-ext4@vger.kernel.org>; Tue,  8 Dec 2026 18:39:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E2B9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5rkQ7nG
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3866a784546so99721eec.0
        for <linux-ext4@vger.kernel.org>; Tue, 08 Dec 2026 10:39:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755164; x=1797359964; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/X7d+QEtsQq7hwhzWB9/c9kJVv0LsiK0pf//z+4e6f0=;
        b=W5rkQ7nGpnMVX5TDWKLfRU9E8qOdvGkHnmybI6RpsHwv3eR6YryLXLE+mUMyoryYhA
         483vM2nWFGngUgLPFCfN2te5Ff9Gx+dH72Owrimml/ttzQ9hiGwbS7pkXuG3ii9u3SmG
         zwS7pur5sQU+DE8pVLJuhAaTJvM3BuNNfj3rwtcAGFsPaxLk4G2xvEhJq+egLi+zVf+7
         AeD8JDFISvfAVWIKOoEET0Q2vvEi95JZ1dUP+fRs7jmFYCQJZJhy4b62m0Ud6PzqKySE
         88TZ8RsmMWpTD7mwfoSxaqfwhVtSaOl88RToxqbHZ8wcI3Us6IwsmFB66nbVkucUcqzJ
         45Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755164; x=1797359964;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/X7d+QEtsQq7hwhzWB9/c9kJVv0LsiK0pf//z+4e6f0=;
        b=LMrxCL3px0w88DyInC/1dsaTCqoVmNTqI6Mg19WjIECKmhDYloEsGjYqTNKm7XNNaE
         Q+V5NErvBudEl2xAo+DzorgSaPbXSCeM5kYjctILYUhlhev8HEaEMNIa2NAnKPeQJwRE
         CTu8Z1fAI+MxMu4f5Scsr22f3pnStqm0ZPEfNhg9+0iy7aM0E6lUBSjwUc6iG7H1uPGx
         lk6kYg6KhVK+N/foMZ/KbifczHLseEveNpu9aO2Bgj5JPjvepKnSQYCd9+xcRKpY1x2f
         HKLPlet6k1YUrBJ2bDViQH/wYvRUZjeDHl6HLCzK+7d7KdVqreiz9czULWkSisY2Facw
         0zLQ==
X-Gm-Message-State: AB4q+uF4I1oFFOtxlrec1tO7V1A65+i3nouwHnfRU5h4CE/PQi3/3cno
	LsfL6U9a6gSGAcP7a3cfmyGakjkVPxHLau3zktmsJttKyv7w/9RlRfXgJ7MHRZAlaNE=
X-Gm-Gg: AZFdTZd9mfvwlHmZOWRgpfoClSah/s3kL67QPBxaanaZpXNozky0vz3dLaeiET04r36
	uqwRFAPwQ9bzUq68I1MLR98y8ZrzZ696rfVO4oPUMbaFpfgrfT4y5GRfXo12+UNmiY25B+4UixW
	VFdUtjMvWe+rFfVg576vbIxDCOt6LgN/rzRxhv/JPdTlo1Lg8ltQ4Z/YHMjB/G9U1ywgBzcOPwu
	cxRokZUzlCfcx9Mk9YpbeEDhnwRWjeyLQFVRUFzaxqInGQOIWaUgnJia1P/uT52fpLDH1FAoaXG
	B/PFuxWgJmpQSO0sEMAO0c7K5Yi9h4Csw3m5lopqhd3JIkcWragvQvS5p0JpcC9qlfgNbDM8Kyf
	JaJCg0m3iOvR21ImtxJG+qG+w8kv04iT3/yJkLqM/R0IJAMytERtaGfo2TZKv409f+BU/akxKKH
	0BmjY+wBZy+t99JouBPLwXu6gSVDTU7OgRr+HQ75nwqVlpYbx5GgVYjVbvagOgOLOD5TSpS3vIG
	HbsDFDQPITWwQdLIgu9psIIolZgTFwxUbakDuJj7VvqZc/nwfVDQvFol7jZ4tl7QdW2VS2wiWeC
	VFL4k5CFWFh6t+csysjuzQ4lDw4ZWPW0mJ47AxUM3nakK/s4Kar51UPtzkuVPMt46ifLbhsEGkE
	cDJX+niKKTgD6ngnLZyRSIgw=
X-Received: by 2002:a05:7301:690f:b0:385:8aea:11bf with SMTP id 5a478bee46e88-389bc3c6f43mr287318eec.41.1796755164107;
        Tue, 08 Dec 2026 10:39:24 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:d8b0:a411:6a02:78e8])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c17a3sm58762019eec.11.2026.12.08.10.39.22
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 10:39:23 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Harshad Shirwadkar <harshadshirwadkar@gmail.com>,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH] e2fsck: set up "." and ".." for a directory created in a fast commit
Date: Tue,  8 Dec 2026 10:39:17 -0800
Message-Id: <20261208183917.92440-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

If there's a crash after a file is moved into a new directory and
fsynced, for example after

    mkdir d; mv f d/f; fsync d/f

then running e2fsck before the file system is mounted loses d, and f
stays at its old name. e2fsck prints

    Error "No free space in the directory" encountered in function
    ext4_fc_handle_link_and_create at line 966
    e2fsck: Bad address while recovering journal of test.img

and pass 1 then clears d as a zero-length directory. Mounting the same
image with the kernel instead recovers d/f.

This happens because the fast commit has a CREAT tag for d, but not
d's first block. The kernel doesn't need that block: on a CREAT of a
directory, ext4_fc_replay_create() calls ext4_init_new_dir(), which
allocates one and writes "." and ".." into it. e2fsck's
ext4_fc_handle_link_and_create() only links the name, so d has no
blocks. When the LINK tag for d/f is replayed, ext2fs_link() has no
block to put the entry in and returns EXT2_ET_DIR_NO_SPACE, which stops
the fast commit replay, and the rest of the fast commit is never
applied.

Fix this by giving a directory created by a CREAT tag its first block,
like ext4_init_new_dir() does. That block must not be one that a later
ADD_RANGE tag gives to a file, so record the ADD_RANGE extents in the
scan pass and leave them out when allocating it, like the kernel does
with ext4_fc_record_regions() and ext4_fc_replay_check_excluded().

Fixes: 63b7192cae60 ("e2fsck: add fc replay for link, unlink, creat tags")
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
 e2fsck/e2fsck.h                |   4 ++
 e2fsck/journal.c               | 101 ++++++++++++++++++++++++++++++++-
 tests/j_fc_create_dir/expect.0 |   1 +
 tests/j_fc_create_dir/expect.1 |  15 +++++
 tests/j_fc_create_dir/expect.2 |   7 +++
 tests/j_fc_create_dir/name     |   1 +
 tests/j_fc_create_dir/script   |  89 +++++++++++++++++++++++++++++
 7 files changed, 217 insertions(+), 1 deletion(-)
 create mode 100644 tests/j_fc_create_dir/expect.0
 create mode 100644 tests/j_fc_create_dir/expect.1
 create mode 100644 tests/j_fc_create_dir/expect.2
 create mode 100644 tests/j_fc_create_dir/name
 create mode 100644 tests/j_fc_create_dir/script

diff --git a/e2fsck/e2fsck.h b/e2fsck/e2fsck.h
index c17dff44..1c66e286 100644
--- a/e2fsck/e2fsck.h
+++ b/e2fsck/e2fsck.h
@@ -261,6 +261,10 @@ struct e2fsck_fc_replay_state {
 	int fc_cur_tag;
 	unsigned int fc_crc;
 	__u16 fc_super_state;
+	struct ext2fs_extent *fc_regions;
+	unsigned int fc_regions_size;
+	unsigned int fc_regions_used;
+	unsigned int fc_regions_valid;
 };
 
 struct e2fsck_struct {
diff --git a/e2fsck/journal.c b/e2fsck/journal.c
index b906b201..00bccb80 100644
--- a/e2fsck/journal.c
+++ b/e2fsck/journal.c
@@ -446,9 +446,28 @@ static void ext4_fc_replay_cleanup(e2fsck_t ctx)
 		}
 		ext2fs_free_mem(&state->fc_blocks);
 	}
+	if (state->fc_regions)
+		ext2fs_free_mem(&state->fc_regions);
 	memset(state, 0, sizeof(*state));
 }
 
+static int ext4_fc_record_region(struct e2fsck_fc_replay_state *state,
+				 const struct ext2fs_extent *ex)
+{
+	if (state->fc_regions_used == state->fc_regions_size) {
+		unsigned int new_size;
+
+		new_size = state->fc_regions_size ?
+			state->fc_regions_size * 2 : 16;
+		if (ext2fs_resize_mem(0, new_size * sizeof(*ex),
+				      &state->fc_regions))
+			return -ENOMEM;
+		state->fc_regions_size = new_size;
+	}
+	state->fc_regions[state->fc_regions_used++] = *ex;
+	return 0;
+}
+
 static int ext4_fc_replay_scan(journal_t *j, struct buffer_head *bh,
 				int off, tid_t expected_tid)
 {
@@ -459,6 +478,7 @@ static int ext4_fc_replay_scan(journal_t *j, struct buffer_head *bh,
 	struct ext4_fc_tail tail;
 	__u8 *start, *cur, *end, *val, *blk_copy = NULL;
 	struct ext4_fc_head head;
+	struct ext2fs_extent ex;
 	unsigned long max_fc_blks;
 	size_t tag_len;
 
@@ -542,11 +562,15 @@ static int ext4_fc_replay_scan(journal_t *j, struct buffer_head *bh,
 		switch (le16_to_cpu(tl.fc_tag)) {
 		case EXT4_FC_TAG_ADD_RANGE:
 			if (fc_validate_add_range_tag(ctx->fs, tag_len, val,
-						      NULL, NULL)) {
+						      NULL, &ex)) {
 				ret = state->fc_replay_num_tags ?
 					JBD2_FC_REPLAY_STOP : -EFSCORRUPTED;
 				break;
 			}
+			if (ext4_fc_record_region(state, &ex)) {
+				ret = -ENOMEM;
+				break;
+			}
 			goto chksum_tag;
 		case EXT4_FC_TAG_DEL_RANGE:
 			if (fc_validate_del_range_tag(ctx->fs, tag_len, val,
@@ -596,6 +620,8 @@ chksum_tag:
 			if (le32_to_cpu(tail.fc_tid) == expected_tid &&
 			    le32_to_cpu(tail.fc_crc) == state->fc_crc) {
 				state->fc_replay_num_tags = state->fc_cur_tag;
+				state->fc_regions_valid =
+					state->fc_regions_used;
 			} else {
 				ret = state->fc_replay_num_tags ?
 					JBD2_FC_REPLAY_STOP : -EFSBADCRC;
@@ -919,6 +945,71 @@ static int ext4_fc_handle_unlink(e2fsck_t ctx, struct ext4_fc_tl *tl, __u8 *val)
 	return ret;
 }
 
+static errcode_t ext4_fc_new_block(e2fsck_t ctx, blk64_t goal, blk64_t *ret)
+{
+	const struct e2fsck_fc_replay_state *state = &ctx->fc_replay_state;
+	ext2fs_block_bitmap map;
+	unsigned int i;
+	errcode_t retval;
+
+	retval = ext2fs_copy_bitmap(ctx->fs->block_map, &map);
+	if (retval)
+		return retval;
+	for (i = 0; i < state->fc_regions_valid; i++)
+		ext2fs_mark_block_bitmap_range2(map,
+						state->fc_regions[i].e_pblk,
+						state->fc_regions[i].e_len);
+	retval = ext2fs_new_block2(ctx->fs, goal, map, ret);
+	ext2fs_free_block_bitmap(map);
+	return retval;
+}
+
+static errcode_t ext4_fc_init_new_dir(e2fsck_t ctx, ext2_ino_t ino,
+				      ext2_ino_t parent)
+{
+	ext2_filsys fs = ctx->fs;
+	struct ext2_inode inode;
+	blk64_t blk = 0;
+	char *block = NULL;
+	errcode_t retval;
+
+	retval = ext2fs_read_inode(fs, ino, &inode);
+	if (retval)
+		return retval;
+	if (inode.i_flags & EXT4_INLINE_DATA_FL)
+		return 0;
+	retval = ext2fs_bmap2(fs, ino, &inode, NULL, 0, 0, NULL, &blk);
+	if (retval || blk)
+		return retval;
+
+	retval = ext4_fc_new_block(ctx,
+				   ext2fs_find_inode_goal(fs, ino, &inode, 0),
+				   &blk);
+	if (retval)
+		return retval;
+	retval = ext2fs_new_dir_block(fs, ino, parent, &block);
+	if (retval)
+		return retval;
+
+	retval = ext2fs_inode_size_set(fs, &inode, fs->blocksize);
+	if (retval)
+		goto errout;
+	ext2fs_iblk_set(fs, &inode, 1);
+	retval = ext2fs_write_inode(fs, ino, &inode);
+	if (retval)
+		goto errout;
+	retval = ext2fs_write_dir_block4(fs, blk, block, 0, ino);
+	if (retval)
+		goto errout;
+	retval = ext2fs_bmap2(fs, ino, &inode, NULL, BMAP_SET, 0, NULL, &blk);
+	if (retval)
+		goto errout;
+	ext2fs_block_alloc_stats2(fs, blk, +1);
+errout:
+	ext2fs_free_mem(&block);
+	return retval;
+}
+
 static int ext4_fc_handle_link_and_create(e2fsck_t ctx, struct ext4_fc_tl *tl, __u8 *val)
 {
 	struct dentry_info_args darg;
@@ -956,6 +1047,14 @@ static int ext4_fc_handle_link_and_create(e2fsck_t ctx, struct ext4_fc_tl *tl, _
 		goto out;
 	}
 
+	if (le16_to_cpu(tl->fc_tag) == EXT4_FC_TAG_CREAT &&
+	    filetype == EXT2_FT_DIR) {
+		ret = errcode_to_errno(ext4_fc_init_new_dir(ctx, darg.ino,
+							    darg.parent_ino));
+		if (ret)
+			goto out;
+	}
+
 	/*
 	 * Forcefully unlink if the same name is present and ignore the error
 	 * if any, since this dirent might not exist
diff --git a/tests/j_fc_create_dir/expect.0 b/tests/j_fc_create_dir/expect.0
new file mode 100644
index 00000000..7c09c56d
--- /dev/null
+++ b/tests/j_fc_create_dir/expect.0
@@ -0,0 +1 @@
+ 13  (12) .    2  (12) ..    12  (1000) f   
diff --git a/tests/j_fc_create_dir/expect.1 b/tests/j_fc_create_dir/expect.1
new file mode 100644
index 00000000..119fe830
--- /dev/null
+++ b/tests/j_fc_create_dir/expect.1
@@ -0,0 +1,15 @@
+test_filesys: recovering journal
+Pass 1: Checking inodes, blocks, and sizes
+Pass 2: Checking directory structure
+Pass 3: Checking directory connectivity
+Pass 4: Checking reference counts
+Inode 2 ref count is 3, should be 4.  Fix? yes
+
+Pass 5: Checking group summary information
+Directories count wrong for group #0 (2, counted=3).
+Fix? yes
+
+
+test_filesys: ***** FILE SYSTEM WAS MODIFIED *****
+test_filesys: 13/320 files (7.7% non-contiguous), 1150/2560 blocks
+Exit status is 1
diff --git a/tests/j_fc_create_dir/expect.2 b/tests/j_fc_create_dir/expect.2
new file mode 100644
index 00000000..2c02ae13
--- /dev/null
+++ b/tests/j_fc_create_dir/expect.2
@@ -0,0 +1,7 @@
+Pass 1: Checking inodes, blocks, and sizes
+Pass 2: Checking directory structure
+Pass 3: Checking directory connectivity
+Pass 4: Checking reference counts
+Pass 5: Checking group summary information
+test_filesys: 13/320 files (7.7% non-contiguous), 1150/2560 blocks
+Exit status is 0
diff --git a/tests/j_fc_create_dir/name b/tests/j_fc_create_dir/name
new file mode 100644
index 00000000..4a144d95
--- /dev/null
+++ b/tests/j_fc_create_dir/name
@@ -0,0 +1 @@
+fast commit replay of a new directory
diff --git a/tests/j_fc_create_dir/script b/tests/j_fc_create_dir/script
new file mode 100644
index 00000000..852c64ef
--- /dev/null
+++ b/tests/j_fc_create_dir/script
@@ -0,0 +1,89 @@
+if ! test -x $DEBUGFS_EXE; then
+	echo "$test_name: $test_description: skipped (no debugfs)"
+	return 0
+fi
+if ! perl -e 'exit 0' >/dev/null 2>&1; then
+	echo "$test_name: $test_description: skipped (no perl)"
+	return 0
+fi
+
+SKIP_GUNZIP="true"
+
+$MKE2FS -q -F -o Linux -t ext4 -b 1024 -I 256 \
+	-O fast_commit,^metadata_csum,^orphan_file \
+	-E lazy_itable_init=0,lazy_journal_init=0 \
+	-U 11111111-1111-1111-1111-111111111111 "$TMPFILE" 2560 >/dev/null 2>&1
+$DEBUGFS -w -R "write /dev/null /f" "$TMPFILE" >/dev/null 2>&1
+imap12=$($DEBUGFS -R "imap <12>" "$TMPFILE" 2>/dev/null)
+free=$($DEBUGFS -R "ffb 1" "$TMPFILE" 2>/dev/null)
+blk0=$($DEBUGFS -R "bmap <8> 0" "$TMPFILE" 2>/dev/null)
+fc0=$($DEBUGFS -R "bmap <8> 1025" "$TMPFILE" 2>/dev/null)
+
+# A fast commit for "mkdir /d; mv /f /d/f; append to /d/f; fsync /d/f":
+# INODE 13, CREAT /d (13), LINK /d/f (12), UNLINK /f (12), ADD_RANGE 12,
+# INODE 12.  The new directory's block is not in it, and the ADD_RANGE
+# gives /d/f the first free block, which replay must not use for /d.
+perl -e '
+use strict; use warnings;
+my ($img, $imap12, $free, $blk0, $fc0) = @ARGV;
+$imap12 =~ /located at block (\d+), offset (0x[\da-f]+)/i or die "bad imap12";
+my ($itb12, $off12) = ($1, hex($2));
+$free =~ /found: (\d+)/ or die "bad ffb: $free";
+my $blk = $1;
+
+sub crc32c_raw {
+	my ($crc, $data) = @_;
+	for my $b (unpack("C*", $data)) {
+		$crc ^= $b;
+		for (1..8) {
+			$crc = ($crc & 1) ? (($crc >> 1) ^ 0x82f63b78) : ($crc >> 1);
+		}
+	}
+	return $crc;
+}
+sub tlv { my ($t, $p) = @_; return pack("vv", $t, length($p)) . $p; }
+
+open(my $fh, "+<:raw", $img) or die $!;
+
+# JSB: s_sequence=1, s_start=1 (+24); s_feature_incompat=0x20 (+40)
+seek($fh, $blk0 * 1024 + 24, 0) or die $!;
+print $fh pack("NN", 1, 1);
+seek($fh, $blk0 * 1024 + 40, 0) or die $!;
+print $fh pack("N", 0x20);
+
+my $raw13 = "\0" x 160;
+substr($raw13, 0, 2, pack("v", 040755));
+substr($raw13, 4, 4, pack("V", 1024));
+substr($raw13, 26, 2, pack("v", 2));
+substr($raw13, 32, 4, pack("V", 0x80000));
+substr($raw13, 40, 12, pack("vvvvV", 0xf30a, 0, 4, 0, 0));
+substr($raw13, 128, 2, pack("v", 32));
+
+seek($fh, $itb12 * 1024 + $off12, 0) or die $!;
+read($fh, my $raw12, 160);
+substr($raw12, 4, 4, pack("V", 1024));
+
+my $body = tlv(9, pack("VV", 0, 1))
+	. tlv(6, pack("V", 13) . $raw13)
+	. tlv(3, pack("VV", 2, 13) . "d")
+	. tlv(4, pack("VV", 13, 12) . "f")
+	. tlv(5, pack("VV", 2, 12) . "f")
+	. tlv(1, pack("VVvvV", 12, 0, 1, 0, $blk))
+	. tlv(6, pack("V", 12) . $raw12);
+my $tail_hdr = pack("vvV", 8, 8, 1);
+my $crc = crc32c_raw(0, $body . $tail_hdr);
+my $fc = $body . $tail_hdr . pack("V", $crc);
+$fc .= "\0" x (1024 - length($fc));
+
+seek($fh, $fc0 * 1024, 0) or die $!;
+print $fh $fc;
+close($fh);
+' "$TMPFILE" "$imap12" "$free" "$blk0" "$fc0"
+$DEBUGFS -w -R "feature needs_recovery" "$TMPFILE" >/dev/null 2>&1
+
+AFTER_CMD='$DEBUGFS -R "ls /d" $TMPFILE > $test_name.0.log 2>/dev/null'
+PASS_ZERO="true"
+
+. $cmd_dir/run_e2fsck
+
+unset imap12 free blk0 fc0
-- 
2.39.5 (Apple Git-154)

