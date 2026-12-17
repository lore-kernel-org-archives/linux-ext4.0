Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509247;
	b=C9XFmhG1OjljdsfsgIBbY8dw/TUIbSY854421hq6txo6LepLxVAZTucHZ6y4MH/Ked6n
	 cY2HnB/y4KqmoLvy1v0CqImZkCfNg4O4540ZjQl8RANRmztbsqrS2l4t7QlyiZSJ4MrGE
	 byctGhnB1MznyFyBbrIb0JaMsMX7V+4SRhAbvqzgz6N28P99CX/yadYuFfXO4/cU+aJJ0
	 DTCf58uevC6+Rhl1WWu1DyMIJi7xxXJvvV5eWR5jrlOXsLifQ3IHyLff3aNVfFWaXejQf
	 inMt/bQ+LVfkD3pCNr71KvKNU7aZ01D/QC8FJDptYrgpG84IZxMtE2w0VdiiSMqzibQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509247;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-Rspamd-Action:X-Spam-Flag:X-Rspamd-Server:
	 X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=lesbzY2R4Smiw4YKP43xCa2hWjFGM+psF37WeLPGkjY=;
	b=OwBmMsebHbvbIhU+Q4aHQU5C6YjrfEoNVDk9oH2QRArmnKf2KAlFkTAPbCv1xMHsg8/H
	 6Q4/IzhayssGROxfDCA67tjmaUb+6tUTG8JYOH3I8uH2lNZDxwOngUAkMm5jXLKsTcuWy
	 mRlRX+e2fQCJusbngg6BNqvyHEQjzbojBcj3K0pXm9qBVRnzoA/RGVwMbduFzjYLCMNyC
	 L7Lk/qEbwP9iLTm6+FW4gY++nXGcsD3ltkFtEMJKaVDcnSLz4kV0sooO6OPGmhYDNMGnh
	 SdFfQkOtWvyJ7Kkzu0gtM4/ukWitdSw83NyrP/y0z0qKS6O/DmnkaIu439rK5AehKag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=eVO3ou7U;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=35tM7O7g;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b="qUn/9SDJ";
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MvNBPtKo;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76A5E606A32D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 12:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76A5E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=eVO3ou7U;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=35tM7O7g;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=qUn/9SDJ;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=MvNBPtKo
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 955F32246A;
	Thu, 17 Dec 2026 12:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797509244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lesbzY2R4Smiw4YKP43xCa2hWjFGM+psF37WeLPGkjY=;
	b=eVO3ou7Ux3nIvEulU1RfUhAwDVTE9Q73HEo/G2iCz3A4lZQyXB0ywnKbBGL/KS/XoRSu0q
	Ejj7fJtItWPr4VdLEm40GhBhnwvKiIW6kyufYtXKC2K+ZkJnmVZBJXpjO9LzxdmOVfV2zK
	fIear7XQxtkqqdaeNsKlOXDT4CiwygU=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797509244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lesbzY2R4Smiw4YKP43xCa2hWjFGM+psF37WeLPGkjY=;
	b=35tM7O7gazgOtDYAuKuPgNsb1kR3u82y3cAeQPUqDgIE8ZMsGhv5Xp40SySNR/+bjL6dok
	IoowUVSDMxco7FBg==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b="qUn/9SDJ";
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=MvNBPtKo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797509243; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lesbzY2R4Smiw4YKP43xCa2hWjFGM+psF37WeLPGkjY=;
	b=qUn/9SDJWVfJVoVYxhSaOaAONRME5znAtc0PcGMSGmS5skBOL3IetpGVCSPNlv7TzLvP/v
	DFTOWAe0IPM3g3Fn8tCjkWv/YkyQDLT5oH0fI3aF2JUT7TZa9F4oxjdEm9FRVh6OUZzhex
	sXDnmIDALwnm98pr20vXMr4SK8Jvjsk=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797509243;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lesbzY2R4Smiw4YKP43xCa2hWjFGM+psF37WeLPGkjY=;
	b=MvNBPtKotyf/MU785QXwIpXdaaGDWqge9UcMaJS7wQRjE10mq/v//ZXOkKhZDSV5nK4k/v
	o4Kx53ZKei0KpdBg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 3A41E13682;
	Thu, 17 Dec 2026 12:07:23 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id RtFfDHvQI2vjCAAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 12:07:23 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 9C11818C849; Thu, 17 Dec 2026 13:07:22 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Ted Tso <tytso@mit.edu>
Cc: <linux-ext4@vger.kernel.org>,
	Jyun-An Chen <jun930436@gmail.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v2 3/3] ext4: stop walking the whole fsmap meta_list for every extent
Date: Thu, 17 Dec 2026 13:07:16 +0100
Message-ID: <20261217120718.361322-6-jack@suse.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2801; i=jack@suse.cz; h=from:subject; bh=YjTOleW539mUAqwn9oyTBhkr5A13mIKbDbJ0mRbEHXo=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrI9B4iHzfmuZeeacUbShJnSOMag1qHfRSEfaL5 lVA6PzOKsKJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCayPQeAAKCRCcnaoHP2RA 2fqSB/99JxmBcP1AiBCX2nLkm+q4IoMTUdT3UaaqNFOkg6rMczhtTC3MY4cOF7Al2nS/lQNAb8X J9ai4H0y2ykdztH7cFILmSJCpySfruUob2cEylVd3m7wcndESZnYIfI6ekSXCdVeA+mdfOn0YpU F9XsqT8OMSBEieoPrPqaBNXlT9Vi35KIr6O1L9g1BpLZydup2kh1EJlxv5JmJKEjoyexqH2BEt1 0v3kKcJorgDVmDwOXlP/IfHgKVIGK30uadv3e+uxyMkLYPAn3JePvp/E/JNgppnCWEs59NCbMda 7zA6SLVU3z0PTSjZ2oOt5by0vAlXuBzXCsdvVWuOwQ9cVDzc
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 955F32246A
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_TLS_LAST(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_THREE(0.00)[3];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	ARC_NA(0.00)[];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,gmail.com,suse.cz];
	DKIM_TRACE(0.00)[suse.cz:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:email,suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_THREE(0.00)[4];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 
X-Spam-Score: -12.01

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
index 4af106d8053b..5385fd05b52f 100644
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

