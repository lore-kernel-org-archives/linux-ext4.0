Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494485;
	b=YHed5i33vbdyElfFKgPVjUsG3hI8t53NZF560KYbGmrzz2ikwXJppZ4HNYD1to1umahs
	 edGj+hwoL9A13LJwP/m/tKcs/PtQfrpjpnqfYw9PI+QmqfQxRLtnp6/ODD/dON6Aou54x
	 F9EMxeH6/qauGXm2YHV+2/iWEmrraisbGauRPrdXrD/JAZpWX8LEQJdVAJeLskE65hTck
	 XF5VWnsSuYKfOInw7q9RLoqzaAnIaxuGggP9uQiLbKzVAnC78lJQRNdyNvJCVcUQOGCTd
	 hj9umCwAOmttLJe0EgdqmfQGTuHDIiex2ojC74pFSxwTfhoMlmYYjx5BXoJAe5J5Blg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494485;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=X1uQVJwHgB9KL0QMyLtMZEXujqdrsY2VSj/je6HH6nc=;
	b=nmcvak61lZZ3aeF38em0+e6X7ctgThU8kR+FMxJklcrUGr5GrQewwwZSZqM76VsgQsv0
	 mO6kJKNd1kklwDPSPR/lfIEQI7LDq9SPNoPxlhigErCh5BQq6mjdSJ2xYOlGMJN7hf7/U
	 423k+rnJzBvkcAl2JnHMByBY/kcJhUuf6DenJvpHEFFeqdm9SmMsTDJKR1TvBnHOWJr1r
	 TYPbfDfmhIQjNwbyDYnh47ACigLl0K7waGF770LPpHVcs/YipIyX8nyDIjQXLiQg+Pxpt
	 0c3fHreSMywYeJGrBhfbPR+3OrcqitUHztXj69JZDS8sEdxIjrKt1gTZ0p623jwwykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBxisgpf;
	arc=none smtp.remote-ip=74.125.227.133
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D50606A32C
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 08:01:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84D50606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CBxisgpf
Received: by mail-pj2-f5.google.com with SMTP id d9443c01a7336-2f04158d3cbso1667625ad.0
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 00:01:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494485; x=1798099285; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=X1uQVJwHgB9KL0QMyLtMZEXujqdrsY2VSj/je6HH6nc=;
        b=CBxisgpfYPIrbPWLatUiCTsUhqgi9y5n8Isc2y2aGZvYSGj4CJ2/BRBhK0Y9pv6Ot2
         1CmTKUFJ0WNPKmZ3wBiLxjqPpJrf+PoZc04b2osshqvJpva4iPyx/urwymwer7LrS0TZ
         sFTqHPjNDAhI+dOsf2oQnw3Tb1cNMzlZ/6zx/7ERTwzoG3A8bhPV1bajiyPqtNsRZ5lo
         uA/kVDqSfIIu6Fc+yYq/ZdxRn73XoGGMJWsr991kH1k3Ctlg5LeoCIBOB/3ZftnLO936
         Q1t0k90ojg43isq9Dk7aELxq8sUSKL9s3/sFF7t9uhONbb01P+23KgKcLbmkxnSoc65O
         693A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494485; x=1798099285;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X1uQVJwHgB9KL0QMyLtMZEXujqdrsY2VSj/je6HH6nc=;
        b=C6bbSSMD7uOnoTl3OQacTUs/U5fc9T9DVI4jL+QxSVJjdLFw+6n9daJWeWf35sIasr
         3OUP0GBYILRi+8Z7nTgVXjJyyyunjwKQ+wPJHI5w2ggMb4cXu1rAmamdDML36e38TJzr
         eCADtDccDwkOUarZMT9lvTkK0dGDMAd5UzRy6XgeKd2VG6Go08vwK2EsOzxsZ1uU46UA
         nKZy7VW2aw1MT9K5G0ZwWDg9SQAN+YSxRjh8GpqZByxaZYuJB9Rvo+4bgZj9KuFgK5hl
         bYfPkf+efaDUOlBT8ikXLtXgB1UKAiMUiKiNARi/99BZqYsFhWi9zVP9fadnJ+uk65aK
         3CaQ==
X-Gm-Message-State: AB4q+uGjJZMeTbLnYLI71b2G80C+I1JwJSlFWbVSaBSoTVrFl/0vRItH
	lfNtKwWdPDw3O7Sc4U4BWdn4ebu5S2+yfZ4hwn9lQRdtRSIbuc9Ay4j2Q+s9/NTJoziHRw==
