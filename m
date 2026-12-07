Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652784;
	b=teAGHq09EGVgFQlTulXeHNov4fAJCJVDvQFyes8x6XmqvE3WWg4G5AYr78XSpXxSvxah
	 o6wF9dNPAsTeYEgRF73gjqTRlTZxlVxrhg9wD6MS7dZgcA6eTd9N7chlkWyfQYp6eFpeF
	 IGftAAGV5htFlDKbrnkNWvkfsV7n8ALJKxD5QyxnCLkKkbkuvOSAEtNmBSKMwxfVkz5M7
	 GmvYIJ7gl5YeoTn2Xe+vOCmIRlg/jiOhS8eQfM5K7clX4l3rDg83mf8aBL0pAE02LGnWX
	 go9zn2FUm/spNMt3f6Vzx5ArVBVyPxS9UiIFqDIan4z9wHNxkJJMMtbwHqcYClF7PVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5diyrHBU5PNC60UBtaJ0WANIJOr7Hkj5aLukoTfrmf8=;
	b=QvAq0aL5AZSOBeDxFWDXbMs8cOTOR0GPgMQwqcOenqf3fkqq1EyxnVYtprHE6oYV12IX
	 41Q/zxwvmrQFKGXwHg33esyj1PaI2hPC0a53YBbBZ/7+ZsQB73ugY8YhDDITsvKCmQdoE
	 biLMcfni+r/vxjGQlQ+33i2MVLvODIYpFh0RGKZ1/D0FOUZdWO2DhgG8Z8EYAlLcjxQlA
	 OGqZSkW3HybWAvx/U+5LFiPZ0YN8GBBIhpFrtuyUyuZ1rRre7Yqjf+FbkHyiq6fyYuewR
	 AyY5g2E1ymKEV9T/lidlQdwAgt2WEbkJHc5W0KD1v16iFzhMQKzidjzkKh91atYke6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=styh9OEL;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2079606A681
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 14:13:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2079606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=styh9OEL
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f02b9c1f6fso22535435ad.0
        for <linux-ext4@vger.kernel.org>; Mon, 07 Dec 2026 06:13:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796652783; x=1797257583; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5diyrHBU5PNC60UBtaJ0WANIJOr7Hkj5aLukoTfrmf8=;
        b=styh9OELOTs3zJe/Q/2+5SciXnRJ0yPhMP0dpEXyU1kZx9Ire1pvbB3ILrJcPBph1z
         bqZoqN+Cupcmy5Fgjtd5GljOmd2qTK+YQCQCHlfNhr/3WYFo4h9y0/IVKWCOwk85my86
         Lwft5Uz5lQwnON5OY7SfBV1jWbOh9P8WwD0jL+TQv6QdeLur7DZEDwNgQmG9RbolqTF0
         Eo6h3fkx26MdTmCl4CAZbJC3t1n9tfgWvo5QnQOhSi0iGTqYphvLdY5u1yJel53QDOD6
         LwDRo7Ko170zWkAfc47rtiBu7Y76C3G0GIAdiFRA/7xcV6ZhQfj2WVsB8yZ8M7M1ExNO
         yzag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652783; x=1797257583;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5diyrHBU5PNC60UBtaJ0WANIJOr7Hkj5aLukoTfrmf8=;
        b=WgSAh6kJOSxmB2riVZzY3mXJcLowxTJi4henT4nmCBsoUdI9Ooy2WYKUHqrWhcgqjb
         yyDzWM5B/WhO95dBbNoZw54NYtYUyh5GdkmaaYwE+qUoUer9f/AHImmEa/49hAxzWcj/
         ADZ0SU5HR0UgiS2eds/ECbLsIjDiS3G47W562+ZzfGtUgg5N0SZ7OMlR8jhCcwHFNikE
         K5I1aujwwkZwjiwRVMH0yIfVwEobjhOM5OVgY0NMJBpeejQhRtvwCvg5y0ZmxB8TB+bB
         /EXRKKjJOxEvdU5N3+i1QQSlUx8ZzcQK18YDEXCCH+B4p+TidChWJ22/B9qtrKpBrrwT
         ObPw==
X-Forwarded-Encrypted: i=1; AL+hErF9WQ9krfEArKVbP6JTUBZYeWqzgYOuB0uq38Gc96RAl4GfilOwBXkM65/mcZ00WLl/QWotHRXiwFUT@vger.kernel.org
X-Gm-Message-State: AB4q+uFY4ORkyeC7O1h8+IGldtyLktLiEbO6hN/FbkdhjuDHqre37ZCh
	qiEUhxBFyORe7sOlH++/NfIl2qR92jea0yZmveFMxFvR+hZijMQXiEWIS9Yn3Su3w40=
X-Gm-Gg: AZFdTZfXVevi4HIv5yiSYiBQe6LiuEXbBG1TnPUzMDqvoLAVZGvNiFhamzlEXw+/D2A
	rlQTwF8HlRKFhsNqUdXfb0G5i/4kf0QOgUzshsayUnMJzZgVcG32BbX2om9zI6Hj8kv9ylmsLcA
	eHF70UxDjlARa5FCDs/a0OEKNjTSoXP+5MJR9RB7YgHEC5wM0dR/MqRWwtYQ4jOuQa0e6J3AaKG
	FOzacyjyXJguOOsNfTicT/fDrtpTfk98s7+S/bAifQoT8ZuAXS88X6FsRZ1bICnjQ1xz8WXqfb4
	VF/5CTK6WHWqIWR3IFrdeIfIZwqURot7YBtJMqKszYj2wm/kZPp9SMQeiOlj0AJKV/tg4rRHObE
	LkFushXNLNMIC9zsW1YT7E3ip/ynrOY67awfuNwFA9m7rzCmMEy45FhAPzoQ7iclWNz8Sg1R+7P
	5zgGGYyCfySuGYy+EXoyTMEtjPlSOj8yNaODM+2FRRCXL/nRRMSueSOGApIoT5B4wHGtv/VCFea
	Y9VrbLXn3Q34FiJCHpGdh2Az9H45C6Os/sO0js9FfVbVyb/3+fDNtGhJ57Tl8MxAXi5AxuSwLaf
	MCG+OZlypmP5gCVowmEo/zPeBMAzgpHpVRM=
X-Received: by 2002:a17:902:d4cf:b0:2ed:4d3:6ac5 with SMTP id d9443c01a7336-2f1ba058846mr81620245ad.4.1796652782851;
        Mon, 07 Dec 2026 06:13:02 -0800 (PST)
Received: from tmp.CM7v50ixI5 ([110.180.128.69])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7962452sm51672565ad.60.2026.12.07.06.13.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:13:02 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu
Cc: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH 0/2] ext4: avoid synchronous writeback wait in ext4_nonda_switch()
Date: Mon,  7 Dec 2026 22:12:48 +0800
Message-Id: <20261207141250.120253-1-diangangli@gmail.com>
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

This series exports wakeup_flusher_threads_bdi() and switches
ext4_nonda_switch() to use it for async writeback instead.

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

 fs/ext4/inode.c   | 2 +-
 fs/fs-writeback.c | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

-- 
2.39.5


