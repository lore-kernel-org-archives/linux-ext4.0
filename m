Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798195164;
	b=ejYVnMnl3v5qCaeEhXc5xza1cRTz/s+Oa2NTihvcm+JNpsVGb7BazrNMGsU76gyuOucC
	 UzNAByIp2lHOWpuYXjjzBVVU/L8XH1rn9dkPvoqUS76wV/aL2ppXaZZS7kM4lcxBFg4AQ
	 E2PnmhLvTxXHmvA3jF51zPMrlaTvYEB1nFH9MzDHO6waRzddGQZDgn7L+zS7ehCxlayjK
	 4w9Ak8WEOqyyyHSzgGnCpAshDAiRTHKMfxuE/F1Z79FJvkONtslPQZKPLxTorshHdpWZn
	 4CfudSZ3O/sC1Mu/OUCjL3Ztr0uXWWH5fg0gQ2isWQAzVUlNCfU2+3KvKpyH7itqivw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798195164;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=vxA3XkZoT1TvMKRoqGwV1N9ySJ2uIGazvWcRXdKb868=;
	b=ZfPWDO0sLgYk4l0ubftp+PEF2PRgCHskdq9fvdqdrfJ0AKO0aFSnvkh9qx58+6tsFgy6
	 NTVTgM2VSIRZQqBltHv60HgyZ75PtqY1oZe0td/1Njte87F8aky2cVfjPizh+3H2VyG6C
	 PisGP4lNVFX/LFohQTtQEXo3eUGLku2l7VnMB+00BZ+o4YSfsDgu/8gJ0o6zT9mvytH8c
	 yS6Oq8wfurF2bAz7c1HcSy2YfdMMDAGypEnUKZq6upYqAwtTpf4vOk9OLaSWp7sBr+6bv
	 /QedsDfaj9zpQY1H488qrb1JX7lZ+7xCLEWp8VnKejdSPeT/zRYXgRVbIjvY3zSaaBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="do/UuXCx";
	arc=none smtp.remote-ip=220.197.31.3
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04F4606A31A;
	Fri, 25 Dec 2026 10:39:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B04F4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=do/UuXCx
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=vx
	A3XkZoT1TvMKRoqGwV1N9ySJ2uIGazvWcRXdKb868=; b=do/UuXCxn7IvMU4Tud
	SkSrzu6VuPxzJWsD0IGxTPA/9pXbGvKSkGYwvL12Q8+6ALRRsg1dwXvkyDv0y4GB
	66VkSbD2iTp/Cg8l/6hsCr2/+W5RpJdE698lVVJ7ug8WvWlWmKho5Rv/0Ra/6HBN
	8zU9tkIDV4kDGyXFLp7lYreh8=
Received: from shaos.localdomain (unknown [])
	by gzsmtp3 (Coremail) with SMTP id PigvCgA3NTzORy5r+vspOA--.4657S2;
	Fri, 25 Dec 2026 18:39:10 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: fstests@vger.kernel.org
Cc: ebiggers@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: [PATCH v3] generic/574: test mixed sparse-hole fs-verity reads
Date: Fri, 25 Dec 2026 10:39:10 +0000
Message-Id: <20261225103910.2552752-1-shawnq1@163.com>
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
X-CM-TRANSID:PigvCgA3NTzORy5r+vspOA--.4657S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxGrWfWFyDtw13Kr1UAFy7ZFb_yoW5Zrykpa
	4v9r10krn7G3W2qay7CF18Xrs8Gw4DCF1jqryDX343AryDJFnrC34kKryrWayjgwn3XF4S
	vF4kKrWxKr1vy3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UM89_UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Q5reWsuR85SPgAA3N

Add mixed sparse-hole layouts to generic/574. A leading data block followed
by a hole tests ext4's mapped-prefix path, and a later data block exercises
the generic fallback for an interior hole.

Corrupt the Merkle leaf hash for the hole and require reading that block to
fail with EIO. Use the digest length and supported fs-verity block size to
locate the hash.
Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v3:
- Write directly to the verity file instead of creating and copying an
  unused original file.
- Strip the algorithm prefix from fsverity's digest output before deriving
  the hash size, corrupt five bytes, and update generic/574.out.

Tested: xfstests generic/574 passed all 1 tests on ext4 in x86_64 QEMU
with the v4 kernel patch diffs applied.
diff --git a/tests/generic/574 b/tests/generic/574
index ebe081e..093293b 100755
--- a/tests/generic/574
+++ b/tests/generic/574
@@ -191,6 +191,47 @@ test_block_size()
 	corruption_test $block_size 200000 100 10 true true
 }
 
+mixed_sparse_hole_test()
+{
+	local fs_block_size=$(_get_block_size "$SCRATCH_MNT")
+	local verity_block_size=$FSV_BLOCK_SIZE
+	local file_len=$((fs_block_size * 4))
+	local hole_block=1
+	local hash_size
+	local hash_offset
+	local digest
+	local layout
+
+	for layout in tail interior; do
+		rm -rf "${SCRATCH_MNT:?}"/*
+		echo "Testing $layout hole verification" >> "$seqres.full"
+		truncate -s "$file_len" "$fsv_file"
+		dd if=/dev/zero of="$fsv_file" bs=$fs_block_size count=1 \
+			seek=0 conv=notrunc status=none
+		if [[ $layout == interior ]]; then
+			dd if=/dev/zero of="$fsv_file" bs=$fs_block_size count=1 \
+				seek=2 conv=notrunc status=none
+		fi
+		_fsv_enable "$fsv_file" --block-size=$verity_block_size
+		digest=$(_fsv_digest "$fsv_file" --block-size=$verity_block_size)
+		digest=${digest#*:}
+		hash_size=$((${#digest} / 2))
+		hash_offset=$((hole_block * fs_block_size / verity_block_size *
+			    hash_size))
+
+		# Four data blocks fit in one Merkle block; corrupt block 1's hash.
+		printf XXXXX | _fsv_scratch_corrupt_merkle_tree "$fsv_file" \
+			$hash_offset
+		if dd if="$fsv_file" bs=$fs_block_size skip=$hole_block count=1 \
+			status=none of=/dev/null 2>$tmp.err; then
+			echo "Unexpectedly read corrupted $layout hole"
+		elif ! grep -q 'Input/output error' "$tmp.err"; then
+			echo "Wrong error reading corrupted $layout hole:"
+			cat "$tmp.err"
+		fi
+	done
+}
+
 # Always test FSV_BLOCK_SIZE.  Also test some other block sizes if they happen
 # to be supported.
 _fsv_scratch_begin_subtest "Testing block_size=FSV_BLOCK_SIZE"
@@ -207,6 +248,9 @@ for block_size in 1024 4096 16384 65536; do
 	test_block_size $block_size
 done
 
+_fsv_scratch_begin_subtest "Testing mixed sparse-hole reads"
+mixed_sparse_hole_test
+
 # success, all done
 status=0
 exit
diff --git a/tests/generic/574.out b/tests/generic/574.out
index 3ed57f1..d5f9fd8 100644
--- a/tests/generic/574.out
+++ b/tests/generic/574.out
@@ -9,3 +9,5 @@ QA output created by 574
 # Testing block_size=16384 if supported
 
 # Testing block_size=65536 if supported
+
+# Testing mixed sparse-hole reads

