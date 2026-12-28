Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798441518;
	b=FH9NSDcyr0fU4UEqXbVuYgU16aJW61e60hKqSWm3lirMoSLt2BBj5jOLbNM/hcjlKrlm
	 Cf3yFLHALuAkyUyhPByJCMyhbNvbKspiM2f7t4LAfhZvT+JHrLeOrE9d1ao/BtqCW7mon
	 U4SAkovB3mlLbSN4jSRjm6YXXXw/cbGVi2PhNSXLmZHI9uVZlkhsUreOqOMPwyzmHgew7
	 5S702VHgHKapP18zsu1wJ7xa0sT2DS3lxa/VQswjOudUvLSaOPAyAjxJpyS77o8mNEtpP
	 7ui+OV6oeL05SVNvdNo5RSJNLYtBbCcARbjQUFYrfoWrlDdpVuWaCAJvhVn1hYpoZLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798441518;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=K2ARQVyM45TMjzQ2w1W6uCAFQQ95zv0mTU565o9jZNw=;
	b=y9h36N3pqB5C9PEH7lbdKb7EOeqpJ8adcht9qhWGJstQOb4rvWvvsRzh8Hy9T9JifhIp
	 pYbeyzNbQ4AkWNddQcb2eawHVdbcGr+S4lVlrqwdP/B/YDnZlfJ1bDQdPo9fM/c+oGG9c
	 Dcs5iSEkzyfwDAtOMBjhIgJCshJ4iUSLisAVmAQtXG6t2YjYmOjEA/9j98+I5nF5VB4rp
	 pcgIvi3CflbNfLxKxOpDMhY4U8juIGNA73MKHq+YNeXF43gx9mVVOb22RrK8C6e5QWPxn
	 EHWFflqdA0yW+SPo+a5DhDZDEzCMGznsmT6cNj/makF4v915PCAJmEd18MuhOvMHH5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ7V+kW7;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FD2606A682
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 07:05:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FD2606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zQ7V+kW7
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bbce259cf9so2452013a91.1
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 23:05:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798441517; x=1799046317; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=K2ARQVyM45TMjzQ2w1W6uCAFQQ95zv0mTU565o9jZNw=;
        b=zQ7V+kW7dr9V4rB3hqI1IfmqdqHYmJkA6fxgyICp7C+/IcEi0t4R2Q32GCGkJVNBft
         zgPZ7Ml3K+kfswd//R6PCSTC7qBconl6JdfasHDID9GyW5KFd8n/j5xittekp1AbYQhA
         kLx1OFj/cTUqlspSEQQkLWQdAxl/ZTNgSmqTmjwqW0u8S62RlLRMpFQhce1TeNTH/3zf
         ZbL8HQMRiEQH6Xv0pA+6j96Fv7jJGnu2iM/eyfOnIFCrx/0T70IflgFIM+lY7uFOJ0ez
         wU+MRA1Y8pkbbot1E6sGToqwWswB1syWUwQ5Lq2aG/HQeDWBlvDlnlXNFfrOwqpOby4C
         xZ8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798441517; x=1799046317;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K2ARQVyM45TMjzQ2w1W6uCAFQQ95zv0mTU565o9jZNw=;
        b=NPzlahm7OPi04LKwDLKiUV1Qr2NSyK02PmBE9VRsGyzRSlV+co5cIj4mxxdkrCbT/c
         uK1jBX9xBFIKXIyVB2KZ3yYztoRKQoRSx/1ZjQK6rCL+8d/FshGfjg4WS02+uFGA8pNZ
         sTkgNnlDCQwkQrABHgFXqozcq/5rwmPOzNPgWFwrc5y6Mgtk4taSxoD3nkzCos3EW811
         qyoEwY3dFfncQElFFUoNw+82cQYZZw05twF6ONsliphw2+ZvUhmtmdXQlS+0MXfb9ruM
         0GEJIkPgbt39KVF3HPLsZYYH0VmKZm1ycFGobKX+2BlADAEPFSix2651XmpdThHApVNN
         G1EA==
X-Forwarded-Encrypted: i=1; AL+hErFnFG/n/22uMjVvMtR8Exd/DCjaSmea1uur9RcQ6oKflDn0+xJov11ms4qmzbSeFNNHvZTQRDuXVEiM@vger.kernel.org
X-Gm-Message-State: AB4q+uHUJiTcSbejkFHbYyGMKiQ+JXWl2N/JQg4Hamy5LvoBgMXNTZDK
	6DTGs1gVZvAl4nlu7BKfeT9m3s+ebyX0893o0S8WdRrAbsZ4acTbhnYE
