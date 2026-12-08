Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.71.94.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697160;
	b=weHZsACT3P0J1zycIqxnrFSRn+lG1io3m8FpENHEfBjtCiBfbD073AM3Z1jVehop7F8c
	 2PGCQ7LmNpGL28gjC2gnntyLk+qSYLvAb9sMC2MmmLbbT1h3kfR5TYUvEhaWgjlcafZm9
	 Y33agvdcVFJY4LQddbhc0xSwIdkv4FRkyzMKfh7LiFnX0q3b1XcqzP7iZ98fA9XVsqKjf
	 j+zT96mu7qwaqTA9lYikyKms+Z/cgIVA72fERyeWV177Ah75JFwrwPII6xUv0GRzyAy22
	 DIaCY2O/JpFgBaf+mPYKQPrECo9BKKEVrTrfrS1Yv8al5Ly6BwFhlfgYNjpunNV11KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697160;
	h=DMARC-Filter:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=WJIOT0AAekqiplVhKZT2nLGzgtR7UlPg7jZ6CF9iwVk=;
	b=tiZq9FgACEuZukAM4mK8362TnUsVGfKLhhK9NKFX6lmhvpYCZn8vNZWKkA6CX7XssYDU
	 0LStygxLLiMCiZS+uQO/GWF9HashRSAfC6hiqVoeAZAx3odVYH+3cZGvtHc4pv9Jyyula
	 q95I59lWW+51FM6JbX4TWlnk05LQejckQWHRzzVrHNb9HVJyYGimu0YjtXZCnMwCWG6IT
	 KWKmtZtReifJLG2KqX2HEdT3K4BdmlAmOe0/0aoYXf/0ls2Gtt+SxjDyrjk0rXjqJiTvy
	 xS+rHt/iAbjxaYQztqZtX+jOYYEyKdwYP+IMFIEp713/EkQXgOOEk5AwquZ27iV/XIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=huaweicloud.com;
	spf=pass smtp.mailfrom=huaweicloud.com;
	arc=none smtp.remote-ip=124.71.94.104
