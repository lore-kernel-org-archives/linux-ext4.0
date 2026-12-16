Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429637;
	b=Lr1tBhW1hY8ktip8Ysxdrjb5zQHjluy1KhOpDIODS1TQbJDH4LBHgbs41XylzQpgoZwr
	 Okv1YqgkecY+TRFxsoVRZ5CoQDcg0GaaczYxGZlWVOgsjgbva0sr6VWnc/QW8MdxWzQJw
	 E+ViF0QUMDTtmpGVkdxNtbYPmKR4H9MXa72H0ZizKzUiK+MD6q1obyZonPjK7QQ3969zp
	 uabmqL0/D7+rdIB7yE3pD7kjM5lsfnBL0sgrGTx1FOaXr2eMtPBEJrN4rdeALo06HKR8B
	 6p7HSDiTs4c22xImCEgYX+146GXPRrsctAQsyeBzDlTuyiE3e6ydmCe3z3IUUVFChAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429637;
	h=DMARC-Filter:Received:Received:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Rspamd-Pre-Result:X-Spam-Flag:X-Spam-Score:X-Spamd-Result:
	 X-Rspamd-Queue-Id:X-Rspamd-Pre-Result:X-Rspamd-Server:X-Rspamd-Action:
	 X-Spam-Level;
	bh=FsULu4SZxfIOlWQjBGTdghoeL8AmwjImj8TLsyWA2T8=;
	b=uo4K78TBmuS04t/HrHwKUYeDUMbvHQAPHb2QlJkMuQXiiEVM34/j5bYhZqK/cjGzLbV/
	 CI+Po4BWst9uu76rAFAD3o4FlzeJQbvUpGFrYukBzYx50EUI6LlboXZ34McJ3u2FbT6k0
	 cDqXqIua18WHiiAT4ht6nT2ofaDKyREp0RTUHCkH12KogCIx6frJZjJ0hieCNFIP8zS1T
	 lgFbYV/qkFHt54lYP1b8bQ0nH2mG2qxfGi4loTR7Sczl5YT88tfujcQdSqHfyQt6iE72e
	 MyI1KH53e1J6CsdVh7qSp6PIvrPG9AU/udak/EmYbI2uI61acmiRWx1bMW6YJmPZP9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FD78606A33C;
	Wed, 16 Dec 2026 14:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FD78606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 3FDAF21DB0;
	Wed, 16 Dec 2026 14:00:35 +0000 (UTC)
Authentication-Results: smtp-out1.suse.de;
	none
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id CE6AE13505;
	Wed, 16 Dec 2026 14:00:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Gx6YMYKZImt8CAAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 14:00:34 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 6B0CA13D97C; Wed, 16 Dec 2026 15:00:34 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Ted Tso <tytso@mit.edu>
Cc: <linux-ext4@vger.kernel.org>,
	Jyun-An Chen <jun930436@gmail.com>,
	Jan Kara <jack@suse.cz>,
	stable@vger.kernel.org
Subject: [PATCH 1/3] ext4: fix GETFSMAP skipping allocated blocks at end of block group
Date: Wed, 16 Dec 2026 15:00:31 +0100
Message-ID: <20261216140030.266691-4-jack@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261216135637.6455-1-jack@suse.cz>
References: <20261216135637.6455-1-jack@suse.cz>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2415; i=jack@suse.cz; h=from:subject; bh=FLPFvbQJaOMZ66hYJKV+8Ggwu5rQVFt8x3ScEe4RUNI=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrIpl+hxZKb7czi7EcEcknZ+2Qztll9mRSomKSB o0LQ7jFRrKJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCayKZfgAKCRCcnaoHP2RA 2WkRCAC6MUUtHCkmVQcxupL3dVmikRvUPc2hQhkFSMDmIO5gGlUBHOPBme+wHMV9IOwP/D/hmvR D0A9yuXC7XansdRd3ppSCVia95igf8LSxrqeeEqgVD++zvYGNGIZOGZ0nhsJR3VRkAbQTFcOtSJ 1znxnmqiJtBHBNMTygkSqNO4SlAOfpfOxifdWCD6YRDcneOi3onmR44bhdbEJ1o+prsXZtUr+n/ eOrf2R72Znnx6Nly32MJh5yb/ma9YBBfMiF0aXyrON2ogp8XYFFBB57DW24RdA7DIYti1FBo03E H6SfOSW2ZszpmHFbd7YxlPzqUGuxy8fm1NO/RDdGoRHv1EE2
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Spam-Flag: NO
X-Spam-Score: -4.00
X-Spamd-Result: default: False [-4.00 / 50.00];
	REPLY(-4.00)[]
X-Rspamd-Queue-Id: 3FDAF21DB0
X-Rspamd-Pre-Result: action=no action;
	module=replies;
	Message is reply to one we originated
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Level: 

ext4_getfsmap_meta_helper() gets called for the used blocks at the
beginning of the queried part of a block group. When no fixed metadata
extent overlaps them, fsb remains set to fs_start and the function
advances gfi_next_fsblk to it. However the used blocks at the end of the
previous group may not have been reported yet. These get reported only
as a gap in front of the next record we emit so advancing gfi_next_fsblk
makes GETFSMAP silently omit them from the output.

For example, on a 128 MB filesystem with 1k blocks and flex_bg where a
60 MB file fills several block groups, we return (in units of blocks):

  [8451,8963)    inodes
  [16385,24577)  unknown

so blocks 8963-16384 are missing although they contain file data. In
total 31224 out of 131072 blocks are not reported for this filesystem.

ext4_getfsmap_helper() already advances gfi_next_fsblk past each record
it processes so there's no need to update it in
ext4_getfsmap_meta_helper() at all. Just remove the updates. The used
blocks are then properly reported as a gap before the next record or at
the end of the queried range.

Fixes: 4a622e4d477b ("ext4: fix FS_IOC_GETFSMAP handling")
Cc: stable@vger.kernel.org
Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/ext4/fsmap.c | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/fs/ext4/fsmap.c b/fs/ext4/fsmap.c
index f41c2298d196..40bdb7736ad5 100644
--- a/fs/ext4/fsmap.c
+++ b/fs/ext4/fsmap.c
@@ -196,11 +196,10 @@ static int ext4_getfsmap_meta_helper(struct super_block *sb,
 	struct ext4_fsmap *p;
 	struct ext4_fsmap *tmp;
 	struct ext4_sb_info *sbi = EXT4_SB(sb);
-	ext4_fsblk_t fsb, fs_start, fs_end;
+	ext4_fsblk_t fs_start, fs_end;
 	int error;
 
-	fs_start = fsb = (EXT4_C2B(sbi, start) +
-			  ext4_group_first_block_no(sb, agno));
+	fs_start = EXT4_C2B(sbi, start) + ext4_group_first_block_no(sb, agno);
 	fs_end = fs_start + EXT4_C2B(sbi, len);
 
 	/*
@@ -226,16 +225,11 @@ static int ext4_getfsmap_meta_helper(struct super_block *sb,
 			error = ext4_getfsmap_helper(sb, info, p);
 			if (error)
 				return error;
-			fsb = p->fmr_physical + p->fmr_length;
-			if (info->gfi_next_fsblk < fsb)
-				info->gfi_next_fsblk = fsb;
 			list_del(&p->fmr_list);
 			kfree(p);
 			continue;
 		}
 	}
-	if (info->gfi_next_fsblk < fsb)
-		info->gfi_next_fsblk = fsb;
 
 	return 0;
 }
-- 
2.53.0

