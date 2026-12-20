Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754885;
	b=RaB5fi76tkkef+UZP52ULox6ErFEZeen8W+RX8Fu9L2cgwlEhgBvWNgddzoCuO1NygyL
	 0T4tEJWLUkltQ4l5BB+LTvn/j/hml1fiykoPPIXPQo7BU89Fl1bbMa/273+ccPWhEVzrn
	 1Vil5C4LYIrORP5QktmESs6PHZjSnZQFSWppyono/JfWYi1A2YpRQyhdoq0Tkl+sH2EWC
	 UkuJba7rHvP9XyGBzw76O8j9ZU5txzD7mGEFOplesA93M8afnN4ZRCkT2yEJ4ipDVycty
	 NA6G0ojD3wvxVTaxE77lA4db9XdwmntrczXCwlzYomsuczDBCnnLPwILgyvw+TjpUbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754885;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=58r2svA8GnmdWuo+og6YIMUd0KnYABY8Vmv+uFk82XE=;
	b=AmIXO/emJWokToHJrjjW6uNVkoW+nqfB35DqvtxOKBUwkRiXhRVtpGlJVpy1PUmWlfc+
	 7HdJKp9vvySDEo1p51fDQ6GElxTcXAiwF5ACLitQAJgpJg0jxpeJQXVMRVr9t3Sqq5IpW
	 mI/POB9gDFxMpSPbvVuXEW7yacHN9qFavnrSpiJaI7OYupDFekkPniDlPydzDeF/ZXdvi
	 dvUEIyH7LZr6NicXnvLOhqA/HutEd47m1PHo++FnfBY9Nb9xg4h17nFel70CczmX4q/+B
	 113roVPZ9+dtBO2ezIIYlUtSmA/CXIy2n/aQEzvylVRh+V5BiRjsPzGC/rz++nbnoFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="ggu/aB2/";
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D286606A689;
	Sun, 20 Dec 2026 08:21:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D286606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ggu/aB2/
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6UKPf2181258;
	Sun, 20 Dec 2026 08:21:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=58r2sv
	A8GnmdWuo+og6YIMUd0KnYABY8Vmv+uFk82XE=; b=ggu/aB2/Vo7kBpFQpfmOMV
	dHkhDzA719bAXuVJ+K91iGZbt9Rp3cAJyj8Wxns7A4JIgLM7Y/df1tqwKqvnK8G4
	7f1xI0gfYU4QWb/9zJWw4+u23hkPgyFlAn2w8TFWNe5S4asYp/U4k5ZmCPdDQ3RJ
	4VaZcT6N3qlS7lEC6KkZpMK80bXgChm9alCyQbXZFfrqpGPmdj/FHLLIPfGlvxXl
	UGA5Ug6I+YV9LdQFcCh5F9NXvHVMCDU2g+ob129yaH7Eer/o0I6jfuLfqHAg5Xb2
	oM2IYdNMv6r/Xy2BQFln+FgSsC+YljHc3wKxsbcF9WgCQkvJa5Za0aP4FJTpOA9Q
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4uua7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:14 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YeVQ794767;
	Sun, 20 Dec 2026 08:21:13 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mv8y05-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:13 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8LC9r40305374
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:21:12 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 41A905807F;
	Sun, 20 Dec 2026 08:21:12 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F10AA58086;
	Sun, 20 Dec 2026 08:21:08 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:21:08 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:21 +0530
Subject: [PATCH v3 09/14] ext4: add tracking for unwritten to-be-converted
 ranges in non iomap buffered path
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-9-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
To: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Zhang Yi <yi.zhang@huawei.com>
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX5JNKS8F07AZe
 AO3Ik+6LRLEpA8oMhFYZnmFvNs1GVh2os0y3G/PfOAMkiwxvJCZpWTwN4UQayPgFqZwKftbBW5J
 YHDy0jfwXzomcsw7B38ctqimInOWFgs=
