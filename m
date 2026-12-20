Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754887;
	b=NwUXINmyPbtqTk+9ViIVXL3dDvjX6347bPapDtE/gOcVxBQUS3IzMcj7GhVo4Kr57WIV
	 MFmIfY2m0eiba99nrLq3sZLOY/CupWpZ/xiY31f8mBhsUUAgiBx39MeCR7Om9N4Ow03lR
	 yQGLa2EKJSsLW5qTPlEry+BPRw27mi6q/1pNZ0Id+AX3Si/Rhjj7Jy8rHgyAap5OXTD72
	 o8/rJfRXhNmnqfCKzUgH26GE7Fza8FsZHtFNCM0IhaCkvCCiZALxaiUPJKZY3+qMt7DSb
	 9KTqweJ7qV1CCmxP2Gv85uCUah5BH1EVuCuzRbfeC6N2I7zlVRnhRF0c1YC6cMD9fqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754887;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bXbMIP9sKHy4BNqCfavLxu779piI8SUPV2GzTf0rUiI=;
	b=KayCTWBh3jwNxstnfNX6lZN+x/k8aDVagphtvpv5CD1sFi5Fc+Cvt0+GdwON1KzPSPCC
	 DiLfBXXUmhMF+ssI6yLE+bXH8FRqD9XW4ckRBeOLOJqzwldUrxuM9IVLjsa9U0E2xzF37
	 1ES2O6CZTY7y0HYKxqTKK/f/VdlkIJwp7C3f0SishtATGUceIbrmFwSsvQurQfJmblwL/
	 YsIuSDdScayDKNQRn6T0jczAiwheVJSspTP7PA2dtg0AyfdubRXIuvTkNsdhsacX88I+d
	 CIJloEE63aTHErYku9w3qhkUgFRZ9auc25PlCaQvXYrkvMNHLHRXbyFTvbtDxVW3nNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eV3z7wAh;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1647606A697;
	Sun, 20 Dec 2026 08:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1647606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=eV3z7wAh
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6V1nu792992;
	Sun, 20 Dec 2026 08:21:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=bXbMIP
	9sKHy4BNqCfavLxu779piI8SUPV2GzTf0rUiI=; b=eV3z7wAh8sRHPPqFQfGCQ4
	mjjHzJ/iqHogUCF2OQuM/Vq1J1+9KrbcMx02BNbUAZ5PbPGYKHx4ud2Hw3C8gm9p
	nb9RGShBLRTylNxnF1jTkvqm0ltOha9Mqks895jxMhfBpH6qCKx6mDIRplwRnIMy
	CVLRvlIHaCANZvsSp65tmaucboezTUYY16jgrU++bXQkjlXNxejaup/d3zUw/MBq
	eo7Bnqa+d27C110YbYIKi4Bd6hRLcwuWBcNyULqpaRxfKQ14Pz/EjW1lNc5vEzOV
	M9PiTMjH9X3SrWdNLq4w86y8fG2Bwp9bZiMTXaPhXHGH/4aafaHlMruwwDmSejdg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfh6pj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:05 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YQU53012677;
	Sun, 20 Dec 2026 08:21:04 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp58jrv8y-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:21:04 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8L3Lu22872684
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:21:03 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C827B58086;
	Sun, 20 Dec 2026 08:21:03 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id BD3C35807F;
	Sun, 20 Dec 2026 08:20:59 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:20:59 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:19 +0530
Subject: [PATCH v3 07/14] ext4: add support to track convert pending ranges
 in ext4_map_blocks()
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-7-4c55cd5fb5ae@linux.ibm.com>
References: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
In-Reply-To: <20261220-ext4-endio-zero-bug-v3-0-4c55cd5fb5ae@linux.ibm.com>
To: "Theodore Ts'o" <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>,
        Baokun Li <libaokun@linux.alibaba.com>, Jan Kara <jack@suse.cz>,
        "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
        Zhang Yi <yi.zhang@huawei.com>
Cc: linux-ext4@vger.kernel.org, linux-kernel@vger.kernel.org,
        Zhang Yi <yi.zhang@huaweicloud.com>
