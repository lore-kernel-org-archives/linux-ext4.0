Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796951654;
	b=ywpfzOexp//A2DARmeXvPs6UvVa2VVzZSeqlJ5xRgqMyq6N2f2WOEiTVNKQSHnwQr7pV
	 m6i2sypYYqWWxfU51xGPaN8nWyTgS/iYJwMt5hoTCnrGBVPzkahK8cZ24ZWmKbJt1vWvx
	 2mLbaxwvUVmslMy39kFLzBjOEbBk4CvYirVAE1hD0qzfX6aYcMN9uWp832GqsRNA0LieG
	 gn8ehoE8LpIoTs+yhGjsdofKUMKQ31llQT2NKxS8P+inIOx5JtGb+MQV/qFGps1TSuw01
	 Uk8Tgb9wUA1unESONGY3mlMByzcXIpkBOAri9l8Ma8AVW+7siCkuJpCr+Glrywp19cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796951654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lfPl7HwUPS+cykFPGVov+too16g0x+xQtmgnRz1cmLw=;
	b=kHiNlpVZGjay91NxM8EtfWBuG4rY3FpDyU5JOPxWL9xxVo3VEwyQvz3zSVLMCg+cZ4Lb
	 hBoAgJ49azdXSp5qTiYg7GBaxfWA4Y54EkxcTNUc37A4Neira3/MKACDgJt1vm2IO40N1
	 hN936m/sq9r7sLJFTyZGvRptf2l8F8u1TSkjeyQrZGx6ZsLpNOXSPRcab9rtMTaJQ80Hv
	 zHoPLAoQoS2LOF/bCwcbeusvsA1yqXuBCjfJQhpSGyAO3RWFQQ77zPLsocAEtxZwJmLnf
	 6Xq7PwfsW+/b/QHXNxZNSLWzbbYkRfaunW+1oUrUlideMwYkM50pn+VUUnEPAZ/EifA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoN2gkn9;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81C64606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 01:14:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81C64606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZoN2gkn9
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so4561645e9.1
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 17:14:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796951652; x=1797556452; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lfPl7HwUPS+cykFPGVov+too16g0x+xQtmgnRz1cmLw=;
        b=ZoN2gkn9jkiifVthXKBW4yxt6jrX1pcdzTfq1P6uFh17d8MtcqVBgYEPfZ8o0+hU5k
         FLYsUEchGzngu1ZrsilnDJTTYyjBDuOYszV4IQFC+/e7LUDC6sLPcQ6Mcbrx9IKLS08t
         +xQRfhnz9be96F/VAfgVkvasE7vMP3BiDZBVsIzfva0CkH8gzsTdevX2uhdbh00ghDf/
         4aIAaBm+cMuHnaXMlJU24KuUmmNXQg+cOsMjWYOGR1CvQDmZR46cBLtGRq3m6UtThOGF
         GdhvqrILFPk8qyXQpn50cV5etNQSxIwQCSr/kPuAKqw6cC65P3IhkbW+rHnXHJv45ZPH
         ErqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796951652; x=1797556452;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lfPl7HwUPS+cykFPGVov+too16g0x+xQtmgnRz1cmLw=;
        b=vZdTCHeJdSIu+6u5nxLYe9FtyB0T19q+3u3VoPDjIDWDqHNBDNxK2UG7+RZPAVsiuT
         SLqfUxsu5LBQ3lHb4tsMfV538sTRffBmSeNRhz/NwnV9ALtiDY3rmcCKRfjiPbR5AsDn
         Y+gzmnRCXPqHszLfNPIQI/yVe5tzymF8/lxTFPCRlTMZE+q0HuCMp35nfmY876WFmP6q
         UqQ2l8wRcsvKJI6LS5UsGMLzn07LLGOZK3rO6DTM9lc5dDXfh3HBl8FhTYRuinjxaEA/
         kaKBTugqgGcz9p2c35nUycg8Z5SiiI/DIbVQeFAtuB5QYrAqJva2RASaPI3lfFxc//Ba
         IHdQ==
X-Forwarded-Encrypted: i=1; AL+hErFdKeQgbnGzlq8RHYw/wzH4T3iZwNW4OWoA/HBZHqgJsRb3BbW8lB68PTehbukuhijLWqpHdj8w14j/@vger.kernel.org
X-Gm-Message-State: APuU4Z+y/Am+7JcFHEJSHXTk5QqlEXPan+td6nEmMD8iO+/Ar1EmtSjJ
	JuGdA9OlP1ZdCEMxf7FYOdeXvbv5zrYrKzQVUxMdC4u7g4Ik7vekxgWk
