Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797509246;
	b=Bgslidcp4f8jb64rkBlomTW2KiG8VwEVuv8XEk3zik5+7Ktygl4zIkuvNWmz+F3gWenF
	 EulmLn2eTZ5axxK9Zd4pq0zEtsFMaS19g2tCw8gWUTj+9gwj4X2H7y9RVvqDENghOH09Z
	 W5XjZhIgbwxgnia8GkXL9H1jV6JcGUdnEBKN2vaFMAXRom9gfiv28XLndG9fOAxq6Y7yX
	 OxIx6ZK/mQ5chI0+2nciA3pALZLQvdguEamxxVtsFOZHD3CWnNPmJNYSgVA5px5PNqfBV
	 vWb5EG8QStNSSP1UGvTNPV/YThKbawjShpJgXbCmIKIY0hNqPxtsc1IPlB52FRhXUTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797509246;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding:X-Spamd-Result:
	 X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:X-Spam-Level:
	 X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=i/4zCtD7prh6YTJcHLeMtmkcDKVoiUf3/+gi4N3ZA7U=;
	b=dvxM3+0do6lDUgcEsaQi1+fS+N06liNh1Gji51+KFJ7xt2MmTRQg024COAZYnXinLRj8
	 mn9Jzgg7Ih4UFgzBOad2OeAdmHrdfY+cJibRnw34aQeQGDBO6Dtx0O9ehEyLFNf7Y957S
	 ZpuToFBgxVt3eFEGkgqFhCprHo+7eqxONeURiVoKHn9/9zTQgRR3MoEK09RADczj0Aria
	 FazD/DzR8MeNTCcirVxqNKZ1r3MtKOp2AvbzhiLgLbAblJvcxiZy3rjJUaquFgC3tCtxx
	 Mi2QEHgd5chG9mdSkypwSspw8XvFAJl3Dvf1PzIOdtUq0qTldBCqWQIFpCjhhFU+fjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=GM0C1pHC;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6Br4tavI;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NIzkgiu6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Nb6782Uc;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16CEB606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 12:07:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16CEB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=GM0C1pHC;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=6Br4tavI;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=NIzkgiu6;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=Nb6782Uc
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 16B931F458;
	Thu, 17 Dec 2026 12:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797509244; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=i/4zCtD7prh6YTJcHLeMtmkcDKVoiUf3/+gi4N3ZA7U=;
	b=GM0C1pHCsY90jX8BbiNimQkbnZLz9AGAXosdMVuq2r+9eI/cNpRpix2FesN5plk0opC9Ot
	zFgUMdXmE43sen8IOvQjbT5/6Qwkf93XIeBrm6TN/IMDtVQPbO58q57YRmMfOhl0jj/Fcb
	YIQAHTPhgd7jBK4xHaivM/uRRpFfwfA=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797509244;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=i/4zCtD7prh6YTJcHLeMtmkcDKVoiUf3/+gi4N3ZA7U=;
	b=6Br4tavI9/3uKTLk7905Lb0qaYO9wQSanau3eIjRSQnI9G/IOR+h7GUFNewUSi3faYbLps
	HVQowxEicTt72yAw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.cz header.s=susede2_rsa header.b=NIzkgiu6;
	dkim=pass header.d=suse.cz header.s=susede2_ed25519 header.b=Nb6782Uc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797509243; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=i/4zCtD7prh6YTJcHLeMtmkcDKVoiUf3/+gi4N3ZA7U=;
	b=NIzkgiu6LO1POdrOGqtS5ufd+qWRl8dAQJFEgbocTRCGnSuC2tktFcfv69roJC7VUiczHN
	CE9/JbF89VFNeSNWbVlmkVdtu7e3+9QckGr8emZxVXFvcA70VAOkKDR9K31UBDVLDbnFgH
	hngPRka7vC23afEsg9o2iWMZaLTFZeg=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797509243;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=i/4zCtD7prh6YTJcHLeMtmkcDKVoiUf3/+gi4N3ZA7U=;
	b=Nb6782Ucz9dGT7eOfpaTBXgUx+LqabNd3vHht7OpoKSC5XSkcqzvBA6n0m/sOO/9pM9H+m
	orLS0PXbd1Hy/LDA==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id F25331348F;
	Thu, 17 Dec 2026 12:07:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id kmbKNnrQI2vbCAAAD6G6ig
	(envelope-from <jack@suse.cz>); Thu, 17 Dec 2026 12:07:22 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 8F14C18C843; Thu, 17 Dec 2026 13:07:22 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Ted Tso <tytso@mit.edu>
Cc: <linux-ext4@vger.kernel.org>,
	Jyun-An Chen <jun930436@gmail.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH v2 0/3] ext4: A few smaller fsmap fixes
Date: Thu, 17 Dec 2026 13:07:13 +0100
Message-ID: <20261217120514.3191-1-jack@suse.cz>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=470; i=jack@suse.cz; h=from:subject:message-id; bh=DMny1Z2yFVp8aV9DgwXOtPgnRG+qTSl6k92ZzeWzoek=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrI9BwFG2VIMuHqoY8ZHfwD2Xo7as9UGbypLQLr Z1ZlmEiT9+JATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCayPQcAAKCRCcnaoHP2RA 2Zq5B/9/QfpvPM9F1YRXYYhfN6DsmPzk5aJGPa4syC5QxPAfs6QEJkQIciOhtSN5B3o0rB1zYxV sTyOhvjQ+Cn4xxNWWHWM32epAlWJGPxkAHYLIN3QDk12Kz13Q22eEVcbTHeIDEH0mkE1Sm1zadj Aoxx9jkb4HsW67EWSpYojMSQwEHaJ2Pb66e2yN9jt/esWESbQlR1pHEkbrFfulZ/ft97nu9vKNs cbpL/B8O4HACbFqiTGC2cuF95Qg4tT/UEaoMrP/v1pme/uCqTuM6dck0q1Lo71o/ORIL4rU4SPc nHZDvs56+eD60NNh1ogfy1KUEp/kI61bzTWPe9W8BRU30FFP
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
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
	MIME_TRACE(0.00)[0:+];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	RCVD_COUNT_THREE(0.00)[3];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	ARC_NA(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,gmail.com,suse.cz];
	DKIM_TRACE(0.00)[suse.cz:+];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.cz:dkim];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	RCPT_COUNT_THREE(0.00)[4];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -12.01
X-Spam-Level: 
X-Rspamd-Queue-Id: 16B931F458
X-Spam-Flag: NO

Hello,

this is a second revision of the patch series that contains a performance
improvement for GETFSMAP from Jyun-An Chen which I've somewhat simplified and
then two further fixes to the code AI found when digging around that code.

Changes since v1:
* Update patch 2 to fix more cases where fixed metadata at the end of group was
  not reported.

								Honza

Previous versions:
Link: http://lore.kernel.org/r/20261216135637.6455-1-jack@suse.cz # v1
