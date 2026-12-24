Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798083695;
	b=pvB8+FyFho3rxZ0xyPBAw6yqhVeomcP61+8FQRCYuwWX5ecY9ezI2qGseP6uEb0tRHOr
	 TTPJ4aKuh/2VP9YDEsa9K5QNeWIWnRckTXZ2+d4G6veEdwn6H+lMZvWyIXhcypRavLQig
	 yS5GLi9kXLEIPmRiI8EVcyibUkDbNYRFRlSrkZv0Pb9qmhXrN/fPRFl8xpGOzTXnCdKEM
	 vd7XUc/4N7oreqTCyqnv009RLYL2kveE53xoDhgQRhvR73QPyFiqc3vpNU7xRKSC/49gf
	 ffP9cQsqHE8GFFjM3KW07szqZ9knXEVSLjiNfYaVaEcqXWmqLJFscA5JO2jvkaaA6pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083695;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SS1asWbMx5C+5GM5Qj9S0hoh1kXWCAtspMvq0YMNYY0=;
	b=YhBAd0md3Z2zzMbIipO2uViV6MNhrK/yK0/DpW73AxjolgWKte711jJ0+4qJEat/HoQ0
	 dMoO2EEvmI+3DNfM5A0dfPFxNcw3r2b02lp5+OFdsj1CU1HZP+kp1L5XJAf+TdqbuBm2N
	 Ba10PGlidDYP6hzgwnSdTLw4RpRf76a4WzEhqjWFTlWMw0zlHsRKCmozk91o/WRJ6uxfS
	 sDC0aeubjh0WiFvTtP6CTPPgMELFwr3H0ZnemI7KuncCyFUeJpAD1wQYLpucrzRaz4e6b
	 alpaLxwSPiunlLVHmSzbFr9Pm0izOndopCAr00/Fcb+c14rOrZIl1vBAS+r0+M77scw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9dPCg1z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997D5606A333;
	Thu, 24 Dec 2026 03:41:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9dPCg1z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798083694;
	b=WJslYBI/zNbUNyDXPjarT5fBrLqrtlrCZ5GrLjgyTZbQp1c4ebb4fri+uUG2mOpWF6Lr
	 qZ1hTqq1w/Z951s7i4Xa/STejz/ju3FWzkTQoEzBI6BfL6g2KgIyrwAwwABqLp+5PGA2G
	 ns63y+YQdqmkxIxCzUthMH0PHnGwEvhDlWTq/Pi+rZLy5FjGM0yy4K+KJoLV5qDyffmm/
	 6XUDK4ENv4j6zs2E0gvCPbCzdcPv+HOEStSi1IvnoKzIgrPCHYPIK1Kc3qhoV48qrxzod
	 5rm8+Qyu4NYOUVx3cVm0pj3s35KXqYNKMwt1UU2k3IWXMcURKw2kSxesAsk+UGobBUA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798083694;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
	 Content-Transfer-Encoding;
	bh=SS1asWbMx5C+5GM5Qj9S0hoh1kXWCAtspMvq0YMNYY0=;
	b=VHlVXb5rEQ2khazjMDJVK6YU3UGR32s8mig9dRUht6/uMy1g4wm4XMcC1ltuHe7rigH6
	 Q4B+lbAErPDrnbQlIPiRB8Y3r9QwvKZidc4/OJJvpbBOV6SKoggCGOU2jfeH3HoOwf2RC
	 wIXtGnoEZ5AGz4j2D8wvYfD5DXypDg9dCWxPj+lV19CwyZG0WGPmhZomw8JRmnwvaO4MG
	 xZUTTDOCCKA+RsGYGM/ZLNWx5mHaCsZI2LnqL487hVvTxRstPQSRaGJqpJRCujulqEgsZ
	 QYbEWIFIh5jhKRX3e0KMg4Zqq1X2CB6vpKTYX+WJX7lFgbB4VobP3RcwGG5cXW8eVUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 579AA1F000DB;
	Thu, 24 Dec 2026 03:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798083694;
	bh=SS1asWbMx5C+5GM5Qj9S0hoh1kXWCAtspMvq0YMNYY0=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=E9dPCg1zwgtupir3Ph2uA8FxOrwN4T+F2/m+UEMVMKPqxxhGfr2AjAyoi3rYR23u/
	 jIRln9iZB4lg2GGdDFWY7ynG5Ac5c+foteCecPMN1Ml5c7cCgkL06BJ6UTwshz5//G
	 BnxpweygU4l+lZz79TC0eC2c6u7n9bLHp55EXohp60eGX48DoNfIb5mjebNRCJd3e/
	 rEZ4/U/qWLH771qZgDwrEkLB0l8DVhkLA+a+XKXL4YrywZPRoJ5PCNotNaL67Ldpkp
	 4jTwM1GrjdzkQ4Ps1B6uDX32BqQrdsE3ULFpLYIA0voyEjkT4GwSKWO3w7hTVsT/00
	 za234VyzSXZXg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A961457329;
	Thu, 24 Dec 2026 03:41:33 +0000 (UTC)
From: Daejun Park via B4 Relay <devnull+daejun7.park.samsung.com@kernel.org>
Date: Thu, 24 Dec 2026 12:41:33 +0900
Subject: [PATCH] generic: test fsync after a freeze and thaw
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
Message-Id: <20261224-fsync-after-thaw-v1-1-9453be44347b@samsung.com>
X-B4-Tracking: v=1; b=H4sIAG2ULGsC/x3MTQqAIBBA4avIrBtIy4iuEi3ExpqNhUo/iHdPW
 n6L9zJECkwRJpEh0MWRD18hGwF2N34j5LUaVKsGqVSPLr7eonGJAqbd3Gi17Vs3at2NEmp2BnL
 8/Mt5KeUDkOUJFWIAAAA=
