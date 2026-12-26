Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.111
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291813;
	b=fYNE5DHrTu9PYfghs7hqMgoXiOTu5XsRHosISg+qJ0A+48FFLYnR9ZdYJzFVU7gIvJlb
	 6xDuMdGXOCr9/I0WN6OXVeX8ranOv61WvrN1+57eesVbaGFRopOFOv0cd0RhXidtgTdzl
	 VxoEV+2kee6TTlYJBau5LzPAgwsFAXN48ArhWEw+o2xoon7gdnR9o/9EXiM5LCbQbCNVZ
	 mlP6h2zuubcvMnt42mL7NuHIWPwcjxV74Y5WrU6AVDfPVI7rPtGAo83hyeeQX9OFBEfHp
	 fyB+/H0kpCTjvPvxRV6+hkDs/jRJtaXYUE02RMDGAb2b4iYAUAYu4N+pvwIdnETIoqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291813;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=PCxBhrEarG3s8bcu35g1tF4s9HoblzU4xELhC/C4w2s=;
	b=WsMzeN24mOSvAzVoajmSu6c9qL/3eTM5YqI58AAUQCtfWDcaM8fEau4JaKLSGL+QojSo
	 A2tlaeNbX/oje2G17KAezBsce0wohbrcrQrPqL5scchIu/ODmMs6UiqyXZmvMEI1FkJr7
	 4k9gQHCgDl/chv+PaBeKlxOGjJo78NFYLsoqlHfuPOVBKwjP/TmGYu0f8ata5ACFZi7Hv
	 njXWwataCdJbC51ONm2S9EXr10pITFXar/M+D6Eg8ShP3Cc698bUhytjbJjdNg8sb7ly2
	 MGzMAcADuZS01yWdSvk/Lwubij57oPzQ1jknvxVcmRCoyQdeqe8tEwddazSouEDUdsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=q+5neejs;
	arc=none smtp.remote-ip=79.135.106.111
Received: from mail-106111.protonmail.ch (mail-106111.protonmail.ch [79.135.106.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C19D606A32A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 13:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C19D606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=q+5neejs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798291810; x=1798551010;
	bh=PCxBhrEarG3s8bcu35g1tF4s9HoblzU4xELhC/C4w2s=;
	h=From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:From:To:
	 Cc:Date:Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=q+5neejsQKSkwSkWfY9ADzt801vbqDf9gUUi0qNzANCkBTXmjXv2ujm91y4sEz412
	 bmoRT/44040zjj47KEQGIE2fwEB2ok81Cv5uWoevwKBFvV61p87sQL+Xx4fy7Wo+82
	 xW73A41Gq+ThS7menVw51GgkZcr14yJGH0toPEQ/XRE6pPhp82IcB9bbX1ubO7CmHG
	 LeCOgPttcznV2lBwrfxCTFiPWMt+tmq2doUFoKNEUbSzvIP+joliZrWYq6rmH8ZEhy
	 W76q1y8ptQTycrNB/Y2Ca6dnzR6GYZ3+QwiG/l8+gL0gKTaq6QCMHUzkaVCwGHPti5
	 2Ho/IettPQOEA==
X-Pm-Submission-Id: 4jxNkm3kg7z2ScPK
From: Miroslav Cimerman <mc@raidlab.org>
To: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: "Darrick J. Wong" <djwong@kernel.org>,
	linux-ext4@vger.kernel.org
Subject: [PATCH 2/2] jbd2: treat a torn descriptor block as an interrupted async commit
Date: Sat, 26 Dec 2026 13:29:51 +0000
Message-ID: <20261226132951.290114-3-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261226132951.290114-1-mc@raidlab.org>
References: <20261226132951.290114-1-mc@raidlab.org>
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

With journal_async_commit, a power cut can leave the commit block of the
last transaction on disk while a descriptor or revoke block of it is
only partly written. Such a block can look valid except for its
checksum.

PASS_SCAN takes this for corruption and fails. Nothing is replayed, not
even the complete transactions before it. The file system cannot be
mounted:

  JBD2: Invalid checksum found in transaction 4
  JBD2: journal recovery failed

e2fsck -p then clears the journal, and files that were fsynced in the
complete transactions can be lost.

With async commit, a bad commit block already ends the log. Do the same
here and end the log before this transaction. If a descriptor or revoke
block of the next transaction is found, this transaction was complete.
The bad block is then corruption, and the mount still fails.

If the last transaction is corrupted and no block of the next one is
found, it can look like an interrupted one. It is then dropped with a
notice, and fsynced data in it is lost. Fast commits after it are
ignored as well.

Without async commit nothing changes, because the commit block is
written only after all other blocks are on disk.

Hit by FuzzyRAID, a fault injection tester for RAID.

Fixes: 3caa487f53f6 ("jbd2: checksum descriptor blocks")
Fixes: 42a7106de636 ("jbd2: checksum revocation blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
 fs/jbd2/recovery.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/fs/jbd2/recovery.c b/fs/jbd2/recovery.c
index dce0c2d4faaf..559694dcadd8 100644
--- a/fs/jbd2/recovery.c
+++ b/fs/jbd2/recovery.c
@@ -696,6 +696,7 @@ static int do_one_pass(journal_t *journal,
 	__u32			crc32_sum = ~0; /* Transactional Checksums */
 	bool			need_check_commit_time = false;
 	bool			next_trans_started = false;
+	bool			last_trans_torn = false;
 	__u64			last_trans_commit_time = 0, commit_time;
 
 	/*
@@ -902,8 +903,20 @@ static int do_one_pass(journal_t *journal,
 			 */
 			if (need_check_commit_time) {
 				if (commit_time >= last_trans_commit_time) {
+					/*
+					 * With async commit, the commit block
+					 * can be on disk although a descriptor
+					 * or revoke block is torn. This is
+					 * corruption only if a block of the
+					 * next transaction is found.
+					 */
+					if (jbd2_has_feature_async_commit(journal) &&
+					    !info->end_transaction) {
+						last_trans_torn = true;
+						goto chksum_error;
+					}
 					pr_err("JBD2: Invalid checksum found in transaction %u\n",
-					       next_commit_ID);
+					       info->end_transaction ?: next_commit_ID);
 					err = -EFSBADCRC;
 					goto failed;
 				}
@@ -1024,6 +1037,16 @@ static int do_one_pass(journal_t *journal,
 	 */
 
 	if (pass == PASS_SCAN) {
+		if (last_trans_torn) {
+			if (next_trans_started) {
+				pr_err("JBD2: Invalid checksum found in transaction %u\n",
+				       info->end_transaction);
+				return -EFSBADCRC;
+			}
+			pr_notice("JBD2: Ignoring incomplete transaction %u block %lu\n",
+				  info->end_transaction, last_trans_block);
+		}
+
 		/*
 		 * With async commit, the commit block of the last transaction
 		 * can be on disk while some of its data blocks are missing. The
-- 
2.53.0

