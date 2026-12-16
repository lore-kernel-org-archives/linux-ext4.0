Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429637;
	b=JoY50BgncsrzTvN3PO58s4lsEvsXLT2ob4dISJwv7FU48c53/KHUdN8xqq03lVUdB5RE
	 K5LBws5QfI0rmEB0zL1Tm78kEyiCpW/SIFUirKm1RbcKOxlHPMUWFrzyMnxkC1GwHZpH9
	 YiVLakZsWF6ac0UgTm+d5TXR1bbnyQ2cSgtS2XfvCpHBomYh/tthhu1bZpdjU6z3HnAUG
	 GwbGP2T2kFJKid2PbsQokE0zUTgvO300K8BOyWwcC+Z3DmAkvMFNU3DqAA1lbI76DLb0A
	 pcmFoh3zHeqZrfLMehEi2gGeNmsKxURhla3HrwUiIR5INwGZIIkxlXDOhRCCJd3hVqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429637;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding:X-Spam-Flag:X-Spam-Score:
	 X-Spamd-Result:X-Spam-Level;
	bh=1BTDixxJkc4HbcKXNcCx+qlHGXoITzYQKZIKAOy0C84=;
	b=k9hVaExxG8naFFUoeuIPZFI6BvxPQGvkBoMNZeuH0o4egmRq7i9qpb3ntBU+EkXreJ7G
	 ++AcXTBCznunwnymI4+OcXWEYT25MYBOjbWEwx+SIjVnSyu59vCmg16wvBNCJ1NS+2D3n
	 7l7Mycfy3as3Sr8milPEVhDA/DdQd0a//pZQ3hptXZyNEgOBNhvOA6qgKVVDInmyYY9es
	 IXDU5KcOB8pMNR1zUul41XAx1ad4tcUGEErKRTn77fjbPg7ot87MDqroxdN0ld+MqPYs5
	 u+UWbfN1Fu7824YwcLMdTXVUWkscOwabcytBL7RoyF799PcBeChkFWUYDi3lK/+DGQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=suse.cz;
	spf=pass smtp.mailfrom=suse.cz;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ngddEUkg;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7XbQnmDg;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ngddEUkg;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7XbQnmDg;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8720C606A32C
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 14:00:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8720C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=suse.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.cz
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ngddEUkg;
	dkim=pass header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7XbQnmDg;
	dkim=pass (1024-bit key) header.d=suse.cz header.i=@suse.cz header.a=rsa-sha256 header.s=susede2_rsa header.b=ngddEUkg;
	dkim=neutral header.d=suse.cz header.i=@suse.cz header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=7XbQnmDg
