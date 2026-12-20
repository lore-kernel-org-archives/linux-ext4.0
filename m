Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754870;
	b=A8g8h+hFgc2a9fnTGNKlLHvrRBoBcP280UhqDl2XITHGotV4P1N3JdBjv482ARgU/jzo
	 Zy7lbCQMuay/Nz6PrUPz9CCEo88dAy/08dix6Pp0J0K2flj5MPIxqBx+ww3SzSRPYISJY
	 W7qxlZA8xssQ+DD53EInidtSG8NgLOJA011Hpv86+rXiBgfT+OaedyHK//xrgCrO2J0c6
	 Utsgz8V7DQyI9saVMa9mtDY1c/qct6flykCu+OeS6rFTWim22vw1qZOTrn8DBSIsfGvfO
	 XJ7+Fvi6nS/WCpIjPJFOyorklAR6ko6Hhqq+E5cjD/4tEMImWSUMKisPmrwU++8UVQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754870;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=518oVk9vutb+u89nXyEjreOuevlmOBXttaqbrvAnixU=;
	b=tp81zeDEDUCMRhlwS3AaYWNViw0UN1AaDtUFqJ8Oj2DMp4+8HHA/o8VBlGfVXy0NeKCd
	 Odh7Txeeyvpda4B2u+/ZEVm81brSN2xKa/hVzrJjTIFMZI8+Gm2S42P8Z3jwMAy9hZbhk
	 qBcmVzPbQN1rcn1ZaV+FDaV/UM+DPAwwVX4FJzUmv67mDtivQmiahpeXMJeQ0kCgMPj31
	 caFTEUxfBJz6MuiD/cdgbqS6CuYfGpNNCas+RKzRCvYB6vNMmXRo3c2FtUDuZQdYBxPJa
	 OaP27JDc0y8YybYZynCtzmGRxBM82oaW9FgZ+NQmDs/6g/RheCl9Lc3av2uNbvbKo3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SilxgnhO;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5219606A31A;
	Sun, 20 Dec 2026 08:21:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5219606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=SilxgnhO
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6UhJp792366;
	Sun, 20 Dec 2026 08:20:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=518oVk
	9vutb+u89nXyEjreOuevlmOBXttaqbrvAnixU=; b=SilxgnhOotzz7oY+QHZwiX
	JN9iE/HrdBZE5NpxXKD4GDBlujiBnNKIP3NHjVU10beyXB58Gc9Up0oy6SGugk24
	unTjucqsEG27NfQYE7f0WFJycCiVK8aZqOBjhISQp4VDR6p3nx2lalu9HUfNY7Az
	hUV7Qa5tVgMAVxTe0nrzThBxLAX421Mv5r/lJliBPrDnq2iiWTC+lw4k6OWeyDkg
	3qrnoelPDEN9Xq2Mktq4YXAnIK7mqtGxIrFkLl23buQDIpT8XUFs5ej2x/cTNvEN
	3rCVqEkPBFuFq+jxQxymz1VBG+g2KnuogpUvVVwJhkD0TrykWwWU5rsUso/iEfnQ
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfh6p9-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:56 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YJNc410500;
	Sun, 20 Dec 2026 08:20:55 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6ffrphs-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:55 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8KstK31130184
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:20:55 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8EE1058084;
	Sun, 20 Dec 2026 08:20:54 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 32E145807F;
	Sun, 20 Dec 2026 08:20:51 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:20:50 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:17 +0530
Subject: [PATCH v3 05/14] ext4: add es helper to convert unwrit to convert
 pending without changing i_es_seq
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-5-4c55cd5fb5ae@linux.ibm.com>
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
X-Proofpoint-ORIG-GUID: BfJrdIwkjj27rSqW41bt1VZLbFi2bjlR
X-Proofpoint-GUID: 1UiNKeDvSnx_TWiJ_ezpbnL-7gPD14aQ
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b278fe8 cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=_N9tQ_OlymrJwtHD:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22
 a=VnNF1IyMAAAA:8 a=qvwghpmINBYWP2Bb2_AA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX6YJsW4uCFUQw
 MHQbOc2F4F/kMjZbGoQy5Ixp7EOC/Z481p/46bnfpEPCKe7ie9Ye04TR7LZCZZHjmmrUfu9pgvw
 DoRa+YEXrvH2E4vuWK61WQXzxzm92n4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfXzTEencJEZuCu
 zdSPyJZeulcl6ij1T5pvn2hrbkkCGVxJVJl7WEokFzr0WMgB4GHqSa3efl2gL9zBIfeXAPAK8fP
 aJC/XlEOra65DidKJUrNCQx0pPY1izoYrEOUWUS0R3CGnZ8Ry6je5srVi/seW2cKwhr+Ow/Q6nI
 vjsM2l4o3KKSKRyw6IQsw3hB9qweRQWzOrTMIu6d2l12+nNG8dD5C10DQLUW/pVfkXiXh9y/ILX
 a+g9IRHF3hHdKlVIawlfviI3CPbnrn9X3xnHoZa6Z3ZGpAkVcTNWdEWZlMkcPx8ctrI/OD9uwaY
 CI+tPO6a+wI+9UZNBlBBhS5DZhmznxZ9K4bwBHjF4NQl0ZUeV1o/hWe8PShS4KeCgfbXrfawYGR
 bBm3dAPC3y9cWo0esNI2T02BJ6e7wOAIpJAtgYu2AmxeLSAQ4WH5a/NdRrYcpSeaRp5o28lE046
 YTGgqRgoxr/CB4QVOvw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200024

