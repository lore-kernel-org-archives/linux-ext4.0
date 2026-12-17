Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797494494;
	b=mFCFomYK095SGkNFwx7JBTkGwVVXPFxSj0bLjAWFhqok4a0GNKaUXAdycVS1fEZxpXfw
	 wCr5Cshcs8ohNR1gM1vwHF9lwmaH1AO2O/4DQDMLHl4M6jxORUZtvKXHUqaInPNQ7+NK6
	 +Ast30kgQR/Q4c6sXPQoluMoFc4j78m8ubreGmrogN+mL1bvnRQPwhTKh69ETj2bnNSAY
	 jqYxvI6zlDsCD+IWKlcfcb4K09VVj9KTcSiarnNYmAr/mktuUrji4rvTampdscP2DCqZc
	 26oKU1P11nLr+xJc9mUYltlfQLPVH1pwpKaOFXeXBM/0Za1tQQWp30xfdHgblMNvphg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797494494;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=GCMWRLMzXHnuJuEUALGnaqpIiUh6eKkOiMhwt2WaCjE=;
	b=eXH5+YRugnQPnwq2h0f4anD9UJiztrFpsil6x4zWx7zwvVBDslkrCfjTqvPoAuwgnpng
	 Mo66ZyXcxUONE5sCfRBmN5JhjDEYGPmqgk1v31MIZECRYUAJW8k71ztsmnrkpCOGpTC0j
	 +iBhnblJSGHUg6cVBMQM+Uq5zOJQwsj/aUC/e67kzeYHqRsn+mGhmln259c9jFHduMtk5
	 gMyrluZPXqTgqxNt4LyV6f95TPab5DfB7ktS7PWmfJ8Jy/zXZOqmzF/b5LHqPIo5s8MQC
	 O/24t0/fcSFfdLcDwU7rWERWOtXm3ZYi+AqEuw9fv/0vzwZsl4Tf5Mpp3qvwp3e7a0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC43kQ1W;
	arc=none smtp.remote-ip=74.125.227.135
Received: from mail-pj2-f7.google.com (mail-pj2-f7.google.com [74.125.227.135])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A9B6606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 08:01:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A9B6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iC43kQ1W
Received: by mail-pj2-f7.google.com with SMTP id 98e67ed59e1d1-3b4be95e0afso265499a91.1
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 00:01:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797494493; x=1798099293; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=GCMWRLMzXHnuJuEUALGnaqpIiUh6eKkOiMhwt2WaCjE=;
        b=iC43kQ1W/YREZUr085on/hB5S5eI+OTzgdM6L5YzkRoTVuqM02emr8hxql92XWXW7U
         PhCAVcikVnIEVMXsIXh5paSZmIRnynAPKc1VYyOhgYaqLxvJV3ARF4Jh3euT37mQ+Ui6
         fE6T52JaRsVzfBbb38OJi0y3anJcr9l8h1WQERluIwhWYpfRFhUIXK4FmncKm3FvCrdO
         ds2s3sYzgyUSk9LA02WKV4ML8Hu7+vCDdDcAscEs5uE3T0YNHEe9sxCyaEp/8xMkFI0k
         FEaKiFoAU6D3jDpmu5bDaJXgX12NuAB26Lxdr7+zhYoB1AQWzrLrbWC8dobK0RUhQcg+
         Kn6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797494493; x=1798099293;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCMWRLMzXHnuJuEUALGnaqpIiUh6eKkOiMhwt2WaCjE=;
        b=XkoYjKhRK/a7njfwSuUY/Mi5RkzkikFJgzrzNbQOo1t6/Wcl3NqlxA+W82Ro+RAKS0
         YgDXzyM7TcV9PEntSYxrsnHxFDJCvj0U3izxI5D+bzcJv6eEuUgoMCt/yy86JKa6kn9r
         W1zcN7src6GOUcGVcRYMpGVXngNu9RUf1iwCN9Ylq4L2XUoSltlJlsTTKcHQt9trKS2Q
         Wrwpmgu7qVgsV3LqgPMreZWvFEJTJe5LWINKPwow5vSdnLq4NHKfDkQi014BF9UoDM8x
         6yfqDSZ/auWbiqa/PTwpM2zk8qXQXuuSYQ2jjHxS8UVdVIhqmDKFpn4hQqLchBKQReGu
         c6qQ==
X-Gm-Message-State: AB4q+uHIOyN/F8NnKP4Ll5hTJD6ncpHJigLR0Wa8O7JH7Mj7nFn7Cv9Y
	tPVRJwrvDo8/b5L67VxNqA4rwiZOt350sSefVCVJ090XetoYT8FcKE5Rmxu89RQ99TM+yQ==