X-Mailer: b4 0.14.3
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: Gyxw81uNdP0PNeAqrCp0DheXWKkhR0u2
X-Proofpoint-GUID: IOg-n5EzLhnwo3xsU3mSXTAz04W3b2ih
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b278ff1 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=AiHppB-aAAAA:8
 a=VnNF1IyMAAAA:8 a=G9QnMN5o6RaYqHAnxfcA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX8uwD2xutGK8q
 mw8xtoIySAKwxRv9uXWkFISQ6uGl4R2pO4qpp5jGT0y+o6qzgAhsK6QXXTsrxBPOQN8EGDdOBL9
 gmau0GNtFR96LaZZmFK1fkuoEfCSGHE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX4c6+MyWp6pNT
 NPs+V05Zn34R5I2rIxyu5fg6hlaStZ6PWW+YvM9sbnDD6VoQR8N3lWgimFQSzYorg+pGLPc5heD
 dqXppT06cK5Yv3eHBRUVXMbu2hhi0wUWO66jaDgIPWpfKAux/6xBRRW8PAm/583pN+I9kGn2Qi1
 2IGgUnYPvV85GYVcKWIcen2+voFsCmbrqAq4IFhzlfUsOK3KnDOQrMZNtwUpuFRGMdFIyCLNdBp
 mY3KgXlkWjiV255yZEIWJB5FkvIWZDZEcFN7zLD1fSakKSolYrivHRLeXWUlFoYe9q2SRAkYJIi
 xC1KqQJDUINrNXdKdBZ2OCQjykSpeoscEU7rg8amphTyyB2GhvCaIMpw8OuuBQSPk4Sxj9iMoum
 2s3VrF6GobY6IemqWKBqk+QA4kYaGInbl7T6F/p0LulO4O+LzC36ml6F06BOkr922/MWgDLisb8
 P7WIm0lpcx/vs0lRrTA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200024

Introduce a new get block flag to indicate that the caller is about to
issue IO over unwritten ranges and hence wants them to be marked as
convert pending. This allows upcoming changes to query such ranges before
trying to zero them out in endio.

We need to be careful to always add the CONVERT_PENDING extent status entry
under i_data_sem because the upcoming changes will use that sem to
serialize with the endio zeroout path.

Co-developed-by: Zhang Yi <yi.zhang@huaweicloud.com>
Signed-off-by: Zhang Yi <yi.zhang@huaweicloud.com>
Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/ext4.h              |  9 ++++++++-
 fs/ext4/inode.c             | 39 ++++++++++++++++++++++++++++++---------
 include/trace/events/ext4.h |  1 +
 3 files changed, 39 insertions(+), 10 deletions(-)

