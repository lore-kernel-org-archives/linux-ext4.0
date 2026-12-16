Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429637;
	b=VbsBf14uZ1+tkTTE79LDp2aSZ0HsBMJDjF7clLc1o73ld0A34L9qtkf7p97aZPpLgYGU
	 D7b4NE0MMjXAsmzK+BAFJ2lNzQKcs4eP7jJexx0ucyxIeozrfPaX5e2uVyT1JOMnsrBz0
	 ds5oAmK2O5vhL0SvNTK41P07QJzdQ2LwZ/uWzRWnqxEomso+82JwNLR/AqHwoG8Ez8i65
	 1hHX8JabnOk66SxH0+vNnXAHAAl+H8y5w6u8kaKyh41jt3u8jENZNcTKhx6Ly9gPcrnNo
	 bu5aJ2V3n8nUS2FdYzIBwWgVz2LHL9k6Xn8CY59MEjemnXmrTpn6ep5xHWVxZ5yJCKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429637;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=gsJNfxiKCmV05bZi2jAJ4HlwayB/eqAFR9UEjHwlWMA=;
	b=MIJ0G8AdCm/lXug7c4Y8SrJqdeiGQLRQrwRZ7EFtnr6jJOKngKGoEIx9Rwm/4TmF14fY
	 Ne8Pe/ONvySt1LX6Us4AQFcQCxR5UeJmfCTJUqXQiotdR1hsjoFxaHRANT28Eei4ZoP+k
	 JhLeCjA/G2A28MDacDXXDo00Ir+r6Gv3yoICKK/KQ5TKNjgaNkMUYQDj687IfqtpeOuFM
	 jDSrJzGx6LFP7T21NIZfWkm8w23ah+VTMjtlARrGa4sFicR8oVj+e+NMzQ8t5YZ7JEBu+
	 jMsymbBQwSbVEJVoI2MFhC4kpEYo5S9mEHRWGdAH6tHKz+y+06s5m7lhCstXJgZjGvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QUnU8PHS;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BtYpsn+O;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=HUQdMJEH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=SREJNAZr;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7E8606A331;
	Wed, 16 Dec 2026 14:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A7E8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=QUnU8PHS;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=BtYpsn+O;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=HUQdMJEH;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=SREJNAZr
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id ED69D1FF34;
	Wed, 16 Dec 2026 14:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797429635; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gsJNfxiKCmV05bZi2jAJ4HlwayB/eqAFR9UEjHwlWMA=;
	b=QUnU8PHSK2zWQQMfl4Lh3TV95/DSRqRo3kzapaY5KHVcTHSrF56RrreXgm1h4pfqYsur3D
	owNKxgd5DB/Ov63teH0KbaFwtDDtY5aCtQQ6k0qngpeHWkgeIHUxuRLTHW2b5ymIzxd3Vg
	9/igpzDa0PXe/RKwkzCGKF7SyW0WzTo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797429635;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gsJNfxiKCmV05bZi2jAJ4HlwayB/eqAFR9UEjHwlWMA=;
	b=BtYpsn+OgagD/GDh89dHkLggf9786TaJseWaI/R3DWGLGmK1OtUOSYTcG9oBJHLfBJeTPp
	s/eNHavJ1waTdGCw==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797429634; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gsJNfxiKCmV05bZi2jAJ4HlwayB/eqAFR9UEjHwlWMA=;
	b=HUQdMJEHIssAt68IMZSg0YnKBs9W1gmSapEBGhmu0WaH8Icuvc5WL4RxR/xdP9iIbc0FFf
	TDKZ84qkOvaV028Ipni0WV78GIMlG0cWMJN2a4nyRaJq8K94XOgsQfBYj8Iv+d0DRbBLdi
	B2JPYb9SLX4UcWwLaVzqhcUf8/m56OA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797429634;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gsJNfxiKCmV05bZi2jAJ4HlwayB/eqAFR9UEjHwlWMA=;
	b=SREJNAZr9ZsxnUkkQZy5eWqg1CGJlMRVBlteWCVJaH/wRl63FtGKLCwyR/G5VkTfKj93TU
	TTPKF0DNwheKSCDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id E5BFF1350B;
	Wed, 16 Dec 2026 14:00:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Wvw5N4KZImt+CAAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 14:00:34 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 730D813D97E; Wed, 16 Dec 2026 15:00:34 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Ted Tso <tytso@mit.edu>
