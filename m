Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589022;
	b=BvaW1sEi6BPiL0dwxirHeoeFwKJU3+Qpe/8Kk3BcjCJroxshPlWN9WeG2Afg9B8ZZ1bh
	 LETfUGhXKIFWNOGyjg4zmFC4T4ikn4Hclc9AfIAYEIMDGzoWT8n64Qnd4uN170FpBDLXX
	 tqJ03oWZtY3STVVqLjsNJIQtkLOqmpBjNAN5YoTcgUxTpz6r93cuTGCEyABGSwJsGfdr5
	 jF7C97lCXJWp3BWEVOQufWLUowGDGzQHS7NmN77ElyI9zJK/SlcTV+xOj8/rpvJlsiRST
	 cwBECSS91bf67ehncBTApkC4TkF5h02/beOPNxlaowZ9r00ZMlb/5RYICfj4cFFOXIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589022;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
	b=iNbIVLXcWvU5phecnrlAY/VlFkJvsKCUIJPnmT6y31Hu+gQu/c8xnfqcRPMiyjtOm0Wl
	 4NgIbSr8NyrkLIO1j6FmQTUtAP/Qt0d/Ieh9BGyMHnjw/hZmQ4WRgujn6nMaQFEDZyt31
	 10Fg5SqE0R2fnk8YjzFeySrWSqLZMRJLjNZ9EzMlDXTRjAGev7xr4HiP+f2KdmPdf/B4u
	 MDMbnr9HAe+ib33YU8X+mL2RQ4N+iamps7PNyyjz1QbP1/qQ0L40JEO06rEbEv3oB8hoh
	 sIj/NPPnrKhkPEKmw+IWtHpdbLHM2OTmOGntQJTUB11vYcLYPchvVXuBA+lWPRSZ/1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="T/L2EBUW";
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9812606A332
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:17:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9812606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T/L2EBUW
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b5f0fe6f68so367731a91.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:17:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589021; x=1798193821; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=T/L2EBUWEAV1jNArHO1VwvzbWeNkq5ivtm4hwE3Gt2gLtwvPBqQtywXf0+m9z0qlbW
         hQ2crrws+WRu/zpn6uTptIg/saUHxWT6h95lEodDiuDT6hD7QVs2S3QKvx57QteQ/EzR
         GzQ+wpyaxVKpGBrAmFEwOF6GT0A72aURN/IQPXvQwef/+WZYjSVudTQdJtWSqIv4ubDG
         3eweQMu1N6ML5/ktspN5ksZ1paL5Swn/sjcMjNE9TCyZcJcLm+r51gyaVCM5UHXKJPqu
         6m1NGXlk/BcKax+YTF0zR+Wuq/xVH/OPkxxqdIXYbsXsjLwSNVMdR0gz4ga1rnk9Ix+d
         Pjbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589021; x=1798193821;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AHQ/8g4eZroMuguIe5ERSuc/5DFlcaOIxMU5jMTPAYg=;
        b=suddhLjx4bz01zd5A2H2ys6ALxH33Xtkqul0PdQWg2Wk7dkMV0DVFH/0HUpN37VZOO
         MCMkvc53MOBjWZWBsO+HMYRafLOf7/zBW9Fn3NLRBOzmhycoFVJYLDYvLpa1U+Wi+DVo
         MUWwC5NH4uSp/n8rko4iDsig3kQP7dQo/wMLn31rhNtJeFE/nBp882cv2W+lkVoN7DcS
         LEgyHovTqnVtPqPK7ARdXqQKjD5fwpghgWWKmBg40LBfa4XOkLLuApTYx/O70uZK8I9G
         6EjZy1FwugYSgY2ci4VzF06g7RVx8YJi+M8L7EOnrWZ3ARREteFMHM13X0kvrKF1++s9
         Id/A==
X-Forwarded-Encrypted: i=1; AL+hErH3aKwXNOCVv1OIM+UfMjyI2/8s/59XKX7n78yjn/yHYTAl+3OfzfboHuXWNrN5HLr/kSDOUCkYi6uh@vger.kernel.org
X-Gm-Message-State: AB4q+uGri+PccL5GRoGpKoHdGR7hiQsW6r/5rJRFCaSE341uuEPdTFQf
	VAvTTVRS+2BefWJ+5LKKzUJolJJhKQl73XHjOki6/eQNFEQS7/kyFd7/
X-Gm-Gg: AZFdTZeqfcru7ePwQQWemwEWyXj8VEZHxpqO8EtvITo88o75sbY+r7XIadTwvkzbqbj
	N1dNLoclr1jaLuQKqLshwUGPkc/1wra3k/GUveOAGeZYWQBTaT6XYZT2/Oah1LDOs/DwgxwkN6G
	FzuWH+WMGZeQ93fy+XqbLg3bDskLcrEd8pxmRawfavCZX9opBFlU/N9WotSbnhzU/in1zsWR7L/
	TDe4hNqpzskmEaDMjg+F2C/G+4bMUimkArlj1k8lijdfWX7wRen7cIGlP648KbcjmS/3q9+k6Qy
	Mr5SZnmEn7zKE2h2YAUS1cP96h2gY10EtrbkR9X+q8g6YWT0aqvfVDZCdVXEU0kHrGhM5jkYvPr
	vypX+Cm3I3KKXdW89O4DmgqenPrIWeAUjEvspLoiPqvHvJ9IKsytSdH4fOQ2RkYPDXsSLZdv+rV
	7jOdf/HCtqFmohtxJ5QtpelAmS8Uh7ivkBxIbAjTb5y5wkrIJ9y+fRp3/NN51lLtTsfcIis+lzw
	G2XpmXgDBve7Z7sskmEqHAlD2c1Ayx7mCEboXSWocyPSdhjemu/Ltv/TuYMVL1XhddwGTs4/7Ux
	ZBK78iQ7RFUa9ol0YYLAUYrelqjmnaNWVc2FUq3CXVPeJF9LWkmewrGy2/M+Y66cl1umA8kdI3z
	nDGJZ/ImhPNzp8F8JLfOusANV7Gom1JVhX4J6
X-Received: by 2002:a17:90b:4fc3:b0:3b9:6402:1e5e with SMTP id 98e67ed59e1d1-3b96ffb54e5mr7336146a91.4.1797589021116;
        Fri, 18 Dec 2026 02:17:01 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:17:00 -0800 (PST)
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
Subject: [PATCH 11/11] udf: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:02 +0800
Message-ID: <20261218101202.241119-12-zwwe1f@gmail.com>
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

udf does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/udf/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/udf/file.c b/fs/udf/file.c
index 02e9314818dc..a55569997f8d 100644
--- a/fs/udf/file.c
+++ b/fs/udf/file.c
@@ -251,6 +251,18 @@ static int udf_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return 0;
 }
 
+static int udf_getattr(const struct mnt_idmap *idmap, const struct path *path,
+		       struct kstat *stat, u32 request_mask,
+		       unsigned int query_flags)
+{
+	struct inode *inode = d_inode(path->dentry);
+
+	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
+	return 0;
+}
+
 const struct inode_operations udf_file_inode_operations = {
 	.setattr		= udf_setattr,
+	.getattr		= udf_getattr,
 };
-- 
2.53.0

