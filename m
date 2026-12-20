Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754899;
	b=iZh//uj2+sc2GqR11yFXzThl3+lqGYkyfvNeGDT7Dvik2PKDuEmDSr6GsbVH+OuB0O0z
	 p8ZX4mQYfsLfDHH9D7ZDRoCOeEOGjaz33nczmAkifQiQBdaTH2g4XT2AK9nR2NBgU387H
	 jxXggjtwuQTKfUecpe8TOGKXxJ4FP+jIPTYMGrAAh/EWh9O9SpZOpwuSkNWf/swXyVkpj
	 s4oGYb32BjrpG/oxwsZiBvwoSo61L1bEp0cF9TBWehZe6mVmo6YuzNMHrwpmVrIqcL3Pn
	 E/GXRRGdKku7QjQGGFAH6hETE4VHa5i9T6+FWjZF/b4AQDESYGStkFDahVLmYHaVbtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754899;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pckzt5wVsZXOTBoKxRvLMgmg9gBm4VybRitfLKi/7n4=;
	b=eF7fBmqzKCsStTTT/fXc5SkeJFH9+/sW8I3kJd5A0mAmprCIO9b/RoVHmI13IHczoKuh
	 TY5U8qaiDoEFeVfGw0K+dhruFhab6abwXSR9YXu6qPijGtreon+uwv57EbTdj9atHYldC
	 J8fui+Nrye6wFSA1pQZS4U6RhWupL4OZhrKx1B6l30xZN2d7YbchNzx7W/oQ2MoiHdDWU
	 GLzo28QOW71RPvpDI1DWoUFs3Anjzx44wCODq+F2PYx8iY63MGseC3QOB36ozNFidlkmM
	 rEj/YOL1+xQNzVHfNj1SmvRxJWumYnXRq8skJq0dylyy0HV+pVMyasFuBRJrKHb/LkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AHslL8nj;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D5F7606A325;
	Sun, 20 Dec 2026 08:21:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D5F7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=AHslL8nj
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6UTtL792110;
	Sun, 20 Dec 2026 08:21:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=pckzt5
	wVsZXOTBoKxRvLMgmg9gBm4VybRitfLKi/7n4=; b=AHslL8njReXrlY7cAo7pkV
	7BDX/3HYXbiC25BiRgZUdss0xLhIhT5+nu5DKGO2BVLIfiu0R/AtAel0OR0ZnHb+
	L3cwidDR5rq1o77LXsIs31kkvYb/eDb/8rPkcmevN7ur1ksW8aGNsLpRE7bpgJI/
	DcSL3TbsOiAvsBdKcePfQdQ3N4Sq5OLJ1fxSKoTy9ICEkVW5GSWmUlZwkXb0XYG4
	bzxtMns2k6igeKbrDEWUf+3vcbKKHdutuTRkBO8R2if2/BAbkiDZnRBG9zjtRaSL
	6g0ayhyEcznpIeZ5sUj/eC+qsOEKIf4lVVsHZSWTXAwRO9kVDCse77pKDIXiyBEg
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfh6q2-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:27 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YKi7410587;
	Sun, 20 Dec 2026 08:21:26 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffrpjk-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:26 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8LPGU38011606
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:21:25 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5C52A5807F;
	Sun, 20 Dec 2026 08:21:25 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C07DB58084;
	Sun, 20 Dec 2026 08:21:21 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:21:21 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:24 +0530
Subject: [PATCH v3 12/14] ext4: add tracepoints for extent split and
 convert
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-12-4c55cd5fb5ae@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: ZeFLxpTK24UqVqPy0kfte5uw0C8Seap8
X-Proofpoint-GUID: 2kH2m1AqhJs9c5NDsVc5sIbAHNZmUbwW
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b279007 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=Prt9tqb_RUX6htn9Vf0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfXwzaeQ21f74iz
 jxKmfJBkPczMuiQBspjF0qgpVjx+Pkx0jeYnk4PdEp0gW9uI+p3mnF0h9UxLsPg89q7lg9Fos/c
 E2IeBCZAV4bAp7077TlnMrS0P1dxYoc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX6a+tb51mITR1
 +JdJtyQK/gWDIpJVtOjVxLxKb1ZdMI4QZQ/BKGxa5AGGG6bXhaLDW8YJqCSJXQbBHmgZf8wtq9+
 v01vAz8/Mmb+Qrp+pW70MM0hrfPSUOgrabtqJItrGM3kFwaHGhfKk4Ib5uci7+d6G//OFdeVWs8
 7qVe97f/p/UECeHcKpZooEWfVT2ZklcEi+rnvAkBUgK8oVXu6bQFIoCUMzUibqfuvUIIfiFasAQ
 3D1l9/tltF+mYXCxD2sAstUx4EO7winRItA+t3vLbOOc1GiN2oOILwHad9N6/zf6K1DXQqo2AeZ
 W+3SB/F2RdhUMv9NBR0JKu45z/+ab9+qU0Zke9//zJK+Z2wAkCYwQ/tFt5XDJlBTp4JLej7YNb9
 JvF20I+lgzBqZMs73cw64RQLdkmtLvrhdXFqOzZLGrMqELg85DTeTuQtWk+OqI+BZxNNdzguTOR
 KCpRlz6WSX5q26qBtAw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200024

