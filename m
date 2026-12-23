Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009438;
	b=qd3rM8yaf94tqMzOOrzXhGilrLbowEUKrvBXccdPhPqYv85VloPCVpAbo1uVpQdcuhKH
	 mYoNniFLYlTQOkIWalZq8Mz9ci9FCSt5VBug+8tIrVQakwnD57FRqHKDqteQpFfLsxCkL
	 8amxiLraVS9wJunrEAITFd85Jw8rnR4dre6GCcsCvmhdea6OI9McZWWIfWiUP16KLKttc
	 LP+BnGdUuBjQN3Wvf1zLy49OG03sCF7DFvyn+xFR5EeGZl+ypbV/EWdzpmv/cjeZ+RABa
	 6brxIdAzBajtyiW+xgOJQYFrbX6vC+9zsug+Cvvzxwu+VbqrMxrgGoR/PIMygJgMtLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009438;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=LI4eIoKd9aWbKx3zgIs5FJaE9RHxy91QCUAw8sOcnVE=;
	b=XQ3FzK4lvoxpjR58gESOJf1z0UaSaADoWux40nFhHBxBCbSaeXIEh+1JGyfQHxWc/WZo
	 FcLAxXUo0T7LM44o9Kh2oUT3mAmYzFkcJ8GzsuPJYtxpZPnqIoICD11orVz1zEcMCkQod
	 LTH4e7oicFO9kBCuQJNAiAo4VPe8DqLilJOGINCpIICAMIPN84E32WudQ4OgYVpdXTBtr
	 I8bDET4KyzIOSSHxXta+d5pavfN/GeoEwM3ufm4d0RREOtRMESL9CAsNgrMOg8KuswIMJ
	 jVtKV1fRsiz6yIkfEQMIZDU73Ab+bNcZEGylQnEdgAussRVYVePyWjNZ9QrKu1UcICw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IsOxbXGh;
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1FFA606A336;
	Wed, 23 Dec 2026 07:03:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1FFA606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=IsOxbXGh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=LI
	4eIoKd9aWbKx3zgIs5FJaE9RHxy91QCUAw8sOcnVE=; b=IsOxbXGhsio8T5vuk7
	3wZeW5apYnzWaJ20R9UdqtNOJTLvRxRNTefUgk/8S3d/rMf7Du9uEwVfrafQkLNa
	5RdfWt9BraN/nHKYx/dgSBD3TRavRce7ruha4rvZ5jQNU1Ov6YQQc8l8T4B+IayS
	aqE1OCGeBEyua6z3KPnB6CwaI=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g0-3 (Coremail) with SMTP id _____wD3fz5PcitrzYHnQw--.4125S2;
	Wed, 23 Dec 2026 15:03:43 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: fstests@vger.kernel.org
Cc: ebiggers@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: [PATCH v2] generic/574: test mixed sparse-hole fs-verity reads
Date: Wed, 23 Dec 2026 07:03:43 +0000
Message-Id: <20261223070343.728073-1-shawnq1@163.com>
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
X-CM-TRANSID:_____wD3fz5PcitrzYHnQw--.4125S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxXFW3WF1UZw4xJF15XF4UXFb_yoW5Cr4Upa
	s2kr1Fkrn7G3W2qay3Cr18Xrn8Gw4kWF1jvr97Z343ArykJrZ7Gw1kKry5WFWjgwsrZrsa
	vF4kKFWxKr18ArJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jjuWLUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8Q9VY2srck-kBgAA3X

Extend generic/574 with mixed sparse-hole layouts. Read a hole between
mapped filesystem blocks and a tail hole after a mapped prefix, and corrupt
the corresponding Merkle leaf so both paths must report EIO.

Lay out the holes at filesystem block boundaries and use FSV_BLOCK_SIZE for
the Merkle tree. This lets the common helper select a supported verity block
size and allows an external MKFS_OPTIONS value to test 1 KiB ext4 blocks.
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Changes in v2:
- Remove the ext4/page-size gate and test-local 1 KiB mkfs override.
- Use filesystem block boundaries for the sparse layout and FSV_BLOCK_SIZE
  for the Merkle tree.

Tested: bash -n tests/generic/574 passed. The corresponding 1 KiB ext4
tail-hole and interior-hole cases returned EIO in the patched-kernel QEMU run.

 tests/generic/574 | 44 ++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 44 insertions(+)

diff --git a/tests/generic/574 b/tests/generic/574
index ebe081e..44ef497 100755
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
+		truncate -s $file_len "$fsv_orig_file"
+		dd if=/dev/zero of="$fsv_orig_file" bs=$fs_block_size count=1 \
+			seek=0 conv=notrunc status=none
+		if [[ $layout == interior ]]; then
+			dd if=/dev/zero of="$fsv_orig_file" bs=$fs_block_size count=1 \
+				seek=2 conv=notrunc status=none
+		fi
+		cp "$fsv_orig_file" "$fsv_file"
+		_fsv_enable "$fsv_file" --block-size=$verity_block_size
+		digest=$(_fsv_digest "$fsv_file" --block-size=$verity_block_size)
+		hash_size=$((${#digest} / 2))
+		hash_offset=$((hole_block * fs_block_size / verity_block_size *
+			    hash_size))
+
+		# Corrupt only the Merkle leaf entry for the hole at block 1.
+		printf X | _fsv_scratch_corrupt_merkle_tree "$fsv_file" \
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

