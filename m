Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798113530;
	b=K6Eosp1aT+cSBW5JnX9/MPurgQX6zTHKpLEAV5UB0EImU4BOLtnjaZLBBfLEWxFuLEsT
	 J6rLB4asqAunrI6eDT+DkUC5ql0oIqhSFimtMgAs6AZYHWsbFQpdz8aRu4r+wuQ5WaPMW
	 wuCoZovcDyuZXftmHoCtLuLNyki4oxTVvS4v0xUAh7PCfop+ReIXDbUB/Czrff6FVLuKc
	 9J0CQOIGQtimkNqYJQOImvQVJ0gK65uUH1I4uh1FZwqwqYSPQOIhr/3RMlVqEMkInGzL/
	 jeaPZsZWgvxH2RfXcRlOc+WIS6tyemFI/Jg0+vmFgbesp3pj2eHOEcOBLy98FBO/Khg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798113530;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qbPsJkBniishwWAB0eFyI3F9I1Yu5iyXUIMeEXdvzw4=;
	b=YxGsxZoldF+l2zy1/7WP+vORUd5/R/pEOo0epVx+6S1rYmjh2g7We6nA46mY5/ur5g90
	 5sFH6eNaUFzzDS9aIuT+ndg4xAsPB1O+wJyNn9G0avzHMvizsXojs1wN3hHtgbx6Kfg97
	 ZbvTC2d3sC7q0yQyeSsdup9WheLC4GWYAvxhf3zocIh1acW+9sjYsvBZfkEpjpFY9gc+b
	 qjlMJ9hKCWxkh1Yt0JgNWTiNf2C49pv3YwVtkGrtKbCsVXNIwZs41mZDzmBNuZiSh21gI
	 6llww3fRx2544Xnc6KnOM32nThRawN1+zgZqbtxiGzWMm2psqlY722aRHyAC9KHxJjg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7zhMDBh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9487F606A31A;
	Thu, 24 Dec 2026 11:58:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F7zhMDBh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798113530;
	b=EK+GU16HrYk8dBxBtkSVOV7muXtx+251DnABAjMw7cPrqKJjmrSoPl6Au9bq9IBrLGFa
	 y81+WjOofcwdnkk/BZ0xfVv401u0SrZtWbOom1651R2l2tXEtFf0bRYvpGkSVve14zK1B
	 HBuB9vgdJ3UP5d2PVw29I0L4nrNROtQmGbT/UiRKuiGpVVkhORWaJKEsM657ctAQIBv/4
	 cfDL9Z0LvyjAnF2xcVC4+8SYrNu70yhod49QBnDDjVeRylqk9kO0Q9bxTwnmAeg0NhyWG
	 3EHHKIzxjTD/LimwXLaJe6UsYqWGqp7uB+F/rKhLoht1Pye6D4/2D1kFAC6CJA2FF+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798113530;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=qbPsJkBniishwWAB0eFyI3F9I1Yu5iyXUIMeEXdvzw4=;
	b=XUZBRXa0ebirjff1okobtWj1UH2sAFLCcSbVl/Fy1VZFvupfaKBUQnslYpbDMkTIOuTk
	 XTQL7CLWRWvT6psUYcIeE4C6Lc/Uhkfkoxe3jLh/bq/6RoTNCmNZix3mBt/zM41xoQ6An
	 d54m2ObNfIM/+WhVys3+8kTRR7e3MjgL5ma2Ug4Ta6vHpwhRCm0X4H2EhPD2On+avLjRY
	 uam6ROW74Cxw72DgLTcdLYlDNHr7dwWx3+uubVzbeIPudSXBBkoIVmaH1p0QBfIJBmZec
	 kx7t54uP2tCZnN3xF4Q1WjabussLbjfK06btfLMDN1nmVJxgmq+Xlxdzg9a5sb3QYrg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A6FD81F000D9;
	Thu, 24 Dec 2026 11:58:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798113530;
	bh=qbPsJkBniishwWAB0eFyI3F9I1Yu5iyXUIMeEXdvzw4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=F7zhMDBh2B/xedhgBE+nS4cBYe40bhEPRTlI3xFnk1FxlINkJC6oo0dPeS5Gkxk/C
	 1Lp7gCNKfhqHkhjSpx0oXwD5wTt9EP93eFaVGwUVE0uTmx9qEXsd3rHAi1RXIMThFZ
	 nN/EstrRcGwgH8ezoTt4rfCFEdm0wfXlLHtdGnwh3psxSHvUZd7UciHtbpyb/p64NN
	 s99Pj8u0Y5mLTo1bJ2GmHxCHo3zmXgCZ8JXR6qJGy6tEVdV5T+P2S2SdcpL7xzMpih
	 dRY/2uMb2y2QPnwAdTxl38VxDEPjB5DOHrVMl2jMeNWXDC1+/Zjk8A3Pzjto8G6/Bl
	 uAdWnIAQJZIRA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0269E57510;
	Thu, 24 Dec 2026 11:58:49 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Subject: [PATCH 0/3] ext4: fix the buddy cache of groups with a faulty
 block bitmap
Date: Thu, 24 Dec 2026 20:58:48 +0900
Message-Id: <20261224-mb-faulty-bitmap-v1-0-ef15dd836a4d@samsung.com>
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
X-B4-Tracking: v=1; b=H4sIAPgILWsC/x3MSwqAMAwA0atI1gY0SCleRVykmmrAH62KIt7d4
 vItZh6IElQi1NkDQU6Nui4JZZ5BN/IyCGqfDFSQKYkqnB16Pqb9Rqf7zBuSZ8vG+YKsQMq2IF6
 vf9m07/sB7e839GIAAAA=
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>, Lukas Czerner <lukas@czerner.cz>, 
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, pdaejun@gmail.com, 
 stable@vger.kernel.org, Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798113528; l=1275;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=j2m9fRqMncUb+2ncJMXgK8QfvuZD6u/TKRRaLPLUaYU=;
 b=OsipNNFeoCHb8CH5kW4ffxaV/ZPL7tJQn99DxelJhZZiurin0XO9Y3SXxALoCoLrh0v3UN1fq
 XPRD3e1m7vaAVIMDvr+vRkYDvnRAwJY5knu49pI8tBXEjapj/IyN1NI
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com

A block bitmap that cannot be read or verified can expose stale memory
to user space, and can make valid groups next to it unusable. Patch 2
needs patch 1. Patch 3 adds KUnit tests.

In 2020, Jan Kara wrote that it looks like a bug that the folio becomes
uptodate after a failed read:
https://lore.kernel.org/20200417095019.GD12234@quack2.suse.cz
The series keeps that, because the valid groups in the folio and FITRIM
need it.

Tested with 1KiB and 4KiB blocks by failing the bitmap read and by
corrupting the bitmap on disk, also with KASAN and lockdep.

An older race in ext4_wait_block_bitmap(), which can return 0 for a
bitmap that is not verified yet, is not fixed here.

---
Daejun Park (3):
      ext4: don't expose stale data for a group with a faulty bitmap
      ext4: keep valid groups usable next to a faulty bitmap in the cache
      ext4: test the buddy cache of a group with a faulty bitmap

 fs/ext4/mballoc-test.c | 161 +++++++++++++++++++++++++++++++++++++++++++++++++
 fs/ext4/mballoc.c      |  17 +++++-
 2 files changed, 175 insertions(+), 3 deletions(-)
---
base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
change-id: 20261224-mb-faulty-bitmap-2fa8a6bf028e

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


