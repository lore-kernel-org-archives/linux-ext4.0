Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.150.90
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798366379;
	b=BBZ2Oowfj4wAYpV42QoptUOJNiIQMO1MYOzA4GmYI3s4YQKW1nNfJa+17dooomkQPjWU
	 77SFImniemenLZ9YTO3Kjq/m1CJZcofAl8n8B/32zx5Pco1JClC6K/PqYM0dybwEXKBWB
	 nzvz4EnvSAQ+JA5FKoaB+JWbn3xT60sxzldmpKeCvblY2wueNuI+AsyRSOnXCcCxyvRQ2
	 nQYsPHt6eL1whgmkqAukAsIYaREI+Zp27ZRdwTRdEgUqDATmgvw3unZXFidcCcC/aNKv/
	 Zq4SpuF70XwFJEE47AkckKClqX8FuGkY3oXTF3/QvNKTvOtA6p9NGlJDqAyfOzGI6DA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798366379;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Transfer-Encoding:Content-Type:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=8u/oO+Vi4RMOVFD1CigaOGEh71Wltt0yRDd77tzmikU=;
	b=2YIW8yGjnQ+ET76rjinE2qLp6EH0h/VoAupaeo3qhIbMqIO6DqUKw4qEXKbpTv095Q1T
	 818frRY0Ad5277Mtrb4PE1DFedr+o+gfsIH3qR5nUwH0ZLHDFB2OEG8UK8VaVt6SmMNPx
	 js+iZy9GSrY+QshKdS2eES8lFK0NX8HXeQAuKtRDYPO9cwokVJEWe3wUncrdJC2fOsXm+
	 9jGqFjgFcNdX5wm3oKOiKKTk+C/ixCTrG5QVJUBLuE7xQ6VZ9AWVmRA5z0APw2e0Mg4Pb
	 u9WRw8kdUAG+V7EQ79wquc9VxI7gmaGPeBmVnkNZqakSQHyH5HonU2HP51toejwsXOA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=heitbaum.com;
	spf=pass smtp.mailfrom=heitbaum.com;
	dkim=pass header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=Ncy4CuTX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.150.90
Received: from SY8PR01CU002.outbound.protection.outlook.com (mail-australiaeastazon11020090.outbound.protection.outlook.com [52.101.150.90])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F9AC606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 10:12:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F9AC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=heitbaum.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=heitbaum.com header.i=@heitbaum.com header.a=rsa-sha256 header.s=selector1 header.b=Ncy4CuTX
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=u2HsvfSmB0SYZi8KJ6ssXyy6VNZXYhKkRcHllntRUeiOLWlPbrKklovuPW0cNawdDRm2TeZ45U+tVJNEebT/7mAet5mSvu7E3hYsGoRA3cw4ir7XjErGgpo9ZuPzPb2wtNYQuFUuzNAjggVi66/cZ0kpc6j9iEpwLvKQ7+1sxAMtoLNYSeIAM7CgQAddbVdx47rsuOmzgOe7kbDeAgVtTchWcfx74ItnE7wa98Hb2wl1LyLZ2a1rIPvKb3bHbftr0NL5GLUR3hVQBA3sUpUsBFsGmB+S6kYtKESLiV7iBwhACjhJ44K0Zpg6AvxrpxdG42xy+cf7D5n3V/D8APDxxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8u/oO+Vi4RMOVFD1CigaOGEh71Wltt0yRDd77tzmikU=;
 b=lI7M+TVU8ZOatwUDXYzuXIfqNVJXZWYzya1op3G2Idgx9FH5f5syFdbHW5uNmDkpDR3NWywEPyYXGeoKancheg0cKONFFyzdsH0fCetbcxGwRuRXFSisow65q37zoqlRFaB69fV4gh9hdVvF4Q5Gwgq+Vx0B1xiC6LXxUPMwFKP6ukP8SKuTqj8UP5FUj+rFv+TmmPaEzgh9NwU/3NYln8snwub27Y6CekKUT7/4i0xwEPFahhTLL6y9TFww33/4Ja/r48XgKEs6xRRaO2T9OlpywIC50RpcStJQ0yrMT42Oz6R0DC/+tPs/BpTL6i4v4zfdxXj1SDrev2qEEOQ0OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=heitbaum.com; dmarc=pass action=none header.from=heitbaum.com;
 dkim=pass header.d=heitbaum.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=heitbaum.com;
 s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=8u/oO+Vi4RMOVFD1CigaOGEh71Wltt0yRDd77tzmikU=;
 b=Ncy4CuTXvTbTcEPGIzplby1szlbuEHZWqApTqhABbc3wj4t1c8AXy6TAaFwcUVwF2HL31qdrfIZyhHNKHi9SCI7+ZSAsMZaQJvFRqYSVi1LAkpigbMxmIrRa2uCVMuII+sqr6r1FKKOC8zOPkojS2I6egNJXhDFY/w7HFz/7sZg3CYy/3sUmAYZcnb28lmJUiGSdEnr3MtgUJSYh0NY43OPnTP4NcaCXrrbLnt06cajvskFDjCFnQYFTFTZW25y8aSBpyMPhJdpSU4zNBDpGIBl8Kio9QfbjVmm2JGhEuyWDi1zcb25VU7Jgl0khtRfl/h3AtjXnqXGTjkoA4V+7+A==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=heitbaum.com;
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:369::12)
 by SY4P282MB1147.AUSP282.PROD.OUTLOOK.COM (2603:10c6:10:a8::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Sun, 27 Dec
 2026 10:12:55 +0000
Received: from SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777]) by SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
 ([fe80::5187:184f:1cc4:9777%3]) with mapi id 15.21.0755.013; Sun, 27 Dec 2026
 10:12:55 +0000
