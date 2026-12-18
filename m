Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588958;
	b=C6Occfe6DoiHR1xPo3mxaRea39lKqeEr9ODh7mMD2o7gJpCjRsgKGAq/P/X0s6JnouSk
	 gmYDbSsrSekAdopv1HTdWGlLkAh4t8v2AZ1j21dgFNw0sTNd3a/nb33n4jdYPJk3l2mof
	 6bz9KFhb/LAj6Gh3aUzFjqTpamP31TecuwsYwDOrpVX82sj2FYTDUVOYAIDxkQ4n6p+7H
	 5YlUsBNdytKwS69kr7fJWKoAKAZ7EmREp0A0tkKHA4iAwX+R8HRYCdKLH/2JxoNnwdbrn
	 EKDOVquKpqRgxu7f5NbXffIiYXT4e9sEjZqBcSjL5yhK9b8qTeosUf9pMJ/fLINAxPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
	b=vb7shNKgTD5o/Fl8VDbP8cVp+iQKzAkE1Z3+9uqCJ6J9jyicVqzBHXTYIJOqSDxOHa2B
	 LP0OA8Gn/etBpHDlWlL6tzhIc8EP0FaZUy17O0VV4+XnQpPVK61mT1EIsa5SOBYQF0QJI
	 /OxrrOTSmzxgKJK7cf3MzAz/xNq/bcFvsi24NVERwDd6nLNOkqkDjIdlA1689qc1E7i2V
	 GEXkk6S0g9ejtMaHDrZ5XHn1h5qJ2b+twM5bBpmlGxCwOENSPNQ7YEjU4iAr5yDfkbYCj
	 uWYA3+FunOoP6Giq1rvxMQXALM102tC1+a48TCeHIzSxj+SHpLMSy3qjI729KYBcifQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lS337mQt;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B63606A32F
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:15:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B63606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lS337mQt
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b48847e58bso116816a91.1
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:15:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588958; x=1798193758; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=lS337mQtk76UHrHe5k0dqDABlJrv1ljLXKKH5RDV2H8Gh0B5z68RkmkH+RvFuBlHMa
         j3lljFT+Jr0mGdWfhn4grkLOvDwmpF7E9YG+5Gk3QTfe9++88/eyvDEai3V6ZP1gU/3t
         VXFmVhnRhpFUjK3hLBwD6tJjyOwW7vBUjyi+vkaPxFFFsnITp4EunodOPJnVPCpBZ34g
         v19A9omBeGctxN3Yxpl4JCyUjryF1kUNeirOy+wNp4tGDRnNQg7CmP4EwBU9Z0Z0cNQ9
         qHPWCfneS0hJJbWTGvw+dUkuCEvamGMleCOFdG6IZZiRddaF0t9FfKuX7OUtkiYg+L8I
         M5Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588958; x=1798193758;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=En3bqZd3NFo3cl5k+TuAZvOFg3Yu2lSmK+U0fIbK3A4=;
        b=O7mPpdPzHkHgaKw9n84+LYDUCXIyxz6ThQZN1UOzN7izJ/cjOeZnihsNdZewMKpukn
         1OmJMBg1yEW81eOSDY7xAusZSL67R1oDFHD/F6xNNse2PE53JFEC9gm9Hxc80bZ9BRKj
         H4cBHV6uMZo1JIiunbCW0XNas9sUxEQTOnLhXIeE97buKQhoFw8M/z7CW86ZeqI02RgM
         QklpNgxr9HFdu9/tPMD4NdX7tvBlHm0fFkOfW1CojC/R2KSeeGzo4Yh26u+cwBsTS8ls
         atr09+gb8KaH0c8u+sugpCJdtx22lfbthKzQfVdFQ6YwWD7o2GtxrzZRhZ9CUrQnY7dl
         AwSw==
X-Forwarded-Encrypted: i=1; AL+hErFPb+XkLn45vWh6gKbdjBUKUDW8uR3df/GSCG3TwLFWhUajGXnzR0aZHteoZKV6x/ZGkPTO0fssPq4X@vger.kernel.org
X-Gm-Message-State: AB4q+uEcCwZN0CQwIyeDT/5+6Xr3LhJmT08GDpq7m+3c2VYVIFNuHtL3
	Fg04iWkvwqeNeZJVxwzcopI4h9hDDIYCkrTZfIa8jeEn0QDS+fk4Kejx
X-Gm-Gg: AZFdTZfIlgqY3hfDZOd543Z9g+9WXimOoiVmIn2ag07UfmOdftBmmUOYiyzAbcsqg2G
	6Of2pFrWdcaJFYNKUgDo4mJ29So6g99uawItNDdwtSHmpsMmb6Ci362T6nWp9CZaYL6BudaDLci
	eFEcguTDmy13wQHkoTXgS/atuw4K0NCqGK3NiFEKz0PHFfcBrsAcCE5aQnpcpqKppetgdxWhEpB
	u0Z3VeGoM9YjU1iC2uZFi8jbFpJ5mMb9iu7IKNxXPxLHYrctwau/LSyUrC12G7s+f8B4VdmkvOq
	ucVBk5l8/01lqKW/Gw+Uqkllop8oRhWuzA5Dpw0utyKqOMdhvcyWSxj70PEoKC7suuAsnmrnTez
	8DxO9wQAYTUpuDzWDqxSe32zXV8Eexv1+RnQ8HeByeEwUrHzUrUZpC06cZdzTwhaDftWJuA8PZ6
	v+VK+JPtBiQR7IDVj3FUPjA12gLr7SuPlQHNvVUaxHZjqf4qfVzfYX1C8oHD6HiwI3Ahj+ra91m
	FBsm3IpyQYirP/UDKhjWethQpZeBRL1XuzazJ6HE74inRBjhry8r4FK6HjRbn64A8gK8iWAULlp
	RwsxuWk7WbTZ0rKYop3BaiL6fYQB2QApjBLthFCqy9h3CHzCSRSwaRV0FOdn4/J81KWOUoAq9vD
	J4+4OTYaRFblYg3M+4NSmFxX3f+R2Ppb5T2Wu
X-Received: by 2002:a17:90b:52cf:b0:3b8:adae:e1d2 with SMTP id 98e67ed59e1d1-3b970165039mr6161006a91.4.1797588957662;
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.15.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:15:57 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>
Cc: Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH 02/11] affs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:53 +0800
Message-ID: <20261218101202.241119-3-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261218101202.241119-1-zwwe1f@gmail.com>
References: <20261218101202.241119-1-zwwe1f@gmail.com>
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

Files on FFS do direct I/O with __blockdev_direct_IO() to the block
device the file system is mounted on.  Files on OFS have no ->direct_IO
and can't do direct I/O.  Add a ->getattr for regular files that reports
the alignment for FFS with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/affs/file.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/fs/affs/file.c b/fs/affs/file.c
index 23e088a7ed4f..0774cf7401f9 100644
--- a/fs/affs/file.c
+++ b/fs/affs/file.c
@@ -1012,6 +1012,20 @@ const struct file_operations affs_file_operations = {
 	.setlease	= generic_setlease,
 };
 
+static int affs_getattr(const struct mnt_idmap *idmap, const struct path *path,
+			struct kstat *stat, u32 request_mask,
+			unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	/* OFS has no ->direct_IO, only FFS can do direct I/O */
+	if (!affs_test_opt(AFFS_SB(inode->i_sb)->s_flags, SF_OFS))
+		generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations affs_file_inode_operations = {
 	.setattr	= affs_setattr,
+	.getattr	= affs_getattr,
 };
-- 
2.53.0

