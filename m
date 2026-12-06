Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796561969;
	b=QkJ2G14d3sS9eUMelzroKZCYThks1hUjbAo5NwrbK9OQfF1y7nREgzN87UBkUcZqK2pU
	 qhaiy4oBFnHbjl8BY9hOd8dX80P7aUQnlrF+HlBoKUhGhPzM1ueMl0KKHMfxDVPZLZxXk
	 mUmVXIFS6FcH1IxXgtdaIs2dDtLkXKqH5MH1HT00H9XClNDYsC7BB6WRiXT4SsD77fuCC
	 z537Du1opMmf/ESVUdeBnwxE2mk4u545dJHLUTuLtgrFQsTHp/JpcS7Oyy9Xe8s88PMQE
	 IqIjKVLsHN4VpYlh//OTEwPsalL9ULJdAVYeC05HfQRzSRUh2MzDVXNkFoB5SArduPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796561969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rfIMoEs3UeqmOBnMPvSEucIGbVIS2n7CEXKn79CAOkY=;
	b=43PikmWqUf3p2+0gWEfhMo4EyXu1flXo3jHom7CDtVRk0Mvo7RIh0TdzwyfODMxkbupq
	 lDExk8+vIV4MdEMjlWwi8AMU6+l70wFGp6gp/QkErH/O/Vl8eF4Mu00SCIr9grIeomIN8
	 OqzVbxP0i/qHD0WaJnNjL4A0jU3sRC/tO8Zxb52mxfn3K05mpXCky+GHRQbRn1+OSq7Z/
	 QZJh1olhUgajADnScdLQEIjkOIH5fm3kbw2e2NE3LbK8pWsvtRpCN3Jo1rFutNtrX/8h8
	 58o2gtAEPNFKnKXtVc+zHDojB7c73RapDjLIFaxLComaIRC6eokvFwh+jbk2guOAZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=VAKG2wpF;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AC38606A688
	for <linux-ext4@vger.kernel.org>; Sun,  6 Dec 2026 12:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AC38606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=VAKG2wpF
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-15ea896ddc8so3201631c88.0
        for <linux-ext4@vger.kernel.org>; Sun, 06 Dec 2026 04:59:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796561968; x=1797166768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rfIMoEs3UeqmOBnMPvSEucIGbVIS2n7CEXKn79CAOkY=;
        b=VAKG2wpFeRkv9vzg6LCbjvGxpmYTbUkh+GHcIWL9pfI428KPfZC3m6iu/Zi+ujQQRr
         0RiKP7K98E4hOqIXPe+Q/arYKJG/kQj1wnLAecJOhnyPg4y/s070tJEgx+7Bfz+5Engz
         DZCvJ4c3Bzt89IPsuUqxdBEJaAOCQ0YqXef24=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796561968; x=1797166768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rfIMoEs3UeqmOBnMPvSEucIGbVIS2n7CEXKn79CAOkY=;
        b=Bo3gns22Vv267eJL16R9/spxKoCScwjjq3NC0TJYhSVG+m1kLoUH/YbG087JjG5cAC
         i3A3KhNAsd1CdL/1FZTI3888m/F/EYqdDg+O5hk5TtV4Z8WS48Q24rW4kFnluZh4qc/i
         IMPq2PRFJ5jrK3epAeUtlgQhgyC4u9jhivVHYh/Cl6lw1SxIyfyCyY5VA6EIxdy/aJM8
         BqpjALpwblwXI4DOgqCk5ftq+7RX8+VOzMliEoEJUztuCAPk7pN3MkYvp4960CarsZ/H
         oo11BXoaieur2EpsO7QzrdjHz2s5tGSInQ+dh4zwuHya7gJ4QxWyyCuoNQRMXz5RShI/
         XiqA==