From: Rudi Heitbaum <rudi@heitbaum.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	Rudi Heitbaum <rudi@heitbaum.com>
Subject: [PATCH 2/2] configure: add --disable-docs
Date: Sun, 27 Dec 2026 21:12:33 +1100
Message-ID: <20261227101233.2900-2-rudi@heitbaum.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20261227101233.2900-1-rudi@heitbaum.com>
References: <20261227101233.2900-1-rudi@heitbaum.com>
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
X-MS-Office365-Filtering-Correlation-Id: 62bc4500-b5ae-49e1-941d-08df6401f8ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|261223233116899003|376014|23010399003|366016|1800799024|56012099006|261009223027099003|18002099003|22082099003|261102123227099003|261022115727099003|261021121427099003|261022075727099003|261021123027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	3z21eJER8R1xY67b9j5dhJP1aO73yrL8TyG5yh+JCOzw0GMi1AlR9wmIoDT9rHG4t8m84dGgJHtsqeEVIFisllEAo/q9gY5WQyjOrQ9XYJh8NWkaHZ+WDyaXRBem0XaMoKqyFpL+g1PTvxKPpaZRNjhwqeV8W00lBwGe+bhoaAIddzuZna9BlsZjFhPP3R8x5lgO7mDPzkCwP9o1kocOWH/iXdg7nQhg3JxEjKlRat+M7GbmQlpKWBqQqYhmtAv2szIQx2QC6c35d4Le7KVdzB1vpop3lyeuWU7ufA1JeO9r7Zdu2uh4byYUcMPozGPdIonR2tH+I4BuSAje7pOigs+MOZMy4DODhEj31JNlmBxXVSq1wvpcqNGGIFyAdMhVX4OYE6QDwt5DM9cR8vSzAFAZAETOWw943Crip96Up18bjyFLkB8DGVARkqUic3w7vkuN3fv8GDnykBcgzlBBSD+w2WJkrr/ygVuKnKDwLBz41NfOycVVjctyZ94rYLiStgFq+fPSDnuDCqm1mrathjoa7LnOXY0HbvdRMH9ZYd88ZKyMkxtU+dbEKBCEut5DLLSOs55ycAQDdpRgPFJLjBPfJfdc/RyqCCAdrikFPmrPgYFi2/wnySBok0JmnFxHjYHqKO/bzloji3Q8wDs+9+LRo9RIv14djtZlBq00fBk=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM;PTR:;CAT:NONE;SFS:(13230040)(261223233116899003)(376014)(23010399003)(366016)(1800799024)(56012099006)(261009223027099003)(18002099003)(22082099003)(261102123227099003)(261022115727099003)(261021121427099003)(261022075727099003)(261021123027099003)(261026121527099003)(10067099003);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?TTBiv5ANaUD6UgrQ/X3+MUOj2E0tpIF1OkSaWtMnSvjc7f0owMWsH9L3MeoA?=
 =?us-ascii?Q?prPjpKzSLmCfEbGCYN9QSyGkmKcAfKki3PBvHVXHWhuSRoDKmQ5qFf6ha5w3?=
 =?us-ascii?Q?piHKs4fmBFrpLQb9XHPxY0NtUUvil/gyRCXv6W9gamyGa9qaOwPQBDRtK0dN?=
 =?us-ascii?Q?yrQOWzzpxWG2cUkQdvKchioWXq1NZsd3WOYu/EXH+/a4BNr45TEkCLu1ljHZ?=
 =?us-ascii?Q?JZJki64MVWKgGyMisBKY11nUCKXf/DK3RU5iuHmdMfywN32K+t/n+bE153s2?=
 =?us-ascii?Q?XfzR8KrjXNF/kmxx4O/1JBcJVnnO2aJvroLsR6RAEyJ0zK1NEYnTtZPg3N8A?=
 =?us-ascii?Q?qDcHETJ986dcFcWu9i1qBxvwqpeq5n34tjLbESmVjM3/GFTuT5OtS+0X7G/P?=
 =?us-ascii?Q?xh4EAgXEmKwiSjOLzboepNXqXF6BM8eTHuPAxJ7ksYrhNQN80cBsK1jTRm+K?=
 =?us-ascii?Q?qB3TE6wjwkuXILz5d1pC6i14xKrhHgu2G1DbqlI/4c9bY0kjTWHP7wfnR8vy?=
 =?us-ascii?Q?DTD3/d78BmM+I+aMJ6NUDki/U98FMq7LuABf/FtXBKy3kjlRBT9WgxKINoPu?=
 =?us-ascii?Q?xl/iFOelIfz3hrMz8PdNGCGUix2zYddKg69BSYJie8oqKQsCn97RMEy+U0nX?=
 =?us-ascii?Q?dRplh9ENEvGuebJOocbU9D1n+j59iMc3Z+kk/Sh8AppSQQiMj4fuF7ae7GBY?=
 =?us-ascii?Q?/C1Gfmw++ENBnSzLpoghS9dOv9ICYrgugsHG2kKBHrwfnZDw0kadSGCw5z3D?=
 =?us-ascii?Q?EMIuvEiF/DtAzVKtNxV/TPH3W5mM9Cf1mOtL1Z9TlrxJZsarCfb4OU5ZiKNR?=
 =?us-ascii?Q?c47Gl7GTOtz4d5XFbEqrXdGHEriH/eMRBt5go6Rx7Pvu8/cXIRy1FfULI6M8?=
 =?us-ascii?Q?MjXFvjXXDlzqBEANllNA8OE7Clpy70t5QjFByzIu+eQghWT3JxOdZpvSKqD9?=
 =?us-ascii?Q?qWD8LB3XYwc4S7zfd2seHySFKzGQlhAgn9FbnaKRxaIywBFtdn0DQPKE4y9q?=
 =?us-ascii?Q?B9j9NkTEQLsu1stzVQh3yxauno/TyqrocwCCDfNXlbPAUadcF0sRMb0cIX34?=
 =?us-ascii?Q?jHB46nPhFPHYLZ0x5CRfD8yv53lABqc/sQS09XWG1phuAavDmuwHbcCl9DqR?=
 =?us-ascii?Q?KLvFfejZ6ggcNN8JQMk+cd6a8oKhTKXX+KAVAq3sbI6qsJ+J+iFuVhLFme7/?=
 =?us-ascii?Q?R5JbuhxnYue0bYNe3f9ExF+ZrM+2c63VnFFRGdAhBoiZjAGStxQYdyx/zZcU?=
 =?us-ascii?Q?itfNernrtT27ZTBRa04ToGrhKs7f+Jk622JNSugCUMHfGP5kiyANI7V30OOm?=
 =?us-ascii?Q?S381VGJiPttX0rehf36etePdM5Ye1915OQxZXuG7AwwxPeaHg3lbCG6inUr9?=
 =?us-ascii?Q?qdBIGbcox+Z3zGH4bAN6iNyIIUlNoKJwckUuwpFPDXCL7jiuVD99GO8ckAtq?=
 =?us-ascii?Q?HRn4QSTGgnhJUHpIUvTaFpBXEix0IXIVLjl5cJZj6rxnQamVrHtkYlFbETN2?=
 =?us-ascii?Q?P0giQ+9BPddpd8bDHmJiT8zEUesU8V/Q5dqGqtjAzdjUGWcq4gmeV7Myl5mF?=
 =?us-ascii?Q?+NoJxL1i0uNzQsttEfzPcZPsgLUtp4JlAz6WXTAEpQIueYF/o9GqTQQA5Y/8?=
 =?us-ascii?Q?FE1M8ILX9jwJW61zYU8qbMUcTEyK9FQrPl3x+HPBfLLVQ2dwPuvHIEuIqX33?=
 =?us-ascii?Q?vgu++7DFw93frEj6yUiI+FVdx4QDxAa0lpTh0/ll64zLdvVET37gxRns2cSA?=
 =?us-ascii?Q?y0m9GMpb5A=3D=3D?=
