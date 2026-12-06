Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796562022;
	b=Wr0K3u4GRjY+KAIRwD5IcPUVQWXah2UD9AaO3eDXL2mtYHZry4lJH6WYuowSqyLGZm+s
	 zzqS49xXpavx3i2ONEpHw/evKUMo+OU4BI6d1+PxW1kYALWEeQeMHWwVpwkuHvVJFuqEz
	 cxf4V3GQY+c8zYujW4eltJadG3pTfwAD7lAAXCY+7wfgzrdlsxKwyWRsH1Y4hIuys3VsN
	 a/TDnQo9nK4rekDHoRDYWSCthgCH0EsU+z0cH6gYL6dqS/hzG6a6HWQq1916XXLNm4l18
	 kb/byrGvmNVITcpEUFdbB231SZaH4yozum8AgRi1GOe+t/l4Dc0+Up7jXchBifQnj6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796562022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fQsHFtn/cxeHLj7nLCyiL2YEEs3B0RR9/MZJOqvbqKk=;
	b=F8xMGgdWCvWqnDutELhoVRMbrdkNuQIRyA/FcI01hQAa/qbcYPRkJ3gOcOTapKRQ01Ik
	 vYq5CzomIVp1r+FjWY5n/qNlEBCYyR+GGmjw/jU3TOtKpVYRuJtrF8pSLhsdQ9XDi4dzp
	 xVbDf7M9DBS+Nj2uvwjbPcc6tTHPuBgHSW8+7KYtsYHMu47aosVXNHeR1uYEUMH3Es0Z3
	 d+CfQWhyp0d/1vnRF1DHYB/NRnulyEKz+njXerEmz/9EGNCQ4e/DXoD1azygT89EYpygn
	 1gRuBjhREKpmSpJwQg2sWKMiYyzMlvl3PcPVpM6KD0jnidyQ2StdoxcaNyMo5DFRYDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BTGFhBGT;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF9B3606A680
	for <linux-ext4@vger.kernel.org>; Sun,  6 Dec 2026 13:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF9B3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=BTGFhBGT
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3874cf36e63so3661160eec.0
        for <linux-ext4@vger.kernel.org>; Sun, 06 Dec 2026 05:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796562020; x=1797166820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fQsHFtn/cxeHLj7nLCyiL2YEEs3B0RR9/MZJOqvbqKk=;
        b=BTGFhBGTfn3clxIzHhpJ6UUa5e/65q7VMwebGkFWpOCBc8ZFtXVfBfJyxFXUQ2o3hz
         RCsyEZrBYzcjRrAECDqceHkZZ1HUKunCw09qg0zo1RCvw74UYpEVnbispAqtPcR4Kt1Y
         le6OOQb0D5w653VBqjGL1w7IicrPFpgNKRReM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796562020; x=1797166820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fQsHFtn/cxeHLj7nLCyiL2YEEs3B0RR9/MZJOqvbqKk=;
        b=UJYzwvfzoPnjqsZWaI7C1/8NgiRvbFbp41nD0KtWaiaAGRENi4nr4reUEfq66aZpek
         0bfXU8vQYqcd9MUJ8TX4ZO3z/R6G4iWmc5ph58jHgbHmk1TPVRojgGqIVJGrxtgiWwZt
         XWYjuUxDpIt3bXhVO6vpXcT2iKRupYYWNZ2NC/9kGthwROY4wKtTKUHd+UYOWWGmXK23
         XNdAYtXp2CT3/ZlBihxY7pNyXNMlNUr0LxtMXfRDX8AurSPCCPrqpg1KA1GDPvwmC6IP
         ZKtt3T2HubBZCjT+zM/BlXtUpD98v1CG+qZn0OxFrU++0u5ApzbwadwmIq1mhmaHozxi
         lzUw==
X-Forwarded-Encrypted: i=1; AL+hErGLpy9BT9mD2VtY1/wr1HlK+rEAwbDHWq7Y8RXPwYhGNUXTjRXPkM1PxkDPlaaA6H23w6XH+fDOMH7w@vger.kernel.org
X-Gm-Message-State: AB4q+uGW1N/oJpyhjXCiQBGzx3xlrXwMD7eoChT1Klt6TTalXuNQu/JW
	GMGyn57VidM3wdQuPH4i+3oNQhIgqnsvRe/J6ql3yN8abYo2sf/tk8flYE9j0YQOVgTni6AX3ec
	zlbn0TKs1Wg==
