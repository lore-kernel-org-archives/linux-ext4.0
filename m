Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998822;
	b=FzJ6XM+nGyD1leC36+80He+bZt/nnLX19Jjj3hp6Cecd0HLs7ZHQ0NB6W16TWLRMSFbR
	 SQHA+Pb3H4KkRk1+iZSPIBq/JKdtNKTzFvmqsVza7cT6rQkSXl0huAGRV5Nvu8nyyEoxr
	 M8EdPU3n8luvXO7RobFUUeIhMPlKEOPJ6HHdeB9CV7UrBHbAIQhwkWzRdd9VQLhDT6K/K
	 I7EGiBiORM72wnXKFU6aMJgSfVei7gtDgqFEqvRn4wsWU6EToE3ntRGHtIQdLvolXOfUh
	 FSwBK4ahrS5R4old7qLL7qTQz7qr0C2leJI4dyCpCC6O2l65Svp7XyEEraq3DgDrY2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9QZxcyAwMAgh5ZyzvyEAwDHYJSCiSqxl0VTSHTCwD5A=;
	b=AeTPToViLW9VMNLQEJwINz3h3SGZTqs1WewmG8XBynUdhS4pHGzHHGiEErdPra1HXe6t
	 BXk4kQE+WDbQbddXsiJGVkLKv3RCCqKEiV4PidcyUkTQaD+c2Ozx0rcTXQ93jvKswJYqQ
	 Pf4FYyEXMJuxU23KlJ1K7qE5EfRfRc//e708I1GvFFNTzmAf65JO3TXoZ241NrNkDrESj
	 Hy+Nx5pwz+4+PxhH/I/Ip5H069FSWETUVkc17nVD6Fer6KJFAHqUnm9/CyLheseQ8BlnZ
	 wj8+fnA++Y0NgDc9gH26uL+xP1FMQJ8n6xDCbEQDbFtzBrIQWXf2kkVkKGUSDpRmPqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0Rh122F;
	arc=none smtp.remote-ip=74.125.227.131
Received: from mail-pj2-f3.google.com (mail-pj2-f3.google.com [74.125.227.131])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15010606A32E
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 14:20:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15010606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=I0Rh122F
Received: by mail-pj2-f3.google.com with SMTP id 98e67ed59e1d1-3b56fd1ac34so20809a91.1
        for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 06:20:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998821; x=1797603621; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9QZxcyAwMAgh5ZyzvyEAwDHYJSCiSqxl0VTSHTCwD5A=;
        b=I0Rh122F0lCQ1wNiWvVqztEHqMSQGabtfYdLBoL7V/vHUlDL0j0nzuacR9vohk1Aq1
         Ah6xtGwkzqCSb7SkPhom/j3QrRe+4eE7x6YODLiUxe4r6+xBZo10iaGgOc5CdJS1hyRg
         fxow2T2n1mQNXeJEAAYfmywgxZNoRsx+rFWo+nCzSd+pCywGsdFfxlE6OlCMmWnSvfz0
         EEZPttCb44QWQPAinAuM0/hnECrXEDTw+0QUSZM6b0XWXIwmOTFoPDiYJ1DOl6cbofTD
         ln/w92EexN1Vq695giruh7Kuk3EHo7Vc1NLs8xhVsTU9Es5sTBNsbcQ/CjhTVPGp/nY4
         A1Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998821; x=1797603621;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9QZxcyAwMAgh5ZyzvyEAwDHYJSCiSqxl0VTSHTCwD5A=;
        b=VPVRsaeFdnvbasMsJgp36ZqhW7XHoiND1RYXrACw6VX2YBUZhAHtTG6xQPIrM3FD8G
         mL+x8jKbukQMwIARJACa7pYqtXwj4WlSttG9t64Spo+umQNREwkYUYCYJ+QFrBrRavdW
         YjfjOWMRE3E1qngwEDpKm/TkSZREKfUA8yvulTULrsFrpFOvGNwKujLve9aeN99aKDW6
         Wo8gY0IdG4NkjIMcqod70fIK94WDIUvhUTdn4UQjXt9cKFAb6tSQf7ZQk0RRmmbkbQZd
         xnBzzX0qX0FNjz8Kek1p78/tvOdYrrUJt6lUBP3AawDIoyUfznSdYgSjcwwWxyvYTebN
         VHog==
X-Gm-Message-State: AB4q+uGou4hSCCaox3+p/cuFC+XBPh7fqXXDnajZaAM63xagKUsTCQwo
	86NeAbbJ1hMIJYVMF+I+osnWgWymLLnvaSnupy6DaeSs2JUKTEmLtCkZOdwFJySjIK8=
