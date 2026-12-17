Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509247;
	b=MDvT9M5Jj8O4tjvLfiE1w02ywv6YQe0sM2JcEFItMcrWYpHcTF18oRqQ15PlSnF1dZrE
	 7EOURwuYuCc7+ciQj715bO07T80zNl8Zau6+428RYalgptyUrM+8EuiivZkVojut78oT+
	 Cwbe3NuD6CK+q8SmdeC2eya+Ttiw0zoUXxG+cdiwfZ4V6qD3QXgbzfiZ4AsMoXwxmzsVG
	 rW5SsXFBWDF3M4Eb1EUbjYWePs+CgOj1l5fYX460kYqLO8DpvRXG0qHEWttv3oRB5p01x
	 N/Qt/e+vry8Aw0gETbNPRTwWGWiD5qZ/Ijm1Hh3Fg4t5Qye3IwXiYrF9qQVngUI5EBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509247;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=HKuX5+XbBaYots/I+WID+Xy121z0LfKHGS6TO+JmFaA=;
	b=5pUFvNpdqaFownue5/I0oanse4pKFR/eJjr8HOwsn51Sa0nE0qKLs+EM5krvEUl2DsgU
	 GuZ/Yb151dxpWT+W2ll0NWi6G13/WVj6sZZMBTI8y0i+m61Pj9X9wS1MKkxjRmAlsMlbu
	 zycVWygxbZ7CcbFJiySi3Uc1Q2tKZSMThzfj90O9fC6rtbuAsVBMXadAn4KWDiQRs5XCE
	 UMmoEXgwdboRh6snDg2uSWW4Kjoi93OXoixxLGDffYVgOcYvu4aVUl2JvhUt69mP/va9k
	 PDJ6YQtyjNN3S9iuyw4d7W25Me/Mn0mUmE1kFZW/haau3c+3qCEaCoEV0PcVkdxqKhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=nRK4k2t9;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ceFuOsLu;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ggy8eHEp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7FCVuUpS;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A3E606A329
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A3E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=nRK4k2t9;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=ceFuOsLu;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ggy8eHEp;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7FCVuUpS
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 6BD2F22465;
	Thu, 17 Dec 2026 12:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797509244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HKuX5+XbBaYots/I+WID+Xy121z0LfKHGS6TO+JmFaA=;
	b=nRK4k2t9nUug0ru0m6JiKpIhb4VKuD5gSDOKyL8c8Fwe07pHY2+IMsec2cLLvFxM2bBb/g
	L+E8Wkk0ihCLig3mb8pkyQR6lPFMFcoQ02/Jkf4PuRiAIt9bs920YVglXs1eAlUuGB7QE+
	NBp3FL2TneYjM9DUmh3lzG4sA0sw4oU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797509244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HKuX5+XbBaYots/I+WID+Xy121z0LfKHGS6TO+JmFaA=;
	b=ceFuOsLuYmf0ZxQHns+jeyZQoda5vJmBjD7kXSXpbkA/Uxa+nKP5C8MbgJZkGgGWtqBTo2
	ilaksTwLaokA/fAQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797509243; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HKuX5+XbBaYots/I+WID+Xy121z0LfKHGS6TO+JmFaA=;
	b=ggy8eHEpCDDunQxxj348qxSPc2qTF+XP5faLSMQJ+beWDOIE3Qi9Q+iiQD+n1oa3+OTBZP
	JSnjUY17OULrKgIzgGETN/8gHW4xcoPtVF9q6vKtlzlsaM1ZkKiQLi2ZlpDcoCqcZQUpOP
	zzp/ueJQsrgnwrDReADMEerg7GBY5q0=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797509243;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HKuX5+XbBaYots/I+WID+Xy121z0LfKHGS6TO+JmFaA=;
	b=7FCVuUpSupi9EKCCXy44SG8NC3JsRC1Li1ob4qqfsrHiEogPX6ucGqengYTQJmWfZxuqnW
	cQqG0FccU+BIiBDg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 1C8F51350B;
	Thu, 17 Dec 2026 12:07:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id DJ0sBXvQI2vgCAAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 12:07:23 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 95F7B18C847; Thu, 17 Dec 2026 13:07:22 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Ted Tso <tytso@mit.edu>
Cc: <linux-ext4@vger.kernel.org>,
	Jyun-An Chen <jun930436@gmail.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v2 2/3] ext4: report metadata after the last free extent in GETFSMAP
