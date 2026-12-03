Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303181;
	b=qPEhNz2r2dXKLgAtY8ccraNyTTDejkBi1MoPRmi/q70XxLKeFeL/hCmDMdH2V6ve6FXM
	 X1pVkd4kfwYLRZeu1IAJcYEFmj5IzuQ93brLfuLpF6Pkr8uGl1GI58s1tknKhIWZqU8PM
	 aOZPHcn8pPfSTh70N8BFxydu30FVMmBq1q5yNDgVEovmVUcDYAG88118p2k2fIWjqvlD6
	 /NHZ3vRG8xPkNrVAPdQXdQyABcnNpldLwZKptiQt+tkBlVS2qieshA5O79VIjgOpw8it7
	 C8S5FIeMkCJfKpkgj1qjaTWA5ecPfr9Xn0phj4hqEfBK5tZ/ky9LSIo27LK8FPpvN+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303181;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oIEyPnhCIOR+gRg75nmikSG6kGwClCzsvG4U1dWpA3M=;
	b=uD/lsw9v5/Y6a0tZCjGhwt1O9QTsekOJ2sfn4ugPjDpHp4F+kMbv1/ak8X/JJQcvDprV
	 k5R0xb+yFqnBjMW0Z3pKTfhLm5PTGcuSvM7epETg9TEusFBUgsOkjeRj0Vg6EcgVXbMQB
	 mVSs6fYxejH5y7c1/QA5Cf2KDd1RB+ZX80J8NvP78UHxusp7XOlV+AK6gAGkLxVQ0iUts
	 9/f0+YZUKNnz5QiOPUYdg5Fqm1eO96SLPVUuu2189+adodCODwFSZXJaDxbfjZbeh8l33
	 NbWj4whpizjkm5C9FzkBr+QySrNrgGBwqVepwSG8AOt5MCYPSzu29CAeh+pr1XV43gQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHXiyJin;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FC6606A32C
	for <linux-ext4@vger.kernel.org>; Thu,  3 Dec 2026 13:06:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FC6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tHXiyJin
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1186c9e40so273840a12.0
        for <linux-ext4@vger.kernel.org>; Thu, 03 Dec 2026 05:06:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796303181; x=1796907981; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oIEyPnhCIOR+gRg75nmikSG6kGwClCzsvG4U1dWpA3M=;
        b=tHXiyJinhgps/q3Dfr6lSDWZ/iA+UARlUPGMj1D0KSBwNxF0KWrtntc80mwukvkJIG
         jIrAEgQYVILeg7qTF/EQ6KyJRbXQNmGntHJhDpS6GD1zR7nyc0PTp5Shc7OR2QuCLmos
         wlgrZeciP7olZggbLWR3SLteRh/XJ52nguRjx1zy/C93LChyshb3HZgmyCKqvzLU3Yrh
         D9LmsprBNDXDiTl7CtvtB5PYEjD+m4QDctPQe0de0fS9srJt4F2Qodm1RiBHVgMqk5mE
         QER1MRLSFhvA7ZaPV0UCDEwB8PmfALdSqM+qXlfKuGtjtQQFkEfUENsxtiFch7vLllfR
         CGRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303181; x=1796907981;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oIEyPnhCIOR+gRg75nmikSG6kGwClCzsvG4U1dWpA3M=;
        b=BHx69Eq50bDawZ3pOMhPY3FeFTEwH3kZugjlH6AcsUqAffv1Iq3gx6sYZmG4V8XTKK
         MRbqDlWouyX384HV73k/zZ/pct5gKIQXkNAH5/zcl9+AtNiW0BfsFbE+fcWtUR5bgfXS
         rmO41T/JESiIKdQnHQJFgbHE7kHM+iI/Q/3LNXyBlgsCWGJEkac4YtP6z6AKPXezQ3bW
         l1tdlvAQgZ0zWDzJfLlHH0hHez7pGFjL7eCWmp+7JnO+63hFYDExqmrNpW1A6elIbwb3
         +ntYzg2kmQI1AHxLtSe79hefWEGo7Q+0fyksIcXy8p6oOoy46q8wvroVH4CBgkm4K/Y8
         4v2w==
X-Forwarded-Encrypted: i=1; AL+hErGJs8Yta2rNuLHcQt0uVs6iQOF3zqNLRIeXddsIR77C2QgwfD1it68viV+1CPAwZCcgv+ZRjVnFy0PC@vger.kernel.org
X-Gm-Message-State: APuU4Z9LazWzkEBswuHCqun9kkmaEQgEw2/grqYmWGuFlBKQnTSdTwFv
	kuo3iigSjN5q2rIHRqasWC5QbJdaybqHcoz4Pnnjgpt/9n4gvMbDbtg5