X-Gm-Gg: AZFdTZc0I640Fybg6Ts16S4sXkvMFAT2Ovij4RfM+8fvt88GaEKJqHI08BfkfTmjfmf
	olmTeoS11wq8pVq15QsjuC91+X0itjQAirCZCo3wjU1ghxVc740ppqgxLa8CO83942Fl0j5eQ8O
	y6lVMfFKGxGdBMeaFvYtwjEe6jA491VB2T4TRWKF1t2fv5a5E7HhFReaWOEuQXgm+6mxfi0SW66
	6iTw7PxjfOsvQ/1f8Us5iyLn9R6KkPeFAkI2icseE2AhLENP1caj27Yaf29AwfBy8E1Sj3bm6JR
	B4cMdUdELFDuz5KOIGI1M/LSeGCfZETiMmBvwIdW8ym5TUiUpWkWzQ2fMCTL3jnoFfiUjwabgMi
	K2V+RbD+5KQrNKMjYCzwuRqIGEwx/L2D+7jBrbiA8kzDFFvpjS0K5CTt831x8ZpqelMRTHhEiez
	7AtXPWN6kHQb3ZvvZz9ifrOWNIuoW4OkEX2DdvIu9l7Ar2NyX8F7gx4EV9ttgb2pOwQS7bh5R7r
	8i8lT30WFpj1sEUs6IFRTL1KpAaSQqPZR0OUAfts10SnuyVgZt/ZJOObtjOe+Q0atRC2CHVYwB7
	avfiUi7F9L6lTdItKHUFYTH/B1G/adGuAnyH4B1UmaUffc5SlJG9eQOEV6Oi/niVSB/0LdjDhkv
	pXSU4GF6foAQc4mYu9g==
X-Received: by 2002:a17:902:da88:b0:2f5:3bfb:320 with SMTP id d9443c01a7336-2f54903bbe2mr10673315ad.41.1797494484775;
        Thu, 17 Dec 2026 00:01:24 -0800 (PST)
Received: from yifei-server.wingtecher.com ([166.111.80.238])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e38bfsm69510925ad.7.2026.12.17.00.01.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:01:24 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH] ext4: clamp implied cluster allocations to the maximum extent length
Date: Thu, 17 Dec 2026 08:01:12 +0000
Message-Id: <20261217080112.862012-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.25.1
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

When a bigalloc filesystem has a cluster larger than the maximum extent
length, the implied cluster allocation paths in ext4_ext_map_blocks()
skip the extent length clamping done for normal allocations.
get_implied_cluster_alloc() can return a mapping of up to s_cluster_ratio
blocks, which is then stored in the 16-bit ee_len field.  This can hit
BUG_ON() in ext4_ext_mark_unwritten() for unwritten allocations, or store
a truncated length and a wrong unwritten bit on disk.

Clamp ar.len at got_allocated_blocks so that both allocation paths respect
the maximum initialized and unwritten extent lengths.

Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
Tested on 7.4.0-rc7 with KASAN in QEMU, using a 1024 MB image created
with "-O bigalloc,^has_journal -b 1024 -C 64M".  The reproducer writes
one block and then calls fallocate(fd, 0, 1024, 32768 * 1024).

Before: kernel BUG at fs/ext4/ext4_extents.h:193 in ext4_ext_map_blocks().
After: fallocate() returns 0 and no BUG or other report is seen.

 fs/ext4/extents.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261e..1f7ed1576 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -4509,6 +4509,16 @@ int ext4_ext_map_blocks(handle_t *handle, struct inode *inode,
 		ar.len = allocated;
 
 got_allocated_blocks:
+	/*
+	 * The implied cluster allocation paths above bypass the extent length
+	 * clamping.  A bigalloc cluster can be larger than the maximum extent
+	 * length, so clamp here before the length is stored in ee_len.
+	 */
+	if (flags & EXT4_GET_BLOCKS_UNWRIT_EXT)
+		ar.len = min_t(unsigned int, ar.len, EXT_UNWRITTEN_MAX_LEN);
+	else
+		ar.len = min_t(unsigned int, ar.len, EXT_INIT_MAX_LEN);
+
 	/* try to insert new extent into found leaf and return */
 	pblk = newblock + offset;
 	ext4_ext_store_pblock(&newex, pblk);
-- 
2.25.1

