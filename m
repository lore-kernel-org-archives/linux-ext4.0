Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438266;
	b=5LrHOZ9KuULzhZauEq1jCGGl/3FQyjvcgpdD2fLbcs7N0ZLlL/yzDXa0SCq5Imw0J8vy
	 GEfxtl0qHcwCfl/D3I3miL9NZ8LxZnGzK0FNohS4ssTJD/78ssgIrO1lucB3Ya1LBGQry
	 Ie3bPSF6v2nVOnUicmmAQTTxtYwT0pd1G8qa2BGLSx5ivxjwGx6hRe70Wu1ZaAchoMjBz
	 2+W+MBw4dwQqV4rNM0DWZly5Vz5ej4ekc1tNPwD+MZ1vEXmzKEG8XXCY4Lm6VtrnhVPk7
	 e3uk9/ZHGum43ooxG8N1Cvdv4dulCbuTYPSq6uiE+65xTfVHULJ2Qa0Kjn5PGlvKgTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438266;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=wgo8cD3pkJDZCL2Tzoyed1H3cpZbpBr5uoORUuxpmyE=;
	b=mpMn9oe9wcjGxi1dNPnOAC6tUvkkHxZPFLj3RhldTkd/s8HWt3k3LPmiEa3Eg/6c+eIU
	 Z0qiI/rPeFGnxv3p7NE7Sia6+CGVoaSvKuZai6+gbsxPcqhzGnHLJfSq5zwIECaWe6lN2
	 SwmvxdleVB1NT7MU5/Ved32RmXm+punUKJ+aUjUzXq3xSuVQxua6QgfwbKjgXxCj8uXYt
	 QIygmKF6V5OtgTkak9h4yrTRQPFoEliLJ42EJAf/94+uxbzy77EabpUIxoMP9IrtZSbFp
	 cpxIbHpTSJHZMDyhRXO6FpFEFlgRH7PRUqWktkHWXPrkuamypGWaesJT7fNbBfPp8EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFtO0Ypn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE1B606A326
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 16:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hFtO0Ypn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A41D01F00936;
	Wed, 16 Dec 2026 16:24:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797438266;
	bh=wgo8cD3pkJDZCL2Tzoyed1H3cpZbpBr5uoORUuxpmyE=;
	h=From:Date:Subject:To:Cc;
	b=hFtO0YpngoSlz/p/6SRJv3sonROtvxsvmjH0y/Ea1mcxnjIGAl4Ug8ElcPl/DfACJ
	 wcRu+cESCbURsE4sojrzydN9vMqgGMsSP/xVKOtCM0CTpDUMJTHcpG94Slpk88bU3a
	 qBfp5reqimhWfknCJZQOgChvN3NlpaRvM0YdasNGMymZcHiWqjBdCSinSDcEeY9xDv
	 MQLKV6kQMiP7u+82BWSNraMNifq3xU8RaF2M9WQCsrx360AsmVkgNLbSuJb3zKyFx/
	 bHbqDHLdMKZKPoMi42vIpBV4EVZ6flxwB8vh3XPb+KHtojppfaVPiZDn4eqiZmdP77
	 Bve5TC84FuGbA==
From: Mark Brown <broonie@kernel.org>
Date: Wed, 16 Dec 2026 16:13:31 +0000
Subject: [PATCH] ext4: Never record an error time of zero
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-ext4-kunit-no-rtc-v1-1-a18bd26a055c@kernel.org>
X-B4-Tracking: v=1; b=H4sIAKu4ImsC/yXMTQqEMAxA4atI1hOwRYvOVWQWGqNGoUp/RBDvb
 keX3+K9Ezw7YQ/f7ATHu3hZbYL6ZEBTa0dG6ZNB59oorQzyEQpcopWAdkUXCAejqS9Nldc1Qeo
 2x4Mcz7P5vfaxm5nCfwTXdQPF7hfvdQAAAA==
X-Change-ID: 20261216-ext4-kunit-no-rtc-f62cd568099c
To: Theodore Ts'o <tytso@mit.edu>, 
 Andreas Dilger <adilger.kernel@dilger.ca>, 
 Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>, 
 Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Zhang Yi <yi.zhang@huawei.com>
Cc: linux-ext4@vger.kernel.org, Mark Brown <broonie@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2275; i=broonie@kernel.org;
 h=from:subject:message-id; bh=9IA6tPmAg/Wqs0EQqgvWfmANj24Nl+Apd4eplGZu1HI=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLKVdps1p+jJ1phzz88UPvzH3sfTXuHOopsVqbvbyi+uE
 Xwt9Ot6RykLgxgXg6yYIktcFvfL+pLXa/gOLmyDmcPKBDKEgYtTACbCnczwP0hcoqtMqV+TUdk2
 ePbDKaqzfB7tYjp+ftEpo/MWzD75MowMJ4yNTl6QnZ7818dAeXGewzYb419Cx3+u48p/rJrJLSL
 JCAA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

save_error_info() uses a s_first_error_time of zero to mean that no
first error has been recorded yet, and ext4_update_super() does the same
with the on-disk s_first_error_time.  Both are set using
ktime_get_real_seconds(), which still reads zero during the first second
after boot on a system which has no RTC to set the clock from.  An error
recorded then leaves the first error looking unset, so the next error
overwrites it, and print_daily_error_info() will not report an error
whose on-disk time is zero.

This is visible with the ext4_super_test KUnit suite on arm64, where the
configuration used by kunit.py has no driver for the emulated RTC and
the tests can run well within the first second:

    # test_error_recording_and_update_super: EXPECTATION FAILED at fs/ext4/super-test.c:1280
    Expected sbi->s_first_error_code == 117, but
        sbi->s_first_error_code == 5 (0x5)

Record a time of at least one second for any error so that a recorded
error can always be told apart from no error.

Fixes: c92dc856848f ("ext4: defer saving error info from atomic context")
Signed-off-by: Mark Brown <broonie@kernel.org>
---
 fs/ext4/super.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6c04..ab5a9ad59ad7 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -713,7 +713,13 @@ static void save_error_info(struct super_block *sb, int error,
 	sbi->s_last_error_ino = ino;
 	sbi->s_last_error_block = block;
 	sbi->s_last_error_func = func;
-	sbi->s_last_error_time = ktime_get_real_seconds();
+	/*
+	 * A time of 0 means that no error has been recorded, both here
+	 * and in the on-disk superblock, so never store it for an error.
+	 * The clock can still read 0 early in boot on systems without an
+	 * RTC.
+	 */
+	sbi->s_last_error_time = max_t(time64_t, ktime_get_real_seconds(), 1);
 	if (!sbi->s_first_error_time) {
 		sbi->s_first_error_code = error;
 		sbi->s_first_error_line = line;

---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/rafael/linux-pm master
change-id: 20261216-ext4-kunit-no-rtc-f62cd568099c

Best regards,
--  
Mark Brown <broonie@kernel.org>