X-Gm-Gg: AZFdTZdu1G1ckVAhiDINl1Cg44eprebH/gf52WWC1hSbjaAF+iZTSgXB+bEJrJMmL1H
	Eywr+uje/RrV3l7y+J6xI1J80HS5mdTa7Sz4RVnfqv630VOgucoP0/P1YKUxP8C4WTnP/vWoOjQ
	3kwnm8YEo5yuf5rqopT+1jLWkytypsyngsfMNUKTbvhD38aa1FQ3ypfkC/+kNFvc3vyygrxKZax
	zgPgYT33areeZG2HuhPva6oHT6zBZb98thYDq8mdY1aGuZ1WoVaEwbSiDfZecW9NCagqRVKh4LV
	/LNqAx/y9k+dN0N8HQJ+DSJcwXYnZ9+f6i9vaufgMAqlf52UeznZZIYpeZx7fi2Ef8EBwLZHjGg
	8rARQ9nVrhOZa/zv3/tb3DBHg3reRl5HubhS1EtuA6GpwhAs8LRc9b0WOeb1aC0jB0M53VQ6Ttd
	WZCBGrpOxXp9l99Lrc76AZGxGLe8zVib86jnQSy5AxFyzVj6rFzEJ8jOUloO5YbXxgHsVosVBfa
	M5LlKKk67UYfRaEygp4+8amrOix6PcSnC2FGncMvEH1ZPQyz5d8bHusqE2WdoWBZgSwTLw2Tm3s
	aEPBjk1u/Bg4vlJzpeWhvE+9GRcCT9j0GcqbJShmxg==
X-Received: by 2002:a17:90a:d003:b0:3b8:70b2:456f with SMTP id 98e67ed59e1d1-3b8c2fc01a9mr1158156a91.29.1796998821317;
        Fri, 11 Dec 2026 06:20:21 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm3934077a91.4.2026.12.11.06.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:20:20 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v3 0/3] ext4: keep the split failure and cover it with kunit
Date: Fri, 11 Dec 2026 14:20:07 +0000
Message-Id: <20261211142010.720179-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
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

This series stops ext4_split_extent_at() from reporting success when the
extent was not split, and pins the behaviour with a kunit test.

The test drives the failure through the kunit stub: __ext4_ext_dirty()
fails on its first call and succeeds on the second one.  With 2/3 removed
and 1/3 + 3/3 applied it fails (excerpt, path shortened):

  # test_split_convert: EXPECTATION FAILED at extents-test.c:452
  split should have failed
  # test_split_convert: EXPECTATION FAILED at extents-test.c:476
  not ok 1 split fails because the first ext4_ext_dirty() fails

With all three patches applied the whole suite passes (verbatim):

  # Totals: pass:31 fail:0 skip:0 total:31
  ok 3 ext4_extents_test

Reachability: the error is only lost when the first ext4_ext_dirty()
fails while the second one succeeds.  The interesting case is a journal
that has just been aborted: the first call returns -ENOSPC, the second one
-EROFS, and without this fix the caller sees -ENOSPC and can enter the
zeroout fallback, which issues I/O on a filesystem that is read-only by
then.

The extra conversion this allows has not been measured on a real
filesystem here, so the claim is limited to what the test checks: the call
must report the error, and it must not shorten the extent.

Changes in v3:

 - 2/3: a failed write-back of the restored length now takes precedence
   over a transient error from the first ext4_ext_dirty().  Reporting
   -ENOSPC after the journal was aborted would send ext4_split_extent()
   into the zeroout fallback, which issues I/O on a filesystem that is
   read-only by then.  Noted by the sashiko review.

 - 1/3 exports ext4_free_ext_path() for the kunit tests and 3/3 releases
   the path it allocates; the previous version simply avoided the
   unexported symbol.  Noted by the sashiko review.

 - 3/3 expresses the case through the existing test_split_convert() runner
   with a new exp_err field instead of a second runner, so the expected
   extent tree in the parameter table is actually checked.  Noted by the
   sashiko review.

base-commit: 6779b50faa562e6cca1aa6a4649a4d764c6c7e28

Yifei Chu (3):
  ext4: export ext4_free_ext_path() for the kunit tests
  ext4: don't lose the split error when restoring the extent length
  ext4: kunit: test a failed ext4_ext_dirty() while splitting

 fs/ext4/extents-test.c | 54 ++++++++++++++++++++++++++++++++++++++++++
 fs/ext4/extents.c      | 15 +++++++++++-
 2 files changed, 68 insertions(+), 1 deletion(-)

