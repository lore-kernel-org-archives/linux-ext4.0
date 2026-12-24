Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798072277;
	b=JpongIybWbsdMUi6KDeS1vPyXfszYTu04wLOP0e4E5dIzsCGAVig8prXdW+rxQ4BrRbE
	 t5/waLtPQ2O2y5Yo3cIhC4B5F+HaC5BMcSoPMahwrSs055ZhaKm3ytbEkKiptOe15UU02
	 QN7fAqSKiFYj+Nds5RhNdKJ91088Acbm/yN0GfsFcJmDhJHxAm87f8T8LV3Usr3IT4vQ4
	 K3W9YD4d25P1oHxdRwRuAeGsc/Y49hiicduiNJfujjy/Jq6EBj0DlM/OoJEnsGE9NnFMX
	 pnYi5zL8qHb87esbWmQj2zkgQharhyelSpx5WOwL6LuPrGYOvbzU1IsqhltQGe6TNaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798072277;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UDHJNLu2hg7T3I7+Brc3T2k1IO+bC76EGC5cqxow+l0=;
	b=SUrxCvvy8vMYOXilHSmvbUwIgeG9Bl7N2ojkgooGt/DBvNwxNAKDvWGs/qZ6LHpGzfV4
	 5T0ne0Jt76ZC7mpX5NTvGcTPNnxLBswnu0c/axUUdDHQVMOA29+JPtnfEi/Evb3d2ZEUt
	 Zo37Mn4yY0Oono/gwpKy5HkdgBTqQb/5s8Fy1c+Na7kTMVWAkj3lfE7HjfoPIWhMnybs5
	 dhHpyjtACNwaoHa9oWobDPlRsFGJl6/h9OAI1bh+rJ6nEyzrc9yMBrNmRKoXyoMfKGPNt
	 hxG8JMLPPFY//YjvSLT05WABZ7qFzZm9c5xAVSdyubTiGsSMxk9LNKxAZKrkShmnRXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Wg8EKgIO;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90110606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 00:31:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90110606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Wg8EKgIO
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798072270; x=1798331470;
	bh=UDHJNLu2hg7T3I7+Brc3T2k1IO+bC76EGC5cqxow+l0=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=Wg8EKgIObsZhnAzYJNpJrIZRppzT413QJSN/KCR9g3huYONmMOTUHH6iNGQcrKIpX
	 s8gHTBksXiuHiiDqaaQs8VpucwR5jYv0PlTRrMmJjk/BKU35TJ38+i9xNug4LOLbi0
	 zmf1UAo2rec4oqLO9fGo4m977fCYTWxqkLCwsamHP7XkYuaRWSaD3B7/ZuZa0LIww4
	 CElfOxREYUD2mTvBtdvKGksXBsF6httX8HhpQ5h/bBLW3Qz7bByCraWScqJIlp2Wli
	 ZVApWWNZK/bzYk6FTNa4XHw715/vk3WE0q0eYpvUTgcKf1Yzygi9t28xSADGePXgLs
	 MBG8NMgM35kYQ==
X-Pm-Submission-Id: 4jvqXs27Zsz1DDrb
From: Miroslav Cimerman <mc@raidlab.org>
To: Theodore Ts'o <tytso@mit.edu>
Cc: linux-ext4@vger.kernel.org
Subject: [PATCH] e2fsck: correct the end of the journal recovery scan range
Date: Thu, 24 Dec 2026 00:31:04 +0000
Message-ID: <20261224003104.4032892-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

