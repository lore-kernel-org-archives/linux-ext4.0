Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797175738;
	b=3Pczs1Z93/7tj6Ji0jQOB1zUmYbtks5bGdsVazdpF7Ams9w8XI2BYrG+Ki4gJ/kKQ+Cs
	 DCNQLU8ugkzHsHktTwM4Bn/VQamiRU1LPSz+5xxVyfbXT1P1hHY/wj19yNBNZdFRBa044
	 lQ8PuXAiOl3sNH6F631RBzdV+ljLBtf+wECsCHmHVezrH7rDOTMUf/8WkZ71nGusuhW+O
	 VxaA51niqIHLGPFyIrpMBLrIS/ht94JA6JjnO1IQTqClPpT9KAoWR2ICO60A486EUVvNX
	 CVkJcbj6iaHsHkCmGuM5udCWdHdJj+kkWxXd728j02BSclhpHW9ZkIFszjTJgegHwcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uHILpTVLNuCfLvPB/AF8vppNJnlUkmpPZiHV3o4da84=;
	b=4Pndof9noiV7jooWjoKNipqQYs3j9bmU+Ld+hwWPWTranpp4I+wQi+ngb2MNga+UDETM
	 l1bToBtoNF8K6G6XPo6uLPJTKhzR45jeL3LGveglbLQ8GLI6c4rj+36zPDmsLY60zFRhd
	 NzAlT8w6utOhyuVxuNM00yUtVxqwF2ZQH4RbQXrVz1osqTpT2n0eMlryCywvTky/h1nwZ
	 tBijsyQCEwNWo1bNhehgP8yV88WoGqOt2pX/offisuY64EcKfD8YBaYg8xb00rHiNWZm2
	 eQEslg2narN4tDNk/EdMTkChBb//chW0bUtOG4eMA5GuGYVJXWHn/4YUxr6pl2QDuyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeSFdiwx;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AF24606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 15:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AF24606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TeSFdiwx
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cded3aee68bso1062204a12.0
        for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 07:28:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797175737; x=1797780537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uHILpTVLNuCfLvPB/AF8vppNJnlUkmpPZiHV3o4da84=;
        b=TeSFdiwxeu/8Z+Ep6ciFvuXiTWzuBgYf7IaKpwJ9eUod4nkRNLx+nL1nmoD9sYztHT
         5+1emo+GLNgpze4RRlqaHyxGa5JQYntifsZvyVXPorCuIHgiyozAnmvZeMpa+U+TDijq
         PK/E2jzzr85r1T4zBakiBbVFiwP4uFdEG3KvIQmMUdfuIWu7r6n83SfIjSAcaQEFiDsT
         8Mpie7OrZovs7/JFY0cfPMqUl64nPDTRCZ1Z2cJkRitukYPeRiY1SgTNXNPjk5OnGqmk
         dcnKFjNEM67w1g1dP9RcHh7/0w0/6Ut8hwmxjzNTbF4r0k1/cwiLNyfe6dYhojOhqFq8
         msXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175737; x=1797780537;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uHILpTVLNuCfLvPB/AF8vppNJnlUkmpPZiHV3o4da84=;
        b=mc0CT1I3GTx8CfKaY7XoJRdd1DwuYaZgUvy5eG+ei5obc9lb8JGXu7CJlMRK9ejgMN
         2FAWSTuSuoIweKFft0E6/U/8xjEY2+XfVn2enGjqCOVikP0BB3ZzbEKOblHMK4z3nMbF
         S1qsa9xc4y7skU7IzvPevxsj9lkBke4KeydBuV5DqfitriGn7YJYHv5TE6eF7d6O5bO2
         ppqvDKfAgnPY8ilLmSGvptOhA/8Up9mAk4kkOohjjOHfUi4OjC1qESOIRCGSgMMu4XxH
         aU3/1S+y6kKSkpUVDQ3b1dbNH2KXJtLEXn4+9y2SYrPlmsArCUIC/4szoOiqjbyPweDk
         vLjQ==
X-Forwarded-Encrypted: i=1; AL+hErE61HyPNguQbR13wM1KdNYtfHKK7Y4ddd+6HNWT5ZXjzeQDWzNqQsr7gr97OTHf8dWwpPD0udWmxDbR@vger.kernel.org
X-Gm-Message-State: AB4q+uGkQ358h4tGdFyKIegYLNkHFRbk7VMyUjlT9LBeGWItJY2q+rh6
	TrLtEPTRUOSnBufEC+/IMIM+beQtcYX+fXwIxBbgHLohpm50c04w4v4NJN29uw==