X-Gm-Gg: AZFdTZehrttF+uqxZZPwj6dRJcoqA4V8G44fb4qGsNQDXs828wfExRNwOr9YTqLY0cQ
	wLa78Rwbj8GHu6sLdnYSfH8Hr3dawjEc0hcNGGaPn1ziSwKGpb+KkAt+ulwpBO8ZtycAu4JX3GQ
	uMxAhS/A4nUPcJx3iOVi9mdG5rngGwfvgptWW2TEQdfyZoTwOEb8ccHg5Ae56qsSxFDv3mM7gzl
	JNlK8FWiy+5HZIFrNKSnfGX1uSGgdUaV+QVu/J1mdX0UbyqPE5J+svx0F2N0vyX613gv3qhDUQW
	J+5INIoscYkUNCqOss/XARqoA5tEK+fCHoyeOxxwGty/c/LmEiLgQWjxEF8NL+RWocYEDRUmgeE
	oHymKsK/rpV/NMlrOpHFmMs2oCn8xioXc8iRHL++VrLxcZpOHt0qonE5DxGtSQ+IJZS7+DxWxms
	TLNJtGDtu/oR9uRj97lI0hAZ7nZ7kG4AM0InSKcD/0/JDozRRL9iPFVjn+/T2P9scROxtXVi2V7
	/RUO9C9cDQNAjVXbRkqE+qHnlUZ799yvJCOsMv9tODC/sB6Rf5dpJQqkFut3glrA1orPuu3/3TR
	1IXxcBhtbGTa+nfrvSuYA/R1QSMftYxb7KRchm1tFhR0uZqs25sjRFTQjAG2JtEtm7qNzKp9X2Q
	25rThDmHJX6VBdoCvHnqoZvQNCzG/fGBsccuMPsgSjkzbxuip1HC5ocIzS1NobeHQ
X-Received: by 2002:a05:7301:d80e:20b0:380:f112:3cc9 with SMTP id 5a478bee46e88-387521b9163mr7472234eec.38.1796562019754;
        Sun, 06 Dec 2026 05:00:19 -0800 (PST)
Received: from iiitd-S2600STB.iiitd.edu.in ([103.25.231.160])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm29870493eec.15.2026.12.06.05.00.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 05:00:19 -0800 (PST)
From: Piyus Kedia <piyus@iiitd.ac.in>
To: "Theodore Ts'o" <tytso@mit.edu>,
	linux-ext4@vger.kernel.org
Cc: Andreas Dilger <adilger.kernel@dilger.ca>,
	Baokun Li <libaokun@linux.alibaba.com>,
	Jan Kara <jack@suse.cz>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Zhang Yi <yi.zhang@huawei.com>,
	linux-kernel@vger.kernel.org,
	Kapil Vaswani <kapil@presceralabs.ai>
Subject: [PATCH] ext4: check dot and dotdot of the htree root before readdir uses them
Date: Sun,  6 Dec 2026 18:30:12 +0530
Message-Id: <20261206130012.1327058-1-piyus@iiitd.ac.in>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ext4-htree-dotdot.20261206@iiitd.ac.in>
References: <ext4-htree-dotdot.20261206@iiitd.ac.in>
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

ext4_htree_fill_tree() returns '.' and '..' of an indexed directory from
its root block, and finds '..' by stepping over '.' by its rec_len:

	de = (struct ext4_dir_entry_2 *) frames[0].bh->b_data;
	de = ext4_next_entry(de, dir->i_sb->s_blocksize);
	tmp_str.name = de->name;
	tmp_str.len = de->name_len;
	err = ext4_htree_store_dirent(dir_file, 2, 0, de, &tmp_str);

