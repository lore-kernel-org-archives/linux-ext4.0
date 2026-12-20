Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754859;
	b=PcvdTCgM56aZE2c+kXdXBU3L6TzR3o0/J73m3YVev82WA/Cz22H5mAomZGOT3nkVgs7w
	 Q5ARALIcGMeahHfo+Z2Xl3dqW7a0x/tgZcvJr1p1bEw91wy8YB72HVFzOqHpHEhWjJfDI
	 DXsK5pn690+4arQTKKjh/fVlM59rxASJdhCsgxQWcXoyNJ7FFbY7aLvxcp+NJp/hNC/2M
	 QRpnim1rR40WOjGdwqnhHwB5A81D4HwbRvU/XobEDo4ABEl2T0nvUlU6ISpoXxjWLEvnK
	 8IJ/2820N1L4hL27VpTDsQaV7voUK39ydXOxjWP7e+qZT0pFH2g08qYRtAgdENZu9ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754859;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Jtn6eGpwaOWhy5ytVkxX7bHWccUa9UCIxneyaNE+yPk=;
	b=d2+pQBgNjPDm0LMl9IFtzBXs0qMIFmqKwVzW6wAcbpbBGZWlK/y4DVutGKDTF3P9cTkh
	 WJoytVdy/hSeBkRZKyqBkHMH9YD2dSvpK/qS6QKTcinbiKBp2WKbCIqy7rmOjwx1duWsG
	 isES9Z/0xaCUsTVQLqPlfx2iFiqp3Kr9B2+Nmo8vJN2bvlmSU0za5rxcovwkEzBfqoKiY
	 o2ZjkvAHrq6rZWaszjfQfdydn2Wben8lSxA1AeVT1XNCIp3Tv47VoRm6XCswVlXzeW8Px
	 zZHHlXGVECZ5ReKweAqwP4qt9mcPchZMB4k7arrxW/X6tLOdYshGw+HhlewznEcuvcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WlgrzxSH;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E406606A325;
	Sun, 20 Dec 2026 08:20:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E406606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=WlgrzxSH
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6UQRA415701;
	Sun, 20 Dec 2026 08:20:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Jtn6eG
	pwaOWhy5ytVkxX7bHWccUa9UCIxneyaNE+yPk=; b=WlgrzxSHqNQwAzpObSZ9jx
	QAr5kRQJft1J3V4iES6TfGJujbzrPthjRpmXJM1dsAYV49KLD14pKFXUNxvV4ss+
	CcWeZ0/N1ngNIW00sH1dR4bcNTrXCgPFj+IYCfEX/mneFRPkIGvk2gKnNHJ7HMQt
	KaBWM82iAckS9iA5ZTzktRZqFHVC5o/fL/crIgVmNHvjNVWuCnKuOaDe7icsNRaW
	Nuw82joGuIB7A5mB1/NfizQXsrkD9ewzg444tTnvpTAr1/6X/AcduEKjv6bGNcGF
	2fRcRXRooCmxkGx21HAz5SrQNvNG2uAWdueISLTYCLIMOatqgd6gXKZerp1b+XAg
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkpkuv3q-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:48 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BK6YlWG795109;
	Sun, 20 Dec 2026 08:20:47 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mv8xyj-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Sun, 20 Dec 2026 08:20:47 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BK8KkCf54526276
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Sun, 20 Dec 2026 08:20:47 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 97AD758084;
	Sun, 20 Dec 2026 08:20:46 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 920395807F;
	Sun, 20 Dec 2026 08:20:43 +0000 (GMT)
Received: from localhost.localdomain (unknown [9.39.19.149])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Sun, 20 Dec 2026 08:20:43 +0000 (GMT)
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
Date: Sun, 20 Dec 2026 13:50:15 +0530
Subject: [PATCH v3 03/14] ext4: introduce CONVERT_PENDING extent status
 type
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
Message-Id: <20261220-ext4-endio-zero-bug-v3-3-4c55cd5fb5ae@linux.ibm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX1Z4hrb6d9Mbd
 aZqte2985kJ3mVSwlE2UjgX0fbIAGckIbEhtdD5ttqYPufOFT8HKS+SGF53kIPWMFc3NyJ4MDcA
 p17dTAQyiVCS8vFWRJClRtj3WFLFO+d1pFj3kjTFDtHVnm5Zu88S+9qXXFhJcAIuqfMtc9I41lv
 sK1jNvq6YBW4mDMm2jYi0wB9bYUdrUXLBUD3CTwd+cfoxE6VLaQac5oNu7d82JbjNA0kkgTmWtj
 iyx87qIOHwxiBVQPOHTpcqF/btCRf7v06OQqU/oensL9LfTPdynrxbuomoW21msQgs6mgiSAPPk
 1576flPSJWJ91clLnvEs3b2KBscNaLm8tD2j48lH0WQsVDO6nVll9soFNF1DT4NmPIn2nUtY9B4
 XbIVYVnKaffCfSyzWIELKAaMK9Krcjqyr5DRiWYbdRobHJXK6ZrxjcJpltBYJIkQuvU1wZ8FX5e
 8385LWp5rUpRxqJFjOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIwMDAyNCBTYWx0ZWRfX9V+JQ+v9hU+L
 6APdomBMJxJGx/alM6aKol+R+MKZnaKL7zCUVoljWwdR+QhRiJAdbuk5a/SZsoGxTFq1EjXk3Ds
 xmOrpE9keKTZU9btSVrnYuAA7gkcSgo=
