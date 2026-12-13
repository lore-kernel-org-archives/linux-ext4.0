Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139576;
	b=kvuEm8zqKLq06tikjYbkmvG7lsztnvqkYIOfU601IBTcowZP893Tbboa/80usc2lbpGZ
	 0a9WgnfbYpOO+K0IecepCZ54FthKEGIrfGXk4DIs0lFn2i2DNkDyQslatvawRSd4tXIuH
	 WG+VGYcTwlqAkO7OxAOzX4bVRO1gpI9Pk7HuNMzpbgBeZcJ4CrdzQ6y+z0zsJKqipWUrz
	 BMPZkQd439rFJ1Mml9f05b8AjahEkRf8hwGlNwSE1xVVTA+v6CZaCXKjsatg5hjrSS+ie
	 LxoKtOI05VIWlW+t0q7og5ViiXGTwu8Bee/keun8XG5Gh74ZJy0zS1jo2A88vcHEHwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=CSCbp7uzpuyu1CuCH0iCov8rs4q2wWPNBXLylcNWvVs=;
	b=YXHN4RaQTcaxjdB22bEVHgN+mmPun9zDf/6zbuzzjOaUWOZiZn0vNE6roMNjYjRv5ivE
	 6VOsW+bR7u2mhS+yslX7AhyNzv1lVeZe8xxVk8/3kT59LiXaz/E9zXcfvQY9qqeybZuzz
	 coZlyLTQdErV4RWzi7CIl5cwnL+hN1JZxMDK4Irxp3hpUrY1TBixJ7uoEa62zcok7nbPP
	 L3oQ0mY75iuu37TbzDBEIDyE9K4nVRPmQ+g6v6H8zeSF4KwUbeQ6EneSHWhJijlR0V4yx
	 dYPHud5Hgs2vbnC2Bhdphaf+knYIiqqW7yaQmPk9JGZOcPDZj42VDYF330eBtsvea7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=UuOFSpfB;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD7D4606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:26:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD7D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=UuOFSpfB
Received: from trampoline.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BD5Q5PU032344
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 00:26:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797139567; bh=CSCbp7uzpuyu1CuCH0iCov8rs4q2wWPNBXLylcNWvVs=;
	h=From:Subject:Date:Message-ID:MIME-Version;
	b=UuOFSpfB37KpCbvCGb7NqlxKd/WCJtBrohH3z1WmHaZ7tSY+DdK4IJSxJoNruo4JY
	 +wfcdOikWLsXvpKfenzgXEECVKHhnU/anB8ZF+5uP8pG3/YqutSfLMN8/glGc0SM8K
	 8G97exDQPhqARAn2Ut85bYV1U+jsasokrkTiwwHpUy9B6Khm1N5dwLsUUlhqavISm2
	 lBw4yW2SkaKSYH71zK2GA8jqLb21X0f9jg1dhU/YP/ARpRafY1ImScq5LRUxftHAp5
	 1H4JmmYw4suFOERYrrm3vYlB1QyeOj6okh1iwXHS0N6DGtJsuOArbuM6Nws1mxiW4Z
	 xR8ksrJHaFv3Q==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id 6B0872E011B; Sun, 13 Dec 2026 00:26:05 -0500 (EST)
From: "Theodore Ts'o" <tytso@mit.edu>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>
Subject: [PATCH 00/15] Add jbd2 KUnit tests 
Date: Sun, 13 Dec 2026 00:25:46 -0500
Message-ID: <20261213052604.3026989-1-tytso@mit.edu>
X-Mailer: git-send-email 2.53.0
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

Fix a few bugs before adding jbd2 KUnit tests for jbd2.  Also add some
test coverage convenience Makefile targets.  Usage:
  
   make -C fs/ext4 kunit-gcov EXT4_GCOV_BUILD_DIR=/tmp/kunit-gcov
   make -C fs/jbd2 kunit-gcov JBD2_GCOV_BUILD_DIR=/tmp/kunit-gcov

You can then point your browser at /tmp/kunit-gcov/html/index.html

These KUnit tests were generated with the help of an LLM.

Theodore Ts'o (15):
  jbd2: fix async commit checksum verification for csum v2/v3
  jbd2: reset log head when enabling fast commit after cycle record
  ext4: finalize fast commit replay immediately after last tag
  jbd2: fix off-by-one bug in fc_do_one_pass()
  jbd2: add KUnit test infrastructure and smoke tests
  jbd2: add KUnit regression tests for recovery and fast-commit fixes
  jbd2: add KUnit tests for fs/jbd2/journal.c core and jbd2.h helpers
  jbd2: add KUnit tests for fs/jbd2/revoke.c
  jbd2: add KUnit tests for fs/jbd2/checkpoint.c
  jbd2: add comprehensive KUnit tests for fs/jbd2/recovery.c
  jbd2: add KUnit tests for fs/jbd2/transaction.c
  jbd2: add KUnit tests for fs/jbd2/commit.c
  jbd2: add remaining single-thread KUnit tests for fs/jbd2/journal.c
  jbd2: add concurrency and anonymous-superblock KUnit tests
  ext4: add standalone kunit-gcov Makefile target

 fs/ext4/Makefile           |   31 +
 fs/ext4/fast_commit-test.c |   40 +-
 fs/ext4/fast_commit.c      |    9 +-
 fs/jbd2/.kunitconfig       |    5 +
 fs/jbd2/Kconfig            |   26 +
 fs/jbd2/Makefile           |   44 +
 fs/jbd2/checkpoint-test.c  | 2876 +++++++++++++++++++
 fs/jbd2/checkpoint.c       |   10 +
 fs/jbd2/commit-test.c      | 4156 +++++++++++++++++++++++++++
 fs/jbd2/jbd2-test-lib.c    | 2188 ++++++++++++++
 fs/jbd2/jbd2-test-lib.h    |  400 +++
 fs/jbd2/jbd2-test.h        |   14 +
 fs/jbd2/journal-test.c     | 5583 ++++++++++++++++++++++++++++++++++++
 fs/jbd2/journal.c          |   81 +-
 fs/jbd2/recovery-test.c    | 3851 +++++++++++++++++++++++++
 fs/jbd2/recovery.c         |   16 +-
 fs/jbd2/revoke-test.c      | 2297 +++++++++++++++
 fs/jbd2/transaction-test.c | 4560 +++++++++++++++++++++++++++++
 fs/jbd2/transaction.c      |   10 +
 19 files changed, 26164 insertions(+), 33 deletions(-)
 create mode 100644 fs/jbd2/.kunitconfig
 create mode 100644 fs/jbd2/checkpoint-test.c
 create mode 100644 fs/jbd2/commit-test.c
 create mode 100644 fs/jbd2/jbd2-test-lib.c
 create mode 100644 fs/jbd2/jbd2-test-lib.h
 create mode 100644 fs/jbd2/jbd2-test.h
 create mode 100644 fs/jbd2/journal-test.c
 create mode 100644 fs/jbd2/recovery-test.c
 create mode 100644 fs/jbd2/revoke-test.c
 create mode 100644 fs/jbd2/transaction-test.c

-- 
2.53.0