Received: from imap1.dmz-prg2.suse.org (unknown [10.150.64.97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id C0F731FF30;
	Wed, 16 Dec 2026 14:00:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797429634; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=1BTDixxJkc4HbcKXNcCx+qlHGXoITzYQKZIKAOy0C84=;
	b=ngddEUkgSVqdldfpHUyDWlYF2qehmeXz9ESX86AQPESkUORu6SPLEfo7lwdqRuNWaiXNav
	J3e+6ZfovRK5rozVNDmMNFgLpEDTu3vWVy7YYEXHP4zxy8Zo/vQ0SilIKq0ZpM5j8Non/I
	00SkqwwgQKtwQ5430piYvgC6q9orOls=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797429634;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=1BTDixxJkc4HbcKXNcCx+qlHGXoITzYQKZIKAOy0C84=;
	b=7XbQnmDgRf8VxywX8F1w1H31Bz1GY7BX/FvoM4p8BA3obhwRTUuwX8n8Xb332hLrteUf/S
	g2iabYduQYp8bDAg==
Authentication-Results: smtp-out2.suse.de;
	none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.cz; s=susede2_rsa;
	t=1797429634; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=1BTDixxJkc4HbcKXNcCx+qlHGXoITzYQKZIKAOy0C84=;
	b=ngddEUkgSVqdldfpHUyDWlYF2qehmeXz9ESX86AQPESkUORu6SPLEfo7lwdqRuNWaiXNav
	J3e+6ZfovRK5rozVNDmMNFgLpEDTu3vWVy7YYEXHP4zxy8Zo/vQ0SilIKq0ZpM5j8Non/I
	00SkqwwgQKtwQ5430piYvgC6q9orOls=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.cz;
	s=susede2_ed25519; t=1797429634;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=1BTDixxJkc4HbcKXNcCx+qlHGXoITzYQKZIKAOy0C84=;
	b=7XbQnmDgRf8VxywX8F1w1H31Bz1GY7BX/FvoM4p8BA3obhwRTUuwX8n8Xb332hLrteUf/S
	g2iabYduQYp8bDAg==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id B965013505;
	Wed, 16 Dec 2026 14:00:34 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id R8o9LIKZImtuCAAAD6G6ig
	(envelope-from <jack@suse.cz>); Wed, 16 Dec 2026 14:00:34 +0000
Received: by quack.suse.cz (Postfix, from userid 1000)
	id 6806513D97A; Wed, 16 Dec 2026 15:00:34 +0100 (CET)
From: Jan Kara <jack@suse.cz>
To: Ted Tso <tytso@mit.edu>
Cc: <linux-ext4@vger.kernel.org>,
	Jyun-An Chen <jun930436@gmail.com>,
	Jan Kara <jack@suse.cz>
Subject: [PATCH 0/3] ext4: A few smaller fsmap fixes
Date: Wed, 16 Dec 2026 15:00:30 +0100
Message-ID: <20261216135637.6455-1-jack@suse.cz>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=224; i=jack@suse.cz; h=from:subject:message-id; bh=7fKTKgIXiUnoU81+J2YfleQBDTe3R+lkEkkZRXa2fHQ=; b=owEBbQGS/pANAwAIAZydqgc/ZEDZAcsmYgBrIpl9dKF8Xzp/L66qoY+pqqQEJTr24b/FYoGPA OoJZ4suHQaJATMEAAEIAB0WIQSrWdEr1p4yirVVKBycnaoHP2RA2QUCayKZfQAKCRCcnaoHP2RA 2RQQCACS6OuUfyXDTSbDfAX/rVNxcJ1AqDO4uYd0J3FAbuOVhMQkBpqWkFEYcr+3vZ9uaNKyjeI bcrW94GPxTuWo128Lw971Aexh0CtvOKt/0ko2z4JiLQab0AJVT0pf4Wb/1anhD3CzuinfokjL+U xuitFnGney+Trh0XCcH9hvksqvyPZRL6nuKpmxMsTZuVdgn6QNTk74VQx7iVvaa77mkMOPcAtHa rlDf+IXrWQParFqVJnoT+S8R2obzmfHfegv5ZU+CAph03u3FN6hdw53EmwCyrunhSuptBV8/B0P csI4ZC2KOxxDf1yRaHIkLSXBddkDI/wlekf46TUvHx9Yr+Ht
X-Developer-Key: i=jack@suse.cz; a=openpgp; fpr=93C6099A142276A28BBE35D815BC833443038D8C
Content-Transfer-Encoding: 8bit
X-Spam-Flag: NO
X-Spam-Score: -11.80
X-Spamd-Result: default: False [-11.80 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[99.99%];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	R_MISSING_CHARSET(0.50)[];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	RCVD_COUNT_THREE(0.00)[3];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.cz:s=susede2_rsa,suse.cz:s=susede2_ed25519];
	URIBL_BLOCKED(0.00)[imap1.dmz-prg2.suse.org:helo];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[vger.kernel.org,gmail.com,suse.cz];
	RCPT_COUNT_THREE(0.00)[4];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo];
	RCVD_TLS_LAST(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Spam-Level: 

Hello,

this patch series contains a performance improvement for GETFSMAP from
Jyun-An Chen which I've somewhat simplified and then two further fixes to
the code AI found when digging around that code.

								Honza
