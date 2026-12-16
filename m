Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429638;
	b=xHWpR8aQJU5wlWg29S3jHqCzC8KiIIBZHYI9vBMrdzPch+MPXyQQnakuC9HAkxYSsyBP
	 9xiXSISp2irnrnVyOEjuRn8kbBAyg3KYcJ2L3ns8U0Fn+xzJIIE2sAOOmfBdgZz6WW5SY
	 JjIaiCARHrlHy7xsyzOKWmhb0sDu4O9t+6K325X2iWwEr22Ps15mRJ4NpJujxtL2Ld6nu
	 XBOSu7+KYYePy5CcgDlMV55oiHDSKCmoVvvsiGZTud5CZPP9KAvCzkzS5OxPXJLQJndOw
	 m1h+JNn7/qYz216vcPdHUF+0fUR6ve9RcyqMKFUEAqpkVWI/ZBhYulfkdRtNcOOZ2UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429638;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Spam-Flag:X-Spam-Score:X-Spamd-Result:X-Spam-Level;
	bh=UCPdgOcgZLcEazbmuvSK/CuGUK2q+50TP2gFFry/NwM=;
	b=LAEsdOp6jclji2jZVz8+i2nCDtqzEKiZvnp8xG/YsvMJLe+fdIdI/cjhkextJxH57neH
	 hxCZF935dv3u1FCVwDEfoJmG6IudXcKbxT8C+yDcH1Km6N2hzc8Oz2tKDtytbWSzAbIgR
	 KTl4HhG/821VLM88t5+G6rFPKbZwqhkFnPHfybadn9N+xi9vjr+NZWY5AGpAQnBooBuKR
	 BAZ77PU1wsHOdzdDndvxBX+7+Jo0cTfgaQ18ux7pgE3/KxzhMn/j5LlH0d2dYEvW+38hs
	 k1+nR047toKjI/3Bw3TkTdQMmisSpo7MtPcHLfn+c5dVyZFGfkAmsciykNWMXhuamIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wYHUnER8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aJjbBty2;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wYHUnER8;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aJjbBty2;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FDB4606A33D
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 14:00:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FDB4606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wYHUnER8;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aJjbBty2;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=wYHUnER8;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=aJjbBty2
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 8D98021EF4;
	Wed, 16 Dec 2026 14:00:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797429635; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UCPdgOcgZLcEazbmuvSK/CuGUK2q+50TP2gFFry/NwM=;
	b=wYHUnER8tXOHCdCK1L5165AlnmRSyXQeTXjw+mkIbjIbSCOqDS8UMpLAc2vWbd4RKpSs0V
	zsmZldKWyCHp0mB/h194E7/a+phmpiecDAF8HWZH3ZUY0F0VI3At2zwueZ8uHNXCSeKyzF
	8uatUhOc2xDPtFoxVbIyMLDVtWjTv0s=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797429635;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UCPdgOcgZLcEazbmuvSK/CuGUK2q+50TP2gFFry/NwM=;
	b=aJjbBty2iERUSOBWDUzdsrZaBU7vulv+MI8QMK2FznFjjTMdtKe14VTo+T9yUsEjz4uO2f
	bR4E9PEKV3wS+7CQ==
Authentication-Results: smtp-out1.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797429635; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UCPdgOcgZLcEazbmuvSK/CuGUK2q+50TP2gFFry/NwM=;
	b=wYHUnER8tXOHCdCK1L5165AlnmRSyXQeTXjw+mkIbjIbSCOqDS8UMpLAc2vWbd4RKpSs0V
	zsmZldKWyCHp0mB/h194E7/a+phmpiecDAF8HWZH3ZUY0F0VI3At2zwueZ8uHNXCSeKyzF
	8uatUhOc2xDPtFoxVbIyMLDVtWjTv0s=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797429635;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=UCPdgOcgZLcEazbmuvSK/CuGUK2q+50TP2gFFry/NwM=;
	b=aJjbBty2iERUSOBWDUzdsrZaBU7vulv+MI8QMK2FznFjjTMdtKe14VTo+T9yUsEjz4uO2f
	bR4E9PEKV3wS+7CQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 00D4113512;
	Wed, 16 Dec 2026 14:00:35 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id CMLMOoKZImuACAAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 14:00:35 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 769C613D980; Wed, 16 Dec 2026 15:00:34 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Ted Tso <tytso@mit.edu>
Cc: <linux-ext4@vger.kernel.org>,
	Jyun-An Chen <jun930436@gmail.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH 3/3] ext4: stop walking the whole fsmap meta_list for every extent
