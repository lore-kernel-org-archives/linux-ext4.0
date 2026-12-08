Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796764571;
	b=zfIxDxoyK2OHFLcoRpZde47PUQQwG2OxrHBBIWQBJRY8iWPojGvXXaixvIU7QvuuCPhB
	 i00yTLss89BEzxrtJg5lHWiuNlYfJJ9SEHscupo7Q9rb+OJtHdQXpzkUqt3ImFFarxtUu
	 skS5bD+7lykBum5HbgNm/W9+QwRpe1Dk+hgtE2bf1QczNM1nL3fvHpuZ6hp9Ab8AInVMj
	 49CqI3KE1X3SYtWzM3k5UizN0vXDth3+mITM+tgf8gDCAD5f0Uj2I/yk0cX7896wX7SbG
	 hru7k9VUA3TXY29y3P8SAL6UOvhpHHI1DMtCIF5CNKV1xvwgb7ZcSZ8UhWdyl6MU1mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764571;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8G7ELx1QBd1rLhKTir5K2+bTaeOoAPo2qNIAafC5yL4=;
	b=k4nbJoZ6tQHo/9qj4lXtc4vdQXpvePxffJKfYP1UMSOZ8No7MASvNb3b0BmfOd5AQNoK
	 Y0oE16vy0fBOCjHhJwSvW95aG9X5YJykG6/kBGUHTrWLXeRm4j7ufpgt2iHm9Q/0JgUTX
	 fxHXnVUYkj54gI9Vf77olElid8V2Iz22WBMRDMeifkWFFqx85S/Poj8zvy7KQgpnF2Bd7
	 o1jtHuvfH+7CgA0XGp8NNEiA+cIm3AswOmr+yOHDS/owmC85I8VLBT8IvJ//Ichczeb9s
	 1sLgrszM4XojIbYFnhdnfzdYO6nd/8X6iNAHEBK+KpTEELazw3fMfL1UXcHsS1NQ4mg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgGeKBEr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A25A606A31D;
	Tue,  8 Dec 2026 21:16:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CgGeKBEr
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796764570;
	b=R5S9PiYttTbouNgJWVHGnwanSVGu9tm6CNfWUzAooIHGS4HonOndUazk3L0TdugvCa98
	 cEpTFdrIuvHpGie0V+3Gbx+ZXjueKy974fVV93LPy2MaZPa3dwMOxiOsIrI9SxudrvATH
	 vBWhHO5ziJ23z1WZm73vb05JQmlcR1yNZfeQgy73+qYska9OlqKd/rEOb8GCJ+Yk9Q5ZJ
	 8PM8Aa1VBbE1o5P8U2fq90r7hpEalDuzvkyFThiqR4LMCQbNgV02/AK6/wR/iDoWCnb+9
	 lmJ22+yrH2lXq5AP0KTZ+aO3CKfCXlJd/Mq3cZOs8ykKyasMsLgjXEzCzN5/eoA+trQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796764570;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=8G7ELx1QBd1rLhKTir5K2+bTaeOoAPo2qNIAafC5yL4=;
	b=f/D82Dhrk0wvtc6YgDeWwwvallEFUNSvoJJkKEkVAD55Y6Oi5K8xuS5QJ1KtKIuk4Tjc
	 Odjtf3eZim2hdOB5e9veIcWKVJkAhu1bHvy4reSLxrMdb9pqq74Y6KQuqIPdB4WIy/ZnI
	 vee3AXKh325bQM/RN2nIhTh8yHNtZ3oPp20BWmaNaWsbIAqP09f4saBqNtDlbXodjmaf0
	 UZSi/SpFcB/TUSnuugxtAEVwJpy8cmfswaJ5uhwVPlIJZ2Vqi8eOfCUJSvpb/frfq1BhQ
	 SBjaFXV1b4R27YHiyEePdKTEgaB7uMKQaLHFLr1K0R0P5YkhcPZA7NvvQfgCtLfoTjQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 494661F0092B;
	Tue,  8 Dec 2026 21:16:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764570;
	bh=8G7ELx1QBd1rLhKTir5K2+bTaeOoAPo2qNIAafC5yL4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=CgGeKBErBFEIR8rTotfrbMy7ucL4/KyrApOZnTi+vAma0/0UXaoS/McZeR0ToJv3E
	 XNvX3yc7etJNyaEin+jTn9/b/i4KhQ4k3tagZ5TICVsd/7a/Jpc7NaA1KSrwbavgnj
	 x/EjWImpkeclYshK4SGt7TWcE/ntKSAceTygSI+HTM9m7KffsKX6Uui+GbNom7sPE9
	 obMhqb6y0nl5v3jWF8N/MkrvwOKtsngWwmlobhcM7gcxvTlihSOgkLhYk1n2KKb7SB
	 DlxqBgxyC6SAgcwKZLlRcH7yAebIVMQhjVrWL5X86BEGFGWgrfaz2XIvd3TJ6DlKMH
	 vpWSFM06o0VLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C9B77515CD;
	Tue,  8 Dec 2026 21:16:09 +0000 (UTC)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1_via_B4_Relay?= <devnull+sariorkunemin.gmail.com@kernel.org>
