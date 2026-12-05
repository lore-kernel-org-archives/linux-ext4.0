Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796458900;
	b=lYqIdgGGFl0YynBcdMOnD9t2ojt4Q8oxiYmbRhm/RpnJz7StcB/fvU3i/UDfvNLGdHe7
	 NvTAOnpCTKne62O7Jjq6y9CIYLeJCFtRM2d5YUhZVubi4nLqdGty1og0itDu04RCDYvBK
	 4kymt/YjaHopNwnQZ6vMsR/7LgTmncA3WRpvqU9fSCkPWRvWzoIs/gZ+/Ho/ZTE3mRli5
	 JsQuhXcsawfjrk6UhutZfUIb11WoJvwwnUHmU0o7Rqd3fR9C1QZI8u9zf/u6Pm/DmGt/P
	 VLmcEkWsmmmNriS0IGEJS1NqKaoBRmRgRQxp2StKDr85wRIMiHEPRIsLQwLf4CTdvig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796458900;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:
	 Content-Transfer-Encoding;
	bh=82TRM9zzm2RWwhcfSux7K7U+D5mqlf1Xc/cjBBfOwaI=;
	b=BTuo+hrlPyxUWHr2GUc0sb6Er8hU/UZcB4RDLmYrEOUujqNIRy4rgIt3Uo3c6oqsf8sx
	 mq1/D3wtvbYU/9G0yq+P9UHhmhRnGDdhcqzY4qrMsmRYVCZubDQYP4jIWhJcoZI6UyOjB
	 uirRdl8LvlonzGqL8Vw+PoE2pmSodAaqA0HfJxINn7kUYF0q6eYGWMu35TvjkzLk0hQ59
	 XHxvC19rOt79ZvWOxKThxd1teAUUvRqjy8pWDVfcMF9F//VPgWdh/WCVEzC1GDlLadSbv
	 tFIcd852rK5w3MEBvofjHQNBlOz6gujwymU8MOyT4J1ONjK/wHba8J8ikm9eYzgUTCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0jmafNt;
	arc=none smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4FD1606A332
	for <linux-ext4@vger.kernel.org>; Sat,  5 Dec 2026 08:21:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4FD1606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0jmafNt
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5f0ba39so1964875c88.0
        for <linux-ext4@vger.kernel.org>; Sat, 05 Dec 2026 00:21:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796458899; x=1797063699; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=82TRM9zzm2RWwhcfSux7K7U+D5mqlf1Xc/cjBBfOwaI=;
        b=y0jmafNtMCYYklPyip8SWYFS2VpDd1EyenWucjDbKHNrQFx8bYWBQ6UAzaJ2Y+qo/2
         uxpPkGC1TH1I5+FssF7LNlw1PWTUPxGcTma3cL3H8yTORqSGGLZIAcH+EMqwUnjwzPqW
         Ry2uxSfIj0PvsR8y6qeCeBCe9bbrHaaF9hqes2vRRuOwRojB4yEj9qAUDjwch02yd/7j
         syJLkefd8+R9RHdHAPgZSKvGM+VMBe1oe9eJ/WdQXaSAg12Q8h+O+lpOt21Gqy1lrqCe
         a070au4EiniLt+ykl5k99uL3qx9eiifdEKFfD70/XBcJ9Xj4pI3J+Svr5YtKO+Fz1Dxz
         ml8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796458899; x=1797063699;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=82TRM9zzm2RWwhcfSux7K7U+D5mqlf1Xc/cjBBfOwaI=;
        b=2QZsn6jpm++n1gykh9r0V5bdq4xlx8qX5/TvmJ5n2Ap4EyHNnHlo+F+BHbPvQb/mLO
         iUUrg4oklP8s4V5ZiLKz+DTd05NoNRYBLZbRXTLDY9XdNMEy7YEPdWQ2n/dQqGyx+4BE
         E8SED1qNmf2N/FDhLnnT44NV9AtjRnWSZQP7fuLUstDHBu/gL9//uEmecgl1eZAhtJ9s
         Xhk7SreENUc9P62RUddP71t8Ww/jujaZF1BJ6dE+y75GLaW5SUmuhn5S3ssFxowISluv
         WecnSrbb+SsX0Py6Kfq8j7HqVqBMyphgHFJZdG0MYt2Mc3BZBpkjhOWGR+OzfJvvJQs8
         3QRQ==
X-Forwarded-Encrypted: i=1; AL+hErHdh3hY18h6C+AxSnGSaiWsUwddFlMG2fbQJK65UOZcCmZ44xkW140Yc7XkZmNjKoOotP9PBYIW+a3x@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZPl/79PBclgkTqHremFzzAvkHKE28U8Ca6EVbucb3UJ1WyiW2
	FvBdyYJZCQn/TAhUE+luxhiHjnwZt9soutD4MUfH+Qv4A8GNWag2SnZCifTRZhSG