diff --git a/fs/ext4/ext4.h b/fs/ext4/ext4.h
index dc2c181337a1..46a237decceb 100644
--- a/fs/ext4/ext4.h
+++ b/fs/ext4/ext4.h
@@ -749,6 +749,12 @@ struct ext4_new_flex_group_data {
  */
 #define EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF	0x1000
 
+/*
+ * This range will get converted from unwritten to written soon due to endio
+ * conversion.
+ */
+#define EXT4_GET_BLOCKS_CONVERT_PENDING	0x2000
+
 /*
  * The bit position of these flags must not overlap with any of the
  * EXT4_GET_BLOCKS_*.  They are used by ext4_find_extent(),
@@ -767,7 +773,8 @@ struct ext4_new_flex_group_data {
  */
 #define EXT4_EX_QUERY_FILTER	(EXT4_EX_NOCACHE | EXT4_EX_FORCE_CACHE |\
 				 EXT4_EX_NOFAIL |\
-				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF)
+				 EXT4_GET_BLOCKS_QUERY_LAST_IN_LEAF |\
+				 EXT4_GET_BLOCKS_CONVERT_PENDING)
 
 /*
  * Flags used by ext4_free_blocks
diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 922ba406fdc5..52ac425b2cff 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -745,6 +745,9 @@ int ext4_map_create_blocks(handle_t *handle, struct inode *inode,
 
 	status = map->m_flags & EXT4_MAP_UNWRITTEN ?
 			EXTENT_STATUS_UNWRITTEN : EXTENT_STATUS_WRITTEN;
+	if (status == EXTENT_STATUS_UNWRITTEN &&
+	    flags & EXT4_GET_BLOCKS_CONVERT_PENDING)
+		status = EXTENT_STATUS_CONVERT_PENDING;
 	ext4_es_insert_extent(inode, map->m_lblk, map->m_len, map->m_pblk,
 			      status, flags & EXT4_GET_BLOCKS_DELALLOC_RESERVE);
 	map->m_seq = READ_ONCE(EXT4_I(inode)->i_es_seq);
@@ -796,7 +799,6 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
 
 	KUNIT_STATIC_STUB_REDIRECT(ext4_map_blocks, handle, inode, map, flags);
 
-	map->m_flags = 0;
 	ext_debug(inode, "flag 0x%x, max_blocks %u, logical block %lu\n",
 		  flags, map->m_len, (unsigned long) map->m_lblk);
 
@@ -821,7 +823,9 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
 	else
 		ext4_check_map_extents_env(inode);
 
-create_retry:
+retry:
+	map->m_flags = 0;
+	map->m_len = orig_mlen;
 	/* Lookup extent status tree firstly */
 	if (ext4_es_lookup_extent(inode, map->m_lblk, NULL, &es, &map->m_seq)) {
 		if (ext4_es_is_written(&es) || ext4_es_is_unwritten(&es)) {
@@ -887,7 +891,8 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
 		if (ret != 0)
 			goto out;
 
-		if (!(flags & EXT4_GET_BLOCKS_CREATE))
+		if (!(flags & (EXT4_GET_BLOCKS_CREATE |
+			       EXT4_GET_BLOCKS_CONVERT_PENDING)))
 			goto out;
 		/*
 		 * If we need to convert written extent to unwritten or
@@ -898,10 +903,28 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
 		    !(flags & EXT4_GET_BLOCKS_CONVERT_UNWRITTEN))
 			goto out;
 		if (map->m_flags & EXT4_MAP_UNWRITTEN &&
-		    (flags & EXT4_GET_BLOCKS_UNWRIT_EXT) &&
-		    !(flags & EXT4_GET_BLOCKS_CONVERT)) {
+		    (flags & (EXT4_GET_BLOCKS_UNWRIT_EXT |
+			      EXT4_GET_BLOCKS_CONVERT_PENDING) &&
+		     !(flags & EXT4_GET_BLOCKS_CONVERT))) {
+			/*
+			 * If the extent status tree changed since the lookup,
+			 * the mapping is stale and must be looked up again.
+			 */
+			if (flags & EXT4_GET_BLOCKS_CONVERT_PENDING) {
+				down_read(&EXT4_I(inode)->i_data_sem);
+				if (map->m_seq !=
+				    READ_ONCE(EXT4_I(inode)->i_es_seq)) {
+					up_read(&EXT4_I(inode)->i_data_sem);
+					goto retry;
+				}
+				ext4_es_mark_convert_pending(inode, map->m_lblk,
+						map->m_len, map->m_pblk);
+				up_read(&EXT4_I(inode)->i_data_sem);
+			}
+
 			/* Contains EXT4_GET_BLOCKS_CREATE - mark mapped. */
-			map->m_flags |= EXT4_MAP_MAPPED;
+			if (flags & EXT4_GET_BLOCKS_CREATE)
+				map->m_flags |= EXT4_MAP_MAPPED;
 			goto out;
 		}
 	} else if (retval == 0) {
@@ -944,9 +967,7 @@ int ext4_map_blocks(handle_t *handle, struct inode *inode,
 	 */
 	if (map->m_seq != READ_ONCE(EXT4_I(inode)->i_es_seq)) {
 		up_write(&EXT4_I(inode)->i_data_sem);
-		map->m_flags = 0;
-		map->m_len = orig_mlen;
-		goto create_retry;
+		goto retry;
 	}
 	retval = ext4_map_create_blocks(handle, inode, map, flags);
 	up_write((&EXT4_I(inode)->i_data_sem));
diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
index 4313694cd4e9..fb18fdcb3003 100644
--- a/include/trace/events/ext4.h
+++ b/include/trace/events/ext4.h
@@ -46,6 +46,7 @@ struct partial_cluster;
 	{ EXT4_GET_BLOCKS_CONVERT_UNWRITTEN,	"CONVERT_UNWRITTEN" },  \
 	{ EXT4_GET_BLOCKS_ZERO,			"ZERO" },		\
 	{ EXT4_GET_BLOCKS_IO_SUBMIT,		"IO_SUBMIT" },		\
+	{ EXT4_GET_BLOCKS_CONVERT_PENDING,	"CONV_PENDING" },		\
 	{ EXT4_EX_NOCACHE,			"EX_NOCACHE" })
 
 /*

-- 
2.55.0