This synchronizes e2fsprogs with kernel commit 2dfba3bb40ad ("jbd2:
correct the end of the journal recovery scan range").

With fast_commit, e2fsck wraps at the end of the fast commit area
instead of the end of the normal journal area. If the journal has
wrapped, it misses all transactions after that point. Fsynced files can
be lost, even though e2fsck -p reports the file system as clean.

Add a test with two transactions, where the second one wraps. Without
the fix, e2fsck replays only the first one.

Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Hit by FuzzyRAID, my fault injection tester for RAID.

I used an llm to help write the tests.

 e2fsck/recovery.c          | 12 ++-----
 tests/j_fc_log_wrap/expect | 10 ++++++
 tests/j_fc_log_wrap/name   |  1 +
 tests/j_fc_log_wrap/script | 71 ++++++++++++++++++++++++++++++++++++++
 4 files changed, 85 insertions(+), 9 deletions(-)
 create mode 100644 tests/j_fc_log_wrap/expect
 create mode 100644 tests/j_fc_log_wrap/name
 create mode 100644 tests/j_fc_log_wrap/script

diff --git a/e2fsck/recovery.c b/e2fsck/recovery.c
index 3c5dd010..75942b46 100644
--- a/e2fsck/recovery.c
+++ b/e2fsck/recovery.c
@@ -224,12 +224,8 @@ static int count_tags(journal_t *journal, struct buffer_head *bh)
 /* Make sure we wrap around the log correctly! */
 #define wrap(journal, var)						\
 do {									\
-	unsigned long _wrap_last =					\
-		jbd2_has_feature_fast_commit(journal) ?			\
-			(journal)->j_fc_last : (journal)->j_last;	\
-									\
-	if (var >= _wrap_last)						\
-		var -= (_wrap_last - (journal)->j_first);		\
+	if (var >= (journal)->j_last)					\
+		var -= ((journal)->j_last - (journal)->j_first);	\
 } while (0)
 
 static int fc_do_one_pass(journal_t *journal,
@@ -512,9 +508,7 @@ static int do_one_pass(journal_t *journal,
 				break;
 
 		jbd_debug(2, "Scanning for sequence ID %u at %lu/%lu\n",
-			  next_commit_ID, next_log_block,
-			  jbd2_has_feature_fast_commit(journal) ?
-			  journal->j_fc_last : journal->j_last);
+			  next_commit_ID, next_log_block, journal->j_last);
 
 		/* Skip over each chunk of the transaction looking
 		 * either the next descriptor block or the final commit
diff --git a/tests/j_fc_log_wrap/expect b/tests/j_fc_log_wrap/expect
new file mode 100644
index 00000000..81fcf8eb
--- /dev/null
+++ b/tests/j_fc_log_wrap/expect
@@ -0,0 +1,10 @@
+test_filesys: recovering journal
+Pass 1: Checking inodes, blocks, and sizes
+Pass 2: Checking directory structure
+Pass 3: Checking directory connectivity
+Pass 4: Checking reference counts
+Pass 5: Checking group summary information
+test_filesys: 13/320 files (7.7% non-contiguous), 1150/2560 blocks
+Exit status is 0
+file1: new
+file2: new
diff --git a/tests/j_fc_log_wrap/name b/tests/j_fc_log_wrap/name
new file mode 100644
index 00000000..9f4411d2
--- /dev/null
+++ b/tests/j_fc_log_wrap/name
@@ -0,0 +1 @@
+fast commit journal whose log wraps
diff --git a/tests/j_fc_log_wrap/script b/tests/j_fc_log_wrap/script
new file mode 100644
index 00000000..29c3cd68
--- /dev/null
+++ b/tests/j_fc_log_wrap/script
@@ -0,0 +1,71 @@
+if ! test -x $DEBUGFS_EXE; then
+	echo "$test_name: $test_description: skipped (no debugfs)"
+	return 0
+fi
+
+OUT=$test_name.log
+EXP=$test_dir/expect
+
+# jwrite BLOCK OFFSET WORD...: write big-endian words into a journal block
+jwrite()
+{
+	jblk=$($DEBUGFS -R "bmap <8> $1" $TMPFILE 2> /dev/null)
+	jpos=$((jblk * 1024 + $2))
+	shift 2
+	printf "$(for word; do
+		printf '\\%03o\\%03o\\%03o\\%03o' $((word >> 24 & 255)) \
+			$((word >> 16 & 255)) $((word >> 8 & 255)) \
+			$((word & 255))
+	done)" | dd of=$TMPFILE bs=1 seek=$jpos conv=notrunc 2> /dev/null
+}
+
+# transaction TID FILE DESCRIPTOR DATA COMMIT: a transaction in these three
+# journal blocks that changes the contents of FILE to "new"
+transaction()
+{
+	fblk=$($DEBUGFS -R "bmap $2 0" $TMPFILE 2> /dev/null)
+	jwrite $3 0 0xc03b3998 1 $1 $fblk 0xa
+	jwrite $4 0 0x6e65770a
+	jwrite $5 0 0xc03b3998 2 $1
+}
+
+$MKE2FS -q -F -o Linux -t ext4 -b 1024 -O fast_commit,^metadata_csum \
+	-E lazy_itable_init=0,lazy_journal_init=0 $TMPFILE 2560 > $OUT.new 2>&1
+echo old > $TMPFILE.old
+$DEBUGFS -w $TMPFILE << EOF > /dev/null 2>&1
+write $TMPFILE.old file1
+write $TMPFILE.old file2
+feature needs_recovery
+EOF
+
+# The log ends where the fast commit area begins, and goes on at block 1.
+total=$($DUMPE2FS -h $TMPFILE 2>&1 | sed -n 's/^Total journal blocks: *//p')
+fc=$($DUMPE2FS -h $TMPFILE 2>&1 | sed -n 's/^Fast commit length: *//p')
+last=$((total - fc))
+
+jwrite 0 24 1 $((last - 4))	# s_sequence, s_start
+jwrite 0 40 0x20		# JBD2_FEATURE_INCOMPAT_FAST_COMMIT
+transaction 1 file1 $((last - 4)) $((last - 3)) $((last - 2))
+transaction 2 file2 $((last - 1)) 1 2
+
+$FSCK -fy -N test_filesys $TMPFILE >> $OUT.new 2>&1
+echo Exit status is $? >> $OUT.new
+for i in file1 file2; do
+	echo "$i: $($DEBUGFS -R "cat $i" $TMPFILE 2> /dev/null)" >> $OUT.new
+done
+
+sed -f $cmd_dir/filter.sed $OUT.new > $OUT
+rm -f $OUT.new $TMPFILE.old
+
+cmp -s $OUT $EXP
+status=$?
+
+if [ "$status" = 0 ] ; then
+	echo "$test_name: $test_description: ok"
+	touch $test_name.ok
+else
+	echo "$test_name: $test_description: failed"
+	diff $DIFF_OPTS $EXP $OUT > $test_name.failed
+fi
+
+unset OUT EXP jblk jpos fblk total fc last status

base-commit: f3c16ef21a2e8ef762e995033e53f60225f503c4
-- 
2.53.0

