Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798816242;
	b=4ouCHr5IxStvTDaDARiZHGblLSIEBB25p1XFK7FA7J8744NjyBrurKRkmpZAb4BBsvuC
	 inC4MaTwsyTZJJzLDKnCWjgR5xfOkn8pUVzSauCXcdzczW1StzbWq9+yIzU+vy3jIaLBq
	 DXZXi80DgcT7f9rjLJao2gnf+ozXj/2tQZWGk/s1ONLduMy0bZjxuuVv/Ljhd2dajTyyY
	 24ueSM5gbqrmwTW6IZC6eJv43BNWEMTThpA4ZVtXcfBzLzTZkJSRhoUsLrSouyCbnxkEt
	 Kl6T7IwouMdG5uJ9ebkr3XyLclxSZgrI8bpcX6iJLX2BvD2sZ5n2ZyyxuVQo8r3j/EQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798816242;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=+2p/nuk169QqKo8UkthJ+X5Qn/oLs6FXzsbHWewawXs=;
	b=37La/asulGxPhsochFQSrf+BQ6JCBr2H3H8ddRqW6nHBQmlBtDshTxxZbNurCYUZwajU
	 kb+IdsM+eW0tH4oNXkF5oKj5+tk+2xUPl+xxVMIlQa6gJSE00o3HdWLk30D8s2HOp3adN
	 BOA3ymT4+J3SeHmDQ614kNHzae6p0d1wxvAhKZiYqt9IXrI/fTVUmgPSjeD4wvREojHSt
	 NeeAoWMlrE34mhuNryMhLTaSY/pXtV2oUiCXVDg5Vfion3TWifhP2vC9Afgaiqc7EUrCZ
	 re6FpneemR+pignuWbQDGaJfQV17E6iOcLPQX6iONnjKIxOLfm0Mi3UaQi0phT3vCjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	dkim=pass header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=dp449p9M;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0AD6606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 15:10:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0AD6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=e2b.dev header.i=@e2b.dev header.a=rsa-sha256 header.s=google header.b=dp449p9M
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c5c43be287so5082754e87.2
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 07:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798816240; x=1799421040; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+2p/nuk169QqKo8UkthJ+X5Qn/oLs6FXzsbHWewawXs=;
        b=dp449p9MfYLPgz3ItAkHRJTXS0XdgyPccqOmW33ftf7ZK1BN6i+ImoEOVn7oJBAY9W
         ErEiVgfNCnpe0L/eCUxr6m1JwHa9+nXmsghq99MFs6NYl5kxexP2wbWMeJVoJYZdbBMG
         x9hjnQMhaq/7d54AZR/TeCkfQw1sHxSL2qxl4lnDVNnOzogKl8n4sLy5cPUk6kMUNvZu
         p4tpDWqNwBvsCgKtF8k/bMAbx6egSk36Yq8skEWwrdQs/1p9Kx3jAeunnL3Dkz+tw96O
         V4i1rG35ISlHvLTg+95X8iwwhUcN+zVVTvAq6e8uA6okhZl5AC37Skq6NyboKwop6sq1
         oqdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798816240; x=1799421040;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+2p/nuk169QqKo8UkthJ+X5Qn/oLs6FXzsbHWewawXs=;
        b=cPbqIoi6aaL/Zi8Ig92UEbJTVdGVTCAeFHeGPMJo7hc1X8Yj+fqcoI5k1nD6C+3arn
         2J/YrlS1xJjNHdMwsaV3mP9u35ZIEfHPpRn/Bhx3ebSbuOnZjQthO9/57YajZ0q7Wss7
         vqI2KhT0wMkUDKXL1/bTmSvHZ5VM8ppNEVHXnvU1Nk9oZ7B++lqUOxS9K0dspnRsee/G
         4tReK1D28RbiHdVnWfuPVAvbSb/+TgsKBpSHnfktf2kXUYxP8zt2L/OlWUu7Lg0PnMQh
         7oupgihc5d9KNPidT8nlX6zbRJgKFIqwYCUU1hd90I3fWN+12WnCJh6iK+i6cbM88v18
         L6OA==
X-Forwarded-Encrypted: i=1; AL+hErETR4pH4AzGhXJNBrXyBdXXnIikFbfzSrk9ZXqwoW6X1h/L1E3zUoXTmtUv4TzCd8PC0KJfHKXYeOid@vger.kernel.org
X-Gm-Message-State: AB4q+uFEnk4fKpcpJEoeg5CIFpArc9W2ThIWmYY3vPuUIVKFxHClzPi4
	q6zDy9qKGvIZ6buiqPt1oY/J/DvRCUAZVJlQJr09DwAUSgffX05CFYJRCuJQt41gbTU=
