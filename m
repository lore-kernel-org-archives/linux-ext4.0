Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066301;
	b=HZJ2L/bYvNMtUUcE04vyONK8vp3vI9S4JWNA8C2Z/swgONytTushbx6yaevz02Z9a+G9
	 k7dCokYUywaVG5qsyy0eUGUFiJI19jKKyFW/5rtc+taL1Hoa3UELb4UTPt4th9kRBvGVY
	 od7XrJpDeNNNByLOGF9Qyol/Y3vET9gu6cCPq8m2YDhDp3qY20cWLE2yHmf1EQJa5QHOB
	 DO4ehVZ1CuqTPHHNh07Sz9cKs0Ua9+SKMzvS6fKKSr7dufNQxQWIB+XTYQBGX+DT7lC4m
	 A2WrUoCXYW3Q31vhXjctmQtyAdw66lFrU862fLuoIEe51jlzZ2UW4wabccxxCOQYapA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066301;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
	b=whU9Dw0BUfkiE0OcIWJ+hUqn1xbFEcghuLZB3wQ+hTkXr2z5mxmw4+ktcDY8LkepNDjd
	 2mRI0yelBIK9fdM+Ernh4myIulipYy+gAd9goo/8Ktk7PDWgKUpdu/PYh5rkTY6FK9Sub
	 MgMcVJ4ito6dzujdFG6BY0ybJJsg/IiG1lmbiZpMxPbPSNLR2r0Cy4mHYRMA7CNcYS8U1
	 63N2QmuQsBDt/MdIqKyRXNfJTa41WUFgoJxHiUvxctPGi/NX41R1tQT0kLSMpicQgU2g/
	 i+YhXj8iytwd8+odjNmtdBVKLTdyQm0hMrodptEd1lXro/ACNt334awFQ020IHKhmSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGncg2Gs;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD370606A69E
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 22:51:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD370606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CGncg2Gs
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-560910df2e6so21463391cf.2
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 14:51:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066300; x=1798671100; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
        b=CGncg2GsJT4wE+JZ87hHxf6TYm8KlwQO2GXs6HIj1hUFuwuDZPIrrCID6r0CgRB3pK
         3+KZBU6Yx2xoaHEr0J90AFUBTNtrXKe2w+swS1m7IcgCpLmgU/G3EIJq6sEGVAFzMvNW
         5A+tIDBGJVTmP6gxzVZb3RDArplj2nqW7IqISgBA5dJ/nC1KiiLi93gXl9JfNs+Jb9Mz
         AekLRhPBYQPY8RRsn03iwq1ZR9soWZJOAuBYOYpU3ePgwoz5k767lOwZjXHV1GLg4WWm
         nvUaQxTfTEF/1NhFbUO8Vk5Z5eyM/PGGy0yfp/DUmvZa7WPqc/sFR2ccTXh343k19T7C
         gGCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066300; x=1798671100;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8MqV1MvLesxmN3/rfUDBWuo9q4DHWGVYLjI34L46saQ=;
        b=rUfgNv9mEYQUoQX6rrkpP9HdFhLXKON2GZt4o1edasJ68WjqPJGP6Bflyt0pHNUuT1
         6hGGvcoTga04cPkD1NH8PA7IjKAnkeCLp4BLghSGSl7B1BTD6aLd1PNZgVIRKoLJiMAd
         tQOiqFqeH4cbrl5DW20NlThkYauQMlnG1K/ADQaNJoF+2c6JnXyrBbyj6ePacDVxLhce
         EqosiZBz1km/5LIRoQNVDp35hlvH0wXTofBHNfJfm09vpzheKf7DNya9iCSR/OQV4bEx
         ZoJhYmkD4iRmZgnYjBpcrkWQnzkpHjSAmYbgliMSUrepjx90EUw7hYhSYq95bvpGmHuk
         KaUQ==
