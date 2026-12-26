Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798263823;
	b=XB1Wur1AfvIrvI6du/V0NS2RYeC2UZi6WuJkGxqLlYsNh2mcglm1Lv/08Arw5rk7H8hH
	 pO7SXcNrjKo+wmCJYq/IxF+XmY80U0Tgdco1TN53fWbxSHikjxlxSo7vFTQjJ5PR7fvgp
	 UTIAojAkCU+DjAOFGz1GLR1llnip9JiCFMhbNfPriWmyl+V5wP2fl2gXNiOZdhqBVMwFZ
	 J9wlZ9l4I7k/srQ0GcfXxWqOrUuALgyg7L5cWjVvWvSoW8s9V+QeWBBp5B7ule05jrYlJ
	 sz8XrlyX4pgqw0S5RruaCiTZM/1xFZflxXPSXekVGzSqhWY+Yh+EodcTCIpIHQz1KMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798263823;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=n2TG2E8rqLW3tSmvtMA/+YVhzdIGdCk05StdA2fFtnc=;
	b=ncJifgLDbFRBKkJLh45HA0HYaRmLtBJMSJQpiB0NqJzN60gUPMljXTWNhPgpX1pFhA8W
	 /0qqNtWRwb34ee8N/YS6rrpYhV0HKF2d1TgNf0qvJhU1R8JeeAOXe3VnoMVQRnno6v9Bw
	 2AvOHlfQZ/bHPzwdkOBPzYAwdxmeaXIcRCiK99Q5SoCcT0XNIiDAxOstLbGEPWhXGdP1l
	 qhoAChsfWtgVGsFzow3858M5L8B1fU0YIDJHo8yFTgD6cOtLWlYL++k4D4hUYt43/8VCp
	 YEKuMMcRAgGIGMM5igrOaIVPBKVLSV8eWQ/C/yQA6cwsY3SH4qae0MxXOqjPqMn88MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwgg9Bml;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BED5606A31F
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 05:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BED5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vwgg9Bml
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-953962ef897so403649785a.2
        for <linux-ext4@vger.kernel.org>; Fri, 25 Dec 2026 21:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798263822; x=1798868622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=n2TG2E8rqLW3tSmvtMA/+YVhzdIGdCk05StdA2fFtnc=;
        b=vwgg9Bmlo60rtQeiAoRO2MbwPqESnnbJ8Wa9tehzT4qV7MqFplc4N0djJYGtw5v2UT
         pR8JRPjEnzHBC7ow7zuPvQsAxUqylcDa2FylviiFyHPdcyhTb9TmQlxyQyNOLjW+tzDC
         of374Jg2i416w70VEZSlCO5LYlUYrFblL6IV81yi9ZDv67QJ1lwJ6CGl7w4f4I8uZmn0
         u0X6Vf72KqeWjB0jKfe0QpkubjbuEs8vZVxl7M1VvBBoE5ir9pxJrQWvMyRPBL+RO/S/
         wASxbKlL7OZk4p2LyWLDEBb7RG1dEWSwU9PGPi1V7QKFhBcZimj12CeRxbaap/Up2KEQ
         Tm2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798263822; x=1798868622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n2TG2E8rqLW3tSmvtMA/+YVhzdIGdCk05StdA2fFtnc=;
        b=U1Xr0d99nvnphSCmFHrKeHmHX9C1UTQgjJbGr0DL7WUeOAhmAV6z6SRqJ5D2D9u+ej
         EqGJFgELB4HaFXYE0QeTzx4gRlALbjbo5mfIerzjdcCWcyhYb2ba1TwmEhtgcTrVN1MB
         XKHicIHYhlDYIT5MF5utHWFaMYFdL2NxUM5e7aLdWRrKMew7j4MhxHNZEj9L41P7qf9/
         ZLvoc5ZVLVDeh1zSztJzTYB9nVLfateB5Pf5B0ujn9UtE9LFJ5GIhL2wsZ1J8MRZDaSz
         DKt+cJigqKRFJL8UJWgFCPQt8tMP6GjLyciWlQnI37GOEpAxWiedb+vpBI4UyMAV7BkN
         e0mA==
X-Forwarded-Encrypted: i=1; AL+hErHhwWtbwMTPel3IlqcRkbgd2RkeR3qh44BxBDiy1vgQE4RUjA9EnYcYtTtnaIJFJCmM9Pin4KpAxNl5@vger.kernel.org
X-Gm-Message-State: AB4q+uHqG4lGA2BSpeP5GDDK1TxR+hJxnh/nzyLDUWAX44+fajEPyuZJ
	NGBxoUkA2MLLk+osb9N86kgMGlpyar16c7Vv8H2HCZmYwjNqmb+YYfD4