X-Forwarded-Encrypted: i=1; AL+hErFahGSJbFWL5svNlXraK3uF8rG6ObPD5Q+HLxQetjCJYG0gW7Iy1Y566obVd7JHj0+zlU6r3Qd+22Qx@vger.kernel.org
X-Gm-Message-State: APuU4Z+cgJ4dWNAcmfYJXfbyMcICk+UyiMPEgt2Gxs/W5LpQMuP+qzAD
	vKXlXCyE9ljU1LekOMkn0WJMBbAvvJ6tl/ynspb34VHc5rYp5axg+IlTuWe8qE+pirA=
X-Gm-Gg: AZFdTZfbQxM4CBxwPeXNNXHSpJCawCvNyg7hniaukcGgNFu3XXOC48tV2kzQerS9J+v
	9oOjcPQvr4E3x3MCXTzvsKrncQp8F1JrCWycQzX85CNJJM4/VQvTkqfOvIEem1IJdmOer18pYqj
	Wt9iizTPicRvv+0MmlD0LOw3SkdyfkjvL8eKU07WaphnL1OMGx0EYYho7lgpxp1Vf0Syv7Wv+RH
	BmaACvntyfed0xrhHEkxHy6nFHhmnyk7zv9/BwmbPRA1MsOkz+3k28pmeMxd48xTeMpPZBLv8t9
	XU3vSYCECLOAXReUgeuecuzhlz4VNCdg7F/z/ogTLYM2YQEvpi6KLPlkNOUrHXBCTCx2fDeXlbB
	cWb23LBPlh99ulX44IDv+/eiygk0oU3Q7MmutD1GY/gdH4bPPLcvee6Jp+e+SGs09Bvq1xWwJbO
	nM5x68vXiZtPLvCh6zQu+OZbfbftpFdRP4D9FTYmqH2MbfubGTrTD9w/0kflKujQk0RTlWxWhpB
	n+qbChU9loY9hvV6Vn+msZOCkjBlBS20+gJh1rHPP4hX/mUt/k5wAQhKsYjXUwanXJFVrKTRVCI
	4gMyzCi1srC+QKW2P1gbGBof6IQT0LCfXd3J05/1xfMtHk6s9Qxz/2tUS8DBlS9eCFHYx0F2Cr8
	PCchCtYLrLFTZYKqoShMm591AKKrkw6EI+piGVEfsDoZvaRwnkR3n8Y+8lQQiSuPG
X-Received: by 2002:a05:7022:f50c:b0:1b2:42db:8a1d with SMTP id a92af1059eb24-1b5e09740d4mr3945879c88.29.1796561968115;
        Sun, 06 Dec 2026 04:59:28 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642e254sm26369578c88.4.2026.12.06.04.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 04:59:27 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: "Theodore Ts'o" <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	"Darrick J . Wong" <djwong@kernel.org>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ext4: bound dot and dotdot of dx_root by the dirent tail
Date: Sun,  6 Dec 2026 18:29:21 +0530
Message-Id: <20261206125921.1326009-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ext4-dx-root-dotdot.20261206@iiitd.ac.in>
References: <ext4-dx-root-dotdot.20261206@iiitd.ac.in>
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

make_indexed_dir() moves out of block 0 everything between the end of
the '..' entry, which it takes at its fixed offset, and the start of
the dirent tail:

	fde = &root->dotdot;
	de = (struct ext4_dir_entry_2 *)((char *)fde +
		ext4_rec_len_from_disk(fde->rec_len, blocksize));
	len = ((char *) root) + (blocksize - csum_size) - (char *) de;
	...
	memcpy(data2, de, len);
	memset(de, 0, len); /* wipe old data */