To: Zorro Lang <zlang@kernel.org>, fstests@vger.kernel.org
Cc: linux-ext4@vger.kernel.org, Jan Kara <jack@suse.cz>, 
 Zhang Yi <yi.zhang@huawei.com>, pdaejun@gmail.com, 
 Daejun Park <daejun7.park@samsung.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798083693; l=3040;
 i=daejun7.park@samsung.com; s=20261006; h=from:subject:message-id;
 bh=XRBxI440urbL92kQ2EB6U2805WjseaLT6lh9THtn8Lw=;
 b=imC6qLTZe5ToPCZn61H1/F2OriDeMgAMPsrLp5rVkOFGm+KsiJu1Y1VrufFni+7WBiCyTTnJr
 rBC0VAHt4e5Dg3kIoAOG/13vGWHBGuo1UNJGSUSKCHemc1uJ6cIKMro
X-Developer-Key: i=daejun7.park@samsung.com; a=ed25519;
 pk=4yUfDqGRZTIj0Ik43z1GoMZRWCNm/rgX6uJuM9dtNIg=
X-Endpoint-Received: by B4 Relay for daejun7.park@samsung.com/20261006 with
 auth_id=1122
X-Original-From: Daejun Park <daejun7.park@samsung.com>
Reply-To: daejun7.park@samsung.com
Content-Transfer-Encoding: 7bit

From: Daejun Park <daejun7.park@samsung.com>

Freezing ext4 empties the journal. With -O fast_commit, data fsynced
right after the thaw was then lost in a crash, because recovery ignored
the fast commit. Commit 543341eba8f4 ("jbd2: don't start a fast commit
while the journal is marked empty") fixed it.

Check that data fsynced right after a thaw survives a shutdown.

Signed-off-by: Daejun Park <daejun7.park@samsung.com>
---
The test fails on ext4 with -O fast_commit without the fix and passes
with it. It also passes on ext4 without fast_commit, xfs, btrfs and
f2fs.
---
 tests/generic/821     | 54 +++++++++++++++++++++++++++++++++++++++++++++++++++
 tests/generic/821.out |  4 ++++
 2 files changed, 58 insertions(+)

diff --git a/tests/generic/821 b/tests/generic/821
new file mode 100755
index 0000000..e110780
--- /dev/null
+++ b/tests/generic/821
@@ -0,0 +1,54 @@
+#! /bin/bash
+# SPDX-License-Identifier: GPL-2.0
+# Copyright (c) 2026 Samsung Electronics Co., Ltd. All Rights Reserved.
+#
+# FS QA Test No. 821
+#
+# Freezing a file system writes everything back, and the journal may be
+# emptied on the way. Check that data written and fsynced right after the
+# thaw is still there after a shutdown. ext4 with fast commits lost it, as a
+# fast commit right after a journal flush was not replayed. The ext4 bug needs
+# -O fast_commit in MKFS_OPTIONS.
+#
+. ./common/preamble
+_begin_fstest auto quick freeze shutdown log
+
+# Override the default cleanup function.
+_cleanup()
+{
+	cd /
+	xfs_freeze -u $SCRATCH_MNT 2>/dev/null
+	rm -r -f $tmp.*
+}
+
+. ./common/filter
+
+_fixed_by_fs_commit ext4 543341eba8f4 \
+	"jbd2: don't start a fast commit while the journal is marked empty"
+
+_require_scratch
+_require_freeze
+_require_xfs_io_shutdown
+
+_scratch_mkfs >> $seqres.full 2>&1
+_require_metadata_journaling $SCRATCH_DEV
+_scratch_mount
+
+# Create the file before the freeze. ext4 refuses fast commits until a full
+# journal commit has been done since the mount, and this gives the freeze
+# something to commit.
+echo old > $SCRATCH_MNT/a
+
+xfs_freeze -f $SCRATCH_MNT || _fail "failed to freeze"
+xfs_freeze -u $SCRATCH_MNT || _fail "failed to thaw"
+
+# Shut down in the same process, to leave little time for a full journal commit,
+# which would hide the loss.
+$XFS_IO_PROG -x -c "pwrite -S 0xab 0 64k" -c "fsync" -c "shutdown" \
+	$SCRATCH_MNT/a | _filter_xfs_io
+_scratch_cycle_mount
+
+md5sum $SCRATCH_MNT/a | _filter_scratch
+
+# success, all done
+_exit 0
diff --git a/tests/generic/821.out b/tests/generic/821.out
new file mode 100644
index 0000000..49e9dbc
--- /dev/null
+++ b/tests/generic/821.out
@@ -0,0 +1,4 @@
+QA output created by 821
+wrote 65536/65536 bytes at offset 0
+XXX Bytes, X ops; XX:XX:XX.X (XXX YYY/sec and XXX ops/sec)
+b6936734ef093dabc4e17f0c29fa4718  SCRATCH_MNT/a

---
base-commit: 51346b3cce8c5a8b60b1ad890fa8773b558d0369
change-id: 20261224-fsync-after-thaw-c5c40f855381

Best regards,
-- 
Daejun Park <daejun7.park@samsung.com>