Date: Wed, 09 Dec 2026 00:16:09 +0300
Subject: [PATCH] ext4: don't enable verity on inodes using the buffered
 iomap path
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261209-ext4-verity-iomap-v1-1-63635f0b4fbd@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMzQ5FMBBA4VeRWZukrUbEq4jFYDASP2l7xY14d
 8XyW5xzgmcn7KFMTnC8i5d1idBpAu1Iy8AoXTQYZXJtVIF8BIt7jMIfZZ1pQ22JepU1NusIYrc
 57uV4n1X92f+aidvwjOC6bgpuWSp1AAAA
X-Change-ID: 20261208-ext4-verity-iomap-14aaf03b43da
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>
Cc: Eric Biggers <ebiggers@kernel.org>, fsverity@lists.linux.dev, 
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796764569; l=1600;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=Dp75kjidrR8YldQmpCJyZPeXMUNrGu5HefBks/cWLxs=;
 b=83si7jf+ue434YP2t5jsJFWppp85MdPwLN8Wj6ebgM+D5oiUBvaHku2yYNMTC9nzFyuVhZQ3z
 9WGHSY7e0VpDwrGnITU0gsZI6tVhM3iT6ougbPheT/TBmh1Rg9i5I1S
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Endpoint-Received: by B4 Relay for sariorkunemin@gmail.com/20261103 with
 auth_id=1408
X-Original-From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Reply-To: sariorkunemin@gmail.com
Content-Transfer-Encoding: 8bit

From: Orkun Emin Sarı <sariorkunemin@gmail.com>

ext4_enable_buffered_iomap() skips inodes on file systems with the
verity feature, but the feature can be set later with
EXT4_IOC_SET_TUNE_SB_PARAM. Inodes already set up keep ext4_iomap_aops.
FS_IOC_ENABLE_VERITY on such an inode then writes the Merkle tree with
pagecache_write(), which calls ->write_begin. ext4_iomap_aops has none,
so the kernel calls a NULL pointer.

Reject these inodes in ext4_begin_enable_verity().

Found with AI-assisted code review (Claude Code).

Fixes: bdcbb0f19e92 ("ext4: partially enable iomap for the buffered I/O path of regular files")
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Regression in v7.4-rc1 only. Needs the buffered_iomap mount option and
CAP_SYS_ADMIN to set the verity feature at runtime. No reproducer was
run; build-tested with LLVM=1 W=1 and FS_VERITY=y.
---
 fs/ext4/verity.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext4/verity.c b/fs/ext4/verity.c
index 56fe3e5b33..645ff5a6a8 100644
--- a/fs/ext4/verity.c
+++ b/fs/ext4/verity.c
@@ -83,6 +83,10 @@ static int ext4_begin_enable_verity(struct file *filp)
 	if (IS_DAX(inode) || ext4_test_inode_flag(inode, EXT4_INODE_DAX))
 		return -EINVAL;
 
+	/* pagecache_write() needs ->write_begin, which ext4_iomap_aops lacks */
+	if (ext4_inode_buffered_iomap(inode))
+		return -EOPNOTSUPP;
+
 	if (ext4_verity_in_progress(inode))
 		return -EBUSY;
 

---
base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
change-id: 20261208-ext4-verity-iomap-14aaf03b43da

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>