X-Proofpoint-GUID: kuytzlKZt2u4gnNPoEGvRNuxrBSli19J
X-Proofpoint-ORIG-GUID: OgIGZ0kbhNSJUYqIEQOEs4KmOsA8vucy
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b278ffa cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=bAwhdEqwVh5Rvk-plIMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX9zF2tXN8mu6f
 v/bdv1KIJ0mq2BWIFGwa+MaXe1PY2qhrg6CdQap6A87Za6amkoH+cOpEgtWLLrGAhovNvOsA/t6
 x7U6BKV7fVzG5yH2SzCLAlg4MSf0K2DvKzQIFsOhust2Nd/1rNPVVxFYd0+esp7lXOcGRnPGEop
 nqma2+gGD400vG8ikDiX0nm1R4rjztmEMCwx/7/1qeg4rJzUS1GcJDdjHv/I9gVBRkuhWa7/02U
 LKIBLa6zk+4P540N5ZSJTj4lm5Y4vt/78OgHARGfEkgeaiWyq6lC/VYj8qQGZQQemAW4zCr2Jld
 +Ytkcu433M8mD6tOKbDw21PDAIou/5IVSzps1DLejNZKnkRHlUHaNQK5FBLBjgyKRLWBd+jrtp3
 jawotlmSNgsp6UQdUssUeW6VF2QqEJJRLOoQ07iP/jZceI8lPuDSqU6aSDoTHK9IKWH3IJL/l2L
 SxucR4I3hXNGABU2Shw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200024

Make sure non iomap buffered write paths pass the
EXT4_GET_BLOCKS_CONVERT_PENDING flag to track unwritten ranges that are
about to be converted. This enables tracking such ranges in extent status.
This avoids data corruption by allowing endio extent zeroout code to avoid
zeroing over such ranges.

Note that CONVERT_PENDING and folio writeback state will always exist
together (serialised by folio_lock()). This ensures paths like
ext4_move_extents() won't silently drop CONVERT_PENDING state (as it drops
es cache).

In case of an error, we discard the CONVERT_PENDING ranges by punching the
es cache in the whole range, which should be safe as there should not be
any delalloc extents there.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/inode.c   |  3 ++-
 fs/ext4/page-io.c | 25 +++++++++++++++++++++++++
 2 files changed, 27 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index ac4ee98fb6e4..7650c02cba67 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -2580,7 +2580,8 @@ static int mpage_map_one_extent(handle_t *handle, struct mpage_da_data *mpd)
 
 	dioread_nolock = ext4_should_dioread_nolock(inode);
 	if (dioread_nolock)
-		get_blocks_flags |= EXT4_GET_BLOCKS_UNWRIT_EXT;
+		get_blocks_flags |= EXT4_GET_BLOCKS_UNWRIT_EXT |
+				    EXT4_GET_BLOCKS_CONVERT_PENDING;
 
 	err = ext4_map_blocks(handle, inode, map, get_blocks_flags);
 	if (err < 0)
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 059827b961ec..1d1cd1362c46 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -158,6 +158,29 @@ static void ext4_release_io_end(ext4_io_end_t *io_end)
 	kmem_cache_free(io_end_cachep, io_end);
 }
 
+/*
+ * The unwritten ranges of a failed io_end were marked convert pending in
+ * mpage_map_one_extent() before the IO was submitted but will not be
+ * converted, so drop the cached state. For simplicity, we just drop every
+ * extent status entry in the range rather than hand picking only the convert
+ * pending ones. This is safe because no delalloc extent can exist here since
+ * the range is under folio writeback.
+ */
+static void ext4_io_end_clear_convert_pending(ext4_io_end_t *io_end)
+{
+	struct inode *inode = io_end->inode;
+	u8 blkbits = inode->i_blkbits;
+	struct ext4_io_end_vec *io_end_vec;
+
+	list_for_each_entry(io_end_vec, &io_end->list_vec, list) {
+		down_read(&EXT4_I(inode)->i_data_sem);
+		ext4_es_remove_extent(inode, io_end_vec->offset >> blkbits,
+				EXT4_MAX_BLOCKS(io_end_vec->size,
+						io_end_vec->offset, blkbits));
+		up_read(&EXT4_I(inode)->i_data_sem);
+	}
+}
+
 /*
  * On successful IO, check a range of space and convert unwritten extents to
  * written. On IO failure, check if journal abort is needed. Note that
@@ -195,6 +218,8 @@ static int ext4_end_io_end(ext4_io_end_t *io_end)
 		if (ret < 0)
 			mapping_set_error(inode->i_mapping, ret);
 	}
+	if (ret < 0 && io_end->flag & EXT4_IO_END_UNWRITTEN)
+		ext4_io_end_clear_convert_pending(io_end);
 	if (ret < 0 && !ext4_emergency_state(sb) &&
 	    io_end->flag & EXT4_IO_END_UNWRITTEN) {
 		ext4_msg(sb, KERN_EMERG,

-- 
2.55.0