X-Gm-Gg: AZFdTZfVPRUG+7NPRF+AzFOOvIkOqHhVpuTlVGlW+B/+7MMGUyrAKa5jZ3PjPFL9GwC
	T6ddKzHOofYGoaKFeDxllCk7n8QDSb+2EgWHhUBe2obpFNjB6FsmnR+DRcsay84lQu7rL/kTx0D
	DzHsw33dB9vIuVH9SPgt7COMNjx3IPa0vC0qc8w+rGNqmZx9g+RG+3YFpqevXabNYUeveSpbXdx
	PRZ1NZtM6CVnJpuweMTMbxGA/Y6X9dXX5d95IG+f/2UVijn7cxpjKwTPs3s6nvVxjuN0woCg30H
	1yC11lN4TJo3QsPfLyf6k/ROXl5lMEo4e+pTIs6Vbme/epAE04DvGNBkst0C4OHz02dV/+owbQE
	cQ0mg2uMuYgcqRXAdEcIlrmDTMGO/K7DTY1Ntiy6fewdTKLr0rwZpLkRO4iihKONa3AN42qMxcW
	uXxwz84JM0BC/ilgYkCqXEQoogM8Y1l6yyAnQTqBGO6t0FlS9akoMKYZpB0M8AN3K5NdM5pP9QS
	W6eZ9O1qcjgN/CrjWIPwFPpt5lfwBy1AiU19+b/hkinMoJHUimUkYI6K0gAZD584TWGzNOgR2kE
	jIG4ZCAFFSGzI7/M7Rsb1c9rjJWqGgYI/H5HQevqssUIZ6A=
X-Received: by 2002:a05:600c:3554:b0:4a6:eca1:7d5c with SMTP id 5b1f17b1804b1-4bc27a40cd2mr17873775e9.32.1796951651722;
        Thu, 10 Dec 2026 17:14:11 -0800 (PST)
Received: from Cluster2.powerhub ([2a0a:ef40:979:8501:225:90ff:fefc:9ffe])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm8777765e9.15.2026.12.10.17.14.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 17:14:10 -0800 (PST)
From: Artem Blagodarenko <artem.blagodarenko@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Artem Blagodarenko <artem.blagodarenko@gmail.com>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Subject: [PATCH] libext2fs: reserve EXT2_BG_IOPS block group flag
Date: Fri, 11 Dec 2026 01:13:55 +0000
Message-ID: <20261211011400.223914-1-artem.blagodarenko@gmail.com>
X-Mailer: git-send-email 2.52.0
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

Lustre ldiskfs supports hybrid devices, where part of the block device
is fast storage (flash) and the rest is HDD. Lustre e2fsprogs marks the
block groups in the fast region with bg_flags 0x0010 (mke2fs -E iops=),
and the ldiskfs block allocator places metadata in these groups.
Filesystems with this flag have been in use since 2023.

Reserve the value as EXT2_BG_IOPS, the same as EXT4_BG_IOPS in the
kernel, so that it is not used for another purpose. Show the flag in
dumpe2fs and in debugfs stats as "IOPS", as Lustre e2fsprogs does, so
the group flags of such a filesystem are printed in full.

Signed-off-by: Artem Blagodarenko <artem.blagodarenko@gmail.com>
---
 debugfs/debugfs.c    | 2 ++
 lib/ext2fs/ext2_fs.h | 1 +
 misc/dumpe2fs.c      | 2 ++
 3 files changed, 5 insertions(+)

diff --git a/debugfs/debugfs.c b/debugfs/debugfs.c
index b9f248be2..a9e0c98ba 100644
--- a/debugfs/debugfs.c
+++ b/debugfs/debugfs.c
@@ -515,6 +515,8 @@ void do_show_super_stats(int argc, ss_argv_t argv,
 			      &first, out);
 		print_bg_opts(current_fs, i, EXT2_BG_BLOCK_UNINIT, "Block not init",
 			      &first, out);
+		print_bg_opts(current_fs, i, EXT2_BG_IOPS, "IOPS",
+			      &first, out);
 		if (gdt_csum) {
 			fprintf(out, "%sChecksum 0x%04x",
 				first ? "           [":", ", ext2fs_bg_checksum(current_fs, i));
diff --git a/lib/ext2fs/ext2_fs.h b/lib/ext2fs/ext2_fs.h
index fcd420556..9e3693cfa 100644
--- a/lib/ext2fs/ext2_fs.h
+++ b/lib/ext2fs/ext2_fs.h
@@ -223,6 +223,7 @@ struct ext4_group_desc
 #define EXT2_BG_INODE_UNINIT	0x0001 /* Inode table/bitmap not initialized */
 #define EXT2_BG_BLOCK_UNINIT	0x0002 /* Block bitmap not initialized */
 #define EXT2_BG_INODE_ZEROED	0x0004 /* On-disk itable initialized to zero */
+#define EXT2_BG_IOPS		0x0010 /* Group is on fast (IOPS) storage */
 
 /*
  * Data structures used by the directory indexing feature
diff --git a/misc/dumpe2fs.c b/misc/dumpe2fs.c
index 1754fd4a9..64849c79e 100644
--- a/misc/dumpe2fs.c
+++ b/misc/dumpe2fs.c
@@ -132,6 +132,8 @@ static void print_bg_opts(ext2_filsys fs, dgrp_t i)
  		     &first);
 	print_bg_opt(bg_flags, EXT2_BG_INODE_ZEROED, "ITABLE_ZEROED",
  		     &first);
+	print_bg_opt(bg_flags, EXT2_BG_IOPS, "IOPS",
+		     &first);
 	if (!first)
 		fputc(']', stdout);
 	fputc('\n', stdout);

base-commit: 76b5934a82daa43cd54125c7f31c66139c49bd3c
-- 
2.52.0