X-Gm-Gg: AZFdTZfiV3XKvtV+UcDFAbUBbTIupSjnWcWr3Xy02DcTNPZ8jiMBrAgErFnICws5z2g
	NMMg2ct6RX/7PrlA0ygLPRSEY1PXMz1Jo9XBUl1cNpQ7O9Tt18ScEybS2AoZf5PEAihxKI09KTY
	wXRGHXFYzmGcU1h4wT1QknJx+YCprNvN1Uotls8tQ5X6gjjZ156b3KEMxj00V1ImmnhWM+rcL0k
	dsRIdIo6Psznk3/cJ3oBayndl2UwscDQx4OTtMusSqfPWb0r0zIi+SFOecSTpyxMUc3RIBvMDwY
	7Y/s2Oeul7q0xWn/fGywATDQafX3gwDSCqJFsft5vRp5DJopXHBtyNzase6xYHkRyZY7FPD570B
	0NFZrnMoAiJ8YIEf+Xp4TRGt9ptA4HXGQa7BMNdHtE5RVNSf7UtVb7z/FvmysU7JdG4pTwabgf0
	BPaSxYYV0in0OOCT9t4qh76F0QaFFvMFqCzhFs/adx0j8S0HPIjBsGqceUQ02ckoUtoh5+AQ05p
	1B0W+PO7ph+3wErUn7qCFmzjlCej0ORZV6j3Z/+s13bh4bt0K0guaQlzaN0SCHOaFFKNOnWviz/
	yoptvpu5dMKPB3/ON85LNI1JaVtK8sYluCWnGU1MbKTgT0XbW3ydpOIrWn+CgE9UxBMatQopnIo
	/qObCHg==
X-Received: by 2002:a05:6512:a511:b0:5c5:dbc5:e88e with SMTP id 2adb3069b0e04-5c5dbc5ed2fmr3986450e87.28.1798816239789;
        Fri, 01 Jan 2027 07:10:39 -0800 (PST)
Received: from fedora.sphynx-tuna.ts.net (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c78d485f23sm78842e87.8.2027.01.01.07.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 07:10:39 -0800 (PST)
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
Subject: [PATCH v4 0/9] ext4: fix data loss in inline data conversion of regular files
Date: Fri,  1 Jan 2027 16:10:23 +0100
Message-ID: <20270101151032.1913906-1-petr.vanek@e2b.dev>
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
ext4_convert_inline_data_to_extent() (patch 6).  Patches 4 and 5 first
fix that helper: it lost data when mapping block 0 failed, and did not
retry on -EAGAIN.  Patch 1 is my earlier checksum fix [1], which the
restore in patch 4 needs; patch 5 is my earlier -EAGAIN fix [2].  The
rest are KUnit updates.

Changes since v3:

  - Patch 3 is new: ext4_convert_inline_data() waits for a running
	 conversion, using a new inode state so that ext4_page_mkwrite()
	 takes xattr_sem only when needed (Jan).
  - Patch 4 is unchanged. I left out Jan's Reviewed-by, since he raised
	 the race that patch 3 fixes after giving it.
  - Patch 6 has a corrected Fixes tag (Sashiko), and drops the new state
	 from ext4_convert_inline_data_nolock(), which only converts
	 directories from then on.

This does not fix all inline data races.  A small buffered write can
still see EXT4_STATE_MAY_INLINE_DATA cleared while page_mkwrite converts
the inode, and dirty a folio of an inode that is inline again.  That race
is there today, and Arbab Haider's series [3] fixes it.  His series needs
a rebase on top of this one.

The -EAGAIN retry in patch 5 can spin until the next commit, because the
handle is sized too small for the extent tree (Sashiko).  The handle size
is a separate problem, which this series does not address.

Qing Zhang's jinode fix [4] is independent and fixes a separate crash on
the same truncate path.

Tested in QEMU: the reproducers in patches 1, 4 and 6, kvm-xfstests
ext4/inline -g quick, also with data=journal (no new failures;
generic/393 now passes), and KUnit after each patch.

AI assistance: Claude Opus via OpenCode analysed the bugs and wrote the
fixes, KUnit test changes, changelogs and tests.  I reviewed the code
and tests, ran the tests myself and checked the results by hand.

v3: https://lore.kernel.org/linux-ext4/20261222082857.734341-1-petr.vanek@e2b.dev/
v2: https://lore.kernel.org/linux-ext4/20261214130526.1892040-1-petr.vanek@e2b.dev/
v1: https://lore.kernel.org/linux-ext4/20261126201258.1553196-1-petr.vanek@e2b.dev/

[1] https://lore.kernel.org/linux-ext4/20261125143841.928615-1-petr.vanek@e2b.dev/
[2] https://lore.kernel.org/linux-ext4/20261130094048.1869586-1-petr.vanek@e2b.dev/
[3] https://lore.kernel.org/linux-ext4/20261126070748.272109-2-arbabhaider649@gmail.com/
[4] https://lore.kernel.org/linux-ext4/20261116054424.62067-1-diasyzhang@tencent.com/

Petr Vaněk (9):
  ext4: recompute the inode checksum after restoring inline data
  ext4: drop KUnit checks tied to how inline data conversion fails
  ext4: wait for a running conversion in ext4_convert_inline_data()
  ext4: restore inline data when converting it to an extent fails
  ext4: retry inline data conversion on -EAGAIN
  ext4: convert regular file inline data through the page cache
  ext4: test that a failed inline data conversion keeps the inline data
  ext4: test that inline data conversion retries on -EAGAIN
  ext4: test inline data conversion through the page cache

 fs/ext4/ext4.h        |   1 +
 fs/ext4/inline-test.c | 157 +++++++++++++++++++++++++++++++++++-------
 fs/ext4/inline.c      |  83 ++++++++++++++++++----
 3 files changed, 201 insertions(+), 40 deletions(-)


base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.56.1

