Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890115;
	b=T2feGdb3phbYhtZcheVX/reHyzBP9vM/GzVa9JhsafYhpxYyiA/vzhwRdFEinpoiV/r6
	 5Em75Ru/b3ody5W2uAZfg6H7JD/KjZXLoOvAu412NAEI+6cNa7j/MMECgv3MkY/r9ZYpq
	 EjBLpqWyekdsdBgpDGmR+NPbxwP3YwyZmRraMo7D1g4dyguiqY15Ns9Z2ixg+8otjM2DK
	 X+wCpVjX66Nw5NZk4RsixlXorgNxgYoY0oack2S3gFwyUUu2oCM9QGPyDnyECw3ox1Jes
	 Yoj8njHL4Mx0cR0/tyHovVlRS/PtKyWJ2Zy8WUOggTrUQFgFUPfOtn6y3P2ECBKzGNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Vp2oovwkD+v1VLmazRoFJOQEylGfLD6na/UKxJWn2Tk=;
	b=n6jxp7Hg4kkmtM6K5qmWFKXbtKXrsb5UD9iOBAtqpx1/tWHdzCG22xUCqwTR6zdqPDse
	 6udfJrxdP6sgpwlNvzDvUlqH5CgCcpxSuD/dahFFh0iyp5mVaJvrnBG6iy00iGeVQ1P0H
	 QEM7ahMgDL2OgszEgiWT3R4b9ZZk7XidI50QLXXahDjN0jMfPV5J8vNR08JHAWe7d0fpO
	 u2F6958hugWFLiQOYyf+0tD2QykXLOP17acM7Bl3jdskAdPS2BTeJxPJsNQUQDYJ7c3AJ
	 6gcd8lvVpbWCLB+mSo+n2poJW1t8OUr7xFKjv3sNmulqHIPfbJUMug1YR55dGisSrpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVK6UpEB;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E6E606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 08:08:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E6E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gVK6UpEB
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce17beaecd3so338570a12.1
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 00:08:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796890115; x=1797494915; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vp2oovwkD+v1VLmazRoFJOQEylGfLD6na/UKxJWn2Tk=;
        b=gVK6UpEB5dk1wCTFRFDO/e1QA7GQBzPUN/49SDGAS2Posew6cz1UyhQvTjXrgK0aWw
         nprioFbgqs4GCy60NT4Jx+YnHzfTiq5bDbq+xBtlRCilirMIfFm3Zkw/EBXG9Hjhjpgw
         C5BXujV1/d4Ed5xfFiXqFjXujaS1l7EHsOFDEcEFA8goDwxHkr5cg28xRvjavGjdKBnk
         YsnxEGfNH5849XlYN/6vM0AbZ0rlOwiC3vQH1DNtDGbiWbF/5xBtWZ2SsDM+XiF76cCg
         GdhvSS3OxaX4QFDykE7ooqxWWMQznnELghrxRff+8LleFzWn9PnEiS+iE0DdFqYBTxdB
         7cQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796890115; x=1797494915;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vp2oovwkD+v1VLmazRoFJOQEylGfLD6na/UKxJWn2Tk=;
        b=jg/1exwgv9x39njj4vc00rcF1ZH7sI0tGdUH24RaZcx9gmwVlcC/XMmw7KWryYfht6
         Q/Qmum7xufPH1CyoAP3hgwKrV3IaQpW0FsDFog71ayB1fbH86qnwmOLXcUI+nnASDX7O
         cp5cVY9A4okW3VZaM5dbhf2/TLdZ4mqWMm+Uct0w/1St2vjfE0U3oGwafmZRGPc4eU5k
         bwJao/HN6RFuyiKbHqEyJhqIgNu4LXnosdbGQJ3cafrhF3ggGDh83ER2g9E7SYYzTY2C
         uctSmk/D6YSUyxI1xd1SjwsZCOneucmoEK3Pw4G7Aw1ClOKcG1/pNCuMtTQtSrzUV8Ew
         K4IQ==
X-Gm-Message-State: APuU4Z9C0KAWTewzEtqSgENd7+Vybxw+GJpXGJ9o8S3gmHh5EmbeOHkg
	1TebrhmOd+gxB/J2Ab6B67O1bv/R2TrDMzjKEk1TKIzwzByAyVZwL8cYtJRgwkvDrsmjdA==
X-Gm-Gg: AZFdTZfKU+FUQ9fj6flP4AYmSV8xTJgtVgxPSnFfhhKEGQSitSzzTPtJHqkYA9Yvm6u
	ImASmeIqD/eBkcEr6oFVzw5ZMBDKyCvrlyxtZqvTNx3FL1TlIAQEqz0m00ttiU2lHRAtsBVYFkD
	U4OG3oR/ACTRSqsZB4E05hKTklOQPokslUWGD20UQBAsuhtnLbN0CebLc32XW9E4aWghfKHrQlc
	OXXUDtpLOItfGDRtc2GvsL+RSSud9lpO9n3+iGzBFw8EMele88z5VMnta/MEUJplumbwIv4nxtO
	YIzUUjSrAoHoXneYPAfY6dfYGGhmEWIbef9Wt44IgqMQIzgAjEsFBhpDN7Ur6R51ASm+cHUSE2v
	fpsP+Poutwjj/xi9Qzc/xIjc+g5RWgCoshYxzd3p4QHhe8LV5H91H1k8qgoxxdqfVfoJuFA+mwA
	YJUlDet3DTPejGg1bSvGYS+yelKy9+yOc5UJFGoWeuSHBHjtzs3039g2Kj33kblSgYC4IVsIQ8x
	LNASZZF3gwGuaV68CQAR0ZE+bdXvlDDEaY8gF1ZlLC5wftEb3koSKZFtyOWItTKmK2an+0wnCD2
	E0QZ4WdbaC/7tZ3ONhSfY51y2uO30DrjC/Sk60NgHA==
X-Received: by 2002:a05:6a21:4910:b0:3fb:1bfb:ff24 with SMTP id adf61e73a8af0-41c5c4b2057mr5922872637.46.1796890114578;
        Thu, 10 Dec 2026 00:08:34 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17474f4casm2984963a12.25.2026.12.10.00.08.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 00:08:34 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH 0/2] ext4: keep the split failure and cover it with kunit
Date: Thu, 10 Dec 2026 08:08:28 +0000
Message-Id: <20261210080830.538569-1-yifeichu24@gmail.com>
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

  # test_split_dirty_failure: EXPECTATION FAILED at extents-test.c:1065
  Expected -5 == err, but err == 0 (0x0)
  not ok 1 split fails because the first ext4_ext_dirty() fails

With both patches applied the whole suite passes (verbatim):

  # Totals: pass:31 fail:0 skip:0 total:31
  ok 3 ext4_extents_test

The extra conversion this allows has not been measured on a real
filesystem here, so the claim is limited to what the test checks: the call
must report the error, and it must not shorten the extent.

base-commit: 6779b50faa562e6cca1aa6a4649a4d764c6c7e28

Yifei Chu (2):
  ext4: don't lose the split error when restoring the extent length
  ext4: kunit: test a failed ext4_ext_dirty() while splitting

 fs/ext4/extents-test.c | 82 ++++++++++++++++++++++++++++++++++++++++++
 fs/ext4/extents.c      | 13 +++++--
 2 files changed, 93 insertions(+), 2 deletions(-)

