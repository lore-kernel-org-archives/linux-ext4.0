Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754891;
	b=HDIkuMLncCnrtm36AYBCYV+df2n5oOkuzuPl00IbN8lcNkC7h9bSqkM5AVwOcIEcGkkH
	 HJbCQzQZE7wMF6BUlNzhxE/eRZ7cqaE+LmkVhkgb3rKRj7u+NRme1UsJrTfnlpSu7u8Jp
	 971+ZviDVJPLFDqwDMIa3Opkuu+TF3JEtbr4cjcnoH9VxEA0JjaldD2ARTI3DdYaJMXxV
	 +VvLODNNbr6smCmssYJVn9pKa5REP3m6NMJ51jMboN8Gdch/oY130EakNJzKVYFPxw0h5
	 Fd05oSZGq4O/aZsuHEC38bTRfWEwZK/19645cjmAisar9FCem9KNOVuRSfMIExZ5u9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754891;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=fLD3X8dtEzNzAGI0TJtttPWeR31hLAUjBFua1GjA9gA=;
	b=UhoiZRYQBLlMCdH9+/TQs99jHNMGsRqYOfvt4wuo5cVgfheMEO73bYQo4epAhK3KC9dP
	 6wjucOzhtLss65Af+wenvuWS19Dh9w+Fhx4iukX2UwEQwKqZFLPbeiwuXm5K22DBOgj3Q
	 mENh9baeLEmQlYq5xNg5PLi3iBEoAAw5kop3kYKWWeSmPsGAMGKMQzgGop3yxNe7ksQJG
	 ijm8nAehgBu8wUV7becrnH8nfCq8xvsg7GFymxGpEPOpUYA3xPCU4dK/XOKWmj9rzr232
	 1xAjkwkpOoyOYVa1OAGHk+cj/Warp161paMv+lJWoycy0xeYz7gLybFddfGzYtR8+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Q39ekyvi;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D854606A681;
	Sun, 20 Dec 2026 08:21:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D854606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Q39ekyvi
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6UQFO2181298;
	Sun, 20 Dec 2026 08:21:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=fLD3X8
	dtEzNzAGI0TJtttPWeR31hLAUjBFua1GjA9gA=; b=Q39ekyviRx4GdD+YK8yBvL
	9fXsJ5D43N913jjCbBH5w44xaLs8WaXMjULnkCUbaoCvTFNAzJ2hMyifS05MTZk9
	fp7OWIb1GCf2eh/n7oOvcP/atTb/mTmFeARCK9yYCchRHcJSkPhhsISzRmllz8+9
	20dnSKpDQ/ocyS0kQRmIr0NcyzOnNrBQWLQKGXK5z94OhPiBK2lp7o1kChJih1X3
	IRLzFK71L3mM6gkdawUPsD2Yl1wooWlc18Il4ayS4JvGBsDrvFYirbydIvvu5Vtk
	K+nbJXWoHvBUbHaUUTFZDDAc7wPAZMuzZe3cL2HTnici4dNZpnofhnwT9s08N7QA
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkp4uuad-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:18 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YQ9t3012714;
	Sun, 20 Dec 2026 08:21:17 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jrv9c-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:17 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8LGxR28246696
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:21:16 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 72F815807F;
	Sun, 20 Dec 2026 08:21:16 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F017558083;
	Sun, 20 Dec 2026 08:21:12 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:21:12 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:22 +0530
Subject: [PATCH v3 10/14] ext4: add tracking for unwritten to-be-converted
 ranges in iomap buffered path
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-10-4c55cd5fb5ae@linux.ibm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfXzyfhrKVlEq+6
 AZ3WvsPVaatzOraWnAKLvr4shH4A30vM4No5JxH9y8CTQ305H8RxVNJIpjTE6DxJtMticZTetoE
 bNEusQLQqBcM3+p6LjCW4IieNhTINnc=
X-Proofpoint-GUID: sgp-btFQcUWtIhqtPCIR6UHzUTjBp4tG
X-Proofpoint-ORIG-GUID: d8QcS4PI46mMTDXPVKGdofZ5NhIps46v
X-Authority-Analysis: v=2.4 cv=ccZHPXDM c=1 sm=1 tr=0 ts=6b278ffe cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=h8_rQCeEQN4RADo7lrEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfXyZDmqcwtsWkp
 7Co7DuBYxy9NUeRT4477+nWVzNVNQMJr9blAtD+VjATgADLMuSdhVtnv7vU5IVifaDAA95pk4w6
 THt72gOAkWCHUOgEqhp2JrnmeKuuj8fnTT++zTHjuLd3x1bY4ILBN8DqD6BkRSWF1vvaNhlxC6e
 rhACDAceZ0N7j98f/K4r6x1U2+PiUoYIQZHpCJGpQch6Sc0Q27LN7vfsWXyFJTtDEewnwMJseo0
 XXWdSIkCahy0+wi0aWgQVDRKNsNCdLTpa5O1Zpd7fLwcstdqHaOOWIfyDM8/Ob87z/zUEd149ax
 F+8GpW7ttTPmTVdpWRsJ0mK+Ya3nvhU1+S5M0MJrww47LYHsiTNhsLK0i4NY2AZo+xFFegSgnap
 g9tKivFWtpDTA0WZO+tVCh/QO3Ok+2cUP1fZ+ThACUXsMubj/mV+XJJEGNar2o+yEzZeLHuSB8H
 ymINigSjA0qXz+MDAew==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 adultscore=0 impostorscore=0 priorityscore=1501
 phishscore=0 clxscore=1015 malwarescore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612200024