ext4_check_dx_root() only rejects a '..' that reaches the end of the
block.  With metadata_csum the entries end csum_size (12) bytes
earlier, so a '..' that ends inside the tail passes, and len, an
unsigned int, wraps: '..'.rec_len 1004 in a 1 KiB block gives
0xfffffffc.  The walk that runs just before, ext4_find_dest_de() from
add_dirent_to_buf(), checks each entry against the tail, but it steps
from '.' by '.'.rec_len, which ext4_check_dx_root() also bounds only by
the block end, and a '.' of rec_len 24 steps over '..'.  A crafted
image with such a block 0, and a create whose name does not fit:

  BUG: KASAN: slab-out-of-bounds in make_indexed_dir (fs/ext4/namei.c:2114)
  Read of size 4294967292 at addr ffff888045ea03f8 by task syz-executor/9604
   __asan_memcpy (mm/kasan/shadow.c:105)
   make_indexed_dir (fs/ext4/namei.c:2114)
   __ext4_add_entry (fs/ext4/namei.c:2283)
   ext4_add_nondir (fs/ext4/namei.c:2320 fs/ext4/namei.c:2643)
   ext4_create (fs/ext4/namei.c:2689)

KASAN skips the copy it reports, but reports only once, and the
memset() is then carried out: it zeroes memory from the directory
block onwards until the kernel crashes.  Without KASAN the memcpy()
runs first, for the same length, into the new block's buffer.

The bound came with the "invalid rec_len for '..'" check in
make_indexed_dir(), before there was a dirent tail.  The commit named
below made len stop at the tail and left the check at the block end;
commit 50ea741def58 ("ext4: check dot and dotdot of dx_root before
making dir indexed") moved the check into ext4_check_dx_root() as it
was.

Bound '.' and '..' by the start of the tail when the filesystem has
metadata_csum, as the walk does; len is then at least 1.  This also
rejects a '..' that ends exactly at the tail (len 0), which otherwise
ends in the WARN_ON_ONCE(split == 0) in do_split().  A directory the
kernel wrote does not get to make_indexed_dir() with either: its '.' is
12 bytes long, so the walk checks '..', and a '..' reaching the tail
would have had room for the new name.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: b0336e8d2108 ("ext4: calculate and verify checksums of directory leaf blocks")
Closes: https://lore.kernel.org/r/ext4-dx-root-dotdot.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/ext4 is identical to
mainline master (9437ee8b6cf6) and to ext4/dev (aceadbccd428), with
KASAN, the same config before and after.  A 1 KiB-block filesystem
with metadata_csum, made fresh for every run, a one-block directory
with '.'.rec_len 24 and the '..'.rec_len below in its block 0, then a
create that does not fit:

  before   '..' 1004: KASAN read of 4294967292 bytes in
           make_indexed_dir() (:2114) in 6 of 6 boots (the fuzzer's
           program once); with KASAN's single report the memset()
           then ran and the kernel panicked (4 of 4); '..' 1000:
           WARNING in do_split() (1 of 1)
  after    no report and no warning in 3 boots, each running the
           fuzzer's program, ours twice and '..' 1000: the create
           fails with EUCLEAN and "Corrupt dir, invalid rec_len for
           '..'"
  control  both rec_lens as written: both kernels index the
           directory and create the file

Before v6.11 the check is in make_indexed_dir() itself (50ea741def58
moved it into ext4_check_dx_root()); stable trees without that commit
need the same bound there.

 fs/ext4/namei.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad49f..5f96e87f49a2 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -2017,6 +2017,13 @@ static bool ext4_check_dx_root(struct inode *dir, struct dx_root *root)
 	unsigned int blocksize = dir->i_sb->s_blocksize;
 	char *blockend = (char *)root + dir->i_sb->s_blocksize;
 
+	/*
+	 * make_indexed_dir() moves out what follows '..' up to the dirent
+	 * tail, so '.' and '..' have to end before the tail starts.
+	 */
+	if (ext4_has_feature_metadata_csum(dir->i_sb))
+		blockend -= sizeof(struct ext4_dir_entry_tail);
+
 	fde = &root->dot;
 	if (unlikely(fde->name_len != 1)) {
 		error_msg = "invalid name_len for '.'";
-- 
2.34.1

