Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.150.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798366380;
	b=UWr5E1Y/+3UCha3auOxqULyKHWwgqtofbbt5Lpw9QBuDkwbthHvqkTG7HNPXQ2jK/5QT
	 mMzEPKuvsXlQNo3fK9X19eKqq+PjsrPXBqU7AOU9U85px06LmU/QRX0eCq2adEoXj3AC9
	 6iYCrlM61Mul+rEbaP0QlwwvVaqe4HHwmmUINtRcfopGd0APZsmfWrD1WasLy02qE5mCm
	 BmGOJIymkx3X7RtUDvGkNDufvMweqHk3x4TGD174cNrBpngc4DsyclK9xaKtH04DGsVXe
	 ghflpKMT+j1A9EygKrhiWGvOpYI4g8NWByXylxW9vCV0IoQvc6Bwjv99Xot/flJZERw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366380;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:Content-Transfer-Encoding:Content-Type:
	 X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=6avWT1ZpQysgcJwvjHmNiIcY+q/HkE13M02mukHUcTg=;
	b=Rnuvqiw8+RPWtNiMKXm8unlrBQqs0QqTotkX82navkliMT7yynm7Jc6ra5MdLK8kOcAZ
	 V4qfL6Fu1VEibPs6jqTXaWPYsdivrnrSIIUFbicnnDxtgMzrjkIsAiBeNBBh2Xx4hkL5d
	 8omfQDq6Sz8sSJxaWAIroWOFkPH25+xV4dwbK6iwuKc4IjRAhrnRV7XQ3f6B0H/keh4g7
	 ewjOOirey43aUbRN4r7MdqZFQcuBTb5bq3z3J+6I50bUoxrpyHe+8kYKt2nMH1WSmr5jV
	 to7SIj0F3ItRwS/4i0sVYP90EgfLNLA+dy3HmGXQUiIbRXNxjR9v58jNNouLueDdZxg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=heitbaum.com;
	spf=pass smtp.mailfrom=heitbaum.com;
	dkim=pass header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=A1ooFpEp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.150.90