X-OriginatorOrg: heitbaum.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 62bc4500-b5ae-49e1-941d-08df6401f8ab
X-MS-Exchange-CrossTenant-AuthSource: SY1P282MB6587.AUSP282.PROD.OUTLOOK.COM
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 27 Dec 2026 10:12:54.0145
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 35ffebb5-7282-4da6-8519-efab29b0108e
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RFpXPmvdnv0bScouQWmrAmDBytM8NctFwbFapYdooEOOsZoIBMB/s1zGPc9X7fFHsVF3PlRwHKpxfYL/QyWNRA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SY4P282MB1147

The info documentation is built by "make" and installed by "make
install" whenever makeinfo is found, and there is no way to opt out of
it.  A distribution that does not ship info pages has to rely on
makeinfo being absent, at which point configure substitutes an echo for
it and the install still runs INSTALL_DATA and gzip on info files that
were never built, with the errors ignored.

Add --disable-docs to skip building and installing the info
documentation.

Signed-off-by: Rudi Heitbaum <rudi@heitbaum.com>
---
 Makefile.in  |  7 ++++---
 configure.ac | 18 ++++++++++++++++++
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/Makefile.in b/Makefile.in
index 277b500bbc9a..0bf53259b63b 100644
--- a/Makefile.in
+++ b/Makefile.in
@@ -15,6 +15,7 @@ MKDIR_P = @MKDIR_P@
 @UUID_CMT@UUID_LIB_SUBDIR= lib/uuid
 @BLKID_CMT@BLKID_LIB_SUBDIR= lib/blkid
 @E2SCRUB_CMT@E2SCRUB_DIR= scrub
