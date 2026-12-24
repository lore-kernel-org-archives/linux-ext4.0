Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798074234;
	b=wIInHmt78w8EGvbDV7bDVczIYvgUX/BnNbfem6TM/Qcu3N8gOo7fXWfbYwuaympX/9T+
	 2dEevywxJossr8Ypb5Ednhu5dEWeMIiwiO3lWfISHHgyu7uIKCATQInlI83Hl83MLYoe9
	 Fcbsmyw54lxfudbW9CbC+C6KRABPYq/fDxgJIlM1lyNJFzQBeU1EmGwtsMoJlIyq/bFKX
	 /WrvLsTD964fzS61ZjXOdww8IAll0PCzJ3ckehp9ooMkoNUk64z8YQDufseNU2PbN52k8
	 Qs1W5updaZqF6CGzdHaep/4rlklS+HA/x1mip3iZZqKHtSHaV58Iu2EvbnnnPRNy08w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074234;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SzuVbRyeKW6lQi8BqbDciKhxYmkFLZcSLjLk9kkbJ0U=;
	b=hihXYfRzOv5TQG5hDsSgLl7KZ0PrJ6JGIP/w9BQCbl+WPGuBF72VHhlV03/1icPwydPy
	 itKcGM7aBbOcDhTA71yd1JR1dv9LOdXTk6m3lElq/Sv1HRqpsS4X3K8+n2GqIyhWEh9Lt
	 3bsuLfR1Qz2gEpfm2jMit4PZZWQDeALJRB614sE8ChOs3offyEBjawGMKsMCmQWaOCrNY
	 VCfdnxKleNBof5+gjQfk3R5AeQ+H1+zjbt6dX5cxxOtSMairbGHwkXLpVcBbPPK1RFyMi
	 LcFh58yzkMc/+I5jVvqptChn6LQMvq1FvGmDEl5E2YrGYU8gdCX3zLNW/J3QSJnxVHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="k09Vrm/+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC37606A31A;
	Thu, 24 Dec 2026 01:03:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k09Vrm/+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798074234;
	b=VUlyvPgMyleY0a07aQj0oL4hxvHF4Ph97zwVKqW4uTNteTSo2PEcuw6WKH2vxXofa4gc
	 /lL/HRTBJNeURj2ulzaB7ssMG47m42ujnEkQLaxeefgceHeM60qFKPckfimSwaYK9+BjB
	 G9PwUTmJLAoRXbE7mcrjNA/EV0ER2DtfbU9ySEb1bOvFvfx2BJDkPJr931KkrWMfVLrv/
	 NtmV8VLA4qkYid/tXt0dseu83E6ZazEDMCmLZAjeeS+CzYO5usaNGRN/7NkDjvfWAPo2Z
	 h8B3XB8Q7v/lAZNooX6mcn8S5ZUygZl+KJ0QU/NZEVEyDslj5LhN5Kk5hfbLbBl3HHQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798074234;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=SzuVbRyeKW6lQi8BqbDciKhxYmkFLZcSLjLk9kkbJ0U=;
	b=2N3psOgYgVNbuIe1h4R8nbPX2DOWxOpt5XzLm0p1dMWBpBgDov3iEN2SL/Oxk3JKzCYJ
	 xR9ACOA0o49PT7UELI7CjYJC2jWNyKQ4IXCGSZyG/wuPHKYKdSIQtLSP2HwyIl5WzTfMq
	 1e7qBkzhdT5oFo+phjPzli3ValE614nlHOrGFLuY3UNfQjGVIX/R5VP8C9EaHdu3Ekkbz
	 /adXTpIf3LbF5PUux+j3Gm9SY5Zqm+k3t5RHB+OYMohDYasDb/SB3zSk/U+Fe5Wkjbybe
	 +hRIu/S21mu883waEbG1fJQamBiVxh13YVBHLqUnra5I7/UL3pTYX+3AhlkRsTz8MrQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8B7D41F000D9;
	Thu, 24 Dec 2026 01:03:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074234;
	bh=SzuVbRyeKW6lQi8BqbDciKhxYmkFLZcSLjLk9kkbJ0U=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=k09Vrm/+tCYzCZCqPntjDUmGD0dbVBs6sKKa3STAs6IPieFNVoWHvac5UzdT8Gu13
	 ZYNCGFNmC1CClH9Z5ddXtcpcf+KW7G46d9R66ZmPVva8EZfp7mN2NThsy4yxS+SniH
	 gEUl4gZ49CIg/PCYAnAThsxqii720psNdDlugtuQWHyVMHKELeek5dwJT7pyLnRCEf
	 wAQFj8SQovj++hBjoiADs/IlH/9WH5puaQVKjLQeYySe95a5I5jcqVpEEUPHS1gzfL
	 HZL4+/kx7QHmM5tZk13CL0B4ZasbtOjQFbHOVNbNMtm+WjDXM/y78ZD64S7Tqt7vF4
	 iBfyA+dyV00Kg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E2AF653DF0;
	Thu, 24 Dec 2026 01:03:52 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH 0/7] ext4: fix block handling in fast commit replay