X-Proofpoint-GUID: NHqQ3pePhWLpbGbKnLfiwK8XdgglahJ-
X-Authority-Analysis: v=2.4 cv=fphJ914f c=1 sm=1 tr=0 ts=6b278fe0 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=LI9O5cAE_hu846yXmVEA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: zyNet3ox6zSAFZFoWNQ5F4vWJLJfgtOg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-20_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 malwarescore=0 adultscore=0 impostorscore=0 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612200024

Add support to track ranges that are in an unwritten state but actually
cover valid data. These are the unwritten ranges which have an in progress
disk IO, but are not yet converted to written via endio handling.

Upcoming patches will use this extent type to avoid zeroing out such
ranges during endio extent splitting, because they cover valid data.

The lifecycle of an extent undergoing write is now as follows:

1. Say we start with an extent (0,10,unwrit) which is also cached in es.

    Ondisk:     [0,10,unwrit]
    es cache:   [0,10,unwrit]

2. We perform a write to (0, 5):

    Ondisk:     [0,10,unwrit]
    es cache:   [0,5,conv_pending][5,10,unwrit]

3. IO is finished and endio handler converts (0,5) to written:

    ondisk:     [0,5,writ][5,10,unwrit]
    es cache:   [0,5,writ][5,10,unwrit]

An extent of CONVERT_PENDING type will behave similar to an UNWRITTEN
extent for most of the purposes like read, falloc, pending reservations
etc. Just that we will take special care to not evict it from es cache
under memory pressure.

Signed-off-by: Ojaswin Mujoo <ojaswin@linux.ibm.com>
---
 fs/ext4/extents_status-test.c |  8 ++++----
 fs/ext4/extents_status.c      | 15 ++++++++++++++-
 fs/ext4/extents_status.h      | 11 ++++++++++-
 include/trace/events/ext4.h   |  4 +++-
 4 files changed, 31 insertions(+), 7 deletions(-)

diff --git a/fs/ext4/extents_status-test.c b/fs/ext4/extents_status-test.c
index 825d12513e4a..014475bae07c 100644
--- a/fs/ext4/extents_status-test.c
+++ b/fs/ext4/extents_status-test.c
@@ -452,13 +452,13 @@ static void test_es_bitfield_written_and_unwritten_encoding(struct kunit *test)
 static void test_es_bitfield_delayed_and_hole_encoding(struct kunit *test)
 {
 	struct extent_status es = {};
-	/* 59-bit physical block field (64 - 5 status bits) all ones */
-	const ext4_fsblk_t max_59bit_pblk = 0x07ffffffffffffffULL;
+	/* 58-bit physical block field (64 - 6 status bits) all ones */
+	const ext4_fsblk_t max_pblk = ~ES_MASK;
 
 	ext4_es_store_pblock_status(&es, ~0ULL, EXTENT_STATUS_DELAYED);
 	KUNIT_EXPECT_TRUE(test, ext4_es_is_delayed(&es));
 	KUNIT_EXPECT_FALSE(test, ext4_es_is_mapped(&es));
-	KUNIT_EXPECT_EQ(test, ext4_es_pblock(&es), max_59bit_pblk);
+	KUNIT_EXPECT_EQ(test, ext4_es_pblock(&es), max_pblk);
 	KUNIT_EXPECT_EQ(test, ext4_es_show_pblock(&es), 0ULL);
 
 	ext4_es_store_pblock_status(&es, 0ULL, EXTENT_STATUS_HOLE);
@@ -472,7 +472,7 @@ test_es_bitfield_referenced_and_pblock_update_preserve_state(struct kunit *test)
 {
 	struct extent_status es = {};
 	const ext4_fsblk_t initial_pblk = 0x123456789abcULL;
-	const ext4_fsblk_t updated_pblk = 0x07ffffffffffffffULL;
+	const ext4_fsblk_t updated_pblk = ~ES_MASK;
 
 	ext4_es_store_pblock_status(&es, initial_pblk, EXTENT_STATUS_WRITTEN);
 
diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index b7fb8502f9d4..ac9ba117c64c 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -529,6 +529,9 @@ static inline bool ext4_es_must_keep(struct extent_status *es)
 	if (ext4_es_is_delayed(es))
 		return true;
 
+	if (ext4_es_is_convert_pending(es))
+		return true;
+
 	return false;
 }
 
@@ -937,7 +940,8 @@ void ext4_es_insert_extent(struct inode *inode, ext4_lblk_t lblk,
 	revise_pending = sbi->s_cluster_ratio > 1 &&
 			 test_opt(inode->i_sb, DELALLOC) &&
 			 (status & (EXTENT_STATUS_WRITTEN |
-				    EXTENT_STATUS_UNWRITTEN));
+				    EXTENT_STATUS_UNWRITTEN |
+				    EXTENT_STATUS_CONVERT_PENDING));
 retry:
 	if (err1 && !es1)
 		es1 = __es_alloc_extent(true);
