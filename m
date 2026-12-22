Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797928150;
	b=TH59TesUo8zbIffqhY/bbIN4ndeTsyMqap0Hl1pYJom7eLG3r0l71yMNzV/8mLNfwPPi
	 eLK6lgMhkj48ym5rEozkzrmon08FfJb/VNVWeBKyYwvL19F4K6jSuz6hCeZ9Lk7U2y2zr
	 fGRHIL8aszGjaCf/43FiHoVU1PLIW8EL68X8aaWn0UPJ+7CJ0eDY87wa+ZI9FdaScOdfo
	 bIPDh3Im2haEiFC1SvnGmrGEzpS2coY9UW5phNd6YmdKn/UXqCmD94myzvlA4YLCb/Z+H
	 0CW15he203i8c/FWIJy2y4WMYTw7v376Q/MQ89B6gmaArunD0LhSCf7vEFUOjy+vf8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797928150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=kdZPaDynmde+G01t4yuN3ggrk0jYcPCzxao8sIUKG64=;
	b=wRsCpOQ7HrsqhQPR2hDG4l1WAuN6iWC/6QXidUSoRCZCHmk1wasZ+V1IEQBceUn7dGuC
	 LSldnKGIHdrbVAO2KUj1KsL1Xd1iRPbXlRSMlnYMkLOQS/EU4qUqMm8ef1xJNy1VBon6y
	 dLo5j9PMt0vQCvTJuDM+zfNezS/xMu63aj5EHzaIXO55ueMVqBP9BRqonxLxFUAa7LRxS
	 H4g9vm/g3jZibxhWbwBabFQEprzYmLP0T0wrc6oeEh0JTfmVKm0VgQIvsWVuTpmhzGTSe
	 iT7LvByfJ/M1Hmob1F9ALgJac4YvtdGE4asbigcMdCwJK80zdml3cPrB3paZWYSBiow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=CrmlbmpP;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C882A606A338
	for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 08:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C882A606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=CrmlbmpP
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4efa69d4cc1so314576f8f.0
        for <linux-ext4@vger.kernel.org>; Tue, 22 Dec 2026 00:29:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1797928148; x=1798532948; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kdZPaDynmde+G01t4yuN3ggrk0jYcPCzxao8sIUKG64=;
        b=CrmlbmpP2ZIEtNFaecoqHt3uhAQqSlSHk4DYkY9tTqZXukRwGpP56b3yOYru8/Fcoo
         z8erjV0OnEoNCcqVQKS29qutFYRUWLJqTvsDdVMZwnFw1ipWUfqO1PCjFH618hxq3XoF
         Dk7NmHItThjrVBRxvihNP8w2qiYVSyF1w3VC0B7IUI+AdFrfXfz5LCOL7Mky9yl6wWTb
         2w8IPoH098tZ7YqXNmkz5yF3xeK8afsmXugPlN9x6RR3S3HJokdFRKFxXw7FupJzIc0i
         xApx6NK15dGJpQ9EwMsT1oq7/S04K31+m4jHe0A9ZYyBOWko76Sp+gnPMw7m1s+L4EbM
         ASLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797928148; x=1798532948;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kdZPaDynmde+G01t4yuN3ggrk0jYcPCzxao8sIUKG64=;
        b=ML16zkWG1WcBrNlz4HFa9cz91nySRSS+g93IOYoo0gkbQMShlaH76W5VgcVJUoJKL2
         5sRqia/v4zg757325qryc/jIZsN+zqF6GxMCyVjEqgNlsE4Bwoerl5mUvv10PT57CuWm
         wwAWxVkq9G5pjJ6vbh/9UD/6vbXYn7gZ/T4wej/vCEwD7fNwHotrYgkS9MzdZ48luuJq
         znvqZmK63erJD/fNGUcrp7Xe/sn/IdyMQZUPLHRQ8yvkklMfHUpLNe73il7PsB9USFOg
         OaQTNwUU6eviyFLXaJW3l60TlxoRCn5YGxZjkM95+IOu7fVwlq1R7W0lGY5v8FeoF5nj
         MfBw==
X-Forwarded-Encrypted: i=1; AL+hErHVzuDAwo9kcz9TxRVHXUNR80KjeaNGEiRgdWw9PPOmrf17NpKjNfugjK/r0eclZoydVLX7dcKZDjwx@vger.kernel.org
X-Gm-Message-State: AB4q+uFinZIGnRMAqHuyCaRYGXMOObBiNuL8bY7v0VNU95yO56KArLkk
	QowhFuoD6i5YxKyaFftRcMbYyE+CLISk51zacj75zR2wz/iYddgBURkEWZFX3cG7uJM=
