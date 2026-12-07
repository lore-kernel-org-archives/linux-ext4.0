Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.249
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796646949;
	b=lhUDG2a8d7bWM67v4TW0KRnJvzUKX2fkEChz6dZzh4ekvYUSn4txZmDsLtlXWz0o0RU/
	 R4oRNihCFbinQvWlveLcpKfU/GLWIg63IX6YG6BfeG0ot1Q33RrqQqtE3m7odgD7oXSwa
	 qJEteecGDcIKyle2JHFXkPMATH7iCWbBN7nkIig8pt3U4eHN8GLaRh/ngvtLp7k6s1iqn
	 QZYt4tqYnI5kRgG2USV9D8GMGd3J4ezj+foaHS52LacoXx/N2a+oMgZFsj7kxWR3H3R0T
	 oprz7uq6TJG2HSGyHb7PM41xgAarUW33H7H8ulyZ225cTjXEajKr/lN7B+KWT5a4FDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796646949;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=JlqZyDxTshge30dEq8YayhOBHbwayPja0as+DZKHREg=;
	b=e2Kn54xhRMH3MOyEVRaVe5Ku8S2Ka/WZVhK+DxKST1aUjGVMUXmGugN9mQTKwRNJNDcE
	 0HznUDwcn671PePqAflDBP9GL+vyR7zcfAX7UGbFstcs4i1LXm7nnc4ceJ6blteW30F6L
	 AfzRN4yBbZxKWRTMlDYnyid00RDR/vI54P+f+Ke65yBqgPbe9IpTG/gQTi3sXi6cGbIse
	 uEokrDJF6Ryrw7w/HZN2AjEgTfxcbI7YOyskdsBxsvAzoh/EDZIzYYeoiL9Sfk1ehCC2S
	 cVUEQnhHwGW4G9l7pX3rd5nxKGLyfVhGea8HWoahzlT6So+5UKFAbrygTNAmado+neQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L9WrXrTJ;
	arc=none smtp.remote-ip=95.215.58.249
Received: from mta1.migadu.com (out-249.mta1.migadu.com [95.215.58.249])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEADD606A31D
	for <linux-ext4@vger.kernel.org>; Mon,  7 Dec 2026 12:35:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEADD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=L9WrXrTJ
X-Envelope-To: linux-ext4@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=o7v8pcrDMHdUOUv5tgqAni4rrh8cQCqpWxdOw3zZOe8=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796646946; v=1; x=1797251746;
 b=L9WrXrTJrFjkYOiQ9LzmP9QWcLl8tSwljRVlKnKRD6O2bV4RsT437GFovquM6IQrTOwhX28b
 Y2DAuUsDC3eWgK65Kqf/S0BXGO/GBT+Ik9pKmugXag3UBejOR2CEe2fawnZanvqywWFxAHacmHe
 q/yxJwCVpD0SAlA/UFrnSv6w=
X-Envelope-To: linux-ext4@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 5bfe8db84f539e3f;
	Mon, 07 Dec 2026 12:35:39 +0000
X-Mizu-Trace-ID: 5bfe8db84f539e3f
X-Migadu-Flow: FLOW_OUT
From: Lingxing Guo <lingxing.guo@linux.dev>
To: tytso@mit.edu
Cc: adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	jack@suse.cz,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	harshadshirwadkar@gmail.com,
	linux-ext4@vger.kernel.org,
	Lingxing Guo <lingxing.guo@linux.dev>,
	stable@vger.kernel.org
Subject: [PATCH] ext4: fix mount failure after fast commit of inline data conversion
Date: Mon,  7 Dec 2026 12:34:53 +0000
Message-Id: <20261207123453.915681-1-lingxing.guo@linux.dev>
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

When an inline data inode is converted to block-based storage,
ext4_destroy_inline_data_nolock() removes the inline data and clears
EXT4_INODE_INLINE_DATA. Some conversion paths then allocate data blocks
within the same transaction, causing ext4_fc_track_range() to record
the new block mappings. Its inline data check cannot prevent this,
because the inline flag has already been cleared. The removal of the
system.data xattr also bypasses the fast commit ineligibility mark in
ext4_xattr_set_handle(), since the conversion calls
ext4_xattr_ibody_set() directly.

If that conversion transaction is only fast committed before a crash,
recovery replays the ADD_RANGE record against the on-disk inode, which
is still in inline form. ext4_fc_replay_add_range() has no inline
check (unlike ext4_fc_replay_inode()), so it calls ext4_map_blocks()
on the inline inode, which misinterprets the inline data as block
mappings and fails with EFSCORRUPTED, e.g. "inode #12: block
1684234849" (0x64636261, the first four bytes "abcd" of a 20-byte
inline file). The filesystem can no longer be mounted:

  JBD2: journal recovery failed
  EXT4-fs (vda): error loading journal

This was reproduced consistently: on a 64M filesystem freshly
created with mkfs.ext4 -O inline_data,fast_commit, creating a
20-byte inline file, fsyncing it, ftruncating it to 100 bytes,
fsyncing again and then cutting power (simulated by killing the
VM) made the next mount fail in 4 out of 4 runs; the fast commit
area contained HEAD, ADD_RANGE, INODE, TAIL while the on-disk
inode still carried the inline flag.  With this patch all runs
mount cleanly and the file is recovered with its new size.

Fix this by marking the conversion transaction as fast commit
ineligible in ext4_destroy_inline_data_nolock(), immediately after
clearing EXT4_INODE_INLINE_DATA. This forces a full JBD2 commit,
preserving the inode format transition and xattr removal together.

Placing the check in the common inline data destruction path covers
all callers without depending on their individual fast commit
tracking behavior.

Fixes: 8016e29f4362e ("ext4: fast commit recovery path")
Cc: stable@vger.kernel.org
Signed-off-by: Lingxing Guo <lingxing.guo@linux.dev>
---
 fs/ext4/inline.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/ext4/inline.c b/fs/ext4/inline.c
index acdc65ce47960..1a6f0df1f35d0 100644
--- a/fs/ext4/inline.c
+++ b/fs/ext4/inline.c
@@ -502,6 +502,18 @@ static int ext4_destroy_inline_data_nolock(handle_t *handle,
 	}
 	ext4_clear_inode_flag(inode, EXT4_INODE_INLINE_DATA);
 
+	/*
+	 * Converting inline data changes the interpretation of i_block
+	 * and removes the system.data xattr. Some conversion paths then
+	 * allocate blocks and track ADD_RANGE records after the inline flag
+	 * has been cleared. During recovery, these records may be replayed
+	 * against the old inline inode, interpreting file contents as block
+	 * pointers and aborting journal recovery.
+	 *
+	 * Force a full commit of the conversion transaction.
+	 */
+	ext4_fc_mark_ineligible(inode->i_sb, EXT4_FC_REASON_XATTR, handle);
+
 	get_bh(is.iloc.bh);
 	error = ext4_mark_iloc_dirty(handle, inode, &is.iloc);
 
-- 
2.34.1