X-Gm-Gg: AZFdTZcuyA8H5mUjOsMKi4DORoJwALN4u4bI5v346ZbMJakoOYZEMlLyvUS95iU2qNE
	42rD6CaTv6OTiGDdVsThA8bYrKkvSvqR8pi4+4Z207QyrRzgBaKWTbXbHlFZ4MaDevei+RK6Jlo
	P6QE47N1rx8+AoYBS05w9FFlbxvBd4mjVQdiPB7XOMo7lt0XqFXiRBWwj6sSOWLAmU57Ezdwm+Q
	C+3jCezmR2ykhzkgb8yX6PnX2n806nOasV/N2NtdAao+/47BxkyIYvnmQmZmo281PJRZcBKbXOM
	EGNdhocbHiG2r/G0iytMy2b1bVjB0epup5nmNrw2iEeUH8pDhqpHoCliKk/Fu/oGptcNtLBpVou
	KsGZoJf4iKTRB95UY5vOo6BRLgCganNCRqylNS5pQ6nD+4QzNp65t+LexlktVKTEP4w3pZA8fii
	bcfnYFr/tL0DCRYId3wwhSAYgf2dtJXE/LH38CO69/w6nXdTDQa0vqS+qcoPiywRycijzhXxssN
	jFxrtd+bzExEO5tt4kXTVHLAnQIVZBRIrZBbPh1f/saBANCcfqNqisHdcce2cfFIx7zaBN+saMn
	EHhemlxO8JJemUYQfzB1Pfg1BtZrjyVlsSCNtnxHNJSZnvZv
X-Received: by 2002:a17:90b:3f8d:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b8dd738941mr2486763a91.7.1797175737294;
        Sun, 13 Dec 2026 07:28:57 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bea50206sm12285815a91.0.2026.12.13.07.28.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 07:28:56 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Hugh Dickins <hughd@google.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH v5 0/2] ext4: punch hole beyond i_size
Date: Sun, 13 Dec 2026 23:28:40 +0800
Message-ID: <20261213152842.56121-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Changes since v4 [1], both in patch 2 and both asked for by Zhang Yi [2]:

- ext4_update_disksize_before_punch() returns early for offset >= size,
  in place of the check in ext4_punch_hole(). Punch hole behaves as in
  v4. Zero range at i_size no longer moves i_disksize ahead of
  writeback; the changelog has an example.
- KUnit: punch preallocated blocks past i_size, and call
  ext4_update_disksize_before_punch() at i_size. Both fail without the
  fix.

Patch 1 is unchanged and has the Reviewed-by tags from Zhang Yi and Jan
Kara.

Tested on v7.4-rc6, x86_64 under QEMU, with 4k blocks, 1k blocks, and 4k
blocks with fast_commit:

- ext4 KUnit: 562 pass. W=1 gives no warnings in inode.c and inode-test.c.
- Punches of [4096, 1 MiB) and [100, 1 MiB) on a 4096-byte file with
  1 MiB preallocated free the blocks past EOF.
- After a 1 MiB append, a punch or a KEEP_SIZE zero range at 1 MiB and a
  shutdown, the file comes back empty. Without the series it comes back
  as 1 MiB of zeros in the zero range case.
- After a punch of [0, s_maxbytes), fsync and a shutdown, the file has
  no blocks.

fstests, groups punch, zero and prealloc, on v7.4-rc6 with and without
the series. Tests that ran, out of 177: 90 with 4k blocks, 89 with 1k
blocks, 90 with 4k blocks and fast_commit, 14 with ^extent,^64bit. The
series adds no failure:

- generic/223 fails with and without it, except with ^extent,^64bit,
  where it does not run.
- The fstests test posted for this bug fails without the series and
  passes with it, again except with ^extent,^64bit.
- generic/703 was skipped. It hangs in this guest without the series too.

Found with the help of our verification tool and the AI coding assistant
Claude. Claude was also used to write the patches, the tests and this
text.

[1] https://marc.info/?l=linux-ext4&m=179631071792879
[2] https://marc.info/?l=linux-ext4&m=179636869267457

Ding Feng (2):
  ext4: fix the fast commit range of a punched hole
  ext4: punch hole beyond i_size

 fs/ext4/inode-test.c | 36 ++++++++++++++++++++++++++++++++----
 fs/ext4/inode.c      | 29 ++++++++++++++++++-----------
 2 files changed, 50 insertions(+), 15 deletions(-)

-- 
2.56.1