Date: Wed, 16 Dec 2026 15:00:33 +0100
Message-ID: <20261216140030.266691-6-jack@suse.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2801; i=jack@suse.cz; h=from:subject; bh=Skupg6aSeqNBUqehmk/gyrsjsnvDNkkFzLv21FWjhFw=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrIpmAB6Eat1TCBUPuIvnYoP8ojsmdx+TePENTY 7z8yQB1LbSJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCayKZgAAKCRCcnaoHP2RA 2Wt+CAC6u5cEIIDwYDOcjCnajsggwzqQ0HHefp28sC7j7qt8xr4mO+AtdPxVQ9a/J+t+16s2CBZ K17uMxVAO0zfGCa5f2/YdMwQfc979SRi7VUr8wsOrQL9qeWtWgJeKN9QcF1yQyKi0ckBWqnvihW QE7v4e188VeL1KnQCshhpVIBqKzIx4GSqlMbOz95uJO9q2EGsxdchABCT+Xsa+B8139ueLZRiHc lfCnxls+BETWgYQ1bgj8GA5/yhETyNgfMYHneZNbMMVFVNa3tqC7+fDA9E6zESuX9uLR4dz4tgf PxbM7I0Dtxd9o3Of0mzigAxmkgw/JjCkP6Ul3/No/ou4yal2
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
	URIBL_BLOCKED(0.00)[suse.cz:email,imap1.dmz-prg2.suse.org:helo];
	ARC_NA(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,gmail.com,suse.cz];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCVD_TLS_LAST(0.00)[];
	FROM_HAS_DN(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,suse.cz:email];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FROM_EQ_ENVFROM(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RCPT_COUNT_THREE(0.00)[4];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 

From: Jyun-An Chen <jun930436@gmail.com>

ext4_getfsmap_datadev_helper() is called once per free extent and
ext4_getfsmap_meta_helper() once per block group that starts with used
blocks.  Both walk the entire remaining gfi_meta_list on every call,
although the list is sorted by fmr_physical (list_sort() in
ext4_getfsmap_find_fixed_metadata(), and entries are only ever removed
afterwards).  A GETFSMAP query therefore costs
O(free extents * fixed metadata extents).

For example, a 4 TiB filesystem (default mkfs, flex_bg=16) has 6210
merged fixed metadata extents; with 200k free-space fragments near the
start of the device, a single GETFSMAP call returns 408k records.
GETFSMAP needs no privileges.

Stop each walk at the first extent that starts beyond the current range
(at or after fsb for the free-extent case, after fs_end for the metadata
case).  Because the list is sorted, no later extent can be reported by
this call.  Stale extents further in the list are freed by later calls
or by the final cleanup, so the output is unchanged.

Time for one GETFSMAP call returning all records, measured in QEMU
(TCG, arm64) with and without this patch:

  image                                   before     after
  4 TiB, 200k free fragments near start   92.7 s     3.6 s
  1 TiB, 200k free fragments near start    3.6 s     0.94 s
  4 TiB, mostly allocated (meta_helper)   17.2 s    13.0 s

[JK: Simplified the logic]

Signed-off-by: Jyun-An Chen <jun930436@gmail.com>
Signed-off-by: Jan Kara <jack@suse.cz>
---
 fs/ext4/fsmap.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/fs/ext4/fsmap.c b/fs/ext4/fsmap.c
index 749e8380e123..55b454a2d709 100644
--- a/fs/ext4/fsmap.c
+++ b/fs/ext4/fsmap.c
@@ -212,8 +212,9 @@ static int ext4_getfsmap_meta_helper(struct super_block *sb,
 			kfree(p);
 			continue;
 		}
-		if (p->fmr_physical <= fs_end &&
-		    p->fmr_physical + p->fmr_length > fs_start) {
+		if (p->fmr_physical > fs_end)
+			break;
+		if (p->fmr_physical + p->fmr_length > fs_start) {
 			/* Emit the retained free extent record if present */
 			if (info->gfi_lastfree.fmr_owner) {
 				error = ext4_getfsmap_helper(sb, info,
@@ -275,14 +276,17 @@ static int ext4_getfsmap_datadev_helper(struct super_block *sb,
 		if (p->fmr_physical + p->fmr_length <= info->gfi_next_fsblk) {
 			list_del(&p->fmr_list);
 			kfree(p);
-		} else if (p->fmr_physical < fsb) {
-			error = ext4_getfsmap_helper(sb, info, p);
-			if (error)
-				return error;
-
-			list_del(&p->fmr_list);
-			kfree(p);
+			continue;
 		}
+		if (p->fmr_physical >= fsb)
+			break;
+
+		error = ext4_getfsmap_helper(sb, info, p);
+		if (error)
+			return error;
+
+		list_del(&p->fmr_list);
+		kfree(p);
 	}
 
 	irec.fmr_device = 0;
-- 
2.53.0

