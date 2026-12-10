Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904760;
	b=W46wNGnKQDgYLKQgobfNc0BrgMAcFzw1GX/rcTSeuHWJtpVvJCD+kxKfgI5TJIIcqKIb
	 vFN8GWJ2aYn1OX9TJbwuu0kWwR6O4uNRNAdKjbmCBCVF8RHbeM1l9Bagz5kC+Fhq+6GUI
	 fWKgu7Ea5ZSalUOs85MjEQLF6EnuCF/oOUNDvI8eCZHuHiN+FnVbo4lX6fi8XQYxlfIEY
	 9kKMV4rrxSElDmS8bIEwzzF6KVtlG6Uav6srQxZIgYjV/NwtnoaZq/hEOZc1EcxPgv0DT
	 csXRGJ+AnUQSLap15SLIW0SdlcSYJ4QP+Q5uyy09A40gSf1A4JBh+mHylE45xymnrpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904760;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=I7uMoxJ3J6V+bfXY8IKs1imU2pGQkCXDwdpM38zWgEA=;
	b=a0riNHtz+Aw48kXcAOGnPwSCz3+vm3j0oYgUPFCS4Nn1ZiHrxs6NjXVoWUHT7srQ/PAn
	 KGY6vpf2aM5Lnt26u/y15iIRsge6/WN57CKUyMffR0Ef/KsPgdrlEkbZ+sJnYE8xrXWS1
	 G2hZoI38LFiCbNJAnyCBOtxOMxcPvDPuO5BM9hjAQZuMWuj8SYsy1LCRIUSOqEMreXc56
	 zY06lOTPAmnp1HYV1BnOGjxsGtujrQGmefY7l/8cCmiF9BmDDEXVQ5Pf1E0YGWN2JoihG
	 gDMw4bDaiPOtQuxk3ma8S09E9KT8XQrtxWuC8+mu3VHOr27bbKN/YW5qZmy2zfUBDTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBksPIeh;
	arc=none smtp.remote-ip=74.125.227.130
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93412606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 12:12:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93412606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bBksPIeh
Received: by mail-pj2-f2.google.com with SMTP id d9443c01a7336-2f45440bab6so3368935ad.0
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 04:12:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904759; x=1797509559; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=I7uMoxJ3J6V+bfXY8IKs1imU2pGQkCXDwdpM38zWgEA=;
        b=bBksPIehak3Nv7X2bIn1RP6+bqAkkniuFLySlx03aw2y3xqrmCqCZqPLdLBGXMtNgg
         gN1IvlAuGOvZ28zo01b8OpY0kBr6fc7lNXprzz99uC3XqT+nDcuYcGZqtWjraYTv3EU1
         KRfpvKmMIS8cv7LWgZcaDEI6KsLlfTB+WqZzwCzIPl9ms9MsL2ocX6hvNu37rn9b06lr
         p98MrLPuOVBlNisNZVCTmosIwislzEhRVi+ifVROBNWoDqL3rsfwzsEayw4seo3uX1ix
         MOtrr9ICIJNDr5wYBnPoJzdFqErFOnb4248QswOtkZoynKsDnf555IHYmQrUff2rC2Du
         WbXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904759; x=1797509559;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7uMoxJ3J6V+bfXY8IKs1imU2pGQkCXDwdpM38zWgEA=;
        b=pcHBSJwaoAjSBwy6CJ0vPmki/MsWZfzvUdP7eACWys/YWUgIz4SWcf2mSHeHDkXlxP
         FxavRxGG/whHGBKqHs5KK4Ez3jENSkAUAN4M6nG/eRkpw5mlaiwPgNX8VUXbixgHunV1
         VsppLndVqMJpg+7YUrQF/c+4HuivhhxtbT1xz5ViKrDVLr+itbHjx0NP5x0PVCwxBc+L
         o4piz/BHDMFvk+Ly5PbgLinm1z+bq6oPG9S0yG5617LYtJb+7WmdPuYJwLo5RukUYZhp
         akYf5HGIolX4GaFScSUbjGoaYmQ2RjeDSWKxQYezLkuH03d5JtcIDv7FnzCL8PlndZmm
         mCEg==
