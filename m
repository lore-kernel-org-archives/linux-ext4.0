Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139580;
	b=A/S94AMoHvNzWLuhCzuwMqlgZ/gagBszm7o0Pzl73sjIMW//FVVrozr1jU08SJYRS/fn
	 oX4tusmBs+dP2NG5zKdnA8ey38yDLkAAvxMKMjq1WGO8sRMGi/LaVCRJvJSnilU8Y2TrX
	 9VMKQJGpV4GvfRmZiVSdIACGJy9X2pSIdJgRrcW/7PP+IULS95SIdIAxKmMl9Q9GPE8M/
	 xjSmL6I2I6uuRCYFGgvjN6K4bgCSisCEeiN5LC2799bUn/vtuoWzX9acs/kQN3/S80fG7
	 TzrVhoxZEbEPctmQS8Ei+gK8mUkgR/DksAWTUxAXzSDvQ2VhPE6/T5GklceonnGgppQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GSf7zp/ENvhRVh5O1O3MyWv5DN9IkHy03AQQ/2+U7iE=;
	b=xc+4YWKqvmG0gBpFVVCwXdLl+a0n9vFl9jel7DrTB3dMhbONY9s2+/5aNC9poR1XAc9l
	 bPT0n8UArTs6/UavzRjvb4j4Lab84bwQufFyvvZDNy1VpGZ4ET8TJzvoS8l1mbCZjCTGc
	 6yz0z95839iOQg47zfqukGVpLfSOkrfxfLTxgiiLQexEOdcPHt2SdDKNPw6wcCXEYw3zy
	 pwIbQfUZmVMJQfYSXrEPZ2ayp/lh/JDhWaZ7MlJHDF/9KIlN0PAR7hWZeLUCLesGGUamg
	 uGirW0u0rX5L7WQCI79cy21/MjJuaxtHMM5KwcmCU7wmozHF/QmmJeQeCQIUH0xSimA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=T2mAbtwG;
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541DE606A33F
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541DE606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=T2mAbtwG
Received: from trampoline.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BD5Q5Lv032346
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 00:26:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797139567; bh=GSf7zp/ENvhRVh5O1O3MyWv5DN9IkHy03AQQ/2+U7iE=;
	h=From:Subject:Date:Message-ID:MIME-Version;
	b=T2mAbtwG9u60czNwrUvttfyZy5i+d+VPqwqPPZ5+Cg2ApdFf4OFKb+kTGz05Oi0m7
	 Wl2Y/TVZplk2FR1tCp0BjI799TjGFAXKkr474ZPjqSyopYHab1BBYJl9nszyqTdB57
	 0PtEPNsU/aCr9t3a2oHduJBhzZO0RVN/V5XMtHm7Z6ygS8kXA3Q3/C3TK89WSOohpx
	 VS7mFMfTTrSCsd3yeGiKDJQfiA+svNfkaB71SBaoSiMcoFHzP5Tnqgk/riBc6eunnb
	 izQTYI75YGdfGprOLMmmDJgrJ+VszkYMFQ76eDgpGazgmr1uDYMbJL6f89CHrkNNHE
	 102oPArJ4sA8g==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id 6D4032E011C; Sun, 13 Dec 2026 00:26:05 -0500 (EST)
From: "Theodore Ts'o" <tytso@mit.edu>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>, stable@kernel.org
Subject: [PATCH 01/15] jbd2: fix async commit checksum verification for csum v2/v3
Date: Sun, 13 Dec 2026 00:25:47 -0500
Message-ID: <20261213052604.3026989-2-tytso@mit.edu>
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

In do_one_pass(), when a commit block fails checksum verification during
PASS_SCAN with JBD2_FEATURE_INCOMPAT_ASYNC_COMMIT enabled, recovery
records info->end_transaction = next_commit_ID and falls through to
inspect the next transaction (N + 1) to distinguish an interrupted final
commit from mid-log corruption.

This wasn't getting handled correctly for
JBD2_FEATURE_INCOMPAT_CSUM_V2 and JBD2_FEATURE_INCOMPAT_CSUM_V3
because the follow-up check for the next transaction was only being
done for legacy v1 checksums.  Fix this by moving the check so is done
for all checksum variants.

Cc: stable@kernel.org
Fixes: 1f56c5890e3e ("jbd2: checksum commit blocks")
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
---
 fs/jbd2/recovery.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/fs/jbd2/recovery.c b/fs/jbd2/recovery.c
index cac8c2cd4a92..c1970604138c 100644
--- a/fs/jbd2/recovery.c
+++ b/fs/jbd2/recovery.c
@@ -823,18 +823,18 @@ static int do_one_pass(journal_t *journal,
 			 * much to do other than move on to the next sequence
 			 * number.
 			 */
+			if (info->end_transaction) {
+				journal->j_failed_commit =
+					info->end_transaction;
+				goto done;
+			}
+
 			if (jbd2_has_feature_checksum(journal)) {
 				struct commit_header *cbh =
 					(struct commit_header *)bh->b_data;
 				unsigned found_chksum =
 					be32_to_cpu(cbh->h_chksum[0]);
 
-				if (info->end_transaction) {
-					journal->j_failed_commit =
-						info->end_transaction;
-					break;
-				}
-
 				/* Neither checksum match nor unused? */
 				if (!((crc32_sum == found_chksum &&
 				       cbh->h_chksum_type ==
@@ -868,7 +868,7 @@ static int do_one_pass(journal_t *journal,
 
 			if (!jbd2_has_feature_async_commit(journal)) {
 				journal->j_failed_commit = next_commit_ID;
-				break;
+				goto done;
 			}
 
 chksum_ok:
-- 
2.53.0

