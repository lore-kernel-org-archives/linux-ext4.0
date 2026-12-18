Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588979;
	b=JqIhuzdcTL/ZSKysDQBRLEbU5/AmvOnyw7DfzIDTwtsQQkGXQvVZO2MV5/fVtvtw2rFQ
	 QAomlExxjNl8z/7xRnml0o6AjNVoxVnMHqd8eia0sEG5YDt62VfefMdmhnmA+WfXt4Teg
	 teECCiVU++2aOHzpQ2VPLai7WUXFdHDZzWI/YTvffAkTsvUEgUIgJXpHHG2sj6CTRi6dR
	 VDJvyxtcqaEDJ9ETEhbuN9Lo7jYMLgqW9LMPDYMP5+dkNibvHaDbC/sNqLCiBw2GYPaRl
	 WfMEBBRdA7zQ3R+G5pep7vyI4McmXssDRbxW0q3p+y3hDl+UITHD4K0DtMaA+vbb6jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
	b=qoUci9Mh8yrn2phbFPtNcsqD+lIb0e0TbnW0VKge6Keb7OIuTNjIqrAhccyOYJ1MtwJi
	 G6oLJ+DY2VndY/Gqu+hZxbmhuaLUmGzcIEQJVvuzbgN0Kv2vQY5FvelPmuHTdlkTm/1kk
	 dblYqzVpGhelb1f3hXpKTK19bzTCZ0Mny0+mT6foEKibp7Vyt+326R7XJLvWnaBI58Q6l
	 UTeAIGbIYdGlwlmpbeoFi9MfV9wx2Yz8XAENx/GR4Ra6ym3vlEQ51NIcn5lQTD7enZyFh
	 nSSK0pvjN2irewgVYAKm+pcfHZqntZOCLvWR7yGNDFeqFnUYHIyYmC+O7t1tGlIObtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bI99xfwK;
	arc=none smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 956F2606A331
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:16:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 956F2606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bI99xfwK
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so254035a91.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:16:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588979; x=1798193779; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=bI99xfwKQ2nxibsliKRx5h17qT7vESN9hPc/yTHWlKjw493KrEJOq5cKPBjEhDKLqG
         rgkW0YoHJZ5ETTSBvvvVYwVoB8HMEYqKdFfNee0Bp1Gtdsaz10/YAzDbmv8O6wi2M4qC
         gpj9cdjW0IFfBEMFr4oEixqTiymoERXvb8r9u8+d/FgexivgXi11NQdF5ULx/ZssRfsJ
         ncNox6eC4QoRA+Z2p6OypHQBkZKROCg00B7n/llRjO8IWKsTEKXc6TQZeZKioILIWATg
         V3Fz6HVLLT+G0OAL6vf++1lVXbnw6u+EqlS4CLTqyIoy8dQjeDXvkl7WT8uSysXqE6p3
         hlnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588979; x=1798193779;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=wwdaX6FFCIIPk2KdY3sMal7RvcUxdSM6IqDxfcPu51M=;
        b=QGUR+3+xAbhLGDqsTFr+zK3xuuUX8wB5AVkbo9C49Ci8+DY4OnCQPjAX04EuAfWsix
         KjyXrURWBjGI7F2UG9gFGQ7Jdv3+BVmdphZ6+ldB+ziGqVBgYnBg9+wgba1NbO5EzCs5
         ON+2cJkxMCWIRlBZAK1aLAmzovCZY4HgwYpR5nKuSbw6kFMP5roWOwUfrrvZc61rIQUT
         BxmwKlS7+gNwvWCRx3D7guxYgzhbNO7mCb9YDSjsHeIyMTs2nuz4AFMwjY6td7JX2lKf
         o7T2FqK/3oK2KsTtDyWguD3bcEtu2QMc1zbCErDiiLpAAJ3xtbMAeVDGl79Lso5Mkd+4
         UXdw==
X-Forwarded-Encrypted: i=1; AL+hErHy50kyzMtHxBtCm15SU+vLJbYT/n7BN/PhkyNn9BM8n90Dxf3PnZjdbFCow6hMz8nOsLOh0E99GWqm@vger.kernel.org
X-Gm-Message-State: AB4q+uFRDOv5vqE/aoE03uq5SpbLqiCIJu8X9zjxN7F3CSM7lDtUx1Oi
	4g4YGH+WMSrA8ojMzVn8+PpEbn6wb6oHaHqgKpbhGBTU1UjVuC+V0Qx7
X-Gm-Gg: AZFdTZdlAimDdNZOPnpfy2fTf4Ww12omk2UlU5xdTFpjiGvfoyyUGM8dLR5GA9p3tz0
	xKOWsHJ0ygyVgb3MZWBWuLtEoNkiTVLWwvdr7zN+Ef5eCKmUBdIinNM6WmI/0CypW3PtLBVc4Jc
	2mvU+m/Fh7CpN4aOtU33Q0oDHweNIGfAsHX5MEmJeKM+vUH5uyWVAt+TliGaxbn+w65Cl655hoz
	qULxRU0Pt7MtfpKyXVyrfrVTBSF3UN+rCdrykndNYnu26tRDpdAhEpPeARJEGtxnitG2vU2Xsh0
	9tj4bG2Wel5dNZBnSJl8M92pIi5M4Bc9py7NhTvcdXJdON/mm3PpWZO4lOdiytyvHmXlZHqQPPX
	KTRZxNeuNtfGUwr1Z0pAjooIowsMpdQRTf95Eaz4c7aNCnEV1BwC0xieRirlnmbx/Kt2+HcC54Q
	HmPwyGPRYI6Dgzhil8o2CzKWAky8S8GdGmMFBJq7Co18wkq5ukCMRZocFKoHb01O4OCzU4zNSMH
	aZ2VxasnTnyPQDnoTpmwcSAKkkdfDDo9VU8XkDIVvuAdEzcMoRnoGCGweWPvUDidlE9x5xCq1C6
	3VXRRHLNR4i2hgELT2ad2X1e4UFuYgdEroDltELIcUxtdvJcRnv6IJyOdhXTwPfvYuk6UUMvaGE
	komu6mYNeiAZrtwthbwNygUNtu31wuG3Ji+Oq
X-Received: by 2002:a17:90b:1642:b0:3b5:dd3e:8fc8 with SMTP id 98e67ed59e1d1-3b96f197969mr6556722a91.0.1797588978835;
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:18 -0800 (PST)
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
Subject: [PATCH 05/11] fat: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:56 +0800
Message-ID: <20261218101202.241119-6-zwwe1f@gmail.com>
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

fat does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/fat/file.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/fat/file.c b/fs/fat/file.c
index 70583e791bdc..24d49991f04d 100644
--- a/fs/fat/file.c
+++ b/fs/fat/file.c
@@ -470,6 +470,7 @@ int fat_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	struct msdos_sb_info *sbi = MSDOS_SB(inode->i_sb);
 
 	generic_fillattr(idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	stat->blksize = sbi->cluster_size;
 
 	if (sbi->options.nfs == FAT_NFS_NOSTALE_RO) {
-- 
2.53.0