Add some useful tracepoint to track how the extent split, conversion and
zeroout fallback behave. Also add a tracepoint to track conflicts in extent
status cache.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/extents.c           |  23 ++++++
 fs/ext4/extents_status.c    |   2 +
 include/trace/events/ext4.h | 189 ++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 214 insertions(+)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index d0c5f5463bcf..b7bdbc9385b5 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3409,6 +3409,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
 			pblk = ext4_ext_pblock(ex);
 			err = ext4_issue_zeroout(handle, inode, lblk, pblk,
 						 len);
+			trace_ext4_extent_zeroout(inode, ee_block, ee_len,
+						  ext4_ext_pblock(ex),
+						  is_unwrit, lblk, pblk, len,
+						  err);
 			if (err)
 				/* ZEROOUT failed, just return original error */
 				return err;
@@ -3421,6 +3425,10 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
 			pblk = ext4_ext_pblock(ex) + (map_end - ee_block);
 			err = ext4_issue_zeroout(handle, inode, lblk, pblk,
 						 len);
+			trace_ext4_extent_zeroout(inode, ee_block, ee_len,
+						  ext4_ext_pblock(ex),
+						  is_unwrit, lblk, pblk, len,
+						  err);
 			if (err)
 				/* ZEROOUT failed, just return original error */
 				return err;
