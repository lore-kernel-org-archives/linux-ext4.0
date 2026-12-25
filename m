Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=96.102.19.37
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798178382;
	b=VeHBZJREzm41QF91s0pT3v80tJUbNDCaomkhVdwSyrkL6I8IOkQqAlgykJDRS5twAn8+
	 TXhu5YYUNVAFI/rQ+2bYxAt+GQGpgoBG7vWzxarxf/tyiwxhkf1iQ/Lb2C/IOcuMgOHlD
	 okYTFp+Xw03osl8Rx3vzFyN9K4WL0n0KO0iaRXUCWpS4FnEYSx+QQaIwcwArGOhVVUrnI
	 +YXsNE3vXQ5ScbVK6f76po5Da20qze1ZjYPkIA5JPQ2TYAtSUyT52bCAaR7wwNf5JoWAZ
	 +RT+xQ53o2TmU4LgVTYVgBpQjL82CfjW4XQlON/SZT01KbE/r8DcA0XaVvPwjWA1G8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798178382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Xfinity-QID:
	 Xfinity-Graffiti:Xfinity-Graffiti:DKIM-Signature:Received:Date:From:
	 To:cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 X-CMAE-Envelope;
	bh=1wyPpp4lkZ3qR/9VMUAMJjNo34NIztsqU7LQL9znYDg=;
	b=nmVcH4a4RgXkqLIA70d7P7frftlxDgRTe3CvxP6d4UJFoUy+d/uC1DlXodHFGgEwTqIs
	 gH9Bpku+BGO3nI5h2Kvg1tduOnnuE+SbVD+KgYz089xuXvbftV0HGBmO7dpmxPZxZJe1m
	 CuF4ol0F11W8nwjHw0hukSl3mxyfLqYrjoSlbQ1zh48dnXEI6S5Ie+eOr1ImHvoJPzy6l
	 b+bR9dF9nZCy0/EqNVgyCGQ6ujIWV2OIsl9EFjdLN6caql7uEid0yCX78V5/IOBrIwrYA
	 8rYEGVaKW1S2+iQrr8Nz7BG/SCn/nj3nhnIHdwWAUM3jf8D/pGIp7kxl4cbtQpQCSDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dsgml.com;
	spf=pass smtp.mailfrom=dsgml.com;
	dkim=pass header.d=comcastmailservice.net header.i=@comcastmailservice.net header.a=rsa-sha256 header.s=20211018a header.b=MM+GoQoG;
	dkim=pass header.d=dsgml.com header.i=@dsgml.com header.a=rsa-sha256 header.s=cherryberry header.b=Qq9Nyhrm;
	arc=none smtp.remote-ip=96.102.19.37
Received: from resqmta-c2p-570503.sys.comcast.net (resqmta-c2p-570503.sys.comcast.net [96.102.19.37])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D37BD606A31A
	for <linux-ext4@vger.kernel.org>; Fri, 25 Dec 2026 05:59:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D37BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dsgml.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dsgml.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=comcastmailservice.net header.i=@comcastmailservice.net header.a=rsa-sha256 header.s=20211018a header.b=MM+GoQoG;
	dkim=pass (1024-bit key, unprotected) header.d=dsgml.com header.i=@dsgml.com header.a=rsa-sha256 header.s=cherryberry header.b=Qq9Nyhrm
Received: from resomta-c2p-555922.sys.comcast.net ([96.102.18.230])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 256/256 bits)
	(Client did not present a certificate)
	by resqmta-c2p-570503.sys.comcast.net with ESMTPS
	id gyKmxfBTsakjXgyL0xSLw8; Fri, 25 Dec 2026 05:59:34 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=comcastmailservice.net; s=20211018a; t=1798178374;
	bh=1wyPpp4lkZ3qR/9VMUAMJjNo34NIztsqU7LQL9znYDg=;
	h=Received:Received:Received:Date:From:To:Subject:Message-ID:
	 MIME-Version:Content-Type:Xfinity-Spam-Result;
	b=MM+GoQoGpsLDADz2ZoROvPkP0xy0dXz8A1KUowL/PlMkvS5ZdGzGzLi9IRo2c5kky
	 3y92aSow4T26StrnDKHvH3KDwwar3Gtg0o4iWmnVriCpRje4GQBOi/PiVMFsOq+Ff2
	 ugaQrN81cU0zWWpLQjocva9lA6OumpR8H8HCti4oTx8ZqxBo/lSwdBXGt07BbzgzEm
	 gl8Z7orkqjYGt+DFwuhQw3rG+7ckZBZD1n7iGH6G4poaPw2HQhQc0UXQb1D7tEaeZF
	 LQTDVGur4JVFJFI/zpCK1ymRpk0jYvbJkT+BqHLhfC9R5MdE6LgiF0KPz9K1FDtkhf
	 nufnU/shYxbkA==
