Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797580808;
	b=hL5j4nPeChCRLJyK6F+BmwxgW7MR2cvSkwbA4vsipa+R4fp2cUt74Ix4uVwKNoJRsVXb
	 2JVKEDW9DsUlpSNwXgB8B8o8WWeuBt2oaw8JyjWnBX4UpLheSNFrtNQ+8trAQFhy4jTnZ
	 0EfSF1B5usX5OwRn6aHt4PqMA2MiGT0TiWbuTpo529XekDc/iKXevVzsjk8PSrvbvq/Vy
	 qiQCr0bJJ8WUMDQRqCv2hsRfWrqHZr1XPVehAAxd2/QiN7L3vLdCSI/A83R7ELG6uqaE5
	 MjpL48bIfXfJOM+BpiW5d/4oaUuz/P+45gCKQr/sOXEZaFc1BBTB374nzhsdVe684Qg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797580808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5Aj/5xDrzp8T9oGcQgoD11d6xjbj2fPWUqicgLvHAeo=;
	b=VWAOh+1XAIcj9Eqv+z+TYHCh5i2+TKfVDj66eukSLSLTmpfLOODEvIWvTue6Vg4C+2DE
	 zKrGWt8Tsz9kLyyWUpus6UaJd+LlAn7aWgX88UJ24pn1YAZUHBtzLPkl/fbPFCNI9nSrt
	 /FBL75ClWeIGXsGUzjmTk61qSZ0Yni/qa+YoEJYD01R3gPHq1DUTXLKlBaL48VmxJOUkl
	 9oQGit4s9zBVfPREGa3Q6s53lpVsNdX4eCq+77lmorRugo7FOe24l6hcEji3Oq/LmsqWN
	 Y/eraslJWPKnC0yzkHexyEcSM+I35zT1O1Wr24Zpm22kTssgMQWBQ1z/7f31whIUTeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=H6zac5b3;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A952606A331
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 08:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A952606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=H6zac5b3
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8b612fd74e1so698878b3a.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 00:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797580808; x=1798185608; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5Aj/5xDrzp8T9oGcQgoD11d6xjbj2fPWUqicgLvHAeo=;
        b=H6zac5b3hnXpXNukNGaz72reTeIJIZrY9NMZjCDQpZ2iWYKp7RQZEw8i2EHUu1kXcm
         YWxlcenWJ2/tO7ShwaHMtwLYnMDO7gtynldDC4o+EnhwOGp4VHKg0GlRXbMAb5XuyXgG
         pwxXTG8uFeh67xb8GwraXCKAxXunIyvZ+nm/k52ecnN6Cu05ItpcnywcEHv+geq13IPl
         1fHTb3Wm2tXutIPhWoxbJY1iiAmNUJIXAYwAhVL6R6502SB9473Bir1YxFAi1yKtRLPD
         ji5QdDUF6B78EjeMceeGR/zigC+GZjUj6jgcLtder+8QL62hsGF+NFnX5I3lePfnlKe1
         qXLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797580808; x=1798185608;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Aj/5xDrzp8T9oGcQgoD11d6xjbj2fPWUqicgLvHAeo=;
        b=uei+gXErfWNgpaS+JM4lQXvXjfapWZqRoW68dcfw0VejDAWZAAYzt93Q59C39/wtFE
         vVtjnB6IKEcsbuoJBjr3uUvfe3+gMKi4VkcgqGQmFZOrnGhEMVojHbbAttclKW8YM8fl
         YWfxjMSpzNMI77NhVHEdjPsggYkn7TTgZ+HJ0Fud8JNMakunfJvNrq1r61YrMrlZIULo
         UoNUvUgMtd37M6NK+YgWCP2xWR7lAs1YhihKMibG/o8N8bPNk9HaXSEGMO9jGvn5Bged
         h90IX+9xqliMw5eIBu5QypNvgLlfYjR+ZKXAWFCPLHUgQ34i43FFpc3jAWcyUmCgyF3h
         IhSw==
