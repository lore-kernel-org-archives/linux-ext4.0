Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798685342;
	b=JzllBS9RHechFh8IebHfAo4QesnaJRFZEjE0kLRrAQmOxq668ig19b8tEsL9waj8hCGD
	 yQJZ+dEsv5VTKt981AwseI5GWcPrUUh9tmQfcUjLRYz8xgUwZCo4OnxSHe/Xtb2hoDz6z
	 /587dbtFdP4xIbRRn8APjkKHF1hT69BuNA0+i5qrkc63aSxBskx/W/qwmusESTOPmbV3H
	 QJXaGzasXvZNCy9tzefg1SJ5dx+69akrLpQuHobWvNc2glB2aOzQpUTkiJdE4YlLeLzgb
	 ScZpNs5qXKfxpLH78slOLttYXbLLbaQINT0ozw9JdqshH/CxMiwNQgwblB3tWhxamSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798685342;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=kGUJf3P9mEqMBQLUeHEMkODuxEwrXMDBLGDfosjgTa4=;
	b=rkT97bwVOsKBC4ol0exAK6kHqPKk8gcT/Oq+p4K48Wup1r5YqDdTe63bZBX1BzyN+kbl
	 rajvBqtUWr8HGfrsC8VW//aaF2pt6+LMB8aj6OPDse5L8uOr4tgML7N/dgYV7rembMdi9
	 U+eyv7ZX1UEVDvT6khlbzaponFaZhGGd5VvFX9asufCY4TmdvNnHvJN7UqBBhUR1ysgxm
	 SVsWFsL8bobRM1ix3iOhXBQ99PBsu3gndbirnX6D7Zi2vRrK6YNFZtRzUUU+nQmyjPJR6
	 +Q8ZN0T87kSSpHaO6gP7NxpSvt/ogK8thGlADXj7Y9z+gWEUAxcp792DD6xiRH+89hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=ZDBOo350;
	arc=none smtp.remote-ip=185.70.43.170
Received: from mail-43170.protonmail.ch (mail-43170.protonmail.ch [185.70.43.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D611606A31F
	for <linux-ext4@vger.kernel.org>; Thu, 31 Dec 2026 02:49:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D611606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=ZDBOo350
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798685337; x=1798944537;
	bh=kGUJf3P9mEqMBQLUeHEMkODuxEwrXMDBLGDfosjgTa4=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=ZDBOo350kqSMx13/9Ls4aw/ePTSMUyT79VEwDBjurkLmViL17isbAq/oWUMA7dxBk
	 TMKPWkpfsjwa+dVq39UGQFxJqivWtCa4QGCxB0PVXz1TFKDpgE2nJc+pfUGp29xQtE
	 MTkjRsQILCETENr6t7lam5eYBdYxGiKIZgsT6fglXELGjZ3+dBH7nKBD2rXO1DPqd0
	 gvmNUo9DEjCn1+GUxGJHDeKFO0Kn7zBGEi3C8q6xQZUZ1TuYG/VXgSrq46nOu+pFmO
	 6BeCHYis8iMc3XasaH4qLsdRDDj+2hInGdbYexiz/cos4cZOHsQLDOfNuGjQTr8luU
	 UjAzghH9OiMWw==
X-Pm-Submission-Id: 4k0BGV4P1Sz1DDLf
From: Miroslav Cimerman <mc@raidlab.org>
To: Theodore Ts'o <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org
Subject: [PATCH] ext4: fix fdatasync(2) after moving extents
Date: Thu, 31 Dec 2026 02:48:37 +0000
Message-ID: <20261231024837.4017128-1-mc@raidlab.org>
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

EXT4_IOC_MOVE_EXT (e4defrag) doesn't record that it changed the blocks
of both files, so fdatasync(2) doesn't wait for the transaction. After a
crash the old data can be back, even if a file was overwritten and
synced.

Fix it like commit 67a7d5f561f4 ("ext4: fix fdatasync(2) after extent
manipulation operations").

Fixes: b436b9bef84d ("ext4: Wait for proper transaction commit on fsync")
Cc: stable@vger.kernel.org
Signed-off-by: Miroslav Cimerman <mc@raidlab.org>
---
Hit with FuzzyRAID, a fault injection tester, originally for RAID.

I used an LLM for help with root cause analysis and this patch.

 fs/ext4/extents.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index b65b0261ee5c..b5f3709a1ea6 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -6159,6 +6159,10 @@ ext4_swap_extents(handle_t *handle, struct inode *inode1,
 	}
 
 errout:
+	if (replaced_count) {
+		ext4_update_inode_fsync_trans(handle, inode1, 1);
+		ext4_update_inode_fsync_trans(handle, inode2, 1);
+	}
 	ext4_free_ext_path(path1);
 	ext4_free_ext_path(path2);
 	return replaced_count;

base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.53.0

