Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796162785;
	b=A7+/Jomwo+2gVo6xZtIeom/c/E7c9uaFBn2tXQxk32Wxh/rSeRtLuAfpJIucuNc1y0nc
	 he9rHcBRFSUlZxrgK4eXYSM4PtUyfIcIbRQzJZQsJQ/d32/zOeFtv8oz28qcalcUNs50Q
	 28ITwH3Odpj72Ax9FPsCABUkXWJfTilxDp81WD4svFzyHCez8qK2b7djmApD2kavtsLJL
	 31N9TEwmrICtyF6yP+3tl2UOWJKDgZ1E6g1LkQPW+k8DTqpzN0op/4Yf4JWRyFheoovPM
	 W0MmpSu8Ec9qtpxNk0uHdvKqxsz2d5juYkw0sACbD++6tB1WYyyysQkBYfbEoHucqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796162785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uDlXWbKei0gtsQalJR/8Z2CFNsNQs92GnJ2KX7L6bhw=;
	b=kqNZa8a7Iu7OWcO0Z19J+MRIiIj/s0WMsIt63z6C0XCsWYn/34Rc7GRkaNyXmWJ0izKi
	 Yhf4Y4mp/DPgfUHWnhp27YlphWieeNpyTcmXxZ7LdSpbcn6QD7CG/l2BmjQ5GQXm/sHDm
	 /315zZBZkosXaiQFjhc6CMBna452lkiPqwvF1DA7g80LhZEU8NRBwnDqtZh7qsEzlUscI
	 +5rQRD4qeBcIUXGM/RJ+MIWnSyIsy2TF0Mo3wOSUH1ipSHNBN3CS7DSFPDNyIXDdmW68+
	 YaHHdOUeGwWU/PgpJ/VGdmPIAyPO0WBsV25pTWmoIna978zLQPiKao06VyPy6xAj8ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSwP0ohQ;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B41606A31A
	for <linux-ext4@vger.kernel.org>; Tue,  1 Dec 2026 22:06:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90B41606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jSwP0ohQ
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-84a248254f4so7173503a34.0
        for <linux-ext4@vger.kernel.org>; Tue, 01 Dec 2026 14:06:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796162783; x=1796767583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uDlXWbKei0gtsQalJR/8Z2CFNsNQs92GnJ2KX7L6bhw=;
        b=jSwP0ohQHRIPmjhNhi+g9MWoVuKqAts90gU+25m4qoHeLAbi4ksLKEnnUwhXHrVBuC
         RjHefEnG/3KA4Vu81je4/h5DkYGYpoguDigshJ8gTddUbSjveqOBwJpmgAKsE7lhFjhu
         jLRQ9ssdMtJXjmYpIlFZ3uTYXJJd8VtkPxYYrweuD37W5r30n2ymxVOpwDVgidnhc88h
         FHmKN0Bnbz4HkqlqtLeE2l1AhKPzqfv0INhaoPlQj0LmfFiI85mXzwzI8JTHwFpxQYFp
         F0/U1+vrQTDoREVacqdEuQG8a5CBB/l70Mqxx6hZOH7JYR5HG4HJMOg/XtnPBxu2YP3K
         pydg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796162783; x=1796767583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uDlXWbKei0gtsQalJR/8Z2CFNsNQs92GnJ2KX7L6bhw=;
        b=YtvYHnjTXhqzpVElMDpzbSc9k1GX3edtCR+DSGH3jBD0qoQgu349ARL4ckE38T6kn1
         b3d8ehXZBl4qszCHRIMVerQB8HI9L3CCumXWt6aIk6zoEILU61QZWQD+PtQu3PYloVjy
         KCR8OYinBPa13Xw77AcxrhfP/d5wunthBXlGw8fb41xFwMXtstdoIFW8LbIFw+YdSVV1
         eGqmK6IogA+8EZI7CmmoOyis6dz+mhW3a9eV60WwExN6K1XlwMOKjj7kkM4NgmQuZb0z
         sEJupXdv++sqMnX6tHkM8T7B4hUyEoHDIja81Zv9BAfI9U1hfa+pPn9ifvzzjkj+urhh
         7ahA==
X-Gm-Message-State: APuU4Z/yNqP7Vkh9ClVANhLI2LXvaICdjdvfr82UlogpzcEQUQU7YcRe
	N8eSR3H+m2RYYEwlaraZ17qCECd/XzDIHrNC6HxE2UCwoT/atyHZPa1s
