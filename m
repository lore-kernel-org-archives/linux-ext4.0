Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798712882;
	b=GbNac9HFVKx31oTN9Cofv/7gg/MiBSn4t0eFwUKvjP9XHCK9idN+KyaUMzpwhFr+2JOW
	 X+BA5DiJomVg9EmhOZgijiZCkt/uBjqVP0tTjEWdujfS8XTxBN39ctE5sC1ji0jf4/3St
	 MDSzLvfCS+iGVW/oYMKXYvYne46mtvABPgSwRcxeIEc24OZHos7A8tCHPdEfXzL2cPJHY
	 1lOtGJ63w0h2vq4SRrydoezhgmozSEDr0ucnJRsJLSqOtQuWUq1wvKNQ9yNML3yYAJe1W
	 eTXmoqCaAIRM9kIjdJp905TaeXhkTHvNobrov0vUtIx8XpHzfDZIKLvXVbs/8r1ZIRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798712882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h9zaAmvibV4DBKbRsQoq5jH8+sQWsJeuwWgvv0HyUWg=;
	b=JOtRiczE0cZMZbSSIVJjOyhUK3inHXil1SG9Z3IXmW5gLEWO4FDqVhiQzjleZR1TYeI6
	 Q+nAG2FIbNbKPmXcauzhDAV4BanxVrDDBnUCt6tRRtKCrVQjj+u4uSCgbPEE7hmTEwQAU
	 903kAGEOM24H+aXGrQzKCpt3AXXvhGItxFL+dFqGhOtPyV8SbONt1dAbr2rtQBLXtw4xs
	 9jx6YSjexnv2oq6JAw1F/Q9bpPNgbswVPBoFLvesSduzWGi2EaTa0JKTc7cRVnvIM66KD
	 /Y8zfp5ULNdBXv8P8g7YKMVYr4nO1HAIDejCykDYG6IMpuNIV3b4KrVVxrk5Fl8hhYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CfCp525e;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B71C606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 10:28:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B71C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=CfCp525e
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f717c964faso64251765ad.2
        for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 02:28:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1798712881; x=1799317681; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9zaAmvibV4DBKbRsQoq5jH8+sQWsJeuwWgvv0HyUWg=;
        b=CfCp525eTJe55ZyYt2NZhtHqrml/tx+eAc0EpA09lBke7Y+Xsfjiy0neVVcUMfmKqD
         S8ncb6USPMHvJMwJFPxUntL8V/vuaPuLMSF5U/rjgJ8n9Zt+oxxGq+27wF/Omp9x9JOz
         xbEV3Yl239Wb5OmK5JPbfcIOIcb01PbR1btGX5dYgetDe1rtlgvF6puhphGeytr8ASWz
         mog1taa28Sn57oiObNjsU6qM6Fd7rwZ3V0QdHKHcAV6gX4qnRD/JgeLxif50ZiTXpgtm
         gHHqsiOVEuZb1XVy8t1oVNyAWsPbms5eJBoqDsJNiqGtwlNctrHeMq6FLVeodZQKs4n7
         ZoNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798712881; x=1799317681;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9zaAmvibV4DBKbRsQoq5jH8+sQWsJeuwWgvv0HyUWg=;
        b=0YZHlv9PdKqRRd91wox6VGHWmQce7QmRxr7dl2gq+SyUU66Tip6Cx+hhEx511SrRPW
         1uiH0D/nybOd8Nj2rIvte/pHAZJshYdYkaf32FjYjDfREqgKyVIxfdu8RWgp8JJgliBl
         Ke4TMy1p3cw5wtkboWH2friWK764280eq46yZFj0mRLbfobE6QMH+z1Ap/wtpFhzOT38
         2Oq5O79o8XQgP3y9ZRR/kHfpnTFe0XRHZj1mOyLHmknY+gwbGvJxRhhLoOa/yDNwMmC9
         rvqyg0BlWIxnmr4ZONrrWNNS8ynG0DldQYdB5O2W1djC6QIeOuH3Esats/koR/4xPT9K
         CBWA==
X-Forwarded-Encrypted: i=1; AL+hErHrXREaHZ5a1TmOzp1pyQlTqh987CIzT12P1yCn7mGOmysSx7VISrZxuIvYcHQFBTIJPbtPXgAslPiW@vger.kernel.org
X-Gm-Message-State: AB4q+uE50o6mu62QEBRPOykO99C6VNnOIfORMda4ZqS08o8eSxKZkUvS
	glh1lXA4oxp5UtAtl/zkuQNT3H9sT+oIei0BlvoRjt1CfsrXJTNN/iER39HDemoqX7k=