X-Gm-Gg: AZFdTZcwEFMBoLO6lhhirOgTc7OSVlPXSPHQ4QgENTaRUUd3hZ5reVBAunKV0SAv79V
	CgcJ2bDxi5300HifqWqUmSYtTyo791YVQnw04PvwnKXOQkiTTtWCkIb7L8LRxKms+JWAT3AKsvf
	/fDjsYvLjd/wl6Qe2UVbdbtwJGxKyZLue8VMQOKPPYLr162LiUrKVp3jX6Sg2BjSB8IIhiJbbc8
	+EmBTqUe/H21Ut6hrf962foeeGNdeixB/jOMyo1fLd20to872UQwP+RH1LHlr23tL95e9/tyY1E
	V0QbgL8a9N3SkTcB6Nq9O5DY/5HZe3viey7spyL3gu4JdfjqFkoAY2L4x5+ND9qhmMYeTqu8P4z
	DvnGOIU8hMZnbaTzUTowlFcPJ+scICH3W3QgSBfnXPZfAfE6hFZXbwZEJ2992dmWROU7E69Pku/
	1VqXBOB1uoqfem95rt5KPiMjVFatMHRgjr5GWwRE+RxoEt8AOojChOuIpwQ8Al4fzyvrnKx3DR1
	f8ezzJnZuEnX5VujfBQ3W8yKr4ebYemsJ9fnuQf3gxpWzQa088P+tLV/mU1JXEVAOkgWJa3z4G/
	y5+Zj3reOlEQhiPU4oDy2BXlE3Gl2aupCa0+bhkg5js9cPNP/YGa7aDppyGGjFhvQkiGlnbLRE8
	LYxQC/mRXhm1oDyGUZVcdVmJDd5GLkLLt/vQiGYEKLlbbgdxC
X-Received: by 2002:a05:620a:410b:b0:95c:5f1f:88b2 with SMTP id af79cd13be357-95c5f1f8988mr774175085a.27.1798263822385;
        Fri, 25 Dec 2026 21:43:42 -0800 (PST)
Received: from localhost.localdomain (dsl253-046-181.wdc1.dsl.speakeasy.net. [66.253.46.181])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-9529c19192dsm1573126185a.33.2026.12.25.21.43.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 25 Dec 2026 21:43:41 -0800 (PST)
From: Jingbo Fan <fanjingbo1@gmail.com>
To: "Theodore Ts'o" <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Zhang Yi <yi.zhang@huawei.com>,
	Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] ext4: sync pending zeroed EOF block before WRITE_ZEROES extent conversion
Date: Sat, 26 Dec 2026 13:43:28 +0800
Message-Id: <20261226054328.55281-1-fanjingbo1@gmail.com>
X-Mailer: git-send-email 2.40.0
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

In the iomap buffered I/O path, zeroing an unaligned EOF partial block
(e.g., via ext4_block_zero_eof() during truncate, fallocate, or zero
range) can set EXT4_STATE_DISKSIZE_GROW_PENDING so that
ext4_update_inode_size() defers advancing i_disksize until the zeroed
EOF block is written back.  Operations that place written extents beyond
i_disksize must therefore sync the pending zeroed EOF block first via
ext4_iomap_sync_zeroed_eof().

ext4_alloc_file_blocks() misses this synchronization when called with
EXT4_GET_BLOCKS_CREATE_ZERO (FALLOC_FL_WRITE_ZEROES) and a non-zero
new_size.  In that path, ext4_alloc_file_blocks() zeroes newly allocated
(or existing unwritten) blocks beyond i_disksize via
ext4_issue_zeroout(), adds the inode to the orphan list, converts those
blocks to written extents, calls ext4_update_inode_size(), and then
removes a linked inode from the orphan list.  If
EXT4_STATE_DISKSIZE_GROW_PENDING is set (either by ext4_block_zero_eof()
in the same call, by a prior extending truncate/fallocate, or by the
unaligned preallocation pass in ext4_zero_range()),
ext4_update_inode_size() leaves i_disksize unchanged (whether or not
i_size already covers the range), and ext4_orphan_del() still drops the
orphan entry.

If the journal commits before the pending EOF folio writes back and the
system crashes, recovery leaves written extents beyond on-disk i_size
with no orphan entry, causing e2fsck to report an i_size mismatch.

Sync any pending zeroed EOF block via ext4_iomap_sync_zeroed_eof() in
ext4_alloc_file_blocks() when alloc_zero && new_size before entering
the allocation and extent-conversion loop.  At that point inode_lock()
is held and no journal handle is active.  Writeback-failure recovery of
the pending EOF block is outside the scope of this fix.

Discovered and verified with a KVM NVMe Write Zeroes power-cut harness
on mainline (e2fsck -fn exit 4 -> exit 0 across 3 trials
after kernel journal replay) and GCC/Clang W=1 (=y and =m) builds.

Fixes: ee6539fc9eb0 ("ext4: defer i_disksize update while DISKSIZE_GROW_PENDING is set")
Cc: stable@vger.kernel.org
Signed-off-by: Jingbo Fan <fanjingbo1@gmail.com>
---
 fs/ext4/extents.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261e..ccc92fa71 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4685,6 +4685,19 @@ static int ext4_alloc_file_blocks(struct file *file, loff_t offset, loff_t len,
 			return ret;
 	}
 
+	/*
+	 * When zeroing and converting blocks to written extents beyond
+	 * i_disksize, ext4_update_inode_size() must be able to advance
+	 * i_disksize before removing the inode from the orphan list.
+	 * Sync any pending zeroed EOF block first so that
+	 * EXT4_STATE_DISKSIZE_GROW_PENDING does not defer the update.
+	 */
+	if (alloc_zero && new_size) {
+		ret = ext4_iomap_sync_zeroed_eof(inode, 0, LLONG_MAX);
+		if (ret)
+			return ret;
+	}
+
 retry:
 	while (len_lblk) {
 		/*
-- 
2.53.0

