Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868568;
	b=F7IFLyNcW3ZKWVgkUraQsBNS1w75WWXTkaXo+o8hEoULesgDuq9qLDXGDfRaECPkbFmL
	 rUS/LCi0xF866ET66vSW4p0J+JBZsldBmAOzCpBMgKoAEsLzIP/WUz3PC7wpjCZRkxnzt
	 9eXhWqZetSOL8IZ4b4csf0uy9Qk8XdSzugVPTSJyRgBDYCPIwgAKtFkxRxtgiQKXigecF
	 hQg3SzX8Dd8ac3B7tQx2YsJO+1jrtzgINyhF1/A457lPSv+uwCsKQgtiXAK+PsIynuKTh
	 CFz600fBn/z6mpxO6ck+MaVmltuMc5Dd9b9jt6nIangzIA/SAWZhyBEeWp3ahUtRj+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868568;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=5/50HOAlT/TvDJwTtoorXJC1xxM5JFNO7TZHDGOEggw=;
	b=u86bhNYm3uhhD/MXO4ugSBm+YqDBYWyKh/AQz8bzNT1jibahUQypYXSnMmMuWMDzHlCK
	 DOJfXDfiQTVxuf6kZc02fL/6t9NSs2G9cXdPLhozyUgNihsgKlUg3B8if2BzfYYweIqQL
	 dF3f9ThjGIcLxvqh+MVLHftuJAEXOFNmw9X+EmsnCiRxFO/iMSi7/ed/q2ThjCOg9pZTu
	 Z/WAoKyVx+VgfnPWdv7VMWjfKUCuLOjBezR2HPxZDShsh/mEE7Je59NBrAcHXC/KGslgT
	 QUfweFkV+gboYIE84Rjvv5AsNxiLClpSfvahrkdtjoI7BtLD0dZj3YGjnz9zk/naVPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fXqkjmln;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W9uqDQfd;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fXqkjmln;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W9uqDQfd;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 317E6606A333;
	Mon, 21 Dec 2026 15:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 317E6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fXqkjmln;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W9uqDQfd;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=fXqkjmln;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=W9uqDQfd
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 35C3F1FD9A;
	Mon, 21 Dec 2026 15:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797868565; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=5/50HOAlT/TvDJwTtoorXJC1xxM5JFNO7TZHDGOEggw=;
	b=fXqkjmlnGIfai5CLR7IGOoZfBfa0u8tv0tFIs8gzVIZQ3+D9/wTio0uPMgDB/xQdyVOyX4
	aeTH5B9g3+8k23eLfPQYuNsrtuTGgvU4Hf0Q7HyOfaHJVilmDyTA6tWVW4/+/8AzM14AfR
	svj+TuDbWeWxe0TVl330fL4BnMitB08=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797868565;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=5/50HOAlT/TvDJwTtoorXJC1xxM5JFNO7TZHDGOEggw=;
	b=W9uqDQfdAuubnON/x2uwdkiZFvTDGZWpfI1OpXA5xzTIXxuvRwYjBd/HIqm/LX6NPAORMp
	w4n1eb4MPU/uUyAQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=fXqkjmln;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=W9uqDQfd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797868565; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=5/50HOAlT/TvDJwTtoorXJC1xxM5JFNO7TZHDGOEggw=;
	b=fXqkjmlnGIfai5CLR7IGOoZfBfa0u8tv0tFIs8gzVIZQ3+D9/wTio0uPMgDB/xQdyVOyX4
	aeTH5B9g3+8k23eLfPQYuNsrtuTGgvU4Hf0Q7HyOfaHJVilmDyTA6tWVW4/+/8AzM14AfR
	svj+TuDbWeWxe0TVl330fL4BnMitB08=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797868565;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type;
	bh=5/50HOAlT/TvDJwTtoorXJC1xxM5JFNO7TZHDGOEggw=;
	b=W9uqDQfdAuubnON/x2uwdkiZFvTDGZWpfI1OpXA5xzTIXxuvRwYjBd/HIqm/LX6NPAORMp
	w4n1eb4MPU/uUyAQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 262E61363A;
	Mon, 21 Dec 2026 15:56:05 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id X1gsCBVMKWvzYwAAD6G6ig
	(envelope-from <jack@suse.cz>); Mon, 21 Dec 2026 15:56:05 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id BB043192662; Mon, 21 Dec 2026 16:56:04 +0100 (CET)
