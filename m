Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798466826;
	b=F9WjTkcqS/LddLrNL9ywWDC3S1wK00M6WxcMvES4gmkI/iDZVy3OsSmzglAZLBKOWrez
	 a+oFXy16qm5xHb89OlYFsi+ps7+ctpvvbkpZMlRxoySRSrnyr2mbrSeDiVPvXOIdFSd/f
	 P/2dnxEfdSK2rzWklOWnx54Gr/iMt1CL9AJIhmpAhpVVzZJoyrOtZBeqZS1EfbTiAJSWO
	 nlP31+T3VhhfugM7vHdvDJYIT4+/ZpnxDQsZlShOCgo1Nxsu/rVeX8B684WQU3DQSodKf
	 glkvitKcPh1rAZBKG9MkTgwg0VmTE5JDPURa8bCT1vG/tzttJqYt3kf+v0SlPiafd4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798466826;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=U9gZ/7cybKGTLHM3YsA1UU0zj7IbUsi36i2Kp3CAnA4=;
	b=RdyVTAD0yZ/uDVREji/sC7u2F8TfDds+focHIemDoSv460JhJZC2fbv98+y1t2w/LFdu
	 +Of45Ep+86peApCNkpvyBzJL/OxLnixSePrluFcLIpKTNlamusWU2dBAZms99DP0ViEL3
	 9y1xtl4kdpshFUihXqp0W+yMc32kYjob1wfgg4cJ57SvSV2FX2h/T2oIKLxRFIixKvapo
	 ZJcll+OGh96AMb0+DVeOvLeEnuX+COW1ZFIuLY4Sdze0KcBbB97LOwq/mUjtXpewFdJx+
	 EV6+FHplT5S45Br6X1KdLHV9HgDKaUjMsCHZyMAMBgnC/AAjHKAuYIHz3NmNwwsJFFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HyW6YK0Y;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B4FA606A31F;
	Mon, 28 Dec 2026 14:07:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B4FA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=HyW6YK0Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=U9
	gZ/7cybKGTLHM3YsA1UU0zj7IbUsi36i2Kp3CAnA4=; b=HyW6YK0Y9Wo1UMQyP7
	JlDzQhRlz3ipfCG3CrHeM/Rg1Gmlacn3RekFTNYchD8J1gJwpsIBY+yviYQRx8fG
	W+1cnVM4axlCYxhev40AEoJ5fNJQEObv71d019nFypZUUsamaZZIBHKVZLr1Mtwr
	6IEpdRjdedEQYULCv5/nFxv7o=
Received: from shaos.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgA39XjabDJrjFj9OQ--.3867S2;
	Mon, 28 Dec 2026 22:06:19 +0800 (CST)
From: Shawn Shao <shawnq1@163.com>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	linux-ext4@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] ext4: reject encryption of indexed casefolded directories
Date: Mon, 28 Dec 2026 14:06:18 +0000
Message-Id: <20261228140618.3605718-1-shawnq1@163.com>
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
X-CM-TRANSID:PygvCgA39XjabDJrjFj9OQ--.3867S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7ZFyrXrWDKrW7GFy3Cr17KFg_yoW8WF1kpF
	Z8Gw4jkrsYvry7C397AF18Xrya9ayI9F45tFWjy34xuFy8Gr109w4Svr1jkFyUZw45Xr1Y
	qF48XFn8tryDCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j52-5UUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbC8hu4xmsybNsCEwAA3o

An indexed casefolded directory can be created before encryption is
enabled. Its htree may use a hash other than SIPHASH, while encrypted
casefolded directory entries require SIPHASH. Later lookups or
insertions then reject the existing htree as corrupt.

Reject installing an encryption context on an indexed casefolded
directory before converting inline data or storing the context.
Unindexed casefolded directories can still be encrypted before indexing.

Fixes: 471fbbea7ff7 ("ext4: handle casefolding with encryption")
Cc: stable@vger.kernel.org
Signed-off-by: Shawn Shao <shawnq1@163.com>

---
Tested: The supplied QEMU evidence reports that the baseline later failed
        directory creation with EUCLEAN after encryption was enabled on an
        indexed casefolded directory. In the patched run, setting the
        encryption policy was rejected with EINVAL before the inconsistent
        state was created. The log identifies Linux 7.4.0-rc7+ but does not
        record the source commit.

fs/ext4/crypto.c |    5 +++++
 1 file changed, 5 insertions(+)

diff --git a/fs/ext4/crypto.c b/fs/ext4/crypto.c
index 002ba8837d33..000000000000 100644
--- a/fs/ext4/crypto.c
+++ b/fs/ext4/crypto.c
@@ -168,6 +168,11 @@ static int ext4_set_context(struct inode *inode, const void *ctx, size_t len,
 	if (inode->i_sb->s_blocksize > PAGE_SIZE)
 		return -EOPNOTSUPP;
 
+	/* An indexed casefolded directory cannot be encrypted safely. */
+	if (IS_CASEFOLDED(inode) &&
+	    ext4_test_inode_flag(inode, EXT4_INODE_INDEX))
+		return -EINVAL;
+
 	res = ext4_convert_inline_data(inode);
 	if (res)
 		return res;
-- 
2.43.0

