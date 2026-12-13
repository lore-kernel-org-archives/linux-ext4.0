Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139581;
	b=5PVprpRFcIYiIZcQfUrpA5jZTPsjqzyU0dHfRy36LZTPtG/39iL/nAioSTwK0zLl3abe
	 Z9Q9lu/TDFwXKSd3oLwbA54hVvinw6MLof80VRfI8e3LMtPEZZOnvRg2OyAcDXB2mVlp+
	 3ruImtwxYeQG90G92Otq5es4HqZ+nKD4hzH20B7K+fa03Au2gyontMf99I5ZF0AbpQYhk
	 UdnQjZk4Jfxdp0PjTTNuszRCpIxoyDgqHIDNL/P/nMjxzuBmRrfPRuvusJZvkQl3pnpKd
	 sczMr30c+waSqBlSrV2E3NiTGhmmRZEcFyhg1uaSM75+gNmNvtRUmprS5V9T0CKZJ8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YoWg9c20D00p/Uywwry9CvO7tL9Z0wBw4ZHXhINALjI=;
	b=zjaawtxLe/wz/m4pbikqn/zCBhCA74oYB8F5Iw7smKf1GZNfGSOg5wMHaLW+cZ90qR7E
	 4LzggaeMlamIQEAbIrLLOCbgeW3fYEKzeqzNKX8KDo+aLVtJxrYlwlZN3w2NQFPJRnLcu
	 C0UXKSxSd5ocBauceSDVVYZszuAAmTS4fai1n2Eie9LLe4z6J9z9k76GAzeAkhjw0MsJn
	 LRNceTJ3WJe9zCvneWeHhNvFTC+OR0ExtDoKJkgIs/DF/D6VBLA01ebc/g3d+JPdmhs6f
	 OTs5UH5bJ5u5ftWUTKKQIrfFQaH4pT88VPQW90afdln9v1iH9P6yvM2pEXjgKLEzciQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=hycqy0rS;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB61606A682
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB61606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=hycqy0rS
Received: from trampoline.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BD5Q8Sl032467
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 00:26:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797139570; bh=YoWg9c20D00p/Uywwry9CvO7tL9Z0wBw4ZHXhINALjI=;
	h=From:Subject:Date:Message-ID:MIME-Version;
	b=hycqy0rSn8KPH8BfWjNXaFGbm+yG+F/c/AwLAIFi0F4kgRHA74KzAg0AXTKN6aZ0j
	 ndFED8KjOdt8H7tgllwExX60IAao5X0y1X850jTXb28+IHWayCF1PcjcShiQLC0LbV
	 KlzjucODLXkXSZkWUyxB9uDZj4NsGlQWajoXLZEk8TgsmVsoAa1diF3EX3Y+OeGlf0
	 M+W32DeWlVngZcjk7K+y73/SGguEPb9AaPofDM+yl/6jfIIXZHbCX8+CXA3zXX1UOx
	 EGGwTjenJOHjt2m6OzNAOnNik+UpgJxKJ2JGuLEfT6fVKb34OAp4qvFxkUbBkjZ9Ec
	 vVpZb28/XU0yA==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id A35C42E0141; Sun, 13 Dec 2026 00:26:05 -0500 (EST)
From: "Theodore Ts'o" <tytso@mit.edu>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>
Subject: [PATCH 15/15] ext4: add standalone kunit-gcov Makefile target
Date: Sun, 13 Dec 2026 00:26:01 -0500
Message-ID: <20261213052604.3026989-16-tytso@mit.edu>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213052604.3026989-1-tytso@mit.edu>
References: <20261213052604.3026989-1-tytso@mit.edu>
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

Add a standalone kunit-gcov convenience target to fs/ext4/Makefile,
matching fs/jbd2/Makefile, to run the ext4 KUnit test suite using
coverage_uml.config and generating lcov summary and HTML reports
covering the production fs/ext4/*.c sources.  The *-test.c files are
excluded from the coverage testing report.

Signed-off-by: Theodore Ts'o <tytso@mit.edu>
---
 fs/ext4/Makefile | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/fs/ext4/Makefile b/fs/ext4/Makefile
index a427f6f361e5..247f45d52399 100644
--- a/fs/ext4/Makefile
+++ b/fs/ext4/Makefile
@@ -29,3 +29,34 @@ ext4-test-objs				+= inode-test.o mballoc-test.o \
 obj-$(CONFIG_EXT4_KUNIT_TESTS)		+= ext4-test.o
 ext4-$(CONFIG_FS_VERITY)		+= verity.o
 ext4-$(CONFIG_FS_ENCRYPTION)		+= crypto.o
+
+# Standalone convenience target for UML KUnit GCOV coverage reports.
+# Usage: make -C fs/ext4 kunit-gcov [EXT4_GCOV_BUILD_DIR=/tmp/kunit-ext4-gcov]
+KSRC ?= $(abspath ../..)
+EXT4_GCOV_BUILD_DIR ?= $(KSRC)/.kunit-ext4-gcov
+EXT4_GCOV_BUILD_ABSPATH := $(abspath $(EXT4_GCOV_BUILD_DIR))
+EXT4_GCOV_MAKE_OPTS ?=
+EXT4_LCOV_OPTS ?= --branch-coverage --ignore-errors inconsistent,inconsistent
+EXT4_GENHTML_OPTS ?= --branch-coverage --ignore-errors inconsistent,inconsistent,missing
+
+.PHONY: kunit-gcov
+kunit-gcov:
+	rm -f $(EXT4_GCOV_BUILD_ABSPATH)/fs/ext4/*.gcda
+	$(KSRC)/tools/testing/kunit/kunit.py run \
+		--kunitconfig=$(KSRC)/fs/ext4/.kunitconfig \
+		--kunitconfig=$(KSRC)/tools/testing/kunit/configs/coverage_uml.config \
+		--build_dir=$(EXT4_GCOV_BUILD_ABSPATH) \
+		$(addprefix --make_options=,$(EXT4_GCOV_MAKE_OPTS)) \
+		--jobs=$$(nproc)
+	lcov $(EXT4_LCOV_OPTS) --capture --directory $(EXT4_GCOV_BUILD_ABSPATH)/fs/ext4 \
+		--base-directory $(KSRC) \
+		--output-file $(EXT4_GCOV_BUILD_ABSPATH)/ext4-raw.info
+	lcov $(EXT4_LCOV_OPTS) --extract $(EXT4_GCOV_BUILD_ABSPATH)/ext4-raw.info \
+		'*/fs/ext4/*.c' \
+		--output-file $(EXT4_GCOV_BUILD_ABSPATH)/ext4-all.info
+	lcov $(EXT4_LCOV_OPTS) --remove $(EXT4_GCOV_BUILD_ABSPATH)/ext4-all.info \
+		'*/fs/ext4/*-test.c' \
+		--output-file $(EXT4_GCOV_BUILD_ABSPATH)/ext4.info
+	lcov $(EXT4_LCOV_OPTS) --summary $(EXT4_GCOV_BUILD_ABSPATH)/ext4.info
+	genhtml $(EXT4_GENHTML_OPTS) --output-directory $(EXT4_GCOV_BUILD_ABSPATH)/html \
+		$(EXT4_GCOV_BUILD_ABSPATH)/ext4.info $(EXT4_GCOV_BUILD_ABSPATH)/jbd2.info
-- 
2.53.0