X-Gm-Gg: AZFdTZfIO/VpsCuFxhRATThh8xNV62Zrn8dpWOJ5GL/qCdVZO8Vjq8rUq93s0DlrrYU
	KWqVAP5Q9yrMJF16VALlQ5uEEvvZtqNM6KH2+fryFrkW1JAflWXDqr3aqTwDx8oZw4us4RvIuFQ
	dW6gaz9KKVBpvl+M7DYKxB9y1beMbLN026D8WRFLbqbv71sg1Im4nPVh8HiwVCYjHTeTGhe9bBI
	MJBdNbeemBWwZRFqWg9y2oPgU1WmIGXLLhk+iZYRxZJStmX1k9t5kBAOaxXJ2/rOrEKpogWxaxC
	uagA5iG18Uo1SQgvZFctfl2iyiwdDPmtrrmfLrPVd7uWiUVqBToPSPisrN5BNm+t2YgY7vQVHrJ
	lgMmSpPpWDJssCeFoOaWeN/KUtJOHOVRsNjkBnoEHMatOWru1W4z7+f0ml5a9uN6p3rgGcFNQ4g
	B0+T3w4IqV0ooXHYvmxrb79JKdOMfsAANWsFOqTA5AAFMPjUkvCEenHbq9SnWF8tFaHkTXWEZIy
	zw5VlR+VQQDTOpFhiU9PFLfCZPFZZlrNdJoFIIXNsYW6wXD6n+FeNFJBNi5v+XEV5cpDdyzGjIv
	JlOYZyEm9aN3z0Ph0DSWgbl9tc6WAS5mqmMhFEc7JvdlEg7ecw5bicIAijFR8gEuVceS/TR0lS7
	JmepfKhCugNk5Km1RajYyCob6BZ/S0YXG5kfFnQs2ll2I1WQ=
X-Received: by 2002:a05:6830:719f:b0:862:c685:84bf with SMTP id 46e09a7af769-863152f7117mr37495519a34.4.1796162783417;
        Tue, 01 Dec 2026 14:06:23 -0800 (PST)