Upcoming codepaths would often want to convert an existing unwritten extent
to convert pending in extent status cache. This is essentially not an
operation that needs to bump the i_es_seq because both of these types mean
the same thing for most of the code paths that care about the sequence
counter. Hence, introduce a new helper to change the extent status without
having to bump i_es_seq

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/extents_status.c | 45 ++++++++++++++++++++++++++++++++++++---------
 fs/ext4/extents_status.h |  2 ++
 2 files changed, 38 insertions(+), 9 deletions(-)

diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index 7b3a04db32dc..d2d08afe97e5 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -900,14 +900,10 @@ static int __es_insert_extent(struct inode *inode, struct extent_status *newes,
 	return 0;
 }
 
-/*
- * ext4_es_insert_extent() adds information to an inode's extent
- * status tree. This interface is used for modifying extents. To cache
- * on-disk extents, use ext4_es_cache_extent() instead.
- */
-void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
-			   ext4_lblk_t len, ext4_fsblk_t pblk,
-			   unsigned int status, bool delalloc_reserve_used)
+static void __ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
+				    ext4_lblk_t len, ext4_fsblk_t pblk,
+				    unsigned int status,
+				    bool delalloc_reserve_used, bool inc_seq)
 {
 	struct extent_status newes;
 	ext4_lblk_t end = lblk + len - 1;
@@ -983,7 +979,8 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
 		}
 		pending = err3;
 	}
-	ext4_es_inc_seq(inode);
+	if (inc_seq)
+		ext4_es_inc_seq(inode);
 error:
 	write_unlock(&EXT4_I(inode)->i_es_lock);
 	/*
@@ -1018,6 +1015,35 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
 	return;
 }
 
+/*
+ * ext4_es_insert_extent() adds information to an inode's extent
+ * status tree. This interface is used for modifying extents. To cache
+ * on-disk extents, use ext4_es_cache_extent() instead.
+ */
+void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
+			   ext4_lblk_t len, ext4_fsblk_t pblk,
+			   unsigned int status, bool delalloc_reserve_used)
+{
+	__ext4_es_insert_extent(inode, lblk, len, pblk, status,
+				delalloc_reserve_used, true);
+}
+
+/*
+ * ext4_es_mark_convert_pending() marks an already unwritten range as
+ * CONVERT_PENDING. For most of the codepaths CONVERT_PENDING is treated as
+ * unwritten everywhere (except the endio zeroout path, which is already
+ * serialized with i_data_sem) hence we don't bump the i_es_seq here.
+ *
+ * The caller must hold i_data_sem in shared (at least) and must have made sure
+ * that the range is unwritten.
+ */
+void ext4_es_mark_convert_pending(struct inode *inode, ext4_lblk_t lblk,
+				  ext4_lblk_t len, ext4_fsblk_t pblk)
+{
+	__ext4_es_insert_extent(inode, lblk, len, pblk,
+				EXTENT_STATUS_CONVERT_PENDING, false, false);
+}
+
 /*
  * ext4_es_cache_extent() inserts information into the extent status tree
  * only if there is no existing information about the specified range or
@@ -2439,6 +2465,7 @@ static int __revise_pending(struct inode *inode, ext4_lblk_t lblk,
 #if IS_ENABLED(CONFIG_EXT4_KUNIT_TESTS)
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_init_tree);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_insert_extent);
+EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_mark_convert_pending);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_cache_extent);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_remove_extent);
 EXPORT_SYMBOL_FOR_EXT4_TEST(ext4_es_find_extent_range);
diff --git a/fs/ext4/extents_status.h b/fs/ext4/extents_status.h
index 2247f811f6c3..b1bc34af786f 100644
--- a/fs/ext4/extents_status.h
+++ b/fs/ext4/extents_status.h
@@ -140,6 +140,8 @@ extern void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
 				  ext4_lblk_t len, ext4_fsblk_t pblk,
 				  unsigned int status,
 				  bool delalloc_reserve_used);
+extern void ext4_es_mark_convert_pending(struct inode *inode, ext4_lblk_t lblk,
+					 ext4_lblk_t len, ext4_fsblk_t pblk);
 extern void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
 				 ext4_lblk_t len, ext4_fsblk_t pblk,
 				 unsigned int status);

-- 
2.55.0

