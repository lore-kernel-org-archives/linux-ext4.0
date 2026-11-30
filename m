Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023908;
	b=QFIAgNX9IW4qzbAfIKO2yjgxjEqfvZZWqycAZNc3v0Pv+cZKbuUCI9cfPL9j6EZoXYk6
	 4u97exADmeRd4WZEwcf35p6yN66sb0VF8JNSVHz7wl0MrmxXm7nT8/oq2GzthFtioHZsK
	 7xWEKOEiBmuspysbnbuyCkPZ941NXdhGteFSQA47kQa6ip+Lkkgf8MXz9EJZr0X3SYEst
	 yhBPNzJbNYwazAg2XPAAQaSKv/18FRf9hubneXrdXIYaSfZzwkP13Jk4L4PVIwVEzh51y
	 XcVW2o5GiPz8t9b1DpnY/g7pox97bhEZ5jgJ/Yd7N7u4XA+YZ/guPvj08+Rx5MANIcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023908;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=cBYcAR23K4EtEcBI55Y39UsZ5z8gN/0rDXkyeyXu4Pg=;
	b=3v5yCdKartFsEcE4FVPyy7+b6LLLPGrxyXT0qMuOSojKDbjZHm2PyCrsK5G6OGAE6clX
	 ijb3LCHze43ThF3iGiMNdc9F+UvrxOxbDHizQjlpmkG0FHIcRLx808fd6HmjwyoaVz3a7
	 7vu1gI96DBxnInX/Kfn1gCduSm4S+RLFLYXFAJS8lT9E2YZ5ECAoCF58AWLMV7gY36y8C
	 y0YjWvTX0kO0TktTLldmzCWwUbIYoouIgyrKct5h8i4lxeywADUZ6/2FJmXj4mPdtgiMI
	 5PYbhOjE3FKLVG9MvQWh63OAShI8GW/eDOug7TJ5auixUlPbfXjQWLLX3wDJOYKCxxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XewABL4b;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84CCC606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 07:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84CCC606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=XewABL4b
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cc758830601so7295891a12.2
        for <linux-ext4@vger.kernel.org>; Sun, 29 Nov 2026 23:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796023908; x=1796628708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cBYcAR23K4EtEcBI55Y39UsZ5z8gN/0rDXkyeyXu4Pg=;
        b=XewABL4bxU6hSnnTJrNdPRE2oZluNpWB5sWLtbYWhOSheQ2wlZye4LT/8ycG0gRkhL
         Ivv5Rvu2I1DHY3YRfMWp0PaPNNSvm6JhK+u8VCee9u45KbXXOGf2ePh4v5BJZfcmr5la
         O0Jpov4UeumekjIgEiw1fGpTpNI9MdvX4BrpGPW2HP5Fbu7Vtjzy4spcs6CIyJptlLFt
         wwE/J/14iK5H+JJSh92J/hBbnhu2NuwMmckEFcLTssisUylHZK1v30UAiolWsZYmVwy6
         iZkxcfuwqaitKMsOEoHISXRIPc498lnus0nugN3vAt40coez7Te+LsyWYYyTlo9A1F+C
         yavg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023908; x=1796628708;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cBYcAR23K4EtEcBI55Y39UsZ5z8gN/0rDXkyeyXu4Pg=;
        b=KQnmW5r9Gd1cX80V5NQjkrJ/vVMeG3PHzVCeEXxunhM7TGGCLDKMHujxw992H7hnLj
         6/PswxZSatX6I4100RvvyEhOosYjLeelwt0ENUDkTE+OUAUEkSwh7QZwjQehwo520Hjm
         tDhAa0Hw8tkOdpHe3w5Fe9tVicZoA5QitQFy4SUpAuTM2arQenFwRaNmiamXLOaNdIFX
         vc0lZNA2jJ8d7mh7C87SKHkr0dBWhCtE5snXAINRkHpjnL8hHe4bfGdLg3m4/Ht9kw76
         PWWAdv6wCyLpkeWPsgtketV8O72lIEFoPhEZA3gFMwpAzZWHzCAQNdpbc0GR9gk5EA/9
         f4hg==
