Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494503;
	b=CqUS7u6HAeIZaZ7o5YCwfPBTWAw1ysuEhXEYUpJ2rvHVG2PJo2pdWRiEjk4y6Helc5f7
	 wClIAyYpi929bLt28WuDEAEuJoXk+a8MSx6c6F6Q26RPdkpisCSfHVdzWjHnTZ7SfK1/L
	 cirh7nehX4A0ycsxIiiMFVQNoY8u8qO8AZsSMsiNUnlxjAEA+3QnxgcuP5J5G+pTvKt2Y
	 FskdMfa6gj4ZSO3I0IqqBUmufYh2/q/ycErgWHsSqcmTyou0zFXFAM2Oiq1RkNPg6CrA3
	 9lh532fsrjLJvSjNlokU6cUPykfgb+n5jQS/VT9NTIzq1G3Rv8Ew5YQHsPaAqSqb1IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494503;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=hzOTzD/6ZoVsNpFnnmiQmIJp3Y7xvKdRa6shvSTwqFw=;
	b=wXvRqzyxMV9MncKD1GaroXFZxJ29icUAR7IGo+TiRfqkXVm3MJ+PrImelSc5s+ICr7qo
	 fmcugB0QsDp3LEb7UVLbP5rjPJLA+7HpK55J5XxxTUttBq2lZfN5nADXC8zSlf7TH4jaG
	 4BFbMqf3zjcJ6c21pwJYZb86wpMEW1HEsuOWzxDvofDTI2Tx7Oxx5cuFjAaPdsPRZQjI2
	 r1/iL4vSi1hi1PjRMkPTWueU5jp/159Ya4T92HIaccPMO+3wHsOfSumeBWCD0Q2Kz8xfy
	 kNvPonDhd2QjwXG19mrWnxarxcMuRI9pgcl18GF0+6tupg8bQkVCFbUatOTrILY5Dgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpXxP5wU;
	arc=none smtp.remote-ip=74.125.227.134
Received: from mail-pj2-f6.google.com (mail-pj2-f6.google.com [74.125.227.134])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7389606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 08:01:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7389606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpXxP5wU
Received: by mail-pj2-f6.google.com with SMTP id 98e67ed59e1d1-3b094d5f1b4so120477a91.0
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 00:01:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494502; x=1798099302; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hzOTzD/6ZoVsNpFnnmiQmIJp3Y7xvKdRa6shvSTwqFw=;
        b=fpXxP5wUYtWB8Q3xNkAUMJf4YLVzrmbgJzULMHSX90gKw8kZYeBTFoZxtb7HD8N+1D
         A9dKor2Drnva9r4FPVdLh9gu3J7IE2aKrh+EVYYc+HhRDWJk5TfAXJYgbY0Gz60HIqJ2
         yfLnc8vcp6+HF8V6XIbxcAZ8a2pWdAxr5WRLMwBbZo/hbF/hg+N9Rv6cS0uHskX6DsGZ
         9ZLuA2Ik4LsEo+1ggN+TuCsAdFOaizQUHkphicH3HWgdfvf4JWgUJYPwCSgrmo7rX/Tx
         unuH4ScEccKZIpoy3wJ3JnP8jLzkGGrKW5D8wTINCd5C/noQpRVYQa1hQ5HneNOPUX3b
         tqQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494502; x=1798099302;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzOTzD/6ZoVsNpFnnmiQmIJp3Y7xvKdRa6shvSTwqFw=;
        b=rHdXOjBU8IoYiII9oA+UFlSd9/O+lKYAD6GMXJztkfFqm1gxfpWSSYI+8rC1dCVUiI
         Jd1L/cwiBFNrP8sZLt0ByKWsIGThmnO+XwPMhEZEczALUy4P4tMkQ6WLE9LUsX0nzpcH
         +JuskG/CKzm0bZtWQeHPsUyo7vtOpMlkQlu+MDzsXBCp9Hj+lavxI7Y6FGsA7oKuBmNt
         UGbTz3sngVAkWEEQm1QKjHtxy22l8M8ZLHf8AMqPHDbu4YU4Y/oKUbU54Nmu02jzSl6V
         pLMZQpYMWTh76Iyj8/Fs0HTEEDaA4v6SQJYiIpWDtK45zkP4jOn1wfT8N4iCglp42HvM
         +hRw==
X-Gm-Message-State: AB4q+uHtNxCI9hjf+EgXifXuBrbyxKeNtQSWzhvqp0KFNVLN5ItxpLXl
	wFv9DWZ4H34u+q73ph5jHe9+QZqUPzecGBYUxbxSyWPnKwCNx879SkJ9/8X4Wsrv