Received: from cherryberry.dsgml.com ([73.117.114.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 256/256 bits)
	(Client did not present a certificate)
	by resomta-c2p-555922.sys.comcast.net with ESMTPSA
	id gyKzxjwVlfgoUgyKzxwme4; Fri, 25 Dec 2026 05:59:34 +0000
Xfinity-QID: gyKzxjwVlfgoUgyL0xwme5
Xfinity-Graffiti: 44004710186
Xfinity-Graffiti: 95700600273
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=dsgml.com;
	s=cherryberry; h=Content-Type:MIME-Version:Message-ID:Subject:cc:To:From:Date
	:Sender:Reply-To:Content-Transfer-Encoding:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=1wyPpp4lkZ3qR/9VMUAMJjNo34NIztsqU7LQL9znYDg=; b=Qq9NyhrmOELgQhVOvsO58JK1Hx
	s2vglQOH5gn7UIbGxDoE+9K+sKkIttHJ2oFCzrK59KtoSaResgRuBV9nHUl8T5xnUzhNerKcMey6t
	LnL6FwppBvSQlsugnG0s9vTXyRD7nfYyWPCryrkrvZv5kfX7XOpx2wp5Xy7oOwaMj/B0=;
Received: from as (helo=localhost)
	by cherryberry.dsgml.com with local-esmtp (Exim 4.94.2)
	(envelope-from <asdebian@dsgml.com>)
	id 1xgyKy-00081P-UF; Fri, 25 Dec 2026 00:59:32 -0500
Date: Fri, 25 Dec 2026 00:59:32 -0500 (EST)
From: Ariel Shkedi <asdebian@dsgml.com>
To: linux-ext4@vger.kernel.org
cc: tytso@mit.edu
Subject: [PATCH] tune2fs: -I 256 cannot relocate blocks despite lots of free
 space
Message-ID: <65f8c78f-d70-af64-63a-31d48314c3a@dsgml.com>
User-Agent: Alpine 2.24 (DEB 510 2020-10-10)
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; format=flowed; charset=US-ASCII
X-CMAE-Envelope: MS4xfCYqwdvUAEA71qVVxk0llOqtgQ5gMf0FVHdBE/TEum83m7Auw66JFlDLrwwBpdVyOLYUVWHZhzrN6NdBOTMvFsmOj6joM7a3cFK5P+IVRskbygd9ZtV4
 fNTIBfox9rozX7m+lAQ7KRDSUbxlhf4AHlVL7eL1kDPWh5trNF8wJ+OPVhRL7kzK5zamjEEokU/8BB0X12ukoj/hGIqU3UYHPZVHDCSqAppS12oror8xHZi7


I've been unable to use tune2fs -I 256 on my filesystem. After spending 
many hours trying different things I asked Claude to look at the output of 
my dumpe2fs and it claimed there is a bug in tune2fs.

It then made a patch and a test case. I don't have the knowledge to verify 
if this will actually work, and I'm too scared of data loss to try its 
patch on real data without you guys checking it.

If you would like a copy of the dumpe2fs and/or Claude analysis of the 
layout, please let me know. But because the patch is a single line, and it 
comes with a test case, I'm hoping this email will be useful without that:

---
  misc/tune2fs.c                     |  1 +
  tests/t_iexpand_bitmap_move/expect |  6 ++++
  tests/t_iexpand_bitmap_move/name   |  1 +
  tests/t_iexpand_bitmap_move/script | 47 ++++++++++++++++++++++++++++++
  4 files changed, 55 insertions(+)
  create mode 100644 tests/t_iexpand_bitmap_move/expect
  create mode 100644 tests/t_iexpand_bitmap_move/name
  create mode 100644 tests/t_iexpand_bitmap_move/script

diff --git a/misc/tune2fs.c b/misc/tune2fs.c
index 2d85fb7..453a074 100644
--- a/misc/tune2fs.c
+++ b/misc/tune2fs.c
@@ -2593,6 +2593,7 @@ static int move_block(ext2_filsys fs, ext2fs_block_bitmap bmap)
  	     blk < ext2fs_blocks_count(fs->super); blk++) {
  		if (!ext2fs_test_block_bitmap2(bmap, blk))
  			continue;
+		meta_data = 0;

  		if (ext2fs_is_meta_block(fs, blk)) {
  			/*
diff --git a/tests/t_iexpand_bitmap_move/expect b/tests/t_iexpand_bitmap_move/expect
new file mode 100644
index 0000000..b15d07e
--- /dev/null
+++ b/tests/t_iexpand_bitmap_move/expect
@@ -0,0 +1,6 @@
+128-byte inodes cannot handle dates beyond 2038 and are deprecated
+fsck before: 0
+Setting inode size 256
+tune2fs: 0
+fsck after: 0
+cmp: 0
diff --git a/tests/t_iexpand_bitmap_move/name b/tests/t_iexpand_bitmap_move/name
new file mode 100644
index 0000000..6c3c146
--- /dev/null
+++ b/tests/t_iexpand_bitmap_move/name
@@ -0,0 +1 @@
+expand inodes when a bitmap must move and its group becomes full
diff --git a/tests/t_iexpand_bitmap_move/script b/tests/t_iexpand_bitmap_move/script
new file mode 100644
index 0000000..7bf6acd
--- /dev/null
+++ b/tests/t_iexpand_bitmap_move/script
@@ -0,0 +1,47 @@
+if ! test -x $DEBUGFS_EXE; then
+	echo "$test_name: $test_description: skipped (no debugfs)"
+	return 0
+fi
+
+OUT=$test_name.log
+EXP=$test_dir/expect
+DATA=$test_name.data
+
+# -E stride=1 puts both bitmaps of group 0 right after its inode table
+$MKE2FS -Fq -o Linux -t ext4 -b 1024 -g 256 -I 128 -N 64 -E stride=1 \
+	-O ^flex_bg,^resize_inode,^has_journal,^metadata_csum \
+	$TMPFILE 1024 > $OUT.new 2>&1
+
+# Fill group 0, leaving just enough room for its bitmaps, and put data
+# from group 1 in the way of the larger inode table there
+cat $TEST_BITS $TEST_BITS $TEST_BITS > $DATA
+$DEBUGFS -w $TMPFILE > /dev/null 2>&1 << END
+write $DATA big
+punch big 0 1
+END
+
+$FSCK -fn $TMPFILE > /dev/null 2>&1
+echo "fsck before: $?" >> $OUT.new
+$TUNE2FS -I 256 $TMPFILE >> $OUT.new 2>&1 << END
+y
+END
+echo "tune2fs: $?" >> $OUT.new
+$FSCK -fn $TMPFILE > /dev/null 2>&1
+echo "fsck after: $?" >> $OUT.new
+$DEBUGFS -R "dump big $DATA.new" $TMPFILE > /dev/null 2>&1
+# the first two blocks were punched out, so compare what follows them
+cmp -s -i 2048 $DATA $DATA.new
+echo "cmp: $?" >> $OUT.new
+
+sed -f $cmd_dir/filter.sed $OUT.new > $OUT
+rm -f $TMPFILE $OUT.new $DATA $DATA.new
+
+if cmp -s $OUT $EXP; then
+	echo "$test_name: $test_description: ok"
+	touch $test_name.ok
+else
+	echo "$test_name: $test_description: failed"
+	diff $DIFF_OPTS $EXP $OUT > $test_name.failed
+fi
+
+unset OUT EXP DATA
