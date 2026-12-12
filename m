Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092489;
	b=BMjUNsfaSyVG2WX/Q5k+YNDbmKm7JQ/fXEncwF4Q9cSQt3v2Ag7A+4fs3fNe5jNWGxPR
	 tqn2rWLkYATtd5nYqvZ1LQee/7DzwkmraJS7kvqiwPixyapcBb1ZcQgof14uQuAjto9/3
	 O1MrT3oib5DfyepOM4BAmPRfbNBMyd11Iw3M2yYEHzmmOhc4FZ+nA+8qHtWf+zye6sRv7
	 9Ot8wdhdeLavNX+kz3FjMH1wmHj1wYOwwfhjF5HmG1UKyLKBIF/zsQ5zRq88f/vs8CLFD
	 c0KJwvRDQcsQvM6iqSvcvy98+qSpIMBYgWjMBA9dkLYhGOOcKvwA3C360jefu2h9Ifg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=rT21+2VXPJR+Yl8As5FpChNbTCp2bLigqzhlxsJQbsk=;
	b=qJDeh4jKOKnpyZ/00UbsQXQkFhY+9K/iiu6ttADTqUEB5yOK6HeR1uWjancOfiv0IFZt
	 WkPOfWCk0dsG9N/lo5I5lfK6US3CD0OmVDTdCQdoOp/wLEFkYZkrojFrxK1m/gOEHVNPV
	 +yTmDbquBtpRxlzTqhk8Cd6BkV+s5I+bcArr7SXs3ZElhfynSTGVvGhCjR6J+La4FeBn1
	 Pk03Ss61BGCYirxss/VksCABkwaUtySf9ulFifMIsG99Yit8ouqNDzwXXoGqtrzy8yYBP
	 abG8NzOaiogN6MrtmSjnhrsIo/BGCWURkN9BaMkwiLn09ZdlQmq2HRu3WRzb08uwG9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKNMrLxE;
	arc=none smtp.remote-ip=74.125.227.132
Received: from mail-pj2-f4.google.com (mail-pj2-f4.google.com [74.125.227.132])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9C98606A325
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 16:21:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9C98606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CKNMrLxE
Received: by mail-pj2-f4.google.com with SMTP id d9443c01a7336-2f066a193bbso20655065ad.0
        for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 08:21:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797092488; x=1797697288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=rT21+2VXPJR+Yl8As5FpChNbTCp2bLigqzhlxsJQbsk=;
        b=CKNMrLxEKndDWRoeRdEwBgZKUFvir7ouFcat7boXzVLRW8dcPS0VN4NOKCxlipHQMH
         8/5uu4L4mFZmkBpZMifr1Y2f4/hQ6QF8GlylEZOiqV9dZSQirP8hPfXJBQ5U8YgFuwiL
         vsjG1g31/u6bJduElhCsBTc+A5TMq9fHMad839ZkQyeTxo3inoMVvHfOQVOVtFJ/A1Ci
         PeWxHIjLEmHFpvSuNg4K1+PPdOWIK94/QqUfe9fg+KhrHSn2CY63B1U5nwB0yzgdPL9W
         8NSNpEKTzxwoxttyl+29vDtCkUOxyO4V9AWZbKnFUmyYb/qlyW/qOqnWd2R9gOu1qDrJ
         VHaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092488; x=1797697288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rT21+2VXPJR+Yl8As5FpChNbTCp2bLigqzhlxsJQbsk=;
        b=G88kjbf4aXa94d7O+o64MENo2QBWJkUqqhACc37K9ysYxOm0uiufkKZX6meS6veDjx
         FXVzk/P8T0umkvz30hQ6bMWHdDi9nFMANytWcUYicgzPMZ5c4f5vco/AwXAmIxvP7weD
         sD9O805xi8TI46gvYSe0v6OPxgbpieSNE7h3LoaLc702NdDLY7pPACHwXGGdlukLxY4b
         VNj8Kwm0BItGX7w7MYsO6t7tA/yXcqimNI3H+YxuJ7OCmhDtARTpaH72itNEZtAGRlzX
         gMxNbTbNklIjGYA8Goz5+J+bSAWiZ+zJGA+KNiykxfJGB10x2lMH8GFUmwsge/5nnv5X
         0/Aw==
