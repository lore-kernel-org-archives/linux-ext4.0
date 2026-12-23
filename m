Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009432;
	b=Yh7YcER6jgTb/vtmP+COul0Z/BXCChIcynTxpfKVe38V2rJTuCML6NXdGsniYBPGfD9z
	 /DG8ozNqYh38qEx7+5rtifQyGKsQpMt0ZOSTt7aHHnLvU3gNRqe5PlPhH+nflaueGmgBR
	 TALxBd4EDAiR15bM/tGvoazmd8PBD/NYaGqgZCsDAR8cIt/9Y80TkXM1sJTbsgBjy9N2N
	 pwjcCaa86pr3bn3UmlKx0jhJ1/uq64s1u/Qig5pPmGLCWnGaoLBSUyXzFrDM1vT/3X1em
	 QiN8lnqVnVdBAYnuqJfnrTRYPdc5M7HSHLTphUXklMoRPzSuP/zmxsYBNVEanRmkGLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009432;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=c7cJT6VqyTH6HLyRVrl+4quSFGPR1LYwaBzYWYugUq4=;
	b=g6ABF7T4eQQ+nS4Z8QLek3bLwnZUpEvVwVB9UE4ecSGuuqdb7tjNIwqgkOJ8kmkqVoXJ
	 LSMts5Ge7smTSXatyHHDTBNFdCr1iISD3q9DA4o0KXqRWIWfZA81KDs622pZoGl5hbaW8
	 h4mdcRolgp7HkA6NDahV5qwOeya7QpBEkviQVOVPO8YZjG+/gs2ntFmq3M/w2xVow4B3W
	 ygSH0wnajUbG8IdPKJFFWVv0jdWSvHSsGXOjeZUpljk6UbeGQfSK464GFqDhSiNj0bzZP
	 E1Tx1PItpHL1+uz1VLEi39MUSo3eKNRK7esOacdYhRZqx6CFUjbJiL3FQzJY60jOcBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZEW5CXSY;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5D18606A6B6;
	Wed, 23 Dec 2026 07:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5D18606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=ZEW5CXSY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=c7
	cJT6VqyTH6HLyRVrl+4quSFGPR1LYwaBzYWYugUq4=; b=ZEW5CXSYkmsk8rFmX9
	NV3WK8+pOjxnh6o3gKoeB5xLJ9xXamJDxVvpWgDJLPKqjG6Q0RCcVU8iWcU4BfQ6
	7CqjxD5XQO+Z3zfwcbRjk+E1N5reCUwpGTCRRYpQXmZZ2LDdk23141XV4vi7JeSw
	MOh+PbIV8w9bSWAOBk7TdwV+Y=
Received: from shaos.localdomain (unknown [])
	by gzsmtp2 (Coremail) with SMTP id PSgvCgAXzx01citr_0qxMg--.32516S2;
	Wed, 23 Dec 2026 15:03:18 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: linux-fsdevel@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	fsverity@lists.linux.dev
Cc: ebiggers@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org
Subject: [PATCH v3 0/2] fs: verify holes in block-backed fs-verity reads
Date: Wed, 23 Dec 2026 07:03:17 +0000
Message-Id: <20261223070317.727984-1-shawnq1@163.com>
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
X-CM-TRANSID:PSgvCgAXzx01citr_0qxMg--.32516S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrWry8Kw1rurWxAr4DJFW8JFb_yoWxWFXE93
	9Ykw1j9F4rKF4xKF47Cr98XrW5Kayj9w1qkw43twnFyw4rCF1rZwsayr4YgFn7JanYqF95
	Gas0qa1vyr47XjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU8Ha0PUUUUU==
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hZPXWsrcjb4oQAA3r

Block-backed fs-verity reads must verify zero-filled holes against the
Merkle tree. The generic block_read_full_folio() hole path and ext4's
mapped-prefix fast path can complete holes without checking their hashes.

Patch 1 verifies each in-file hole buffer in the generic synchronous path.
Patch 2 verifies ext4's zeroed suffix, submits pending I/O before the
synchronous Merkle-tree read, and skips verification when the hole starts at
or beyond EOF.

Tested with a full x86_64 kernel build and five 1 KiB-block ext4 QEMU cases:
clean and valid sparse files succeeded; tampered tail and interior holes and
mapped data returned EIO.