Use the new CONVERT_PENDING tracking to track unwritten to-be-converted
extents in buffered iomap path in ext4. This ensures we don't zero out
unwritten ranges written by buffered iomap writeback path.

In case of an error, we discard the CONVERT_PENDING ranges by punching the
es cache in the whole range, which should be safe as there should not be
any delalloc extents there.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/inode.c   | 41 +++++++++++++++++++++++++++++++++++++++++
 fs/ext4/page-io.c | 27 +++++++++++++++++++++++++++
 2 files changed, 68 insertions(+)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 7650c02cba67..1f668aeda4d6 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -4498,6 +4498,38 @@ static ssize_t ext4_iomap_writeback_range(struct iomap_writepage_ctx *wpc,
 	return ret;
 }
 
+/*
+ * Mark the unwritten blocks covered by @ioend as convert pending in the extent
+ * status tree.
+ */
+static int ext4_iomap_mark_convert_pending(struct inode *inode,
+					   struct iomap_ioend *ioend)
+{
+	u8 blkbits = inode->i_blkbits;
+	ext4_lblk_t lblk = ioend->io_offset >> blkbits;
+	unsigned int len = EXT4_MAX_BLOCKS(ioend->io_size, ioend->io_offset,
+					   blkbits);
+	struct ext4_map_blocks map;
+	int ret;
+
+	while (len) {
+		map.m_lblk = lblk;
+		map.m_len = len;
+		ret = ext4_map_blocks(NULL, inode, &map,
+				      EXT4_GET_BLOCKS_CONVERT_PENDING |
+				      EXT4_GET_BLOCKS_IO_SUBMIT |
+				      EXT4_EX_NOCACHE);
+		if (ret < 0)
+			return ret;
+		/* Blocks under writeback cannot be a hole. */
+		if (WARN_ON_ONCE(!ret))
+			return -EFSCORRUPTED;
+		lblk += ret;
+		len -= ret;
+	}
+	return 0;
+}
+
 static int ext4_iomap_writeback_submit(struct iomap_writepage_ctx *wpc,
 				       int error)
 {
@@ -4507,6 +4539,15 @@ static int ext4_iomap_writeback_submit(struct iomap_writepage_ctx *wpc,
 	unsigned int blocksize = i_blocksize(inode);
 	loff_t pstart, plen;
 
+	/*
+	 * The unwritten blocks are about to be written. Mark them convert
+	 * pending before the I/O is submitted so that endio doesn't zeroout the
+	 * range.
+	 */
+	if (!error && (ioend->io_flags & IOMAP_IOEND_UNWRITTEN) &&
+	    ioend->io_size)
+		error = ext4_iomap_mark_convert_pending(inode, ioend);
+
 	/*
 	 * After I/O completion, a worker needs to be scheduled when:
 	 * 1) Unwritten extents require conversion.
diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
index 1d1cd1362c46..01fcab79cefc 100644
--- a/fs/ext4/page-io.c
+++ b/fs/ext4/page-io.c
@@ -671,6 +671,31 @@ static int ext4_iomap_wb_update_disksize(handle_t *handle, struct inode *inode,
 	return ret;
 }
 
+/*
+ * The unwritten range of a failed ioend is marked convert pending before the
+ * I/O is submitted but will not be converted and must be cleaned up. For
+ * simplicity, we just drop every extent status entry in the range rather than
+ * hand picking only the convert pending ones. This is safe because no delalloc
+ * extent can exist here since the range is under folio writeback.
+ *
+ * As this is a pure extent status cache change, i_data_sem shared should be
+ * enough.
+ */
+static void ext4_iomap_clear_convert_pending(struct iomap_ioend *ioend)
+{
+	struct inode *inode = ioend->io_inode;
+	u8 blkbits = inode->i_blkbits;
+
+	if (!ioend->io_size)
+		return;
+
+	down_read(&EXT4_I(inode)->i_data_sem);
+	ext4_es_remove_extent(inode, ioend->io_offset >> blkbits,
+			      EXT4_MAX_BLOCKS(ioend->io_size,
+					      ioend->io_offset, blkbits));
+	up_read(&EXT4_I(inode)->i_data_sem);
+}
+
 static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 {
 	struct inode *inode = ioend->io_inode;
@@ -736,6 +761,8 @@ static void ext4_iomap_finish_ioend(struct iomap_ioend *ioend)
 			 inode->i_ino, ret);
 	}
 out:
+	if (ret && (ioend->io_flags & IOMAP_IOEND_UNWRITTEN))
+		ext4_iomap_clear_convert_pending(ioend);
 	iomap_finish_ioends(ioend, ret);
 }
 

-- 
2.55.0