X-Gm-Gg: AZFdTZfJIYMCP2Y7Wck4WwiUdlWnybadROdwoA4sCRO0qcJ2ycBHOkDckhPHzz0BN5p
	zTBzLePzvbYT/mu/EPUmiSOm2ckyJ6Xd4xxC+i+GZ9mj9fvPxmrd5Q9OLjDirgfzDVxs0bdNJZd
	1otRvMusITFvcPzf181rpYPZHpO1hVnmuxFsKBeYFv+g8wI20cnRfsKIUOh+etSmHSOm7TkGmQ2
	F+oKCEwtqo02noiQ3vzPUec1z2LY1XIbrpFUwBdcDq0pFeQRq6Ct59ZKd142jgMCC6BVQpOrUrr
	jXGYjepjSJ7FJOATyPH38Jp5D6ejxa4oH/kzpPnWlmrZ1eEPMQfAfClTvFn3Pyj8ZKmfbItIvO2
	J3/jzNAfolDbExVSVy6AP0uO9wUYDkI2NTwE4RlQjjeXVqOJBKpCeCBXc7rU8sytQYswXBAsECr
	zn9ohzJb2/AclCbJ8A36NQ5A4W+uIfTeMHnK3blU28yWwSobHLn+YkP9jYs0P3/NEijOfXCSyp3
	bpTfSs0GijFYtNcJqMcg35cTSjU8ZkofXQvNu+927qBWbstcs9jVxXDeswcqHTfdyvfA0r+9sLF
	OXETJxw4Ft3zyy9tJZiJND5rMDHfsfk2Rs2yt9/ltx/B6CdjPw2dkjbs1dRu9/Dr0OfDX6Jl
X-Received: by 2002:a17:90b:42:b0:3b9:61b6:f4a9 with SMTP id 98e67ed59e1d1-3b9701a1a1amr710573a91.38.1797494502033;
        Thu, 17 Dec 2026 00:01:42 -0800 (PST)
Received: from yifei-server.wingtecher.com ([166.111.80.238])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm14833076a91.16.2026.12.17.00.01.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:01:41 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH] ext4: reject changing delalloc during remount
Date: Thu, 17 Dec 2026 08:01:34 +0000
Message-Id: <20261217080134.862264-1-yifeichu24@gmail.com>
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

ext4_inode_journal_mode() uses the current DELALLOC mount option, while
the address_space operations are set when the inode is loaded, created,
or chattr changes the journal flag.  Enabling delalloc on remount thus
changes the data journalling mode of a cached inode with
EXT4_INODE_JOURNAL_DATA without updating its aops.  A buffered write
then reaches ext4_journalled_write_end() without having journaled the
data buffers, which aborts the journal, and unlinking or truncating the
inode can skip the revoke of previously journaled data blocks.  A
failed remount can also expose the reverse mismatch after options are
rolled back, and an evicted inode reloads in the new mode while old
journal records are still outstanding.

Reject changing DELALLOC on remount in either direction so the mount
option cannot diverge from the installed address_space operations.
Disabling delalloc was already rejected.

Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
Tested on 7.4.0-rc7 with KASAN in QEMU.  The reproducer mounts with
"nodelalloc,data=ordered,errors=continue", sets EXT4_JOURNAL_DATA_FL on
a file, and then remounts with "delalloc,data=ordered,errors=continue".

Before: WARNING in __ext4_handle_dirty_metadata(), the journal aborts with
-EUCLEAN, and the filesystem is remounted read-only.
After: the remount is rejected with -EINVAL and no WARNING or journal
abort is seen.

 fs/ext4/super.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6..843e0ee87 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -2910,11 +2910,11 @@ static int ext4_check_opt_consistency(struct fs_context *fc,
 	}
 
 	if (is_remount) {
-		if (test_opt(sb, DELALLOC) &&
-		    (ctx->mask_s_mount_opt & EXT4_MOUNT_DELALLOC) &&
-		    !ctx_test_mount_opt(ctx, EXT4_MOUNT_DELALLOC)) {
+		if ((ctx->mask_s_mount_opt & EXT4_MOUNT_DELALLOC) &&
+		    ctx_test_mount_opt(ctx, EXT4_MOUNT_DELALLOC) !=
+		    test_opt(sb, DELALLOC)) {
 			ext4_msg(sb, KERN_ERR,
-				 "can't disable delalloc during remount");
+				 "can't change delalloc during remount");
 			return -EINVAL;
 		}
 
-- 
2.25.1