Received: from dggmsgout13.his.huawei.com (dggmsgout13.his.huawei.com [124.71.94.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D833606A335;
	Tue,  8 Dec 2026 02:32:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D833606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=huaweicloud.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=huaweicloud.com
Received: from mail.maildlp.com (unknown [172.19.163.177])
	by dggmsgout13.his.huawei.com (SkyGuard) with ESMTP id 4jk2zl5RX7z1rqgv;
	Tue,  8 Dec 2026 10:32:03 +0800 (CST)
Received: from mail02.huawei.com (unknown [10.116.40.112])
	by mail.maildlp.com (Postfix) with ESMTP id B5D3140B87;
	Tue,  8 Dec 2026 10:32:29 +0800 (CST)
Received: from [10.174.179.19] (unknown [10.174.179.19])
	by APP1 (Coremail) with UTF8SMTPSA id cCh0CgC3npU7bBdruK_nAA--.37087S3;
	Tue, 08 Dec 2026 10:32:29 +0800 (CST)
Message-ID: <9876d7dd-b48d-4f6d-9655-dcb27a87d545@huaweicloud.com>
Date: Tue, 8 Dec 2026 10:32:26 +0800
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [syzbot] [ext4?] WARNING in ext4_destroy_inode
To: syzbot <syzbot+dff60cf055441c35f817@syzkaller.appspotmail.com>,
 adilger.kernel@dilger.ca, jack@suse.cz, libaokun@linux.alibaba.com,
 linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
 ojaswin@linux.ibm.com, ritesh.list@gmail.com,
 syzkaller-bugs@googlegroups.com, tytso@mit.edu
References: <6b15c535.5bcce40b.3b9993.0091.GAE@google.com>
Content-Language: en-US
From: Zhang Yi <yi.zhang@huaweicloud.com>
In-Reply-To: <6b15c535.5bcce40b.3b9993.0091.GAE@google.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:cCh0CgC3npU7bBdruK_nAA--.37087S3
X-Coremail-Antispam: 1UD129KBjvJXoWxJF1fAFWDZF4ktw4UAF4fZrb_yoW5GFW3pa
	4DKwnxCr4DJr1Dur4rXFW7Zw1j93ySqF48Za93GanxXF15A3y7KFW8Ka4j9FWUJ34DAw4x
	Xr40krW8XF4rAFJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvjb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I20VC2zVCF04k2
	6cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rwA2F7IY1VAKz4
	vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7Cj
	xVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVCY1x
	0267AKxVW0oVCq3wAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0VAKzVAqx4xG
	6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1lOx8S6xCaFV
	Cjc4AY6r1j6r4UM4x0Y48IcVAKI48JM4IIrI8v6xkF7I0E8cxan2IY04v7MxkF7I0En4kS
	14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I
	8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8
	ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x
	0267AKxVWUJVW8JwCI42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_
	Jr0_Gr1lIxAIcVC2z280aVCY1x0267AKxVWUJVW8JbIYCTnIWIevJa73UjIFyTuYvjxUF1
	v3UUUUU
X-CM-SenderInfo: d1lo6xhdqjqx5xdzvxpfor3voofrz/

#syz test

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 07a62d8569d31..c477ffa6a16cb 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4445,11 +4445,26 @@ static int ext4_iomap_map_writeback_range(struct iomap_writepage_ctx *wpc,
 	return 0;
 }

+/*
+ * Clear the disksize-grow-pending state if the discarded part of @folio,
+ * i.e. [@pos, folio_next_pos(folio)), covers the zeroed EOF block which
+ * straddles i_disksize.  The pending block is going away without being
+ * written back, so no ioend can cover it anymore.
+ */
+static void ext4_iomap_clear_disksize_pending_folio(struct inode *inode,
+		struct folio *folio, loff_t pos)
+{
+	loff_t pstart, plen;
+
+	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
+	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
+		ext4_iomap_clear_disksize_pending(inode);
+}
+
 static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 {
 	struct inode *inode = folio->mapping->host;
 	loff_t length = folio_pos(folio) + folio_size(folio) - pos;
-	loff_t pstart, plen;

 	ext4_iomap_punch_delalloc(inode, pos, length, NULL);

@@ -4457,9 +4472,21 @@ static void ext4_iomap_discard_folio(struct folio *folio, loff_t pos)
 	 * Clear the disksize-grow-pending state if the zeroed EOF block
 	 * fails to write back and is discarded.
 	 */
-	plen = ext4_iomap_get_disksize_pending_range(inode, &pstart);
-	if (plen && pos <= pstart && folio_next_pos(folio) >= pstart + plen)
-		ext4_iomap_clear_disksize_pending(inode);
+	ext4_iomap_clear_disksize_pending_folio(inode, folio, pos);
+}
+
+static int ext4_iomap_error_remove_folio(struct address_space *mapping,
+					 struct folio *folio)
+{
+	/*
+	 * The zeroed EOF block that straddles i_disksize can also be
+	 * removed from the page cache without writeback.  Clear the
+	 * pending i_disksize state here, in case no ioend covering the
+	 * pending range is ever submitted.
+	 */
+	ext4_iomap_clear_disksize_pending_folio(mapping->host, folio,
+						folio_pos(folio));
+	return generic_error_remove_folio(mapping, folio);
 }

 static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
@@ -4699,7 +4726,7 @@ static const struct address_space_operations ext4_iomap_aops = {
 	.release_folio		= iomap_release_folio,
 	.migrate_folio		= filemap_migrate_folio,
 	.is_partially_uptodate  = iomap_is_partially_uptodate,
-	.error_remove_folio	= generic_error_remove_folio,
+	.error_remove_folio	= ext4_iomap_error_remove_folio,
 	.swap_activate		= ext4_iomap_swap_activate,
 };