Date: Thu, 24 Dec 2026 10:03:51 +0900
Message-Id: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHdvLGsC/x3MQQqAIBBA0avErBtIsaSuEi3MxhqSCo0opLsnL
 d/i/wSRAlOErkgQ6OLI+5YhygLsYraZkKdskJVshJQK6T4VOouBDm8eHP1u14hWaBLOGO3aGnJ
 7BHJ8/99+eN8P/lJPf2cAAAA=
To: Theodore Ts'o <tytso@mit.edu>, linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, 
 Harshad Shirwadkar <harshadshirwadkar@gmail.com>, 
 Daejun Park <pdaejun@gmail.com>, stable@vger.kernel.org, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798074231; l=2481;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=nwgCB+s3GUfoNKU5Qhf5cxjJfFY2THx8SswqWMcn8c8=;
 b=WyRjwX6YW2UGXsiKCek4uP4Hzb9RAGYMU2DlrbFiFmH6ezAQ8TdobYU/xVNlRLCWd03wRtJQF
 aH+0C3SeninAfJZki/8QB+6jXdGMk8eYH1kI/me67SVe9hEWglDKyT8
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

With bigalloc, fast commit replay mixes up blocks and clusters. After a
crash, a used cluster can be free in the block bitmap, or an extent tree
block can share a cluster with file data. Patches 1, 4 and 6 also fix
bugs without bigalloc. Patch 6 lets more replays succeed, so it comes
after the patches that keep such a replay from overwriting data.

With bigalloc on an almost full file system, the replay can now fail
with ENOSPC where it worked before, and then the mount fails. In my test
of this case, e2fsck -fy replayed the fast commit and repaired the file
system.

I ran 660 rounds of random file operations with clusters of 2 KiB to
1 MiB. Each round ended in fsync, a shutdown and a mount, and then other
files were written. Rounds with an error:

                                      before   after
  e2fsck: block bitmap differences       331       0
  e2fsck: multiply-claimed blocks         73       0
  fsynced data overwritten               203       0
  e2fsck: wrong i_blocks                 492     483

fstests generic/468 with -O bigalloc,fast_commit also shows the bitmap
errors. e2fsck found them in 5 of 5 runs before, and in none after. The
test still fails, because the wrong i_blocks changes the stat output.

The i_blocks errors need a separate fix. ext4_ext_replay_set_iblocks()
counts blocks, not clusters.

---
Daejun Park (7):
      ext4: respect cluster and group boundaries when freeing in replay
      ext4: exclude whole clusters from allocation in fast commit replay
      ext4: free only whole clusters early in fast commit replay
      ext4: don't allocate a block twice in fast commit replay
      ext4: fix lost cluster in fast commit replay with bigalloc
      ext4: search before the goal when allocating in fast commit replay
      ext4: test the fixes for block handling in fast commit replay

 fs/ext4/ext4.h             |   2 +
 fs/ext4/fast_commit-test.c |  74 +++++++++++++++++++++++++++
 fs/ext4/fast_commit.c      |  60 ++++++++++++++++++----
 fs/ext4/fast_commit.h      |  10 ++--
 fs/ext4/mballoc-test.c     | 122 +++++++++++++++++++++++++++++++++++++++++----
 fs/ext4/mballoc.c          |  48 ++++++++----------
 fs/ext4/mballoc.h          |   2 -
 7 files changed, 263 insertions(+), 55 deletions(-)
---
base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
change-id: 20261224-ext4-fc-replay-blocks-c17e1faa7f95

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