X-Gm-Gg: AZFdTZdHf67Yr9yEFCuuwrANHWXt5xCJxHO8qMJhGfxYuExgs89YVOsNrfX66JaS+3F
	UPaHHZypJ8a5RAYx0B9Qt2GH1P4r6rMJn9MlsMDHYrubCc8jl4nToBMtNlrnK6WpT6sNuTG9Kb/
	neaIL2VaEL6fI/g2H1wqw5gd4mDRgNioKKBbgdr+nAVoDQU5hrZAmLYlEVUtqB6ksJwi6rzUYXZ
	Vor8hLP4WchHtY48zW2nMgZWp9WDboE2Ayje1U5TCnTvaGQjyixNoXveXSP7cvVaIdx4d9RYP9F
	TitPL+Bub3DmA1RdJBL6a+X6Nu4j9FvP+EZBHpJTEDEWhQFtH5D4PCKGnXD7AvafIeo1TyzXHa9
	9bWzl80uvUVX7t/8z1SIx0jGzNFQ0pqg93SYurvbkfJLPfceO8tpqiO9G0UE8G3pJuf3OQNSYwD
	cwb1Goe7M9J6WPgx3CKyulat//aOuTmUu+QYBAO13A2izJmW3wnqDW9WtiJUpgAPVnx33ZXInjP
	8fQoFUCkacK6b9OIvVJ0yB6Ue822F9v1kD+fqc/8YB9HEezDEe8w+/xjyUEz8LAVhhrGPhrYxHQ
	N97mVhWKUx7OZtbwEOrm+y8gARZLt46xqmgnUwS16qQfUwc=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr41859059a91.10.1796303180529;
        Thu, 03 Dec 2026 05:06:20 -0800 (PST)
Received: from localhost.localdomain ([2404:c140:2100:6::1b:9648])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6d028a54sm22209945a12.18.2026.12.03.05.06.15
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:06:20 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: tytso@mit.edu,
	adilger.kernel@dilger.ca
Cc: jack@suse.cz,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	hughd@google.com,
	david@fromorbit.com,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] ext4: punch hole beyond i_size
Date: Thu,  3 Dec 2026 21:06:06 +0800
Message-ID: <20261203130608.64892-1-dingf3ng@gmail.com>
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

ext4 cannot punch out blocks that FALLOC_FL_KEEP_SIZE allocated past
EOF: ext4_punch_hole() returns early for a hole that starts at or past
i_size, and ends any other hole at the block that holds i_size. Patch 2
lifts that limit. Patch 1 fixes the range the punch records for fast
commit, which wraps to 0 once a hole can run to s_maxbytes.

Changes since v2 [1], from the Sashiko review [2]:

- Patch 2: keep rounding a hole that reaches i_size up to the end of
  the block that holds i_size. v2 dropped the round-up with the clamp,
  so punching [0, 5000) or [0, 6000) on a 5000-byte file zeroed the EOF
  block and left it allocated (st_blocks 8); with v3 it is freed
  (st_blocks 0), as on v7.4-rc5.

Changes since v1 [3]:

- New patch 1. With v1 on a fast_commit filesystem, punching
  [0, s_maxbytes) over a 1 MiB file, then fsync and a shutdown, brought
  the punched data back after replay; with v2 and v3 the blocks stay
  freed. Patch 1 also moves ext4_fc_track_inode() out of
  "if (end_lblk > start_lblk)", so a hole within one block still queues
  the inode, as the old call at the end did.
- Patch 2: zero partial blocks only for a hole that starts below i_size,
  and Fixes: 2be4751b21ae instead of a4bb6b64e39a.

Tested on v7.4-rc5, x86_64 under QEMU, ext4 with 4k blocks:

- fstests -g punch: 24 run, 27 not run; generic/042 fails with and
  without the series, nothing else fails.
- generic/811, "generic: punch a hole past EOF over preallocated
  blocks" [4], fails without the series and passes with it; it passes
  on XFS.
- The fast commit crash check and the 5000-byte cases above.

[1] https://lore.kernel.org/all/20261203115201.48810-1-dingf3ng@gmail.com/
[2] https://lore.kernel.org/all/sashiko-outbox-247711@kernel.org/
[3] https://lore.kernel.org/all/20261203091435.73786-1-dingf3ng@gmail.com/
[4] https://lore.kernel.org/all/20261203115229.50163-1-dingf3ng@gmail.com/

Ding Feng (2):
  ext4: fix the fast commit range of a punched hole
  ext4: punch hole beyond i_size

 fs/ext4/inode.c | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

-- 
2.39.5