Date: Mon, 21 Dec 2026 16:56:04 +0100
From: Jan Kara <jack@suse.cz>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-fsdevel@vger.kernel.org, linux-ext4@vger.kernel.org
Subject: [GIT PULL] udf, ext2 isofs fixes for 7.5-rc1
Message-ID: <coco42p2txooobr56vm6fyqs7jegq3t3tg5pafugvs54ubxccn@c22vqspsy7la>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
X-Spamd-Result: default: False [-13.01 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_RHS_NOT_FQDN(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	ARC_NA(0.00)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	MIME_TRACE(0.00)[0:+];
	MISSING_XM_UA(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.cz:dkim,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:email];
	RCVD_COUNT_THREE(0.00)[3];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_TLS_LAST(0.00)[];
	RCPT_COUNT_THREE(0.00)[3];
	DKIM_TRACE(0.00)[suse.cz:+]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -13.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 35C3F1FD9A
X-Spam-Flag: NO


  Hello Linus,

  could you please pull from

git://git.kernel.org/pub/scm/linux/kernel/git/jack/linux-fs.git fs_for_v7.5-rc1

to get:
  * Assorted fixes when dealing with corrupted filesystem for udf and ext2
  * Minor compressed isofs fixups

Top of the tree is acf32cdf5058. The full shortlog is:

Jan Kara (3):
      udf: fix udf_readdir() to not loop on corrupted entry
      ext2: Fix NULL ptr dereference in ext2_msg_fc()
      udf: Fix validation of unalloc space bitmap

Junyoung Jang (2):
      udf: check device specification EA size before reading impUseLength
      udf: validate logical volume partition map lengths before parsing

Mikhail Dmitrichenko (1):
      isofs: limit empty zisofs blocks to their uncompressed size

Peng Hao (2):
      ext2: Set the superblock UUID
      ext2: Reject a superblock with an invalid s_first_ino

Shawn Shao (1):
      ext2: validate directory entries before rename

Weidong Wang (2):
      udf: Use the parent's generation in connectable file handles
      isofs: Unmap the zisofs output page with the address from kmap

Wesley Atwell (1):
      ext2: report failed synchronous inode writes during truncate

Xiang Mei (1):
      udf: clear s_partitions when freeing the partition maps

Yifan Feng (1):
      udf: parse umask, mode and dmode as octal again

Zizhi Wo (1):
      udf: Fix buffer head leak when LVID is corrupted

xujiahao (1):
      udf: reject extents past EOF when extending a file

The diffstat is

 fs/ext2/dir.c       | 28 +++++++++++++++++++++++++++-
 fs/ext2/inode.c     |  4 ++--
 fs/ext2/namei.c     |  6 ++++++
 fs/ext2/super.c     | 10 +++++++++-
 fs/isofs/compress.c | 30 ++++++++++++++++++++----------
 fs/udf/balloc.c     | 44 ++++++++++++++++++++++++++------------------
 fs/udf/dir.c        |  4 +---
 fs/udf/inode.c      | 17 ++++++++++++-----
 fs/udf/namei.c      |  2 +-
 fs/udf/super.c      | 39 ++++++++++++++++++++++++++++++++++-----
 10 files changed, 138 insertions(+), 46 deletions(-)

							Thanks
								Honza

-- 
Jan Kara <jack@suse.com>
SUSE Labs, CR