Cc: <linux-ext4@vger.kernel.org>,
	Jyun-An Chen <jun930436@gmail.com>,
	Jan Kara <jack@suse.cz>,
	stable@vger.kernel.org
Subject: [PATCH 2/3] ext4: report metadata after the last free extent in GETFSMAP
Date: Wed, 16 Dec 2026 15:00:32 +0100
Message-ID: <20261216140030.266691-5-jack@suse.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2341; i=jack@suse.cz; h=from:subject; bh=sQhxmqK2Sr2YLuhy0nr/W9CZ6z1Gawfr1ILi+G0WEeg=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrIpl/Jp1/L6nKAGbrHgLonAdJai3V6vR9/4CWU YUbw+FA6/SJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCayKZfwAKCRCcnaoHP2RA 2ag7CACBJAFTplqAl34IFapAxva/M+Bt0P46qspgCqixjBjN9RnwGj9lZ+03cl++AHHkrtCiLJk wlODIQxX5MmImmfQHEDdS/Aiou0MM4LbwJ9tOnPuRXOvPpdkLNk5zuZkWru3tLxkH/L84/LcvVy Bb8QnmF+SvBCF28EmjeyKdthqs8Kr1zBsPLG+FB4i7x9RUoHDdEQpwK8kRQo9NkHb3SCm1HiYtu X56PQqbh4wTG0YyyaCU+/+IO9lVLb242u5lguE4qDVXGWOoJKJjj4Vb2NMVghGfxanaojUg+tcK JkIu1iTKA5lhop9joEr9KTqVEfIReGY44w7/7FvuRKFd1Q6I
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -15.80
X-Spamd-Result: default: False [-15.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	REPLY(-4.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,gmail.com,suse.cz];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,imap1.dmz-prg2.suse.org:helo];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_FIVE(0.00)[5];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 

Fixed metadata extents are reported either from
ext4_getfsmap_meta_helper() when they overlap the used blocks at the
beginning of the queried part of a block group, or from
ext4_getfsmap_datadev_helper() when they are located in front of a free
extent. Metadata which is located after the last free extent in the
queried range and does not overlap used blocks at the beginning of a
group is thus never processed and it is reported as blocks with unknown
owner.

For example, on a filesystem with block bitmap in block 8739, inode
bitmap in block 8740, and free blocks in front of them, GETFSMAP for
blocks 0-8740 ends with (in units of blocks):

  [8707,8739)  free space
  [8739,8741)  unknown

instead of:

  [8707,8739)  free space
  [8739,8740)  special 102:3
  [8740,8741)  special 102:4

Fix the problem by reporting the remaining metadata extents that overlap
the queried range once all block groups have been processed.

Fixes: 0c9ec4beecac ("ext4: support GETFSMAP ioctls")
Cc: stable@vger.kernel.org
Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/ext4/fsmap.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/ext4/fsmap.c b/fs/ext4/fsmap.c
index 40bdb7736ad5..749e8380e123 100644
--- a/fs/ext4/fsmap.c
+++ b/fs/ext4/fsmap.c
@@ -535,6 +535,7 @@ static int ext4_getfsmap_datadev(struct super_block *sb,
 	ext4_grpblk_t first_cluster;
 	ext4_grpblk_t last_cluster;
 	struct ext4_fsmap irec;
+	struct ext4_fsmap *p;
 	int error = 0;
 
 	bofs = le32_to_cpu(sbi->s_es->s_first_data_block);
@@ -618,6 +619,22 @@ static int ext4_getfsmap_datadev(struct super_block *sb,
 			goto err;
 	}
 
+	/*
+	 * Report remaining fixed metadata in the range. The callbacks above
+	 * process only metadata in front of a free extent or overlapping used
+	 * blocks at the beginning of a block group.
+	 */
+	list_for_each_entry(p, &info->gfi_meta_list, fmr_list) {
+		if (p->fmr_physical > end_fsb)
+			break;
+		/* Already reported or before the start of the range? */
+		if (ext4_fsmap_next_pblk(p) <= info->gfi_next_fsblk)
+			continue;
+		error = ext4_getfsmap_helper(sb, info, p);
+		if (error)
+			goto err;
+	}
+
 	/*
 	 * The dummy record below will cause ext4_getfsmap_helper() to report
 	 * any allocated blocks at the end of the range.
-- 
2.53.0