X-Gm-Gg: AZFdTZdrot5M3KDIGuda4wwaYPfOf1u0XIWaVD59MUbne52vz3iBMgkTty1zPHWwcid
	47cE3J5Uvmx5GFZrpsGRg/uRZfDIOq67sR/5m3VvxPqlX3+c7RkjlZlTOhqhrNUzEZlwT1G48Fm
	6Nay9Ysw64blxSx/Xt6AAVi5+lcqjONGkhA4t2WhrK83a1dZZrW+L4dirD0xeOpJGFjwYu5k1c7
	IqS6iMUHkF4XZlfBnN1ndweiSByJ3DNxxh59VHLQN6Ou+uRNxAc6xtMLEEURYvU8MSvW5mjF/2I
	wuKVX2D3KpDswiGnhvIX34i3k2pnhxNI/e/Y3eE/Xy/xvBPHRs7Od6PdN8CDvbMWAUEdQdIiFCz
	viIo2emjQ4LEcqhKzBq0DRbv6pYiJ9nH09mF+IKBXCmNUdl7g+57yHQbvTBkQEAWmeds0hydfsq
	hvgNX4IZsmutXdKvD2TNpcSlB+zZRiDOOIipOOb4Q09AkFAKTr/UPZv2TLdrMl1yi8K4Xp508V3
	lJjMLU0BBHwtygPPxwdN9Dazd7gMI33djxsy4d+Hfgf5VHZN6e/3P5Cl6y8iAPuX9eDEIuAG5yr
	BoikDoCHYmvSPEFTHG1UYmKmSB7UyFRCdb4lXBomkurXfvXN9Qb/ZHP3o5vf2MZPbX+TpnE=
X-Received: by 2002:a05:6000:2b85:b0:4e8:8dcf:f279 with SMTP id ffacd0b85a97d-4eff7c2258dmr2552734f8f.22.1797928148040;
        Tue, 22 Dec 2026 00:29:08 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net ([2a02:8308:397:e200:f9e9:8bad:f8cc:87a3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee238c2f9sm23186865f8f.57.2026.12.22.00.29.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:29:07 -0800 (PST)
From: =?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>
Cc: Deepanshu Kartikey <kartikey406@gmail.com>,
	Arbab Haider <arbabhaider649@gmail.com>,
	Qing Zhang <diasyzhangqing@gmail.com>,
	Lingxing Guo <lingxing.guo@linux.dev>,
	linux-ext4@vger.kernel.org,
	=?UTF-8?q?Petr=20Van=C4=9Bk?= <petr.vanek@e2b.dev>
Subject: [PATCH v3 0/8] ext4: fix data loss in inline data conversion of regular files
Date: Tue, 22 Dec 2026 09:28:49 +0100
Message-ID: <20261222082857.734341-1-petr.vanek@e2b.dev>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Converting a regular file's inline data to a block journals the data as
metadata, and a later checkpoint can overwrite the file's newer writes
with that stale copy.  Since ed9356a30e59, every truncate that grows an
inline file does this.

As Jan suggested on v1, regular files now use the existing helper
ext4_convert_inline_data_to_extent() (patch 5).  Patches 3 and 4 first
fix that helper: it lost data when mapping block 0 failed, and did not
retry on -EAGAIN.  Patch 1 is my earlier checksum fix [1], which the
restore in patch 3 needs; patch 4 is my earlier -EAGAIN fix [2].  The
rest are KUnit updates.

Changes since v2:

  - Patch 3 restores the inline data from folio 0 instead of a copy
	 (Jan).
  - Patch 5 keeps the unwritten extent with dioread_nolock (Jan), and
	 gives an empty inline file no block: in v2, fallocate(KEEP_SIZE) on
	 one exposed stale data (Sashiko).  Patch 8 tests it.

Qing Zhang's jinode fix [3] is independent and fixes a separate crash on
the same truncate path.  Arbab Haider's race fixes [4] conflict with
patches 3 and 5; the MAY_INLINE_DATA race he fixes in the old conversion
now applies to this helper too.  Lingxing Guo's fast commit fix [5] is
also independent and applies on top of this series.

Tested in QEMU: the reproducers in patches 1, 3 and 5, kvm-xfstests
ext4/inline -g quick, also with data=journal (no new failures;
generic/393 now passes), and KUnit after each patch.

AI assistance: Claude Opus via OpenCode analysed the bugs and wrote the
fixes, KUnit test changes, changelogs and tests.  I reviewed the code
and tests, ran the tests myself and checked the results by hand.

v2: https://lore.kernel.org/linux-ext4/20261214130526.1892040-1-petr.vanek@e2b.dev/
v1: https://lore.kernel.org/linux-ext4/20261126201258.1553196-1-petr.vanek@e2b.dev/

[1] https://lore.kernel.org/linux-ext4/20261125143841.928615-1-petr.vanek@e2b.dev/
[2] https://lore.kernel.org/linux-ext4/20261130094048.1869586-1-petr.vanek@e2b.dev/
[3] https://lore.kernel.org/linux-ext4/20261116054424.62067-1-diasyzhang@tencent.com/
[4] https://lore.kernel.org/linux-ext4/20261126070748.272109-2-arbabhaider649@gmail.com/
[5] https://lore.kernel.org/linux-ext4/20261207123453.915681-1-lingxing.guo@linux.dev/

Petr Vaněk (8):
  ext4: recompute the inode checksum after restoring inline data
  ext4: drop KUnit checks tied to how inline data conversion fails
  ext4: restore inline data when converting it to an extent fails
  ext4: retry inline data conversion on -EAGAIN
  ext4: convert regular file inline data through the page cache
  ext4: test that a failed inline data conversion keeps the inline data
  ext4: test that inline data conversion retries on -EAGAIN
  ext4: test inline data conversion through the page cache

 fs/ext4/inline-test.c | 157 +++++++++++++++++++++++++++++++++++-------
 fs/ext4/inline.c      |  49 +++++++++----
 2 files changed, 169 insertions(+), 37 deletions(-)


base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.56.1