+@DOCS_CMT@INSTALL_DOC_LIBS= install-doc-libs
 @ALL_CMT@SUPPORT_LIB_SUBDIR= lib/support
 @ALL_CMT@E2P_LIB_SUBDIR= lib/e2p
 @ALL_CMT@EXT2FS_LIB_SUBDIR= lib/ext2fs
@@ -35,7 +36,7 @@ TAR=tar
 all:: top-deps
 	$(MAKE) libs
 @ALL_CMT@	$(MAKE) progs
-@ALL_CMT@	$(MAKE) docs
+@ALL_CMT@@DOCS_CMT@	$(MAKE) docs
 
 all-static::
 	$(MAKE) libs
@@ -72,11 +73,11 @@ distclean-doc:
 	-test -d doc && cd doc && $(MAKE) distclean
 
 install: top-deps all-libs-recursive install-progs-recursive \
-  install-shlibs-libs-recursive install-doc-libs
+  install-shlibs-libs-recursive $(INSTALL_DOC_LIBS)
 @SUBSET_CMT@	$(MAKE) install-libs
 
 install-strip: top-deps all-libs-recursive install-strip-progs-recursive \
-  install-shlibs-strip-libs-recursive install-doc-libs
+  install-shlibs-strip-libs-recursive $(INSTALL_DOC_LIBS)
 
 uninstall: uninstall-progs-recursive uninstall-shlibs-libs-recursive uninstall-doc-libs
 
diff --git a/configure.ac b/configure.ac
index 9125f2e0fbec..f647cf106ff1 100644
--- a/configure.ac
+++ b/configure.ac
@@ -642,6 +642,24 @@ DEBUGFS_CMT=
 )
 AC_SUBST(DEBUGFS_CMT)
 dnl
+dnl handle --disable-docs
+dnl
+AC_ARG_ENABLE([docs],
+AS_HELP_STRING([--disable-docs],[do not build or install the info documentation]),
+if test "$enableval" = "no"
+then
+	AC_MSG_RESULT([Disabling documentation])
+	DOCS_CMT="#"
+else
+	DOCS_CMT=
+	AC_MSG_RESULT([Enabling documentation])
+fi
+,
+AC_MSG_RESULT([Enabling documentation by default])
+DOCS_CMT=
+)
+AC_SUBST(DOCS_CMT)
+dnl
 dnl handle --enable-imager
 dnl
 AC_ARG_ENABLE([imager],
-- 
2.55.0.windows.5