X-Gm-Gg: AZFdTZeSO2sABxAz5C17MITeeT+5Sxnvh/b+wF35DAmlUOZ5HRyRTxFgoCbYXqAapf9
	wp7c2f9rZSr12oqKjfNSIzBxbdollj3Gd0JpSVqR/ZwnYog8bIppwkSfgjMY1FY2LN6m+EvKGhH
	8MktktoubzKTPH0zxJjgiKjdhjrV2XCrKAa8R6+X7QGmhiAAalgDMUHEZfvKj/Ntof0JiqyUEZz
	AujR1Kysn25wBg6MMP0UXQk8RbzuR15o4q8jIX++HSjyCCBOfIYXCjwdQ1cq4sjK6n4I29wgxA3
	5IJK9hPX19NHe8i58zsn9dxujhx62RdtQcUCX/VFuLu/wa9D/MAGLLVMkwpxrCegSrtZKTcgUf1
	1PMrdnYgkv6JsxXQNCJOW+h9nEe69KPdAFtHuS3EG/7g7jeWBftdCfoj+MPOaCB5v7bFVHNC0Hs
	2z1CvzUAaCR4EWoyBeG/r6eQdt4Iob7AtN++01Uz+E0tGYZOg7eL27Ry1xgymPXU6zSpDkFfRvJ
	9T8KChDd6WE90o8RGNBECC1EeCrIZ7PY8KguMATtYN/bHFlVJSYH4HbNKznNb9K6xsUa5qsYBk/
	2DZTZBSsWgODWAiC8x7OB5sL9BI1GHm7JnWY5ZNYFuIehT0XLQ7IUPsv
X-Received: by 2002:a17:90a:10c2:b0:3bb:f56f:e19 with SMTP id 98e67ed59e1d1-3bbf56f143amr6410054a91.22.1798441517442;
        Sun, 27 Dec 2026 23:05:17 -0800 (PST)
Received: from tmp.IQBy9Fe96P ([121.30.148.183])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb79f00fd9sm40663424a91.14.2026.12.27.23.05.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 23:05:16 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: tytso@mit.edu,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	adilger.kernel@dilger.ca
Cc: dlemoal@kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH v2 0/2] ext4: avoid synchronous writeback wait in ext4_nonda_switch()
Date: Mon, 28 Dec 2026 15:05:07 +0800
Message-Id: <20261228070509.2988045-1-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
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

From: Diangang Li <lidiangang@bytedance.com>

On nearly full ext4 filesystems, ext4_nonda_switch() calls
try_to_writeback_inodes_sb(), which waits synchronously on a
tagged_writepages=1 (LONG_MAX chunk) writeback work item while callers
hold inode->i_rwsem or mmap_lock.  With a large dirty file on a nearly
full disk, writers can stall for minutes and block unlink() trying to
free space.

This series restores and exports wakeup_flusher_threads_bdi() and
switches ext4_nonda_switch() to use it for async writeback instead.

Changes since v1:
- Rebased onto mainline (a79543c10b20), after commit 611f5f2bdc22
  ("fs: change wakeup_flusher_threads_bdi() to a static function")
  entered v7.5.
- Patch 1/2: make wakeup_flusher_threads_bdi() non-static again,
  restore its declaration in include/linux/writeback.h, and export it
  with EXPORT_SYMBOL_GPL().  Dropped Jan's Reviewed-by on patch 1/2
  due to this update.
- Patch 2/2: unchanged; added Jan's Reviewed-by.

v1: https://lore.kernel.org/linux-ext4/20261207141250.120253-1-diangangli@gmail.com/

Tested with CONFIG_EXT4_FS=m build, ext4 KUnit (562/562 passed,
including ext4_nonda_switch_test), xfstests ENOSPC/delalloc cases
(generic/015, 083, 102, 127, 224, 231, 273, 274, 275, 324 and ext4/033
on 4k ext4; ENOSPC/delalloc subset on bigalloc), and a 20 GiB 40 MB/s
QEMU reproducer:

  unpatched: writer hung >92s at 50% full (6737 MiB dirty) in
             ext4_nonda_switch() -> wb_wait_for_completion();
             small write in another cgroup and unlink() both timed out
             (>45s).
  patched:   writer filled to 99.92% (18666 MiB dirty) and hit ENOSPC
             in 12.1s; small write in another cgroup returned ENOSPC in
             0.1 ms; unlink() finished in 25.4s; no hung tasks.

Diangang Li (2):
  writeback: export wakeup_flusher_threads_bdi()
  ext4: use wakeup_flusher_threads_bdi() in ext4_nonda_switch()

 fs/ext4/inode.c           | 2 +-
 fs/fs-writeback.c         | 5 +++--
 include/linux/writeback.h | 2 ++
 3 files changed, 6 insertions(+), 3 deletions(-)


base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
-- 
2.39.5