@@ -1076,6 +1080,15 @@ void ext4_es_cache_extent(struct inode *inode, ext4_lblk_t lblk,
 	    ext4_es_type(&chkes) == EXTENT_STATUS_DELAYED)
 		return;
 
+	/*
+	 * An ondisk unwritten extent is allowed to conflict with
+	 * convert_pending since the latter signifies an ondisk unwritten extent
+	 * about to be converted to written due to endio.
+	 */
+	if (status == EXTENT_STATUS_UNWRITTEN &&
+	    ext4_es_type(&chkes) == EXTENT_STATUS_CONVERT_PENDING)
+		return;
+
 	ext4_warning_inode(inode,
 			   "ES cache extent failed: add [%d,%d,%llu,0x%x] conflict with existing [%d,%d,%llu,0x%x]\n",
 			   lblk, len, pblk, status, chkes.es_lblk, chkes.es_len,
diff --git a/fs/ext4/extents_status.h b/fs/ext4/extents_status.h
index 01cddcaaa68e..2247f811f6c3 100644
--- a/fs/ext4/extents_status.h
+++ b/fs/ext4/extents_status.h
@@ -36,6 +36,7 @@ enum {
 	ES_DELAYED_B,
 	ES_HOLE_B,
 	ES_REFERENCED_B,
+	ES_CONVERT_PENDING_B,
 	ES_FLAGS
 };
 
@@ -51,10 +52,12 @@ enum {
 #define EXTENT_STATUS_DELAYED	(1 << ES_DELAYED_B)
 #define EXTENT_STATUS_HOLE	(1 << ES_HOLE_B)
 #define EXTENT_STATUS_REFERENCED	(1 << ES_REFERENCED_B)
+#define EXTENT_STATUS_CONVERT_PENDING	(1 << ES_CONVERT_PENDING_B)
 
 #define ES_TYPE_MASK	((ext4_fsblk_t)(EXTENT_STATUS_WRITTEN | \
 			  EXTENT_STATUS_UNWRITTEN | \
 			  EXTENT_STATUS_DELAYED | \
+			  EXTENT_STATUS_CONVERT_PENDING | \
 			  EXTENT_STATUS_HOLE))
 
 #define ES_TYPE_VALID(type)	((type) && !((type) & ((type) - 1)))
@@ -173,7 +176,13 @@ static inline int ext4_es_is_written(struct extent_status *es)
 
 static inline int ext4_es_is_unwritten(struct extent_status *es)
 {
-	return (ext4_es_type(es) & EXTENT_STATUS_UNWRITTEN) != 0;
+	return (ext4_es_type(es) &
+		(EXTENT_STATUS_UNWRITTEN | EXTENT_STATUS_CONVERT_PENDING)) != 0;
+}
+
+static inline int ext4_es_is_convert_pending(struct extent_status *es)
+{
+	return (ext4_es_type(es) & EXTENT_STATUS_CONVERT_PENDING) != 0;
 }
 
 static inline int ext4_es_is_delayed(struct extent_status *es)
diff --git a/include/trace/events/ext4.h b/include/trace/events/ext4.h
index 92048da9dae4..4313694cd4e9 100644
--- a/include/trace/events/ext4.h
+++ b/include/trace/events/ext4.h
@@ -77,13 +77,15 @@ TRACE_DEFINE_ENUM(ES_UNWRITTEN_B);
 TRACE_DEFINE_ENUM(ES_DELAYED_B);
 TRACE_DEFINE_ENUM(ES_HOLE_B);
 TRACE_DEFINE_ENUM(ES_REFERENCED_B);
+TRACE_DEFINE_ENUM(ES_CONVERT_PENDING_B);
 
 #define show_extent_status(status) __print_flags(status, "",	\
 	{ EXTENT_STATUS_WRITTEN,	"W" },			\
 	{ EXTENT_STATUS_UNWRITTEN,	"U" },			\
 	{ EXTENT_STATUS_DELAYED,	"D" },			\
 	{ EXTENT_STATUS_HOLE,		"H" },			\
-	{ EXTENT_STATUS_REFERENCED,	"R" })
+	{ EXTENT_STATUS_REFERENCED,	"R" },			\
+	{ EXTENT_STATUS_CONVERT_PENDING,	"C" })
 
 #define show_falloc_mode(mode) __print_flags(mode, "|",		\
 	{ FALLOC_FL_KEEP_SIZE,		"KEEP_SIZE"},		\

-- 
2.55.0

