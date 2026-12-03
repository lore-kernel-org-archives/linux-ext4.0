Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289299;
	b=dw7gDaCTd+MbhkRL7SBc3IMDm4nSsS+rM44jUi+MuNskLMSBeF8jKhXKah5binNEG4lR
	 SoNf3I7fH3NbUatqKR7xpOQoTV82ScgpfEoFskOBHfE81ULJO8F5KsoHFTs06w5H3Zkjh
	 xJnQUCTk5THANucQfEfYhhzlMcHqPW1/GwUcmHCJTnRo/IUOXzs2yTKw7sIPNOcuqWKkj
	 PLXI/YceJMiVMQOIPRHzmZWVn4A3haA73MF7aDHfmCch3R4ZR4hA9DCvuPdeK9KjvmmYi
	 NMDFLlggqmgwt6w3xsD2jF6hFocS6erR8IEjWfekbLAcb8DlQSngRrOvAxrGaxTWMuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zJTtf7f3oT9L8aJOH8eJIdIU3NQ4LxKj3oqYUgbo0pU=;
	b=szriIRukMICfsi/auY52xTOcza416DcnHNFwtLwpwChW+b1S1OKUqjCIpQ2LIDlDlT3V
	 XCfIXEC69sEJvK/Xx7PY3Xndufcc4C3oMJrkbqzB6he1/xbmf95kHR9OBUDB9CqzyGFkR
	 j5RG8VKdnrYC5Kp9J+k/pH9W4ZiJFFvnaWZGca3WYklIf8AWisH6EFbYDbQXoI7lT81DF
	 bZj21dKGrowYX906ym3JJvqZVkfGZfFTrvFZzZuDCvwy2dtV3s5afzXYPNbnE1eG0jprp
	 IuwKmkIN3nYIsQXhfVDS1KkG7VEJ45IjV9qb04ClmL70wkqfVRY6v85jxan5nBYYPYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxVms1ju;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4F8606A33C
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 09:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4F8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cxVms1ju
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cddc597d062so8349707a12.3
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 01:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796289298; x=1796894098; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zJTtf7f3oT9L8aJOH8eJIdIU3NQ4LxKj3oqYUgbo0pU=;
        b=cxVms1juFhGfZrqXTmHGRBnwYOqr3YNboYfBAZuYOWxqi9iuKFLpEFIaCo7RV7DTkB
         74CgNRlgy8mM42vsdXy1gHvStsV9jX2W+VPd3ocl76z9KE9sQAJBLd0yPEDqVzDeQG9f
         KO5131IJ54CZdA/zg06f5d2V8ACXxS6V19bS/cA8fpgxSb6e49DMyWkWPvbqOQdL5bcd
         jAaykMyjkylg2tICcA+ThXOdZecuhgLSyowvXeC3dEb8ISeYQ6uUdrWY9K9DYDh+D/C1
         4ZfcExw0KVlYS7PL5fkjQirWyBiMKTsXnAPPIWCdFqnnRZPu1+iMySHxNMEUyqYSXiGm
         vw6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289298; x=1796894098;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zJTtf7f3oT9L8aJOH8eJIdIU3NQ4LxKj3oqYUgbo0pU=;
        b=YFk+d3AolAH4SYD9xWmYlIc7gkABCjbkaWzExNWzTKjVRrTQMk3FaEK5hG1K5Jcy7Q
         asvSitHdJLbjNM0l/XWzYqkljyDUW0z40/K/9zt+k5J24xh5kdMNKq8g68RH2WQl0mYH
         pZjIw2xAfs48R3/FJbI/TEpSE+lheWwJEEEGzRnctQ7Qb+UNNvYeErngUWQTaPS1BOQD
         82MpYvufUDtN8I6FCuUHE1pmsgfoaCXnA6rJuOv//SuQyJ50y6aS/5hd+YS4JR3nt5Xm
         BjI0/Pes1seneucvBNVWwXN1KjjTHx4f20KVppBUb54yualtusmKT0NdrdirHdyB29cT
         qS9w==
X-Forwarded-Encrypted: i=1; AL+hErFu9eNUBDpegWOzrXnf5t63VRYzrwS5G5rm/4y/hvxtJh0DHqFrteREjgsKW+r+kAX3NN5sFP1VUOAF@vger.kernel.org
X-Gm-Message-State: APuU4Z9kd/Gno2HnC5g5HGW+hI2VOu3oz4mhGgzJfB8jwGVJ1JxM/E+e
	OZRr3Mm/7bpjTVc8fxz6uB75AeKKffOtez1nmq/seUj6hbzmj9kNURiYxXLYsg==