@@ -3440,6 +3448,9 @@ static int ext4_split_extent_zeroout(handle_t *handle, struct inode *inode,
 		len = map->m_len;
 		pblk = ext4_ext_pblock(ex) + (map->m_lblk - ee_block);
 		err = ext4_issue_zeroout(handle, inode, lblk, pblk, len);
+		trace_ext4_extent_zeroout(inode, ee_block, ee_len,
+					  ext4_ext_pblock(ex), is_unwrit,
+					  lblk, pblk, len, err);
 		if (err)
 			/* ZEROOUT failed, just return original error */
 			return err;
@@ -3538,6 +3549,9 @@ static struct ext4_ext_path *ext4_split_extent(handle_t *handle,
 			goto try_zeroout;
 	}
 
+	trace_ext4_extent_split(inode, map, ee_block, ee_len, flags,
+				unwritten);
+
 	goto success;
 
 try_zeroout:
@@ -3920,6 +3934,9 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
 	ee_block = le32_to_cpu(ex->ee_block);
 	ee_len = ext4_ext_get_actual_len(ex);
 
+	trace_ext4_split_convert_enter(inode, map, ee_block, ee_len, flags,
+				       ext4_ext_is_unwritten(ex));
+
 	/* No split needed */
 	if (ee_block == map->m_lblk && ee_len == map->m_len)
 		goto convert;
@@ -3952,6 +3969,8 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
 	 * Conversion is already handled in case of zeroout
 	 */
 	if (!did_zeroout) {
+		bool old_unwrit = ext4_ext_is_unwritten(ex);
+
 		err = ext4_ext_get_access(handle, inode, path + depth);
 		if (err)
 			goto err;
@@ -3975,6 +3994,10 @@ static struct ext4_ext_path *ext4_split_convert_extents(handle_t *handle,
 		if (err)
 			goto err;
 		ex = &converted_ex;
+
+		trace_ext4_extent_convert(inode, map, le32_to_cpu(ex->ee_block),
+				ext4_ext_get_actual_len(ex), ext4_ext_pblock(ex),
+				old_unwrit, ext4_ext_is_unwritten(ex), flags);
 	}
 
 	/* Lets update the extent status tree after conversion */
diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index d2d08afe97e5..eb778e6986f3 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -1118,6 +1118,8 @@ void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
 	    ext4_es_type(&chkes) == EXTENT_STATUS_CONVERT_PENDING)
 		return;
 
+	trace_ext4_es_cache_extent_conflict(inode, lblk, len, pblk, status,
+					    &chkes);
 	ext4_warning_inode(inode,
 			   "ES cache extent failed: add [%d,%d,%llu,0x%x] conflict with existing [%d,%d,%llu,0x%x]\n",
 			   lblk, len, pblk, status, chkes.es_lblk, chkes.es_len,
diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
index fb18fdcb3003..20f1bf7b5ae2 100644
--- a/include/trace/events/ext4.h
+++ b/include/trace/events/ext4.h
@@ -2273,6 +2273,50 @@ DEFINE_EVENT(ext4__es_extent, ext4_es_cache_extent,
 	TP_ARGS(inode, es)
 );
 
+TRACE_EVENT(ext4_es_cache_extent_conflict,
+	TP_PROTO(struct inode *inode, ext4_lblk_t lblk, ext4_lblk_t len,
+		 ext4_fsblk_t pblk, unsigned int status,
+		 struct extent_status *conflict_es),
+
+	TP_ARGS(inode, lblk, len, pblk, status, conflict_es),
+
+	TP_STRUCT__entry(
+		__field(	dev_t,		dev		)
+		__field(	u64,		ino		)
+		__field(	ext4_lblk_t,	lblk		)
+		__field(	ext4_lblk_t,	len		)
+		__field(	ext4_fsblk_t,	pblk		)
+		__field(	unsigned int,	status		)
+		__field(	ext4_lblk_t,	conflict_lblk	)
+		__field(	ext4_lblk_t,	conflict_len	)
+		__field(	ext4_fsblk_t,	conflict_pblk	)
+		__field(	unsigned int,	conflict_status	)
+	),
+
+	TP_fast_assign(
+		__entry->dev		= inode->i_sb->s_dev;
+		__entry->ino		= inode->i_ino;
+		__entry->lblk		= lblk;
+		__entry->len		= len;
+		__entry->pblk		= pblk;
+		__entry->status		= status;
+		__entry->conflict_lblk	= conflict_es->es_lblk;
+		__entry->conflict_len	= conflict_es->es_len;
+		__entry->conflict_pblk	= ext4_es_pblock(conflict_es);
+		__entry->conflict_status = ext4_es_status(conflict_es);
+	),
+
+	TP_printk("dev %d,%d ino %llu new extent [%u/%u) pblk %llu status %s "
+		  "conflicts with cached extent [%u/%u) pblk %llu status %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->ino,
+		  __entry->lblk, __entry->len,
+		  __entry->pblk, show_extent_status(__entry->status),
+		  __entry->conflict_lblk, __entry->conflict_len,
+		  __entry->conflict_pblk,
+		  show_extent_status(__entry->conflict_status))
+);
+
 TRACE_EVENT(ext4_es_remove_extent,
 	TP_PROTO(struct inode *inode, ext4_lblk_t lblk, ext4_lblk_t len),
 
@@ -3369,6 +3413,151 @@ TRACE_EVENT(ext4_block_zero_eof,
 		  __entry->i_disksize, __entry->did_zero, __entry->zero_written)
 );
 
+DECLARE_EVENT_CLASS(ext4_split_convert,
+	TP_PROTO(struct inode *inode, struct ext4_map_blocks *map,
+		 ext4_lblk_t ee_block, unsigned int ee_len,
+		 int flags, bool ee_unwrit),
+
+	TP_ARGS(inode, map, ee_block, ee_len, flags, ee_unwrit),
+
+	TP_STRUCT__entry(
+		__field(	dev_t,		dev		)
+		__field(	u64,		ino		)
+		__field(	ext4_lblk_t,	m_lblk		)
+		__field(	unsigned int,	m_len		)
+		__field(	ext4_lblk_t,	ee_block	)
+		__field(	unsigned int,	ee_len		)
+		__field(	int,		flags		)
+		__field(	bool,		ee_unwrit	)
+	),
+
+	TP_fast_assign(
+		__entry->dev		= inode->i_sb->s_dev;
+		__entry->ino		= inode->i_ino;
+		__entry->m_lblk		= map->m_lblk;
+		__entry->m_len		= map->m_len;
+		__entry->ee_block	= ee_block;
+		__entry->ee_len		= ee_len;
+		__entry->flags		= flags;
+		__entry->ee_unwrit	= ee_unwrit;
+	),
+
+	TP_printk("dev %d,%d ino %llu m_lblk %u m_len %u ee_block %u ee_len %u ee_unwrit %d flags %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->ino,
+		  __entry->m_lblk, __entry->m_len,
+		  __entry->ee_block, __entry->ee_len,
+		  __entry->ee_unwrit,
+		  show_map_flags(__entry->flags))
+);
+
+DEFINE_EVENT(ext4_split_convert, ext4_split_convert_enter,
+	TP_PROTO(struct inode *inode, struct ext4_map_blocks *map,
+		 ext4_lblk_t ee_block, unsigned int ee_len,
+		 int flags, bool ee_unwrit),
+	TP_ARGS(inode, map, ee_block, ee_len, flags, ee_unwrit)
+);
+
+DEFINE_EVENT(ext4_split_convert, ext4_extent_split,
+	TP_PROTO(struct inode *inode, struct ext4_map_blocks *map,
+		 ext4_lblk_t ee_block, unsigned int ee_len,
+		 int flags, bool ee_unwrit),
+	TP_ARGS(inode, map, ee_block, ee_len, flags, ee_unwrit)
+);
+
+TRACE_EVENT(ext4_extent_zeroout,
+	TP_PROTO(struct inode *inode, ext4_lblk_t ee_block,
+		 unsigned int ee_len, ext4_fsblk_t ee_pblk, bool ee_unwrit,
+		 ext4_lblk_t zero_lblk, ext4_fsblk_t zero_pblk,
+		 unsigned int zero_len, int err),
+
+	TP_ARGS(inode, ee_block, ee_len, ee_pblk, ee_unwrit, zero_lblk,
+		zero_pblk, zero_len, err),
+
+	TP_STRUCT__entry(
+		__field(	dev_t,		dev		)
+		__field(	u64,		ino		)
+		__field(	ext4_lblk_t,	ee_block	)
+		__field(	unsigned int,	ee_len		)
+		__field(	ext4_fsblk_t,	ee_pblk		)
+		__field(	bool,		ee_unwrit	)
+		__field(	ext4_lblk_t,	zero_lblk	)
+		__field(	ext4_fsblk_t,	zero_pblk	)
+		__field(	unsigned int,	zero_len	)
+		__field(	int,		err		)
+	),
+
+	TP_fast_assign(
+		__entry->dev		= inode->i_sb->s_dev;
+		__entry->ino		= inode->i_ino;
+		__entry->ee_block	= ee_block;
+		__entry->ee_len		= ee_len;
+		__entry->ee_pblk	= ee_pblk;
+		__entry->ee_unwrit	= ee_unwrit;
+		__entry->zero_lblk	= zero_lblk;
+		__entry->zero_pblk	= zero_pblk;
+		__entry->zero_len	= zero_len;
+		__entry->err		= err;
+	),
+
+	TP_printk("dev %d,%d ino %llu ee_block %u ee_len %u ee_pblk %llu ee_unwrit %d zero_lblk %u zero_len %u zero_pblk %llu err %d",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->ino,
+		  __entry->ee_block, __entry->ee_len,
+		  (unsigned long long) __entry->ee_pblk,
+		  __entry->ee_unwrit,
+		  __entry->zero_lblk, __entry->zero_len,
+		  (unsigned long long) __entry->zero_pblk,
+		  __entry->err)
+);
+
+TRACE_EVENT(ext4_extent_convert,
+	TP_PROTO(struct inode *inode, struct ext4_map_blocks *map,
+		 ext4_lblk_t ee_lblk, unsigned int ee_len, ext4_fsblk_t ee_pblk,
+		 bool old_unwrit, bool new_unwrit, int flags),
+
+	TP_ARGS(inode, map, ee_lblk, ee_len, ee_pblk, old_unwrit, new_unwrit,
+		flags),
+
+	TP_STRUCT__entry(
+		__field(	dev_t,		dev		)
+		__field(	u64,		ino		)
+		__field(	ext4_lblk_t,	m_lblk		)
+		__field(	unsigned int,	m_len		)
+		__field(	ext4_lblk_t,	ee_lblk		)
+		__field(	unsigned int,	ee_len		)
+		__field(	ext4_fsblk_t,	ee_pblk		)
+		__field(	unsigned int,	old_status	)
+		__field(	unsigned int,	new_status	)
+		__field(	int,		flags		)
+	),
+
+	TP_fast_assign(
+		__entry->dev		= inode->i_sb->s_dev;
+		__entry->ino		= inode->i_ino;
+		__entry->m_lblk		= map->m_lblk;
+		__entry->m_len		= map->m_len;
+		__entry->ee_lblk	= ee_lblk;
+		__entry->ee_len		= ee_len;
+		__entry->ee_pblk	= ee_pblk;
+		__entry->old_status	= old_unwrit ? EXTENT_STATUS_UNWRITTEN :
+						       EXTENT_STATUS_WRITTEN;
+		__entry->new_status	= new_unwrit ? EXTENT_STATUS_UNWRITTEN :
+						       EXTENT_STATUS_WRITTEN;
+		__entry->flags		= flags;
+	),
+
+	TP_printk("dev %d,%d ino %llu m_lblk %u m_len %u extent [%u/%u) mapped %llu status %s -> %s flags %s",
+		  MAJOR(__entry->dev), MINOR(__entry->dev),
+		  __entry->ino,
+		  __entry->m_lblk, __entry->m_len,
+		  __entry->ee_lblk, __entry->ee_len,
+		  (unsigned long long) __entry->ee_pblk,
+		  show_extent_status(__entry->old_status),
+		  show_extent_status(__entry->new_status),
+		  show_map_flags(__entry->flags))
+);
+
 #endif /* _TRACE_EXT4_H */
 
 /* This part must be outside protection */

-- 
2.55.0