X-Gm-Message-State: AB4q+uHDLQjbiMCPu1ZMaIPPD4r0osrY2vgnrNIW9+xShDbCutDioviC
	40gqPeoa4i7eV3sa48CNJXyJedq4iXhvikUBkx+//XSnm8YUenHr8yiUVCteVhjZQ0Q=
X-Gm-Gg: AZFdTZcW6ncpMO6kfpXGy7bwyH4ntj4a8S6t7EFZrkHm7emKgI/dwx0eYIAhgll9rbd
	2RUqlqnf3UDkbyuWrfs2Gkbz+KDDWVOTTJFoDH1PTyZ93Ja/Wco3G9WX5Ut2oIEGm07rdGJYZ2P
	OQuE2Lst00f4umi3zDnhZIDdV8Eg12HYh10JpHasZsVe/iYP7yk6lF7tp6svkkkQqA9Qhyt/teD
	PjDTBQSE6BVoCQPHcdP6i1PIv0O2L0PIergWzNdR0xiFjoSym5DoGoexUBOaXoFDY0ksc++Ap9I
	23QY9vU6Nxh0MpKDbmEXSLixOiDzmZ245sUhl2j3V73udJrQaJrnhq2op+c7R4k/okFgfZjaig1
	5swWscNrEcKA2Uny9vp614/XNsxLXwF6xnYn1L8mzFpmefjwY+qBzDC9YxOpoL+LQnCVz87FkiP
	T5sULCNHnLbBOyLpwFfJWwLKU7IGFVMB9tUEXsYv6OYFaED858dcpkbOXT2W3k78o9L+70SutbT
	w6d0ycIeAlCW0IxWrzU7PlyA4oNvSmEVTxIhWhAbWi/aOPwaTEycANzcwu2XoVRGWoR47TqBu5G
	D5TIWPMdNsoj/ORGNldOltCnpjvmKjb+z8YzVG5Jzg==
X-Received: by 2002:a17:902:e74f:b0:2f0:ea79:1278 with SMTP id d9443c01a7336-2f49f544f72mr16906965ad.24.1797092488260;
        Sat, 12 Dec 2026 08:21:28 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f9dsm5219095ad.23.2026.12.12.08.21.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:21:27 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v4 0/3] ext4: keep the split failure and cover it with kunit
Date: Sat, 12 Dec 2026 16:21:19 +0000
Message-Id: <20261212162122.916869-1-yifeichu24@gmail.com>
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

  # test_split_convert: EXPECTATION FAILED at extents-test.c:455
  split should have failed
  # test_split_convert: EXPECTATION FAILED at extents-test.c:483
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

Changes in v4:

 - 3/3 asserts the return value unconditionally (exp_err, 0 meaning
   success) instead of only when an error is expected.  Noted by the
   sashiko review.

 - 3/3 also records how many times __ext4_ext_dirty() was called and what
   length it saw on the recovery call, so a recovery that only fixes up
   ee_len in memory without dirtying the extent can no longer pass.  Noted
   by the sashiko review (gpt-6.3-astra profile).

 - 2/3: reflow one sentence of the commit message (no code change).

base-commit: 6779b50faa562e6cca1aa6a4649a4d764c6c7e28

Yifei Chu (3):
  ext4: export ext4_free_ext_path() for the kunit tests
  ext4: don't lose the split error when restoring the extent length
  ext4: kunit: test a failed ext4_ext_dirty() while splitting

 fs/ext4/extents-test.c | 62 ++++++++++++++++++++++++++++++++++++++++++
 fs/ext4/extents.c      | 15 +++++++++-
 2 files changed, 76 insertions(+), 1 deletion(-)