Date: Thu, 17 Dec 2026 13:07:15 +0100
Message-ID: <20261217120718.361322-5-jack@suse.cz>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261217120514.3191-1-jack@suse.cz>
References: <20261217120514.3191-1-jack@suse.cz>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3468; i=jack@suse.cz; h=from:subject; bh=ot6R6OfSIdy4x6ovdIn2Iw3Tl4WJjpryneBP1uzutzY=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrI9B3WDJNlKDVw62s2k7oZ6Z1h8Mp6VaMwvnve Bm0OW9W6LKJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCayPQdwAKCRCcnaoHP2RA 2SOtCACdYFT5JXiZapy6dl+5tjo6WaM0xjvthtlcITqepWIfXZZBmYEyQwT/gSz7FsfiwcWr/HL rjLLz84a4K5S3Mgn21T51lMd0hMN2xjo+5nuHbu3WpHn/xwdG/WM1uylj3DQaS06kHBWpkwAtr+ Dp5P/wKdqt8XoLPIu8nzucuHi9bMmjYJG5HWGQgoI9nDG9LuZYs4z8c9H0ocRIhDAVO4t9dCYib WRpFwuAfnRd2SMIBv00i0T/i+2tQ2KL0oWpkhW6MvfUiDRw1+qqh781I6iH0t5CWDiGRzAokHyn PasfD72UMlsrfbzKmAD7vl/k77tHJNm1L1rp3RI4Nvwt3K0x
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_TLS_LAST(0.00)[];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,gmail.com,suse.cz];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCPT_COUNT_THREE(0.00)[4];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 

Fixed metadata extents are reported either from
ext4_getfsmap_meta_helper() when they overlap the used blocks at the
beginning of the queried part of a block group, or from
ext4_getfsmap_datadev_helper() when they are located in front of a free
extent. Metadata which is located after the last free extent in a block
group and does not overlap used blocks at the beginning of the group is
thus not processed together with its group. It can still get picked up
when processing a free extent in some later group. However if there is
no such extent in the queried range or if a later group begins with used
blocks containing metadata (such as a backup superblock), the metadata
gets reported as blocks with unknown owner.

For example, on a filesystem with block bitmap in block 8739, inode
bitmap in block 8740, and free blocks in front of them, GETFSMAP for
blocks 0-8740 ends with (in units of blocks):

  [8707,8739)  free space
  [8739,8741)  unknown

instead of:

  [8707,8739)  free space
  [8739,8740)  special 102:3
  [8740,8741)  special 102:4

Fix the problem by reporting the remaining metadata extents that start in
the queried part of a block group once the group has been processed. Note
that we may still hold a free extent that started in some previous group
in gfi_lastfree at that point so we have to emit it first to keep the
records ordered.

Fixes: 0c9ec4beecac ("ext4: support GETFSMAP ioctls")
Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/ext4/fsmap.c | 32 ++++++++++++++++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/fs/ext4/fsmap.c b/fs/ext4/fsmap.c
index 40bdb7736ad5..4af106d8053b 100644
--- a/fs/ext4/fsmap.c
+++ b/fs/ext4/fsmap.c
@@ -528,6 +528,7 @@ static int ext4_getfsmap_datadev(struct super_block *sb,
 	struct ext4_sb_info *sbi = EXT4_SB(sb);
 	ext4_fsblk_t start_fsb;
 	ext4_fsblk_t end_fsb;
+	ext4_fsblk_t group_end;
 	ext4_fsblk_t bofs;
 	ext4_fsblk_t eofs;
 	ext4_group_t start_ag;
@@ -535,6 +536,7 @@ static int ext4_getfsmap_datadev(struct super_block *sb,
 	ext4_grpblk_t first_cluster;
 	ext4_grpblk_t last_cluster;
 	struct ext4_fsmap irec;
+	struct ext4_fsmap *p;
 	int error = 0;
 
 	bofs = le32_to_cpu(sbi->s_es->s_first_data_block);
@@ -603,6 +605,36 @@ static int ext4_getfsmap_datadev(struct super_block *sb,
 		if (error)
 			goto err;
 
+		/*
+		 * Report remaining fixed metadata for the group. The callbacks
+		 * above process only metadata in front of a free extent or
+		 * overlapping used blocks at the beginning of a block group.
+		 */
+		group_end = min(end_fsb,
+			ext4_group_first_block_no(sb, info->gfi_agno + 1) - 1);
+		list_for_each_entry(p, &info->gfi_meta_list, fmr_list) {
+			if (p->fmr_physical > group_end)
+				break;
+			/* Already reported or before the start of the range? */
+			if (ext4_fsmap_next_pblk(p) <= info->gfi_next_fsblk)
+				continue;
+			/*
+			 * We can still hold a free extent that started in some
+			 * previous group. Emit it first to keep records
+			 * ordered.
+			 */
+			if (info->gfi_lastfree.fmr_owner) {
+				error = ext4_getfsmap_helper(sb, info,
+							&info->gfi_lastfree);
+				if (error)
+					goto err;
+				info->gfi_lastfree.fmr_owner = 0;
+			}
+			error = ext4_getfsmap_helper(sb, info, p);
+			if (error)
+				goto err;
+		}
+
 		/*
 		 * Set the bg low key to the start of the bg prior to
 		 * moving on to the next bg.
-- 
2.53.0