X-Gm-Message-State: AB4q+uE86tIiDRiXodCTgcfiMDpWlLf0M8p8F3YPIzvV7hs2vy7CHBPb
	Nw3Go7zbwRDdadXE6A9MM8UVmBf7840JSRB71R+Q4xxLyeOWyDlr3GjtUjlVxChpQonZxUaZlok
	HH6uP+H0=
X-Gm-Gg: AZFdTZccKkxhghF0+Z+gSQkJHhGNZ6hGsQJyQe3PvpEeFN43+upRMkMAPypsJErpPgn
	LoupeXrO3U4f6IAKylOvw/6s3OKKmZfyscLYBaa7s4M4t06HMuI0gn8hAj3ZTyeoum2HjVLQDa9
	HprFJpRcvJWAe/RRNhB1I4PTTUoSfZJfWtyG0M1l4cwjqvNHYMniot5ZdvS4HYE6LF0PRa9WOnY
	KPJ+Jp4GLrch+zqdM/HJbW7AOYCYsNpRiLJoQRYoTJwxLUMdiBPLNqy8gpU7OjQw6RnYgovswN0
	MjXOpb95kSuCfeglD5MHtMVQohdOz+O3cznxTzBZiWsqegf5SMILozyY4POj7uV/zdzJcxCkxlW
	JM11a+GRZ1UI/f8YewOnKsG4okhR1Sz+4cnB0wnPehK9kv/OxyoyL/W7GrEPSjKclbMnEI2vInw
	FIcDB7nAeAO/JoOxmt9xvCf3Daxd2cpeYlsgp/EdLNIkEH6g+1oorNZrrJ1Ueg80k1IGZDBONou
	CpSPdAq+rtQbND8AvLb4rMZL7GPILzAFJZzgyKw15papP0DHd0G1LovEZ28pKfGMLZ+CAWqNdY5
	27dahbc3uv6rGCkOCxBQM8tul/7uFHHBUKeZSa4lGOHSgWEbxU19kFdC
X-Received: by 2002:a05:6a00:844:b0:8e1:7f90:1c13 with SMTP id d2e1a72fcca58-8f21112d673mr3509878b3a.49.1797580807558;
        Fri, 18 Dec 2026 00:00:07 -0800 (PST)
Received: from localhost ([116.132.239.106])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703c94sm10227069b3a.15.2026.12.18.00.00.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:00:07 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com
Subject: [PATCH v2 0/2] ext4, jbd2: avoid fast commit deadlock with jbd2_journal_lock_updates()
Date: Fri, 18 Dec 2026 15:59:59 +0800
Message-Id: <20261218080001.2350423-1-sunjunchao@bytedance.com>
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

This series fixes a three-way deadlock between ext4 fast commit
(JBD2_FAST_COMMIT_ONGOING), jbd2_journal_lock_updates(), and kjournald2.

Changes since v1 [1] (suggested by Jan Kara):
- Patch 1: Remove the j_barrier mutex and turn j_barrier_count into a
  boolean j_blocked flag so jbd2_journal_lock_updates() blocks
  immediately when j_blocked is set.
- Patch 2: Share __jbd2_journal_lock_updates() between
  jbd2_journal_lock_updates() and jbd2_journal_trylock_updates() instead
  of duplicating the waiting logic, and rebase onto v7.4-rc7.

Tested in KVM with concurrent fast commit writers (write/fallocate/fsync)
against EXT4_IOC_CHECKPOINT, online resize2fs, and fsfreeze (65k+ fast
commit ops and 1.4k+ barrier ops with no hangs or warnings).

[1] https://lore.kernel.org/linux-ext4/20261207124324.3081886-1-sunjunchao@bytedance.com/

Julian Sun (2):
  jbd2: replace j_barrier mutex and j_barrier_count with j_blocked
  ext4, jbd2: avoid fast commit deadlock with
    jbd2_journal_lock_updates()

 fs/ext4/fast_commit-test.c |  1 -
 fs/ext4/fast_commit.c      | 24 +++++++++----
 fs/jbd2/journal.c          | 18 ++++++++--
 fs/jbd2/transaction.c      | 74 +++++++++++++++++++++++++-------------
 include/linux/jbd2.h       | 12 +++----
 5 files changed, 85 insertions(+), 44 deletions(-)

-- 
2.39.5