dx_probe(), which reads the root just before, checks the dx_root_info
and the index entries but not the two directory entries.  Without
metadata_csum nothing else does, and with it the root's checksum is
found through '.'.rec_len, which may be 12 or the block size.  The
block size puts '..' just past the block: its name_len, whatever byte
lies there, becomes the length ext4_htree_store_dirent() copies, from
the memory after the block, into the name getdents64() returns:

  BUG: KASAN: slab-out-of-bounds in ext4_htree_store_dirent (fs/ext4/dir.c:509)
  Read of size 173 at addr ffff888019ff6008 by task syz-executor/11682
   __asan_memcpy (mm/kasan/shadow.c:105)
   ext4_htree_store_dirent (fs/ext4/dir.c:509)
   ext4_htree_fill_tree (fs/ext4/namei.c:1060)
   ext4_dx_readdir (fs/ext4/dir.c:620)
   ext4_readdir (fs/ext4/dir.c:149)
   iterate_dir (fs/readdir.c:114)
   __do_sys_getdents64 (fs/readdir.c:404)

KASAN reports this only when what follows the block is poisoned.  When
it is not, or once KASAN has stopped reporting, the bytes reach user
space: on our upstream base '..' came back as up to 255 bytes holding
kernel heap pointers and kernel text addresses, also when the
directory was read by an unprivileged user.

Check '.' and then '..' with ext4_check_dir_entry() before using '..',
as htree_dirblock_to_tree() does for the leaf entries, and fail the
readdir with -EFSCORRUPTED if either is bad.  A '.' that passes ends at
least 12 bytes before the end of the block, so '..' starts inside it,
and a '..' that passes holds its name.  The root the kernel and e2fsck
write ('.' of 12 bytes, '..' to the end of the block) passes.

We found this with a syzkaller-based fuzzing harness driven by an AI tool.

Fixes: ac27a0ec112a ("[PATCH] ext4: initial copy of files from ext3")
Closes: https://lore.kernel.org/r/ext4-htree-dotdot.20261206@iiitd.ac.in/
Cc: stable@vger.kernel.org
Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
---
Tested on ksmbd-for-next (d70570cf8003), whose fs/ext4 is identical to
mainline master (9437ee8b6cf6) and to ext4/dev (aceadbccd428), with
KASAN, the same config before and after.  A 4 KiB-block filesystem made
fresh for every run, an indexed directory of 200 files, the root's
'.'.rec_len set to 0x1000, then getdents64():

  before   29 readdirs in 6 boots (the fuzzer's program once): '..'
           never came back as '..' - kernel memory, zeros or EIO;
           KASAN reported in 4 of the 6 boots
  after    29 readdirs in 3 boots, as root, as uid 65534 and with
           metadata_csum: no report, EUCLEAN and "bad entry in
           directory: '.' directory cannot be the last in data block"
  control  '.'.rec_len as written: 202 entries on both kernels

 fs/ext4/namei.c | 18 +++++++++++++++++-
 1 file changed, 17 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
index b2753daad49f..5ca84f600c9b 100644
--- a/fs/ext4/namei.c
+++ b/fs/ext4/namei.c
@@ -1053,8 +1053,24 @@ int ext4_htree_fill_tree(struct file *dir_file, __u32 start_hash,
 		count++;
 	}
 	if (start_hash < 2 || (start_hash ==2 && start_minor_hash==0)) {
-		de = (struct ext4_dir_entry_2 *) frames[0].bh->b_data;
+		struct buffer_head *bh = frames[0].bh;
+
+		/*
+		 * '..' is found by stepping over '.' by its rec_len, which
+		 * dx_probe() does not look at: check both entries first.
+		 */
+		de = (struct ext4_dir_entry_2 *)bh->b_data;
+		if (ext4_check_dir_entry(dir, NULL, de, bh, bh->b_data,
+					 bh->b_size, 0)) {
+			err = -EFSCORRUPTED;
+			goto errout;
+		}
 		de = ext4_next_entry(de, dir->i_sb->s_blocksize);
+		if (ext4_check_dir_entry(dir, NULL, de, bh, bh->b_data,
+					 bh->b_size, (char *)de - bh->b_data)) {
+			err = -EFSCORRUPTED;
+			goto errout;
+		}
 		tmp_str.name = de->name;
 		tmp_str.len = de->name_len;
 		err = ext4_htree_store_dirent(dir_file, 2, 0,
-- 
2.34.1