X-Gm-Message-State: APuU4Z9L6iZxWpSY1GkoEGOdcE60P9hm6hZnIkoe65K09ZKKJ8hQAiUT
	tbJtzA4/8sO1g+O5+uaGLYdDEG/h5ZKI0M149SSfSKI4F8QU2QGGOctKqE4jAsikSWQ=
X-Gm-Gg: AZFdTZctVlq4JoSqR1y2B/yXrFgbQELXGWpU6gC4UMYZ1liAb6ihvI8XwYN1C/FReb5
	B09jaWWciHcgNU33ZC6Dte1zA6D421MRV2oqs8+mssSIaF6hCtUixmKFCLDmqx9xEvfyeXIlGzp
	74OuS9oN0N2/VAtmWs0zsvknsQisIVX6lm7U2jEvcWraXqJOK8DlNTIYUlocz0QOuDfEBcfRwl4
	NL0t5M0nD86OiIDtxWyzEtUAJInFmfBv0KtGwN3RywYmSFODvijfTW2PdDrI80Rn5kYAmLXughx
	/oXiFb0RZvuw8zzLcXvPZU/jz001SksGrzWu5fmktuYxN3oUOo8P9nfMfiGMqK7WuVDNoY+Kvum
	gUwzB6KiWhwJtY5dDWK00w3Is9avrLFMY4Y/0UOXAtppTECWhsi4swA0JqQIXnDtgDYjhPg7fbb
	bGqktQlUdnDVgQWah8CumeXZv5Cxpyk8Yi9o99zXCw5yt6nck2M3IhVJ8rdcD7L7K7qj3KFFh2K
	ufa/3DLflkJRDjLkpSLVchCT9qokT5GE/ZUU1zGUlKwGd9mNrMZEdg3F8s5ltCg9vjwUKXJCsMm
	Xv1r/b+RTW9ttoZ5I7wY8gqZSKqTfw9q8lVKzwBATg==
X-Received: by 2002:a05:6a21:60c3:b0:3e1:c805:45c7 with SMTP id adf61e73a8af0-41c5a708ac9mr5927253637.29.1796904758830;
        Thu, 10 Dec 2026 04:12:38 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475a365sm3375564a12.28.2026.12.10.04.12.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:12:38 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v2 0/2] ext4: keep the split failure and cover it with kunit
Date: Thu, 10 Dec 2026 12:12:26 +0000
Message-Id: <20261210121228.584946-1-yifeichu24@gmail.com>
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
fails on its first call and succeeds on the second one.  With 1/2 removed
and 2/2 applied it fails (excerpt, path shortened):

  # test_split_dirty_failure: EXPECTATION FAILED at extents-test.c:1063
  Expected -5 == err, but err == 0 (0x0)
  not ok 1 split fails because the first ext4_ext_dirty() fails

With both patches applied the whole suite passes (verbatim):

  # Totals: pass:31 fail:0 skip:0 total:31
  ok 3 ext4_extents_test

The extra conversion this allows has not been measured on a real
filesystem here, so the claim is limited to what the test checks: the call
must report the error, and it must not shorten the extent.

Changes in v2:

 - Fix the Fixes: tag.  The err assignment at fix_extent_len came with
   commit a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
   rather than with the 2008 ENOSPC commit, which only added the label and
   an unassigned ext4_ext_dirty() call.  Noted by the sashiko review.

 - Drop the ext4_free_ext_path() calls from the test.  That symbol is not
   exported for the kunit test module, so calling it would break
   CONFIG_EXT4_KUNIT_TESTS=m; like the other tests in the file, the new
   test leaves the path allocated.  Noted by the sashiko review.

base-commit: 6779b50faa562e6cca1aa6a4649a4d764c6c7e28

Yifei Chu (2):
  ext4: don't lose the split error when restoring the extent length
  ext4: kunit: test a failed ext4_ext_dirty() while splitting

 fs/ext4/extents-test.c | 79 ++++++++++++++++++++++++++++++++++++++++++
 fs/ext4/extents.c      | 13 +++++--
 2 files changed, 90 insertions(+), 2 deletions(-)

