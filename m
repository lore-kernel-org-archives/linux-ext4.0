Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427308;
	b=riEFiQywdzCpHxAZksejynQCvjhuJLk7kn5LQoP9FF0KsVkYrvl5N/uydngyUI4QOpWX
	 6N4pY9yRKA2mNXc09+5MjEViE3SjbG6jiQOdgUNQOuSCxxIQTd9aN65ZdYoBku9S7iEBL
	 08EVn+AILSNzEd7tgC3zO4E8T8j/5E3cq9tj3+am7wvDEkts9FSfS1LdrOyquCOAmlNAF
	 zi1Z6R9BVCnmZNjUEgOzgZh7NsBcC66f3sLkEpNssFgva4wxI96m8Wq6Z0i0ADE+96c+k
	 bYygd3L1d+DUwTo/QdPkm/RJjr8gfw7tg3EhaMYLC/SCaFwImp3j4JiIjN1xXn9DWQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427308;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:Received:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=Upr2rhPJTsvCq+ZMoajpMJJQ0wiAG8Hma53Qa+5Poh0=;
	b=V2LDfXSQM9Q5a369xdXQHT50kYpXFIEtrMglmv5MGf5UHBXtNcOwaiAE71im2QoHFXhJ
	 9CZnSPILFVeyMDvlkJckKjUl1raVLcC0iFz+aZdyLpjgcKtfxiF70QrSzB1KGsxNjuJ2o
	 3WgHpbIymndf9YZoNvYr6tbU56W6m2uO2AkWKETSLtP4pMtCSMlQZfXQODcYbbmNTKHTd
	 lvuYTA5pGIQWqbm4x1nZurWkRPpsNp6o78V+YUkaTcPZYz2K1+bg0dU+7xiu50D5iCtnh
	 Sz5MyEFUnWSoci5a1JMAg17r66T7KHMD5kUvAhYJ+295zVCHPPZqqDBCeDOaf+OeNdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=c4qDvMAv;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=pUnWh+1X;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6D2A606A682
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6D2A606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=c4qDvMAv;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=pUnWh+1X
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id C875B2203F
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798427306; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Upr2rhPJTsvCq+ZMoajpMJJQ0wiAG8Hma53Qa+5Poh0=;
	b=c4qDvMAvI6fajfWbjBdC89pJYYAOKObwsWE1uD1Xz8dO7cFMT8Obg2s54Plrr3aB2u0qJa
	fgPnyZKX5ewbKTdihuDcXkjiWPrPZR6OitzZNLySPG1CF6p6Q91iYAMqvjfe7UeC3bq0r3
	n0fGfy0bPbYwUFMMhu1GOnkP9Yn3I94=
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=pUnWh+1X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1798427305; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=Upr2rhPJTsvCq+ZMoajpMJJQ0wiAG8Hma53Qa+5Poh0=;
	b=pUnWh+1XWPefdzqlegi/6dzuwBmCBhIzagbsR/rmyalujuMIcsCB2rkvcXkgPmK5vS9I8H
	jCvcaDSKBU2qT8Kc4x562sjjao/euABNTGT/rZY44aNGtaFowFIfcZsb2CXKqLPss6OgAB
	P5p+Z/52ldA1KZD96U7TOVqPu5Ed8Ts=
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 91316132EA
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:24 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id EyajNqfSMWtwawAAD6G6ig
	(envelope-from <wqu@suse.com>)
	for <linux-ext4@vger.kernel.org>; Mon, 28 Dec 2026 03:08:24 +0000
From: Qu Wenruo <wqu@suse.com>
To: linux-ext4@vger.kernel.org
Subject: [PATCH 0/2] btrfs-progs: experimental csum_unit feature support
Date: Mon, 28 Dec 2026 13:38:03 +1030
Message-ID: <cover.1798426948.git.wqu@suse.com>
X-Mailer: git-send-email 2.98.0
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
X-Spamd-Result: default: False [-12.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	RCPT_COUNT_ONE(0.00)[1];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	DKIM_TRACE(0.00)[suse.com:+];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_NONE(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	PREVIOUSLY_DELIVERED(0.00)[linux-ext4@vger.kernel.org];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: C875B2203F
X-Spam-Flag: NO

This adds basic csum_unit feature support, under experimental features.

For now only simple mkfs, btrfs check (including --check-data-csum) are
supported, so that one can use `MKFS_OPTIONS="-s 16k --csum-unit 4K"' for
testing.

mkfs.btrfs --rootdir|-r is not yet supported.

Qu Wenruo (2):
  btrfs-progs: introduce csum_unit for data checksum granularity
  btrfs-progs: add experimental csum_unit incompat feature and mkfs
    support

 check/main.c                    | 12 ++++++------
 check/mode-common.c             |  4 ++--
 cmds/rescue-chunk-recover.c     |  4 ++++
 common/fsfeatures.c             |  9 +++++++++
 kernel-shared/accessors.h       |  2 ++
 kernel-shared/ctree.h           |  4 +++-
 kernel-shared/disk-io.c         | 15 +++++++++++++++
 kernel-shared/file-item.c       | 30 +++++++++++++++---------------
 kernel-shared/print-tree.c      | 11 +++++++----
 kernel-shared/tree-checker.c    |  8 ++++----
 kernel-shared/uapi/btrfs.h      |  6 +++++-
 kernel-shared/uapi/btrfs_tree.h |  3 ++-
 mkfs/common.c                   |  2 ++
 mkfs/common.h                   |  1 +
 mkfs/main.c                     | 31 +++++++++++++++++++++++++++++++
 15 files changed, 108 insertions(+), 34 deletions(-)

--
2.98.0