X-Forwarded-Encrypted: i=1; AL+hErEuTSrDAqoUrgW0DvpdAqG7acGLvgom9Mq3L5xZAJJXSL7e1AGz5Yb9Bv9fW8kLuF6I0U3iurCURdJt@vger.kernel.org
X-Gm-Message-State: AB4q+uFD4YMboHdKVYAu/Hrq7sIoFWjLbjrkHoBrA/1DD31+MuamGFa5
	MGEYP14AXE3ZeaJNcjosKXZ2WCn4CwL5/NKxdunXSduDNCsuIESBOVzr
X-Gm-Gg: AZFdTZf1JwWtztVizJ29OxVb2irEbjLoFVb82QNZ8MKtGDNlWuwhqgtwqDhvvfIMzql
	3Gyb/yNGl5l0wenD72Ea7ciH7z/qdjxUrIhURm6RHBlt6qc84IZmuq0t2HptG0Kgx/2EQNCxYrQ
	GrwP1Q0tFvAB7lxujWAz5J3uayV8BEr3Vc5q41ROPWKsnr0ZrivurymeGXNDE4Hd4QOgL2w7g23
	CaA1hbzDzZaN66MxU70LsXyjvGbn5tQ3P8Ll7Be7cbOeZI+vPdOmg8Ch+Jkp+hVufIviX2z18ea
	9rKBnmYfVgezrEqJO/gHB2e8rPuLPfxG7ce379VzY+uDxw2fpMNKAUleGeve1K7bysiu/jueULw
	46WWmFzW2wuzMLpmBeczag1O+6ed6q3nFoFcZmoIINM2sjh+lpndj4RAFU/ulMAD4NK8iHhN/ph
	Fce4RuduKHei6jWXz1dC3SaZ3q6YHbDJ9z7Vb/WVW+5XhX3CtTXU1frwlClP3wqUf3x/c9X+k3z
	s3V4gqmopd9MWogb7kLiQiO3BRwh+NQxV3GYdchY5ZPIf/yNxTk4LtzBP06H2kiKaRuakPrjMqQ
	S5TGUXafP3N3zrepbt2LfWlRI/dqO8jfVSTNSohMnZxCRFttv9Dnyj7p3nFjVEQDzMBFNGUQ7gD
	cdv4MM/E1DnakKobcEiEkCLQuZw==
X-Received: by 2002:ac8:5746:0:b0:55e:296a:d6df with SMTP id d75a77b69052e-5608f4a0964mr121278111cf.71.1798066299856;
        Wed, 23 Dec 2026 14:51:39 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2f5e4sm120413896d6.27.2026.12.23.14.51.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:39 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: jack@suse.cz,
	konishi.ryusuke@gmail.com,
	brauner@kernel.org,
	viro@zeniv.linux.org.uk,
	willy@infradead.org
Cc: linux-nilfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH v2 06/10] ext2: reject directory growth beyond 32-bit size limit
Date: Thu, 24 Dec 2026 01:51:17 +0300
Message-ID: <20261223225121.304-7-ndokutovich@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223225121.304-1-ndokutovich@gmail.com>
References: <20261223225121.304-1-ndokutovich@gmail.com>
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

ext2 directory inodes store i_size in the 32-bit raw_inode->i_size
field; the high 32 bits (i_size_high) are only used for regular files.
Growing a directory to 4 GiB sets the in-memory i_size to 4 GiB, but
writing the inode back stores zero and the directory appears empty after
eviction or remount.

This is already reachable on 64-bit kernels, and on 32-bit kernels with
page-sized blocks.  The fixed directory page arithmetic also lets 32-bit
kernels with sub-page blocks grow a directory up to 4 GiB.  Refuse to
append a new chunk when it would make the directory size exceed U32_MAX
and return -ENOSPC.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Reviewed-by: Jan Kara <jack@suse.cz>
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/ext2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/ext2/dir.c b/fs/ext2/dir.c
index de6d95d8113e..55fc953782e8 100644
--- a/fs/ext2/dir.c
+++ b/fs/ext2/dir.c
@@ -556,6 +556,10 @@ int ext2_add_link (struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > U32_MAX - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