Received: from Wes-PC.localdomain (108-212-132-20.lightspeed.irvnca.sbcglobal.net. [108.212.132.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863169105b7sm28834320a34.22.2026.12.01.14.06.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:06:23 -0800 (PST)
From: Wesley Atwell <atwellwea@gmail.com>
To: tytso@mit.edu
Cc: linux-ext4@vger.kernel.org,
	jack@suse.cz,
	atwellwea@gmail.com
Subject: [PATCH] e2fsck: stop fast-commit replay at the exclusive journal bound
Date: Tue,  1 Dec 2026 15:06:09 -0700
Message-ID: <e2fsck-fc-bound-v2-20261201-414191572e2149c08d271708fd34179b@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The fast-commit area ends at j_fc_last, an exclusive block limit, but
fc_do_one_pass() includes that block. When a valid log fills the area,
e2fsck reads beyond the journal after the final TAIL, reports journal
corruption, and leaves acknowledged file data unrecovered.

Stop scanning when the next block reaches j_fc_last. On the exact-base
15-Tail image, e2fsck reports corruption and leaves /boundary.bin at its
initial 4 KiB. With this change, e2fsck recovers all 65,536 bytes and a
read-only full-filesystem check passes.

Add a regression test with a valid TAIL in the final usable block. Check
its fixture writes so a setup failure cannot bypass the final-block scan.

This contribution was developed with AI assistance.

Fixes: 7ed2b5d0f5a3 ("e2fsck: port fc changes from kernel's recovery.c to e2fsck")
Signed-off-by: Wesley Atwell <atwellwea@gmail.com>
---
 e2fsck/recovery.c                  |   2 +-
 tests/j_fc_last_tail_replay/expect |   2 +
 tests/j_fc_last_tail_replay/name   |   1 +
 tests/j_fc_last_tail_replay/script | 178 +++++++++++++++++++++++++++++
 4 files changed, 182 insertions(+), 1 deletion(-)
 create mode 100644 tests/j_fc_last_tail_replay/expect
 create mode 100644 tests/j_fc_last_tail_replay/name
 create mode 100644 tests/j_fc_last_tail_replay/script

diff --git a/e2fsck/recovery.c b/e2fsck/recovery.c
index 3c5dd01..6e515c5 100644
--- a/e2fsck/recovery.c
+++ b/e2fsck/recovery.c
@@ -244,7 +244,7 @@ static int fc_do_one_pass(journal_t *journal,
 	if (!journal->j_fc_replay_callback)
 		return 0;
 
-	while (next_fc_block <= journal->j_fc_last) {
+	while (next_fc_block < journal->j_fc_last) {
 		jbd_debug(3, "Fast commit replay: next block %ld\n",
 			  next_fc_block);
 		err = jread(&bh, journal, next_fc_block);
diff --git a/tests/j_fc_last_tail_replay/expect b/tests/j_fc_last_tail_replay/expect
new file mode 100644
index 0000000..2927f5c
--- /dev/null
+++ b/tests/j_fc_last_tail_replay/expect
@@ -0,0 +1,2 @@
+final fast-commit block journal replay status: 0
+final fast-commit block full postcheck status: 0
diff --git a/tests/j_fc_last_tail_replay/name b/tests/j_fc_last_tail_replay/name
new file mode 100644
index 0000000..85b3d58
--- /dev/null
+++ b/tests/j_fc_last_tail_replay/name
@@ -0,0 +1 @@
+e2fsck replays a fast commit ending at the final FC block
diff --git a/tests/j_fc_last_tail_replay/script b/tests/j_fc_last_tail_replay/script
new file mode 100644
index 0000000..03d8aca
--- /dev/null
+++ b/tests/j_fc_last_tail_replay/script
@@ -0,0 +1,178 @@
+#!/bin/sh
+
+test_description="e2fsck reads the final fast-commit block"
+
+if ! test -x $DEBUGFS_EXE; then
+	echo "$test_name: $test_description: skipped (no debugfs)"
+	return 0
+fi
+
+SKIP_GUNZIP=true
+OUT=$test_name.log
+EXP=$test_dir/expect
+replay_out=$TMPFILE.replay
+check_out=$TMPFILE.check
+status=
+
+cleanup()
+{
+	rm -f "$replay_out" "$check_out" "$OUT.new"
+}
+
+fail()
+{
+	echo "$1" >> "$OUT.new"
+	if [ -s "$replay_out" ]; then
+		cat "$replay_out" >> "$OUT.new"
+	fi
+	sed -f $cmd_dir/filter.sed -e "s;$TMPFILE;test.img;" "$OUT.new" > "$OUT"
+	echo "$test_name: $test_description: failed"
+	diff $DIFF_OPTS "$EXP" "$OUT" > "$test_name.failed"
+	cleanup
+	return 1
+}
+
+: > "$OUT.new"
+$MKE2FS -q -F -o Linux -t ext4 -b 4096 \
+	-O fast_commit,^metadata_csum \
+	-J size=4,fast_commit_size=64 \
+	-E lazy_itable_init=0,lazy_journal_init=0 "$TMPFILE" 32768 \
+	>/dev/null 2>&1
+status=$?
+if [ "$status" -ne 0 ]; then
+	fail "mke2fs failed with $status"
+	return 1
+fi
+
+journal_blocks=$($DUMPE2FS -h "$TMPFILE" 2>/dev/null |
+	sed -n 's/^Total journal blocks:[[:space:]]*//p')
+fc_length=$($DUMPE2FS -h "$TMPFILE" 2>/dev/null |
+	sed -n 's/^Fast commit length:[[:space:]]*//p')
+if [ "$journal_blocks" != 1040 ] || [ "$fc_length" != 16 ]; then
+	fail "unexpected journal or fast-commit size"
+	return 1
+fi
+
+jsb=$($DEBUGFS -R "bmap <8> 0" "$TMPFILE" 2>/dev/null)
+fc_first=$($DEBUGFS -R "bmap <8> 1025" "$TMPFILE" 2>/dev/null)
+fc_last=$($DEBUGFS -R "bmap <8> 1039" "$TMPFILE" 2>/dev/null)
+if [ -z "$jsb" ] || [ -z "$fc_first" ] || [ -z "$fc_last" ]; then
+	fail "could not locate the final fast-commit block"
+	return 1
+fi
+
+# The 4 KiB journal has 15 usable FC blocks, ending at logical block 1039.
+logical=1025
+while [ "$logical" -le 1039 ]; do
+	pblk=$($DEBUGFS -R "bmap <8> $logical" "$TMPFILE" 2>/dev/null)
+	if [ -z "$pblk" ] || [ "$pblk" -eq 0 ]; then
+		fail "fast-commit block mapping is missing"
+		return 1
+	fi
+	$DD if=/dev/zero of="$TMPFILE" bs=4096 seek="$pblk" count=1 \
+		conv=notrunc >/dev/null 2>&1
+	status=$?
+	if [ "$status" -ne 0 ]; then
+		fail "could not clear a fast-commit block"
+		return 1
+	fi
+	logical=$((logical + 1))
+done
+
+# Initialize an empty transaction and enable fast-commit replay.
+printf '\000\000\000\001\000\000\000\001' |
+	$DD of="$TMPFILE" bs=1 seek=$((jsb * 4096 + 24)) conv=notrunc \
+	>/dev/null 2>&1
+status=$?
+if [ "$status" -ne 0 ]; then
+	fail "could not initialize journal sequence"
+	return 1
+fi
+printf '\000\000\000\040' |
+	$DD of="$TMPFILE" bs=1 seek=$((jsb * 4096 + 40)) conv=notrunc \
+	>/dev/null 2>&1
+status=$?
+if [ "$status" -ne 0 ]; then
+	fail "could not enable journal fast-commit replay"
+	return 1
+fi
+
+# Start with HEAD, then recognized PAD tags fill all blocks through the
+# final TAIL at offset 1039. The CRC covers every tag and the TAIL TID.
+printf '\011\000\010\000\000\000\000\000\001\000\000\000\007\000\360\017' |
+	$DD of="$TMPFILE" bs=1 seek=$((fc_first * 4096)) conv=notrunc \
+	>/dev/null 2>&1
+status=$?
+if [ "$status" -ne 0 ]; then
+	fail "could not write the fast-commit HEAD tag"
+	return 1
+fi
+logical=1026
+while [ "$logical" -lt 1039 ]; do
+	pblk=$($DEBUGFS -R "bmap <8> $logical" "$TMPFILE" 2>/dev/null)
+	printf '\007\000\374\017' |
+		$DD of="$TMPFILE" bs=1 seek=$((pblk * 4096)) conv=notrunc \
+		>/dev/null 2>&1
+	status=$?
+	if [ "$status" -ne 0 ]; then
+		fail "could not write an intermediate PAD tag"
+		return 1
+	fi
+	logical=$((logical + 1))
+done
+printf '\007\000\360\017' |
+	$DD of="$TMPFILE" bs=1 seek=$((fc_last * 4096)) conv=notrunc \
+	>/dev/null 2>&1
+status=$?
+if [ "$status" -ne 0 ]; then
+	fail "could not write the final PAD tag"
+	return 1
+fi
+printf '\010\000\010\000\001\000\000\000\235\026\013\323' |
+	$DD of="$TMPFILE" bs=1 seek=$((fc_last * 4096 + 4084)) conv=notrunc \
+	>/dev/null 2>&1
+status=$?
+if [ "$status" -ne 0 ]; then
+	fail "could not write the final TAIL tag"
+	return 1
+fi
+$DEBUGFS -w -R "feature needs_recovery" "$TMPFILE" >/dev/null 2>&1
+status=$?
+if [ "$status" -ne 0 ]; then
+	fail "could not mark the journal for recovery"
+	return 1
+fi
+
+$FSCK -y -E journal_only -N test_filesys "$TMPFILE" \
+	> "$replay_out" 2>&1
+status=$?
+echo "final fast-commit block journal replay status: $status" >> "$OUT.new"
+if [ "$status" -ne 0 ] ||
+   grep -q "JBD2: corrupted journal superblock" "$replay_out"; then
+	fail "e2fsck did not stop at the final fast-commit block"
+	return 1
+fi
+
+$FSCK -f -n -N test_filesys "$TMPFILE" > "$check_out" 2>&1
+status=$?
+echo "final fast-commit block full postcheck status: $status" >> "$OUT.new"
+if [ "$status" -ne 0 ]; then
+	cat "$check_out" >> "$OUT.new"
+	fail "final fast-commit replay left an inconsistent filesystem"
+	return 1
+fi
+
+sed -f $cmd_dir/filter.sed -e "s;$TMPFILE;test.img;" "$OUT.new" > "$OUT"
+cmp -s "$OUT" "$EXP"
+status=$?
+if [ "$status" = 0 ]; then
+	echo "$test_name: $test_description: ok"
+	touch $test_name.ok
+else
+	echo "$test_name: $test_description: failed"
+	diff $DIFF_OPTS "$EXP" "$OUT" > "$test_name.failed"
+fi
+
+cleanup
+unset OUT EXP replay_out check_out status jsb fc_first fc_last
+unset journal_blocks fc_length logical pblk SKIP_GUNZIP

base-commit: 76b5934a82daa43cd54125c7f31c66139c49bd3c
-- 
2.56.1

