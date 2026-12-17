Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509246;
	b=18NxN/uqcxF4MIg23q0801CvXkc+qxeStK6+TJhVVYyttPU297B4vrOR0Y9Q860yaODM
	 N4aWUJmOEstxFNellDf+eGau/box7yjpxONPzQJyIL1HoVpAuEyLd5MnqoaYGaI/5OQvQ
	 ECEa0tT/FQcv45HnXOS0gHCIpnIgHDcMu2n/f3IY7mfQeEkUYxZmO2PlKn/oLbIg9afZg
	 HaNM6QVhmDos57EwQPB/cEz0M7M/jn+0rBwoy/JzJFux+4NtsDeGweN7CV9i+YIiwqPPJ
	 f6rLqJQYhx5lvsBAF8Zv/x7iyY4kQLibURoqYDa1IBV3xL3UNiPgy25ZGUNfXIoO48w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509246;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=FsULu4SZxfIOlWQjBGTdghoeL8AmwjImj8TLsyWA2T8=;
	b=gL4J8Isv+6tb/PcyiqvdpKzPBoTjmKxIjN092ehla5awrXsoHkkZEkBqaQm+FalAaYGK
	 wp6fgOxXy4f1TZM8eDO/sY0w6FxqbkndR1Tf29kQZ1cAlEOYOt92rP0mu/C+K0Nrts1tO
	 5B4KdB5N5nfqpAkRBzDWlRgUXUS1qd9DTNmxpyyGlzzhWhGJLNnTfws5+mj3jprqRjAvO
	 03fDCBFMukgIUHnstgZn7+x6tgKG3dLfHARV1FkxzA43o1Nq6zItSPLQps2borBR98WLd
	 51A0AnebRPExPGm/EJFX1HxbcTqF68oTmiQSiHkhNVegW1FObaGhZw0auRfDr0EgcUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=xpqSxT+x;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=m4TbnWX+;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cwUaGjlP;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Pa4oV67I;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16D66606A32C;
	Thu, 17 Dec 2026 12:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16D66606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=xpqSxT+x;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=m4TbnWX+;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=cwUaGjlP;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Pa4oV67I
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 2554C1F745;
	Thu, 17 Dec 2026 12:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797509244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FsULu4SZxfIOlWQjBGTdghoeL8AmwjImj8TLsyWA2T8=;
	b=xpqSxT+xhVb1iQoV0KoOCuhhQo/OFiYD1TiYWzVIp6uOF7kGt3LS/bcGV2oY/PX/BDJYnl
	U409nR9yScESnbPtOqCK9Kws2p8uTvz56FuTW4ZzBXY3yyKNI5mCy6IXQ9Gx1fOHgefwFg
	6IFZPffdCaqIy7e0VaasKKjHFNGlMK8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797509244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FsULu4SZxfIOlWQjBGTdghoeL8AmwjImj8TLsyWA2T8=;
	b=m4TbnWX+hiy6iXPGZJD43DmkAq3CrBn0G73WBkSVz9ZdFnxJdTkcSKbGjuu5ba//YSbp7L
	bWWFPODLMUDZ+zDQ==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797509243; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FsULu4SZxfIOlWQjBGTdghoeL8AmwjImj8TLsyWA2T8=;
	b=cwUaGjlPJGAO5qGkuQFSrXFOBhtpuCLyL6T4jQk8CUBybE6HMc7CMvI1J0MsPyI8SPOQgT
	N1F4MIFsT0EA/6jRyTPHZocBLvauyqtFgNX32F1SKdF55ys1FZzMkNCkAAF4H7uDiyewSN
	W0NxRB7Ae2DssWfLWMNG9JdTYp00PSI=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797509243;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=FsULu4SZxfIOlWQjBGTdghoeL8AmwjImj8TLsyWA2T8=;
	b=Pa4oV67IS/80xSiMwGiDRW86umoItBUU0It4d8ICLnOC+o+RAhhyMTeW9mxiveAY+w3vpX
	L5uDWjcXtjDNKJDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 0D7AB13506;
	Thu, 17 Dec 2026 12:07:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Or5UO3rQI2veCAAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 12:07:23 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 923A718C845; Thu, 17 Dec 2026 13:07:22 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Ted Tso <tytso@mit.edu>
Cc: <linux-ext4@vger.kernel.org>,
	Jyun-An Chen <jun930436@gmail.com>,
	Jan Kara <jack@suse.cz>,
	stable@vger.kernel.org
Subject: [PATCH v2 1/3] ext4: fix GETFSMAP skipping allocated blocks at end of block group
Date: Thu, 17 Dec 2026 13:07:14 +0100
Message-ID: <20261217120718.361322-4-jack@suse.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2415; i=jack@suse.cz; h=from:subject; bh=FLPFvbQJaOMZ66hYJKV+8Ggwu5rQVFt8x3ScEe4RUNI=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrI9B2hxZKb7czi7EcEcknZ+2Qztll9mRSomKSB o0LQ7jFRrKJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCayPQdgAKCRCcnaoHP2RA 2Q+LCAC+G+sBJ9nCf5j0h0wO3v1VQYCLQYJSiEVL2avPKU2bhAVmtlQRK0+H88kLs7eQDDx7rFf gL+qCPesAeoWjHJssO5+WBJvic5aAYktQmQlTwPmnJnyxHGW8igIWCWEYL05q474c5DKKtebKOE E2TWrAFGpn05lGBvNOy2U8QMrQ/RLxurXcHgsS5JPkra3sHFt6cezaZaD0bFk6ZPNrUQWcLTKfw X9mIEiK4uGvp2eORRfUSRqyKqcj0JrTW7qV3rzZHOdPrwxLpj6yX9YCSf/+vrSaF5PvYDhaLL9N 1QV6/rz+AABKSddTn2H2y8UXzrHh5iIy/6wCYdIM//qXSlra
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
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,imap1.dmz-prg2.suse.org:helo];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCPT_COUNT_FIVE(0.00)[5];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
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