X-Gm-Gg: AZFdTZfegAxRTefO8R4LxSxCVH0GKUjzW0GUUctpsBqlZTCCphWYt2o7M8hT/d/55eO
	VyMyuMXmHRnmIhbuDyuUkRtFMqDBKY2pn0hZqRExxHMbTmULyByyo2I5DoJz8eTvTC75doKP6Np
	IgudRzvEMbViMNRdQ0pqdmpkT6DLaX+L11uff6M6Am8C7Oa/5YmOYxvkcOHbHkECbNY19sBTONM
	YXICpwZH5lKuWv7ovEqVtf5JjSFUAzlXq7rCQYirnnQz0mn9nbSsbmfNIuMAhvUDExNeA1SuJUu
	wuVN2GFNNoEbO0iL8qlINOexHW2s4rUKS8TAZVthqZMFLhIyIxAsPwb1d7GUapUS7PaKvRJN7dH
	xE5VBs9xFuoHd6mWnvCKaYKlsxdL5usiuKRXAD3d7a0qM0OaLvanc9H3dA5zXbKHdcVg5Ous6pb
	1aBULQ695dnSk5kI/5J3P5ItdvEMseWWrukK9BXurVPxjm2pOpHaEHTNxgwLufORROW7/oV7fJN
	ggUCCbiRc0q5rndGjYzo/Hi+9y7fbYnglfFL9wzQiaisLWJzBBdKbl4owWTISyytUP74MCQwBMN
	5VLT5YUIz9CdDVHmhMjXrDnDPGk/wyMh4U2/E0s7Xh4XM0/HZi6NHAc=
X-Received: by 2002:a17:902:c952:b0:2f7:70e4:88f5 with SMTP id d9443c01a7336-2f7722f82f5mr236977085ad.16.1798712880815;
        Thu, 31 Dec 2026 02:28:00 -0800 (PST)
Received: from localhost ([116.132.239.79])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58d8ad16esm248160485ad.60.2026.12.31.02.27.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:28:00 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: tytso@mit.edu,
	linux-ext4@vger.kernel.org
Cc: vlad@drpetric.com,
	jack@suse.cz,
	libaokun@linux.alibaba.com,
	yi.zhang@huawei.com,
	ojaswin@linux.ibm.com,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/2] ext4: fix silent zero pages near ENOSPC under delalloc + dioread_nolock
Date: Thu, 31 Dec 2026 18:27:54 +0800
Message-Id: <20261231102756.2988662-1-sunjunchao@bytedance.com>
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

This series fixes the silent data corruption (zero pages read back after
drop_caches with no write()/syncfs() or dmesg error) reported by Vlad
Petric under delalloc + dioread_nolock near ENOSPC [1].

Two independent issues combine to cause this:

1. End-IO unwritten extent conversion (ext4_convert_unwritten_extents_endio())
   falls back to zeroing surrounding blocks on split failure, silently
   overwriting live data written by adjacent io_ends or parallel DIO
   and marking the whole extent written.
2. Uncommitted freed blocks (s_mb_free_pending) are added to
   s_freeclusters_counter before transaction commit, allowing regular
   data and non-reserved allocations to drain the physical buddy bitmaps
   below s_resv_clusters and causing transient -ENOSPC in end-IO
   metadata splits.

Please see the individual commit messages for details and design
tradeoffs.

Tested with the reported ext4-full-repro.py script (300 MB ext4, default
options, 25 rounds) on v7.4-rc7:
- Unpatched: fails on rep 0 with silent zero blocks and no dmesg errors.
- Patched (1 + 2): 25/25 rounds pass ("ok 25") with no dmesg errors.

[1] https://lore.kernel.org/linux-ext4/CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com/

Julian Sun (2):
  ext4: do not zeroout unwritten extents during end-IO conversion
  ext4: preserve physical s_resv_clusters while frees are pending

 fs/ext4/extents.c  | 28 +++++++++++++++++++---------
 fs/ext4/indirect.c |  3 ++-
 fs/ext4/mballoc.c  | 46 ++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 67 insertions(+), 10 deletions(-)

-- 
2.39.5