X-Gm-Gg: AZFdTZcEPMxRsFSgQbd8ZcHzTWWjAJuycIbZmmTvho1v7cXwy5ttS0imglkn1IQ8zzg
	Fg+9kljhYGid3mP2TzKinWPdBruQm+QdF4KqMG5Vb86A4Ju5W5BnHH41eJR+JtoHDtCm3TahqwE
	v7lph8FZWc7W34gk/7S4PRaYaDBBQdABgbHrx0TuUL4Qv3W1CWoVwOgAqo7QLfgKeLwakSXm6g7
	7sDKZDPRqdMRhGLoVhxQ4uMUu4KyjHx08OzumvN3VIBMJ6eE0sPs/RocvZe8MHBBPFtheI2R3wz
	iS3FSdjp46fAcaG9v6FShRoHYTB27RBMUf5XUbDnUlqaHB7lttCI28oBc11mcS+TW/jLT/S03iG
	sJw1mxcdyxFAA15LbL628YnoohLgfzkXUToOUk2gkR2ApkkB0aTZCkYlDIMpQtxb0KFWOnDFo43
	3aHLYBWJDOlH6fjiFSxkkAnp3P10/IxFoKqwgAQ2Hmr79zTzRvxx4Ya0Msl3qMPNyknv1r+eRIR
	6fH83p9x+elHT5q533t05ZOJDx5KHlOdfYduKEEysEh3HMcItaRcsVbipx7MTdLcW0b784EiZwd
	uWzeT0qswNul+pmv+D4+s//smEAeD1H/vq08vD1l96FnUxyYT7PofqcxrcyJ6EFShz0=
X-Received: by 2002:a05:7022:7f0e:b0:1b5:6441:a323 with SMTP id a92af1059eb24-1b5d70cea74mr4082389c88.9.1796458898851;
        Sat, 05 Dec 2026 00:21:38 -0800 (PST)
Received: from d4082dd914b5.tail196be.ts.net (vldb.skku.ac.kr. [115.145.173.180])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm14023990c88.7.2026.12.05.00.21.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:21:38 -0800 (PST)
From: Kyuwon Cho <kyuwoncho18@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>,
	Andreas Dilger <adilger.kernel@dilger.ca>
Cc: Jan Kara <jack@suse.cz>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-ext4@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] ext4: validate dot entry before reading dotdot in htree readdir
Date: Sat,  5 Dec 2026 17:21:34 +0900
Message-ID: <179637501338.1425433.8835682775805888953@gmail.com>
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

ext4_htree_fill_tree() locates the dotdot entry by advancing over the
dot entry according to its on-disk record length. A corrupt record length
can make that advance land outside the dx root block before the code reads
the resulting entry.

Require the advance to land at the fixed dotdot position in struct
dx_root. Do this before storing either root entry because the readdir
rb-tree persists across calls, and an error must not leave a partial entry
queued there. The check only runs while the root entries are emitted by
readdir and adds no work to indexed lookups.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
---
Changes in v2:
- Validate the '.' rec_len before inserting '.' into the rb-tree, so an
  error cannot leave partial state for a later readdir. This addresses the
  Sashiko AI review:
  https://lore.kernel.org/all/sashiko-outbox-249274@kernel.org/

v1: https://lore.kernel.org/all/179636470936.1110822.11479118660789833770@gmail.com/

While testing v7.4-rc3 with an LLM-guided test generator that we are
developing as a research prototype, we found this issue.

A reproducer is available on request.

 fs/ext4/namei.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad49f..95dd2d1a76c2 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -1041,9 +1041,19 @@ int ext4_htree_fill_tree(struct file *dir_file, __u32 start_hash,
 	if (IS_ERR(frame))
 		return PTR_ERR(frame);
 
+	if (start_hash < 2 || (start_hash == 2 && start_minor_hash == 0)) {
+		de = (struct ext4_dir_entry_2 *)frames[0].bh->b_data;
+		if (unlikely(ext4_rec_len_from_disk(de->rec_len,
+						    dir->i_sb->s_blocksize) !=
+			     offsetof(struct dx_root, dotdot))) {
+			EXT4_ERROR_INODE(dir, "Corrupt dir, invalid rec_len for '.'");
+			err = -EFSCORRUPTED;
+			goto errout;
+		}
+	}
+
 	/* Add '.' and '..' from the htree header */
 	if (!start_hash && !start_minor_hash) {
-		de = (struct ext4_dir_entry_2 *) frames[0].bh->b_data;
 		tmp_str.name = de->name;
 		tmp_str.len = de->name_len;
 		err = ext4_htree_store_dirent(dir_file, 0, 0,
@@ -1053,7 +1063,6 @@ int ext4_htree_fill_tree(struct file *dir_file, __u32 start_hash,
 		count++;
 	}
 	if (start_hash < 2 || (start_hash ==2 && start_minor_hash==0)) {
-		de = (struct ext4_dir_entry_2 *) frames[0].bh->b_data;
 		de = ext4_next_entry(de, dir->i_sb->s_blocksize);
 		tmp_str.name = de->name;
 		tmp_str.len = de->name_len;
