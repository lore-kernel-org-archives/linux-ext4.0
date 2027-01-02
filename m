Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798906520;
	b=0dBiHcSt0yW6vVfxo5MJUE1FBa6YsQBBsk/vgkF3hpVNO2rnnIF7FZ3wZD4kDHJuj0NN
	 SzY+lfnxD9+5mn6BCv2iRY3UMYbV1P38n4DegwuemAhKiDgJ4gOJxvs2dCMR0KKcUIjNH
	 85r2hErQudIP3bMxaxxxltlEcApUviH5MgGkHCkNT3X7JY6l9xENNybNqWrJdyYsd34Bf
	 RIlSwdIPRO/0Ryjw0IpSrj6xNQHXFeuqncb1JSR0NB9+zesXysST0k8tbJYrj0NCAk3cx
	 LiDb55VOAU8bvGcUYm5qCya0+idZpanmQhhmwCspBYjx7gy4bzMAxZOSRmWtmyWY99g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798906520;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=uXwfDLF7Trkst5Q91yOCf7bBgen0ruIt7c9Y3JS8pZk=;
	b=H/dWosoFhvJyDx1LKDsLueoKlxBbc2yxLmRRo846S2e1YC+fWRTRPOwVFlJ0gp45Jc7a
	 7a9ZbctQYwq64hiZGUMF6hL3wy/JmGaYkzSpIO2DKkCighIngpETClq+fVzl+dB1d2Lzw
	 aX+qGubg0YYhQk8V1S55GuEhVlLFjCQsVdi/7GPNDOgeWewwpFuKfpvaddXgTsnkjlnt8
	 9StCh5rfIFRRDaMNaG7B+ZxOamOlq3O53PtkMmpCQLbtuZbU0q6xvT5DwOw0V0TOtjgdt
	 bXQzodWdVHhhA/J83fh4bUgQWJWAIDd4/I/29Pr8ZjvFfSb3kmMpAO5jiW72Uwznmrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Kia0Kl47;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1B22606A31F;
	Sat,  2 Jan 2027 16:15:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1B22606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Kia0Kl47
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version:
	Content-Type; bh=uXwfDLF7Trkst5Q91yOCf7bBgen0ruIt7c9Y3JS8pZk=;
	b=Kia0Kl47lNSEvvdOkdQ73UFihEc6fKZpakLh9GPkJLoIr5mELNiH8HR5w9qVvh
	zPnDPrbDTs/33gUSK7EXCQW7Vnub/JaBy+eVmMNSV363OfHQyD/pvUVqG0JWqiOA
	rMcihEKWw0GGY91UnQK9nNPujnUGNcKh+tXuDTRruC9zY=
Received: from shaos.localdomain (unknown [])
	by gzga-smtp-mtada-g1-4 (Coremail) with SMTP id _____wAX386BIjlreqsfSw--.28329S2;
	Sun, 03 Jan 2027 00:14:58 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: fstests@vger.kernel.org
Cc: ebiggers@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Subject: [PATCH v4] generic/574: test mixed sparse-hole fs-verity reads
Date: Sat,  2 Jan 2027 16:14:57 +0000
Message-Id: <20261231052805.9a2dd85d02264084@163.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261230190137.GD2498@sol>
References: <20261225103910.2552752-1-shawnq1@163.com> <20261230190137.GD2498@sol>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wAX386BIjlreqsfSw--.28329S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3WryfKryfXFWfuryUKw4rXwb_yoW7CF1Upa
	sak3s5Cr97GFy2va9xAF1xJr13Ww4kAF1jgr93Z345JrZ8JFs293ZrKFyrWFWqgrn7Xrs0
	v34kG34xGw1DZrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07Ui0eLUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC0ALR32s5IoJmZQAA3t

When a folio contains both mapped blocks and holes, such as with filesystem
blocks smaller than PAGE_SIZE or with large folios, the filesystem must
verify the hole blocks as well as the mapped range.

Test nonzero data with a leading hole and with a mapped prefix followed by
a tail hole. Verify buffered, direct-I/O, and mmap reads from offset zero,
then corrupt the selected hole's Merkle leaf hash and require the read to
fail.

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
Changes in v4:
- Add valid-read checks for buffered I/O, direct I/O, and mmap before
corrupting the hole hash.
- Cover both a leading hole and a mapped-prefix/tail-hole layout.
- Use SHA-256's fixed 32-byte digest size and call the test only when leaf
hashes fit in one Merkle tree block.

Tested: xfstests generic/574 passed on ext4 in x86_64 QEMU (1 test).

 tests/generic/574 | 104 ++++++++++++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 104 insertions(+)

diff --git a/tests/generic/574 b/tests/generic/574
index ebe081e80c07bca52fdfb331a5ba85bc27977ab7..c406f36f93ec1f86ea4184004fa95198c7c98f37 100755
--- a/tests/generic/574
+++ b/tests/generic/574
@@ -152,6 +152,101 @@ corrupt_eof_block_test()
 	grep -q 'Bus error' $tmp.err || diff $tmp.out $tmp.zeroes_out
 }
 
