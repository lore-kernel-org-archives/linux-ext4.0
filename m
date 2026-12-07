Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.128
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638196;
	b=fFoBpSTerJ1XkvRe6/xd7XFDgHOXLKufG3jOBeJIQGRE2x+2mOIFNl27xj7cDfJya2c2
	 SNLCoXThRfot84l4k9YrMAGToBEePzD5TIYvFEfygzPTyjqtUcussCqzY2kZVve2dHLaP
	 F4sCPkQ4QUpxBpYVA3+YIwG7JRsu7cdoNHbpO7NCdONkoIi8ILtJ34StEHB+wqlGHW2JO
	 yx69INeeWXWY84Oe0lpW0LqJywQfVnCJfEDFs4e8ox8aqdxHtdnv3VCXY8LyD6yg7arbE
	 xeb9B+XorXaJusI+1O4Ms91FhSdF+XYQS4NbHTcadc2gnGHSvXqiMo407OidFxjen6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638196;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z8FZzWTlNMmAbLcj/Id1IEv4xZYJtyugtKFne+1Z+eg=;
	b=C/irYXVjcUpIU6Nb/LK9HM/zPSaJQGpJPqiird4Rael3NTPWVbZWvDg5EFTD/oW2YdW4
	 aUyw5/UpI5sWQ+wEidB+JJ5Ua+MdLkQb4Jz/+XiZzSgR6GRYbnmKl/7mM4IifuLFLTV0D
	 VZRsMKiT823uRbRWgQD7EK/slmpXchp5n/8yrMg73spxSimnPtyQZyy+GY6Jt+YpwFXPz
	 ryJAEvZfL2MQPPFZOg/5HxE26lpaEDZPQnvAn0fLzMJpjj3V6wruLwYFDrJUfxYLXfcCC
	 aA0MigNjKeD67RlxAYCC3DjbPM0eSl7jMWrStjG5EW2vN226QYXnjmdw6dr958pXA1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wFJyt6xP;
	arc=none smtp.remote-ip=91.218.175.128
Received: from mta0.migadu.com (out-128.mta0.migadu.com [91.218.175.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B43E606A322
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 10:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B43E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=wFJyt6xP
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=scSQrnSvczJspKeIn9Esj3gaHH5XiasndUH7qusqxA8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796638193; v=1; x=1797242993;
 b=wFJyt6xPRqMyFsdy5PNNofGSoh2KV7aKcrIo7X463nMjwyEtxfP2XGBfsZICYt+4Ydqm6/5r
 wzOP3jeuzgjQSjNHmeZJ3MbxunRzVZRmUQKWHld71dfQFQTjEVa2dIwGo4rg2E61zrCrtcS/LIK
 jMUM9CA1k7mVPG+gfsvTqOVQ=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 27a7b5218a4db3ce;
	Mon, 07 Dec 2026 10:09:53 +0000
X-Mizu-Trace-ID: 27a7b5218a4db3ce
X-Migadu-Flow: FLOW_OUT
From: Lingxing Guo <lingxing.guo@linux.dev>
To: Theodore Ts'o <tytso@mit.edu>
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	Tao Ma <boyu.mt@taobao.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Lingxing Guo <lingxing.guo@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH] ext4: fix fdatasync(2) after in-place overwrite of inline data
Date: Mon,  7 Dec 2026 10:09:02 +0000
Message-Id: <20261207100902.702076-1-lingxing.guo@linux.dev>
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

For a file with inline data, a buffered write stores the new contents
in the inode's raw buffer, which is journaled metadata;
ext4_write_inline_data_end() clears the folio dirty flag and relies on
mark_inode_dirty() to get the new contents into the running
transaction.

However, when the write only overwrites existing bytes and does not
change i_size, ext4_do_update_inode() computes need_datasync = 0 and
only advances i_sync_tid, leaving i_datasync_tid pointing at an older
transaction that has already been committed.  fdatasync(2) then picks
that stale tid as its commit target, jbd2_complete_transaction()
considers the tid already committed and returns success immediately,
while the transaction carrying the new inline data is still running.
A crash in that window can revert the file to its old contents even
though fdatasync(2) reported success.

Fix it by recording the transaction that carries the inline data in
i_datasync_tid, mirroring what ext4_journalled_write_end() has always
done for data=journal writes, where file contents equally live in
journaled metadata.

The issue was reproduced on ext4 with inline_data enabled and
fast_commit disabled. After an in-place overwrite, fdatasync(2)
returned success, but the original contents were restored after
a simulated crash and journal replay.

The failure reproduced in all three trials. In comparison,
fsync(2) preserved the new contents, and fdatasync(2) did so
after applying this fix.

Fixes: f19d5870cbf7 ("ext4: add normal write support for inline data")
Cc: stable@vger.kernel.org
Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>
---
 fs/ext4/inline.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce47960..bc7825f454eae 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -875,8 +875,16 @@ int ext4_write_inline_data_end(struct inode *inode, loff_t pos, unsigned len,
 	 * ordering of folio lock and transaction start for journaling
 	 * filesystems.
 	 */
-	if (likely(copied))
+	if (likely(copied)) {
+		/*
+		 * Inline data lives in the journaled inode buffer, so
+		 * fdatasync(2) has to wait for the transaction carrying
+		 * it, in the same way as for data=journal writes (see
+		 * ext4_journalled_write_end()).
+		 */
+		ext4_update_inode_fsync_trans(handle, inode, 1);
 		mark_inode_dirty(inode);
+	}
 out:
 	/*
 	 * If we didn't copy as much data as expected, we need to trim back
-- 
2.34.1