X-Gm-Gg: AZFdTZe8cjUCrsnY9yad209orgJAxnIhVgdtza65R7XIcmQG4/uq/H8LtPFBMIjZdr9
	/Zh4CYftYH859UJgrzvu46xbxuFCf7BMd23Cp7Vz1qeVxfJ6BpMvtYOJHTpqu3McUy6KXM8lBKn
	3mHxiXqprgx4F54tYxQ8Cb1ZGdOi0Lssiky+utnHhRIUi7h6Ws0oXeNqw6GGbEIdNPAROXERiV4
	1f/JU2el1Kk6tJFO6jXi2gdoC2SXDxNZIhp93DKEzjVPRszrN4mfYl+BzkObWSMzMhSWSoGhhp9
	0M8Bzyy5/a/MPD4BpxKYYU3stOD8Yw6gnFvJzlajXbXDsEAbbOIuiAdiMx4/YKYSe4OWmEcm7HH
	X0wYD5wQJYNJW6/C6o4w1cq69egaouO9hpBZC+Es05ENulHnaCNBZlLZvhiaTl/PaRnBE+udFZB
	sgJz8AjDCt3f0haFE0ztqj8Pt7g0uEWu2zl3f1iVlTAwCVqNHaC+VUZr+XpJDokhUGBuUzKS6Id
	uLbC6PlvH9DQ4kv0ncabAFJvUaro5/hu+DRjQDheHqAwsy0InacvALf7xe7eHFa8ARPQPdjoWhJ
	gsPKKLzK5BwnG0bDsG6O3T+uIff14K1KNi6KKcasLWdRKE7gEowbPKoIiyj1xi3KNa5t4rHYKBA
	Venw1KEi9wse3Z/eKcA==
X-Received: by 2002:a17:90b:3d8a:b0:3b4:fcba:8f7d with SMTP id 98e67ed59e1d1-3b96ff9125emr757941a91.29.1797494493453;
        Thu, 17 Dec 2026 00:01:33 -0800 (PST)
Received: from yifei-server.wingtecher.com ([166.111.80.238])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm14611251a91.17.2026.12.17.00.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:01:33 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH] ext4: fix use-after-free in ext4_seq_es_shrinker_info_show()
Date: Thu, 17 Dec 2026 08:01:26 +0000
Message-Id: <20261217080126.862204-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ext4_seq_es_shrinker_info_show() records a pointer to the inode with the
largest number of extent status objects while walking sbi->s_es_list
under s_es_lock, but dereferences it after dropping the lock.  The inode
can be evicted and freed in the meantime, resulting in a
slab-use-after-free read.

Sample the inode number and extent status counts under s_es_lock and
print only the samples after dropping the lock.  Use the same sampled
all-object count for both choosing the inode and printing it, and clamp
the separately sampled reclaimable count to the all-object count.

Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
Tested on 7.4.0-rc7 with KASAN in QEMU, using a 512 MB image created with
"-O ^has_journal -b 1024".  The reproducer repeatedly allocates and
unlinks files with many extents while eight threads read
/proc/fs/ext4/vda/es_shrinker_info.

Before: KASAN slab-use-after-free in ext4_seq_es_shrinker_info_show().
After: the run completes without a report and the reproducer exits 0.

 fs/ext4/extents_status.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/fs/ext4/extents_status.c b/fs/ext4/extents_status.c
index b7fb8502f..bf856f925 100644
--- a/fs/ext4/extents_status.c
+++ b/fs/ext4/extents_status.c
@@ -1816,6 +1816,10 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	struct ext4_es_stats *es_stats = &sbi->s_es_stats;
 	struct ext4_inode_info *ei, *max = NULL;
 	unsigned int inode_cnt = 0;
+	unsigned int all_nr;
+	unsigned long long max_ino = 0;
+	unsigned int max_all_nr = 0;
+	unsigned int max_shk_nr = 0;
 
 	if (v != SEQ_START_TOKEN)
 		return 0;
@@ -1824,10 +1828,13 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 	spin_lock(&sbi->s_es_lock);
 	list_for_each_entry(ei, &sbi->s_es_list, i_es_list) {
 		inode_cnt++;
-		if (max && max->i_es_all_nr < ei->i_es_all_nr)
-			max = ei;
-		else if (!max)
+		all_nr = READ_ONCE(ei->i_es_all_nr);
+		if (!max || max_all_nr < all_nr) {
 			max = ei;
+			max_ino = ei->vfs_inode.i_ino;
+			max_all_nr = all_nr;
+			max_shk_nr = min(READ_ONCE(ei->i_es_shk_nr), all_nr);
+		}
 	}
 	spin_unlock(&sbi->s_es_lock);
 
@@ -1847,7 +1854,7 @@ int ext4_seq_es_shrinker_info_show(struct seq_file *seq, void *v)
 		seq_printf(seq,
 		    "maximum:\n  %llu inode (%u objects, %u reclaimable)\n"
 		    "  %llu us max scan time\n",
-		    max->vfs_inode.i_ino, max->i_es_all_nr, max->i_es_shk_nr,
+		    max_ino, max_all_nr, max_shk_nr,
 		    div_u64(es_stats->es_stats_max_scan_time, 1000));
 
 	return 0;
-- 
2.25.1