+mixed_sparse_hole_test()
+{
+	local verity_block_size=$1
+	local fs_block_size=$2
+	local file_len=$((fs_block_size * 4))
+	local hash_size=32 # SHA-256
+	local leaf_hashes=$(((file_len + verity_block_size - 1) / \
+			     verity_block_size))
+	local hashes_per_tree_block=$((verity_block_size / hash_size))
+	local hash_offset hole_block block first_data_block last_data_block
+	local layout
+
+	# The leaf hashes must fit in one Merkle tree block.  Then the leaf
+	# level starts at offset zero in the Merkle tree.
+	if (( leaf_hashes > hashes_per_tree_block )); then
+		return
+	fi
+
+	for layout in leading tail; do
+		rm -rf "${SCRATCH_MNT:?}"/*
+		truncate -s "$file_len" "$fsv_orig_file"
+		if [ "$layout" = leading ]; then
+			hole_block=0
+			first_data_block=1
+			last_data_block=3
+		else
+			hole_block=2
+			first_data_block=0
+			last_data_block=1
+		fi
+		for ((block = first_data_block; block <= last_data_block; block++)); do
+			printf 'X' | dd of="$fsv_orig_file" bs=1 \
+				seek=$((block * fs_block_size)) conv=notrunc status=none
+		done
+		cp --sparse=always "$fsv_orig_file" "$fsv_file"
+		_fsv_enable "$fsv_file" --hash-alg=sha256 \
+			--block-size=$verity_block_size
+
+		# Check the non-zero data and sparse hole on an uncorrupted file.
+		_scratch_cycle_mount
+		cat "$fsv_file" > "$tmp.mixed.expected"
+		if ! cmp "$fsv_orig_file" "$tmp.mixed.expected"; then
+			echo "Uncorrupted $layout-hole file read incorrectly"
+		fi
+
+		_scratch_cycle_mount
+		if ! dd if="$fsv_file" bs=$fs_block_size iflag=direct status=none \
+				of="$tmp.mixed.dio.expected"; then
+			echo "Could not read uncorrupted $layout-hole file with DIO"
+		elif ! cmp "$fsv_orig_file" "$tmp.mixed.dio.expected"; then
+			echo "Uncorrupted $layout-hole file DIO read incorrectly"
+		fi
+
+		_mread "$fsv_orig_file" 0 "$file_len" > "$tmp.mixed.mmap.expected"
+		_mread "$fsv_file" 0 "$file_len" > "$tmp.mixed.mmap.out" \
+			2>"$tmp.mixed.mmap.err"
+		if grep -q 'Bus error' "$tmp.mixed.mmap.err" ||
+		   ! cmp "$tmp.mixed.mmap.expected" "$tmp.mixed.mmap.out"; then
+			echo "Uncorrupted $layout-hole file mmap read incorrectly"
+		fi
+
+		# The leaf level starts at offset zero when its hashes fit in one
+		# Merkle tree block.
+		hash_offset=$((hole_block * fs_block_size / verity_block_size *
+				hash_size))
+		printf XXXXX | _fsv_scratch_corrupt_merkle_tree "$fsv_file" \
+			"$hash_offset"
+
+		# Each read starts at offset zero and must verify the selected hole.
+		_scratch_cycle_mount
+		if cat "$fsv_file" >/dev/null 2>"$tmp.mixed.read.err"; then
+			echo "Unexpectedly read a $layout-hole file with a corrupted hash"
+		elif ! grep -q 'Input/output error' "$tmp.mixed.read.err"; then
+			echo "Wrong error reading a corrupted $layout-hole hash"
+			cat "$tmp.mixed.read.err"
+		fi
+
+		_scratch_cycle_mount
+		if dd if="$fsv_file" bs=$fs_block_size iflag=direct status=none \
+			of=/dev/null 2>"$tmp.mixed.dio.err"; then
+			echo "Unexpectedly read a corrupted $layout-hole hash with DIO"
+		elif ! grep -q 'Input/output error' "$tmp.mixed.dio.err"; then
+			echo "Wrong DIO error for a corrupted $layout-hole hash"
+			cat "$tmp.mixed.dio.err"
+		fi
+
+		_mread "$fsv_file" 0 "$file_len" >/dev/null \
+			2>"$tmp.mixed.mmap.err"
+		if ! grep -q 'Bus error' "$tmp.mixed.mmap.err"; then
+			echo "Mmap did not report SIGBUS for a corrupted $layout-hole hash"
+			cat "$tmp.mixed.mmap.err"
+		fi
+	done
+}
+
 test_block_size()
 {
 	local block_size=$1
@@ -189,6 +284,15 @@ test_block_size()
 	# Sparse file.  Corrupting the Merkle tree should still cause reads to
 	# fail, i.e. the filesystem must verify holes.
 	corruption_test $block_size 200000 100 10 true true
+
+	# Mixed mapped and hole ranges must verify the hole blocks too.
+	local fs_block_size=$(_get_block_size "$SCRATCH_MNT")
+	local mixed_file_len=$((fs_block_size * 4))
+	local hashes_per_tree_block=$((block_size / 32))
+	if (( block_size <= fs_block_size &&
+	      mixed_file_len / block_size <= hashes_per_tree_block )); then
+		mixed_sparse_hole_test "$block_size" "$fs_block_size"
+	fi
 }
 
 # Always test FSV_BLOCK_SIZE.  Also test some other block sizes if they happen

