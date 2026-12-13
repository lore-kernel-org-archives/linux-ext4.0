Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=18.9.28.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797139580;
	b=zuQcovcmW9XhoGaKKO802a0gRS2l7aIob3FVefCcswAijDFM6iUe2DTMsKLQSPp5X3wj
	 yL7pnJDpC+Buiutqf4AgNvdiyumditM3uiN5N36yxTKYfTE5yO+bh0cu85d+JNGvUsc+D
	 00M25PlRgYxZ7+FToyRct9Wly8Wy6XmkLeeG6j39H93xmL5IuEQ3xwAPCwgbNsdLhUn+a
	 Q1Ge0lCwxyuibdmWWMR5rsQ9NP7pcWTMxJtsBBSnV0x4eau6xbLO6LkUif3V13L7CXgnt
	 nN+d1PGazgRxnuWAHy67HnSDlJj3Lwyu+Nyzei4NnftOPMFrnhkf0bch5FnC3/+eY/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797139580;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v9F0/6AaL2HA4B5+BNK1v1B2G3lV+lvHWMFjcqa4/PU=;
	b=Wp06BDeFKGGz+1EVvitndEYAyE/OsPc70wsS16Upxf2Hupb2dpOIUsV2DoifHfzDb2jZ
	 DPSao7urWqZcjKscF94bizFEl6UMBbOfbwSFbaGRZjC+jtNx4QK8RIsLRqi/eR2Gi0Efn
	 NN1PzdhC5/sJm10AWF3Dwa/cjS9Fw77K2LpLwL6McE7S66TZNJ0gwd41UuJw3BgvlwWxo
	 VW430IzBkL6wZXAentMEmv/38/OvOtBn7IUrodj/ul5o46Ic65dhfZsK5a3phB5DeIpJb
	 2mur4MdBR2YsjmWJXGRgbuM7/jUqZTYarHyTEAR7MBM69kRNi0NkMes9wTRtP9wvkvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mit.edu;
	spf=pass smtp.mailfrom=mit.edu;
	dkim=pass header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b="E7fFIjB/";
	arc=none smtp.remote-ip=18.9.28.11
Received: from outgoing.mit.edu (outgoing-auth-1.mit.edu [18.9.28.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B024F606A31D
	for <linux-ext4@vger.kernel.org>; Sun, 13 Dec 2026 05:26:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B024F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mit.edu header.i=@mit.edu header.a=rsa-sha256 header.s=outgoing header.b=E7fFIjB/
Received: from trampoline.thunk.org (pool-173-48-102-67.bstnma.fios.verizon.net [173.48.102.67])
	(authenticated bits=0)
        (User authenticated as tytso@ATHENA.MIT.EDU)
	by outgoing.mit.edu (8.14.7/8.12.4) with ESMTP id 6BD5Q525032363
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 13 Dec 2026 00:26:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mit.edu; s=outgoing;
	t=1797139567; bh=v9F0/6AaL2HA4B5+BNK1v1B2G3lV+lvHWMFjcqa4/PU=;
	h=From:Subject:Date:Message-ID:MIME-Version;
	b=E7fFIjB/WKZ3ijuXeRd7AUklbsfVLQY41ywjXq7x85nhixd8SMx3f/PFEfTOABszW
	 +mdsmznQKrV2Xf2rpyBKLsGWdzOs/SUX6ZBJ5DDzUu1ebHfcsbwT8JVnSCE3UFsalv
	 d1YdjFdHZsbJQWMVIAMTmZCYQ+uRzJOu/p7uk52cf7mW4vMZ7tjAuzJOK5uWuAnI/C
	 pIZbTh5gJ8VY1MJMSZ+VzUv3ND3VPL7GPAADnidAiUMbpFxjp7sT3F1aZRvwLAIby9
	 UX9Ix1kL5NfCORNqymBJcygvnNjj8kmZ0EhaA+qQJhRYoPduhXBVS66wlkq+Zlh1ng
	 9xbYvYjLxU2Aw==
Received: by trampoline.thunk.org (Postfix, from userid 15806)
	id 770342E0134; Sun, 13 Dec 2026 00:26:05 -0500 (EST)
From: "Theodore Ts'o" <tytso@mit.edu>
To: Ext4 Developers List <linux-ext4@vger.kernel.org>
Cc: "Theodore Ts'o" <tytso@mit.edu>, stable@kernel.org
Subject: [PATCH 04/15] jbd2: fix off-by-one bug in fc_do_one_pass()
Date: Sun, 13 Dec 2026 00:25:50 -0500
Message-ID: <20261213052604.3026989-5-tytso@mit.edu>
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

If the fast commit journal is completely full, fc_do_one_pass() will
go one block too far, since j_fc_last is an exclusive upper bound.
This lead to the journal recovery failing and the file system getting
declared corrupt.

Cc: stable@kernel.org
Fixes: 5b849b5f96b4 ("jbd2: fast commit recovery path")
Signed-off-by: Theodore Ts'o <tytso@mit.edu>
---
 fs/jbd2/recovery.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/fs/jbd2/recovery.c b/fs/jbd2/recovery.c
index c1970604138c..860574b68660 100644
--- a/fs/jbd2/recovery.c
+++ b/fs/jbd2/recovery.c
@@ -242,7 +242,7 @@ static int fc_do_one_pass(journal_t *journal,
 	if (!journal->j_fc_replay_callback)
 		return 0;
 
-	while (next_fc_block <= journal->j_fc_last) {
+	while (next_fc_block < journal->j_fc_last) {
 		jbd2_debug(3, "Fast commit replay: next block %ld\n",
 			  next_fc_block);
 		err = jread(&bh, journal, next_fc_block);
-- 
2.53.0