X-Gm-Message-State: APuU4Z98g4wCwLE4mK5foB4ClVB0SXezxZIqqhcGu6fXNBkcL8+szrL0
	icmMxw9CwfX2cEQ6516EkIR8tmW6LeabJSyzltD9H1l2e5wkWcPjZ0PuawciIjAu6HnEO6Ds1BI
	orEUySqo=
X-Gm-Gg: AZFdTZeDTAA7xNvSU88hZyuD6+qxoIw+RMMUi3ZaSrzgTtJDNACobiCNpNdyAShzoOm
	V5kTMHbyTM2FoxujWKop+NfxpWVXhRVOKfKJ7PpUS09V2HhuE0aYhvVD5eAObNV+Dedx2iTPC6V
	r7Uo1b1b9S2uVtVdVq2aSUZYz38AIkwS++FN6g4Mryb/rVrGaVMCqbkRIzbMBXun5Mh9svMl0PW
	24iSmLO2ymFce8LKCgvEYKiO6R8FE2e4sv0oOZ/lnqRaqDzrOu8HnT4sNllORR69ZuiLbCyHoLa
	+QEQmcaGrcDYwOwNhYw20sPMjJUciWe0LNQ9NjQMmW76Gm8cJqra86Du1Ses7yT7g4Gke0C9gwS
	sbhyUWViBo/5knrtSM6x8ygNT3Em2jABpRnacGlmaC7njJ4xzAVsS2PS6idu7YhAk7ouv84aB/7
	V0YPBvV2vF8g4xVfbsaPXKyOvlqZnNV3jfxbEHXfN/nR8fEEXwADDF0WZdkgw692rpRisylDr7t
	pDlRquLYl3+kMvgFf/siHTmcFLPHUQOnBXCO5ozk/+MlbpmuTzINYHVwosKdKTt6FzLKRpgZCkq
	tL10HrcT4Nj2upc0eGKpsJb9bCYzpf98OMg4oECfS3wUBH//ylbGP7dW
X-Received: by 2002:a17:90b:2688:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3b41c97ab4emr31881732a91.51.1796023907701;
        Sun, 29 Nov 2026 23:31:47 -0800 (PST)
Received: from localhost ([116.132.239.208])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578dca0sm54463143a91.2.2026.11.29.23.31.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:31:47 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: yi.zhang@huawei.com,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	riteshh@linux.ibm.com
Subject: [PATCH v4 0/3] ext4: fix buffered writeback error handling
Date: Mon, 30 Nov 2026 15:31:36 +0800
Message-Id: <20261130073139.4183184-1-sunjunchao@bytedance.com>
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

This series fixes error handling and races in ext4 buffer_head writeback.

When the block size is smaller than the folio size, a fatal mapping error
can discard buffers whose mapping has already succeeded, potentially
exposing stale data. On retryable errors, those buffers are submitted,
but cleanup can race with truncation after the partial folio is unlocked
and trigger a BUG_ON by accessing a replacement folio.

Submit the mapped buffers on fatal errors as well, retain the remaining
dirty buffers for later writeback, and record the partial folio's end
before unlocking it so cleanup skips its entire range.

Concurrent updates from writeback and failed-bio completion can also lose
io_end flags. Use atomic bit operations so neither update overwrites the
other.

Sashiko helped identify all three issues addressed by this series.

Changes in v4:
1. Rename release_start to partial_folio_end and clarify the cleanup
   comment, following Zhang Yi's suggestion.

Changes in v3:
1. Simplify the implementation following Zhang Yi's suggestion.
2. Fix the race between partial folio submission and truncation.

Julian Sun (3):
  ext4: fix a race between partial writeback and truncation
  ext4: submit mapped buffers after fatal mapping errors
  ext4: use atomic bitops for io_end flags

 fs/ext4/inode.c   |   89 +++++++++++++++++++++++++++++++++++------------------
 fs/ext4/ext4.h    |   16 ++++------
 fs/ext4/page-io.c |   20 +++++++-----
 3 files changed, 76 insertions(+), 49 deletions(-)

base-commit: aebb7274476403040d582c61478df8f4a7bf9cd3
-- 
2.39.5