X-Gm-Gg: AZFdTZd/bX6TGGXtbuhARovG1UgfJz0YOXqP+YIhuFW+RY3t8OqsMuqyug9z8JAPBOp
	JXV3ZJsTpq7MLkInRlnHIiITcfaaABgpsAb5M49ZF7W90HZLz4x/+OUF7f2emSVftakj4x4lks5
	YE8rosvE2O0GhabCfa1sbpaggbRSr/YICiZLYOZF+sLPGU9+sr12aCnXcTgGOiWMRnajbz/Ye6w
	N2BJiOUjmoP6fFHFbGMPRyqR6sJiZk8UG112XOZrLzsw5rOvmOYl1kkj6ZRI5DlpEfg6dSTrhdU
	tfRenwf5rIRm60SeAaERNs0Dr1icZGotZKiEIrFNyTyy9DMabIBytXugi7zUgqfhjsLAbgWGptv
	v7+UqkxT3ElU62XZWO4SkZ6L3c1GVuRF5aPnblEX9PXepO3MV2p8NKUJL+WOlOdeue4vjhqC9C3
	z+Tv+cdF02ZbBoX3v3jvmNgq5VrDYumOLq4qYAYli0b+wSL0q8S8c1SDN5dgpsUtYYg62VvYNqy
	8Uwn9w83WAgmdYi1t0raF9mnnYCLWh74/7kSy9bNw9vEq4ATkTI5xAEd6hFWLMuMGc0xAZ6ZP63
	YPPTDE9noZGTIEBfMYTU6VIzAYX70vPXmv9IvNqnJJCYJqQU3Ey2cfoNz/Kg
X-Received: by 2002:a05:6a20:a124:b0:3f9:ceaa:90e with SMTP id adf61e73a8af0-4014ca44dcfmr52347412637.23.1796289298111;
        Thu, 03 Dec 2026 01:14:58 -0800 (PST)
Received: from localhost.localdomain ([64.118.140.61])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cdebb45c972sm14827452a12.20.2026.12.03.01.14.55
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 01:14:57 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Zorro Lang <zlang@kernel.org>
Cc: Ding Feng <dingf3ng@gmail.com>,
	fstests@vger.kernel.org,
	linux-ext4@vger.kernel.org
Subject: [PATCH] generic: punch a hole past EOF over preallocated blocks
Date: Thu,  3 Dec 2026 17:14:52 +0800
Message-ID: <20261203091452.74081-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Blocks that fallocate(FALLOC_FL_KEEP_SIZE) allocates past EOF should be
freed by a later FALLOC_FL_PUNCH_HOLE over them; fallocate(2) says whole
blocks in the range are removed. XFS and tmpfs do so. ext4 returns
early for a hole that starts at or past i_size and leaves them allocated.

Write 4k, preallocate 1M with KEEP_SIZE, punch [4k, 1M), and check that at
most the block holding EOF stays allocated, and that the size and the data
below EOF are unchanged.

On v7.4-rc5 this fails on ext4 (1048576 bytes stay allocated) and passes on
XFS. It passes on ext4 with "ext4: punch hole beyond i_size", sent to
linux-ext4.

Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
 tests/generic/810     | 37 ++++++++++++++++++++++++++++++
 tests/generic/810.out |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100755 tests/generic/810
 create mode 100644 tests/generic/810.out

diff --git a/tests/generic/810 b/tests/generic/810
new file mode 100755
--- /dev/null
+++ b/tests/generic/810
@@ -0,0 +1,37 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Ding Feng.  All Rights Reserved.
+#
+# FS QA Test No. 810
+#
+# Punch a hole past EOF over blocks preallocated with FALLOC_FL_KEEP_SIZE
+# and check that the blocks are freed while the size and the data below
+# EOF stay unchanged.
+#
+. ./common/preamble
+_begin_fstest auto quick punch prealloc
+
+_require_test
+_require_xfs_io_command "falloc" "-k"
+_require_xfs_io_command "fpunch"
+
+file=$TEST_DIR/$seq.file
+rm -f $file
+
+$XFS_IO_PROG -f -c "pwrite -S 0x61 0 4k" -c "falloc -k 0 1m" -c fsync \
+	$file >> $seqres.full
+before=$(md5sum < $file)
+
+$XFS_IO_PROG -c "fpunch 4k 1020k" -c fsync $file >> $seqres.full
+
+bs=$(_get_file_block_size $TEST_DIR)
+limit=$(( (4096 + bs - 1) / bs * bs ))
+allocated=$(( $(stat -c %b $file) * 512 ))
+[ $allocated -le $limit ] || \
+	echo "$allocated bytes allocated after punching past EOF, expected at most $limit"
+[ $(stat -c %s $file) -eq 4096 ] || echo "size changed to $(stat -c %s $file)"
+[ "$(md5sum < $file)" = "$before" ] || echo "data below EOF changed"
+
+echo "Silence is golden"
+status=0
+exit
diff --git a/tests/generic/810.out b/tests/generic/810.out
new file mode 100644
--- /dev/null
+++ b/tests/generic/810.out
@@ -0,0 +1,2 @@
+QA output created by 810
+Silence is golden