Received: from SY8PR01CU002.outbound.protection.outlook.com (mail-australiaeastazon11020090.outbound.protection.outlook.com [52.101.150.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D995606A321
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:13:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D995606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=A1ooFpEp
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XZEaydafwGYXUxFM3PYKGAq71X67Xel0eS0laM/9gG8XYAmZDyNxfsDyGdiCoPgFiq2q8mIz3jlpqy+/dJ0BKe1vOWwkoTF806prObuw8OH87Oi+f1EvJPAf2YTyzCfqvDPGgQsrDbGGfq6ynBPxCAvrR8x4zHcu2Ekuw6n1rR6BPR1jv9ttlS17/k4oXN0AT1CdMi45C87uKwNlj6FKaQkdnlcAQ0ClVQ2TVdF2ozr1HMBtPHq34R737Xg37cgkkp+U2KKBLtb7JYT6+CdMdJ+InSTYw2F/yIXzeHqXh4ZFYASJAhd/DQmOWV6+oDEcMAw+3YgKx5gmb1D8U+Om3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6avWT1ZpQysgcJwvjHmNiIcY+q/HkE13M02mukHUcTg=;
 b=TkTOeoHkd12zD4qsYRZgjalfriprT1mrKYkSCL0fc3qPYtjNqp5Vm3+C7PO4bouvRzny8KDwkuF3mOw/yGxACOSkTHkr3XZABsm6UPpOLecMKrDeBT/Tr7Gfo9qj1I+BtYA9GAkX2pp04L/8oSwP98v3WykCa6ZsnIFkruc2wXDHFvmJlJur/CKNytE9nGXLvzhQ6I9uIHdFcA0ftREIhcloNCOP8srmRmKaFImxUPR6k3d60uA2GzWKfkJ6UjRXELhP/xZDpRCdxlcD8CvR/v/oMT9FNPfgF8fwpvJpvVyVaz2N9iyMNOmmZFGGbfWqEmTiskVu/4ZukeXRXvm4kA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=heitbaum.com; dmarc=pass action=none header.from=heitbaum.com;
 dkim=pass header.d=heitbaum.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=heitbaum.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=6avWT1ZpQysgcJwvjHmNiIcY+q/HkE13M02mukHUcTg=;
 b=A1ooFpEps1/a8GZvegb+BzpCHvsqExGdViM91KG+7MWz1Je5+864gQVfQrBQQRFJJxuH1v+pZwiyxpfcmke4mG+FgwBKI2GY/g8FAkb5c0ind5c0UlpAFCr+QpIndKSygnAfqLOZSYsIRoe4xlYJ7R1dzxpth/9VwucEBBSzSlwRD5qzoGy189GU0xcE0fLHzQD9QZWbx3hPJhTxusuAkgn5Lsb8GYWt63RBxHOlW8jlUzElN+lT0OJp+ZWMnkyeNefeKAqssbEN2CEAZ2UJUzG/y9vl0kncxsPlD1Rii9LOffYjh8jouEDhRlxcj47LB+VkQgnKOKiwvJpeJx37GA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=heitbaum.com;
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:369::12)
 by SY4P282MB1147.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:a8::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 10:12:54 +0000
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777]) by SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777%3]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 10:12:53 +0000
From: Rudi Heitbaum <rudi@heitbaum.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	Rudi Heitbaum <rudi@heitbaum.com>
Subject: [PATCH 1/2] doc: don't build libext2fs.dvi on install
Date: Sun, 27 Dec 2026 21:12:32 +1100
Message-ID: <20261227101233.2900-1-rudi@heitbaum.com>
X-Mailer: git-send-email 2.55.0.windows.5
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: MEYP282CA0026.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:220:1c5::6) To SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 (2603:10c6:10:369::12)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SY1P282MB6587:EE_|SY4P282MB1147:EE_
X-MS-Office365-Filtering-Correlation-Id: 46255718-00e7-4342-651e-08df6401f876
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|23010399003|366016|1800799024|56012099006|18002099003|261102123227099003|261021121427099003|261022105027099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	cjtTCHn1sjI/yebKwHcyYZHtTPlh94BixzDxfkDbi+OnJnw+sB/e7RIR8/AtFrs8401BPq7MllsiQrwIMjkZbjT+seHSoEG6bqk6q/nDNraY6qG24ituKRpqKcaWWv87OlEAWiS1okvAkG+0cwquPDeacc9XWZlgLFnIR9xZbFIiGm3wizFzyK0ELJpkYyh8o0oyDaYHqi46xDmMVjKCyjP98kSQbMUJYSAKB7vC+VlY01PfYj1DngVuazwn4US41lbqc/1EAZ6QE/kYl1Ig+zkzNg94BjK+BImZFOuTA7W9gjUp44fzp9aIJlL6w3tu7GQXomtWJdRKeu1aw8YbqB3PWcTbYKlW3KsKpXb3tiGINusUsFnh8UNsyubQ+rVOBaRAn1Ccrd2DwgXmPk0uh0zimbm8prwF4ZHskjAZIBS6+ix3NI70vUoITEoiznhJSX/WPgZ6PBZQtZP67DzSNRa+KJ3Joc/kwWlZW4HiQYIMaJGa+zoQ2AGUXH6a5NDDzGLVdwayo7AZv17qw0b5gSFHfZG3uVAzgMUxRDTWpiu5hmOYdm35xbsL7ziZvmYZv2gUa/Rws2zpFXzNA0bbRC0C6IaylM3GdM1NOUp0MECv2ag7UtgPrEPK8q7EJEfKd0JpfZFFBKyvJfDZ30fOpOjTds5dEVR9IzlQPKqJofE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(23010399003)(366016)(1800799024)(56012099006)(18002099003)(261102123227099003)(261021121427099003)(261022105027099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?vDin/vJdjcmQyqXfKcNV/oSS5Znv7PR64m638s+FhLQaXGxYz1V8bWnoWc81?=
 =?us-ascii?Q?p43BB9k76YJi5Xm4EInQlUIpPwnWshEGDy1aMHZIGHSJunUy4G0OA4vl3HkX?=
 =?us-ascii?Q?VhRht6omVyDcIIHnkE3GgQzu4UgV3kwgFKxLUI2Hi69fi3e/lfIdlP3VhOz6?=
 =?us-ascii?Q?zy+KTuuQ/MNiWqxsXYSRON+nJv1puldR/HzTM5GijkIBFdcSDNUW+aBbIuPq?=
 =?us-ascii?Q?p4pYQHSQheGZSZPC66XBPTjJJccBCza7tuv0ziqqsr3NvFAZ3tlNZANcrQUk?=
 =?us-ascii?Q?FY/n9Z+YTqnrlZS5GQH9l5uVB+RjERl8igQxEHbzC4Lr5ZfZJ6apH1e2JzbN?=
 =?us-ascii?Q?yje8/irZMcyLh+BnTwje0u2bMhbNauK8jn/hlmiOWQSpiT5yJmPMU7f+ctbz?=
 =?us-ascii?Q?enSCrnVT0zDGkzVUeusJAbYXnkIVIHuXPaT4UbQQOrhXZ/kDArxPU7gECNKb?=
 =?us-ascii?Q?C/v400NGNCwKl4yYLw8Z89uz5oLTqwFydVKxbjBXM83Qb62jZZJIYrD5hAmf?=
 =?us-ascii?Q?dLeVUkDN8em5qRc1K4wrWB/9Y+NvzxW5bKUJ3bJqVFTNWP/eWkvIY/qHyWPB?=
 =?us-ascii?Q?AmwnpVHr4MD+MB4W20fplTlgoypiflM0p3mgAVG2s3av7l27Mp7ELejpn4WS?=
 =?us-ascii?Q?OwKXpuitpyDGaNLNEPy6DTiEuCjTm7xva1fQUWmLZPByaS3E+UuQqSZTOvGx?=
 =?us-ascii?Q?mrzEKIVdkxHu9q2b/5SgakZZD4TBnyR/MjIuUibuheGVVzaDcHoylr6LfwGn?=
 =?us-ascii?Q?c/ONSi2mMeuyBjQZ+TNgsbmLJfwigFX3lPy7iy8XNWapV0dNVLAPMw2GCC51?=
 =?us-ascii?Q?7kOGEL+oVcaNcusWH7eo3iz1CPatGl5VNwMjbyZTfJGdbiLwrJRFQD3aDUJl?=
 =?us-ascii?Q?rmoBcBq51n+w8BJyOSwvh66gKSMaTNvmRZ/SJB94wRkXuezqmVnQOHf3iktc?=
 =?us-ascii?Q?ENk8slpb2AGvS0IdwUN1bHyNpo9sMp00dI0M2nCCtS4aQa5Uz3hbMopD/j9W?=
 =?us-ascii?Q?PYe6Zg01USF2gu/Rk+VxaZzk503WlCw83nAXVzh4I/CJ6cukEGDvNzRTgXJS?=
 =?us-ascii?Q?axojfW+TlYj05AFO+JkHnPc+8RZeT8rJ0MHpoDbogS/6/Q5U6tKudIXA8N7f?=
 =?us-ascii?Q?2Mex/A/myzHms41XVXzSSBvEPMaqqz4tfGY2HQvMdGEpg2qbNxFV1ov3UyxD?=
 =?us-ascii?Q?929Pa5H5ur9uKhcpm5UYw51OmUJFiknFoPtjg/w84wyQVyPL0HAcyA5I4XI8?=
 =?us-ascii?Q?ZlEqiiq2oJlCTX4j85jKHVn/t/JzyQjmC/uvH5t39aehoigDtUh942pMhLHz?=
 =?us-ascii?Q?23PiXIHMF3s8uTFG98Ge2Y/ELW5DRd7Qf0qxvtUOMXfohUULs55UfKSzuLSD?=
 =?us-ascii?Q?0+7G38P/O8lzTF9ld5tzBKhXATNLawXy6fumHplD4wLhZQamtxF9425U6Tq1?=
 =?us-ascii?Q?pNs+1P+riyiDyGvbyaKue3nwf5sPbCQ2q4IMrwBLgza7zHyw/97PxzO84VzY?=
 =?us-ascii?Q?tIASHiv4WtxNNBk7j5GfzJ6/G8GWfgXJRPI7tX4awR3+vqluRhy/enpevzgS?=
 =?us-ascii?Q?Z8Hhiz+iYWkaKFubr4/WnFX8KptBisA20YW9J4vLTcZ6EWQsc7wakJ1/QpJ0?=
 =?us-ascii?Q?01q2rqU3LS4qOSYX1bSrONn+tD82W3v3ft+2aD86l4eW0K5bsUFRMlLf6D+P?=
 =?us-ascii?Q?R0G/wCsihOTcdo5usjIb6OHPbItOPDP0Ovkuk3/JijZGFtRAJwu3yhJApbwB?=
 =?us-ascii?Q?r7ontE0eDg=3D=3D?=
X-OriginatorOrg: heitbaum.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46255718-00e7-4342-651e-08df6401f876
X-MS-Exchange-CrossTenant-AuthSource: SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 10:12:53.7474
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 35ffebb5-7282-4da6-8519-efab29b0108e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: XS4IbzCMwz4S9Vz2J6CAoN+MT8DRHYAj0tkfQz2MekC3RSeQzVLy3mcpY2u547nsX1/ctiwnmJLTPOR4zjvCmg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY4P282MB1147

install-doc-libs installs only the info pages, but it listed
libext2fs.dvi as a prerequisite, so every "make install" ran
texi2dvi, which fails where TeX is not installed.  Drop the
prerequisite.

Signed-off-by: Rudi Heitbaum <rudi@heitbaum.com>
---
 doc/Makefile.in | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/Makefile.in b/doc/Makefile.in
index a359453139a9..151d4484cb6a 100644
--- a/doc/Makefile.in
+++ b/doc/Makefile.in
@@ -20,7 +20,7 @@ PS2PDF=ps2pdf
 
 all:: libext2fs.info libext2fs.dvi libext2fs.html
 
-install-doc-libs: libext2fs.info libext2fs.dvi
+install-doc-libs: libext2fs.info
 	$(Q) $(RM) -rf $(DESTDIR)$(infodir)/libext2fs.info*
 	$(E) "	MKDIR_P $(infodir)"
 	$(Q) $(MKDIR_P) $(DESTDIR)$(infodir)
-- 
2.55.0.windows.5

