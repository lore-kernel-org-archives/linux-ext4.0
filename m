Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589015;
	b=cvYVBPSpA3IFhHqVn8iVkfecKewFPTU/IyjdIh9bz2+N5uadijECe/08S86J/XsvA5E8
	 zpVYtENgkG1ISY1m3jzxGlm8s6SB7FWbH2jS3hkrcqALWOkURJLO3NKovWX4egFzgINE6
	 XXTki3Qa1aNb4PehxhPUPT72J4zgqxz5kioPh188DkiDLoqCH8gFb94H+LYa4Kck+wHKt
	 OKM8fd1MEV2OcoBJ6q7ljMRRN/M+AJI0x3zAf/QaxvrPbftLOGr5T0Ld9YDvmxOTe3X81
	 5Xnmh4VSY0eJ+78Pave4c6eklnJbft5WXZw+TJlO6586db4Z0GVOi9/s1EVFezlVzJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
	b=UlgWYGwzUqUr1bUdI3t6MGdeTzL+2Hcp/uZi7AAsln+f+03jKNpOulnm2b4gSq7Bo9lA
	 L/XQ6ISYaTD/+PKoEKwj5nEp4fOkXYwd73jdW+XfLKcvtgS6B4cMNWJUiSKKodwEA/Pl1
	 Lq4RCXEDaMjdcd6qFykMI2tNG0i8W0nowd+bYR2oZzkByCIuqRFJVZ4CWwqYmSY04fqf6
	 BlfL1AjqluuMeXSiAhkWcbw1uSyQ3uDjwwtp1RCLLLjxgODIpcHdm3JpNBQdg31W6+3Ln
	 w/97IUxpoHeGs7zlYitYpVziPyJxQQYj3K3Lfo423T5/khBvJ8Z3zH3MS6+/WYx22sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzU7auYZ;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89733606A683
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89733606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zzU7auYZ
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f5147ff0f0so2535415ad.0
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589015; x=1798193815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=zzU7auYZDR/3zAenMpaoF42XJRHE99xQOlzJ+vzDzb8nG5GD+mcZ67mb3csJ3EgPs6
         4M+FdhHC53TH8lcGTvYWRqr7PeMn/R+zG0dNzx5xbx+y+6jaASsL7+fMX5PKIouFkBKe
         Qdu18Dgvn61K7aRC4wlBtMwD2J8c1pTv5PM4fL19oUqBj+SHSCM5sTTc9YzCdw1201Z5
         1PT3zgY7ZiiXGCtLsIOwPF+3nV9EQSb0dpO3DYyQjhzDefk3YQPd/WNErZ4xpEwov9zO
         ON6ufdPGW3NOxaxgzsB8LPLKqD2DCqtqZd1Mud2KK7lrq8+PIOCcJjX92WGYqe6FAlXJ
         uvCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589015; x=1798193815;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=esZgHOATCGSMguiXdPR0PXEFGKl3aX9HuyerVsIlp84=;
        b=TAUog0BmwFh3H1B3UndtuNWm2m+LWqjJWLcDi2thZ62J+Bf6ALJb2u3IW+lE/mFmAH
         5+zUX1veynpFvE9kxH6KBcNjRFf+GK5f69A1IetGZ/J7vMzzWQ5YtBV8/gd6PjX9YJl8
         Oe8K+zE8fpnUEM8ILKOhS52ZwlFnipTTGQi4cDJXicqlsOS9KAPnq39Vunr9q45KEOGN
         pcW6KTPm4sXT0wiwon1XpCTUAbkP0wB3MJ3FSJw33+eCYc0tbSXbqUW3dVNKWR1rAoDR
         w4LVGvrXWRfSh8dY9sg5FeM+IcfArrQiDHJImCdk6Yz8NSNzt1j0cRZn+R15+NdDCnKG
         fmBA==
X-Forwarded-Encrypted: i=1; AL+hErE3uYlrlNpr5a/Z2Z4LCnjAYJzEThvAaBI6sE0hHKz7V1KTJPo3vDZtrx91KYF9u+I1vu2jLln7TIva@vger.kernel.org
X-Gm-Message-State: AB4q+uFbZCQ2ayfi8hHdhUT8xZTzQtNeiAX5sRsN870rvEbbaKAUS78v
	0wdcH6dhuZ0A/uSTzhf7GxMNEWqCGtgYi1VU6PtqwblHzEPYqMt8SBBp
X-Gm-Gg: AZFdTZcw0hMZ/ThJtiQu3251rt28ZoxKxJOQnhRJHuREs2EU7Kl6aH4FcmbHz1I/bM7
	gfoMyrb6g1rzppWvQLsh6wo7FjUAKm3J595qaDLLVE2AoJW9PLC5kbLOHgfcdRBPw11gia4VjCZ
	KvljE9RpJ/6pBcUSbo2pO/Eo58v0eWsyupf6mEw97zBHXfH5IeliWXjf3+cJ3DB/DP135KjFfRy
	FEgn1o58Mj131oaJTa99M5EsTtvCU9D6WmkGW+HYKa/QwrnaF+8xlOGjy3Z4D3YCnnKyBZo0Wlw
	FdEyGnuelEt1qJ6uwzy5klmzW9J0IYclQi3phKlLWLskbCyANxwaVS+G5noOqBAnMgB/k2fv/l8
	0ia0qiRMV3EXjiQ/+Ub41n376WpUMTxL9Pt9mS5UPqDsExtL9s4HdPNUr3l/rbrR69fNsaHDtAR
	hPNWpJkhyd+5fBvF1EPGWiOqpLoe1IV3R+myLQ7IONWxLN44VEiEFQLXEntql8vVIq+yvNfMbHc
	/4fbO+Q0HomxR837DcZ4H6ex//WZZUt63jQsbeT4cQjew8H43qZlZIjZ10DezsCUqo0NSjaoot6
	HEl0cFKOGlP8M5f+jCkc2NnCTdEYDP2QkN8nZgQl2fh4h6Iyk8+FzI9f0KkLR/AvZ3M2JDmxStD
	hLDcJ00CwOqIJt/KhdPbqqPL7ip+PbZSLSF3+
X-Received: by 2002:a17:90b:5291:b0:3b4:22d:e072 with SMTP id 98e67ed59e1d1-3b96ffe6a65mr7021625a91.5.1797589014890;
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:54 -0800 (PST)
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
Subject: [PATCH 10/11] ntfs3: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:12:01 +0800
Message-ID: <20261218101202.241119-11-zwwe1f@gmail.com>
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

ntfs3 does direct I/O only when the file offset, the memory and the
lengths are aligned to ntfs_dio_alignment(), and turns other direct I/O
into buffered I/O.  ntfs_dio_alignment() is the larger of the sector
size in the boot sector and the logical block size of the device, or 0
for a resident file without delayed allocation.  Report it in
ntfs_getattr(), for memory at least the DMA alignment of the device,
which iomap_dio_rw() checks as well.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/ntfs3/file.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/fs/ntfs3/file.c b/fs/ntfs3/file.c
index f72e8483a833..5e6200b10baf 100644
--- a/fs/ntfs3/file.c
+++ b/fs/ntfs3/file.c
@@ -297,6 +297,23 @@ int ntfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
 	stat->attributes_mask |= STATX_ATTR_COMPRESSED | STATX_ATTR_ENCRYPTED |
 				 STATX_ATTR_IMMUTABLE | STATX_ATTR_APPEND;
 
+	/*
+	 * Direct I/O that ntfs_should_use_dio() turns down goes through the
+	 * page cache, so report the alignment it checks, 0 if it turns down all.
+	 */
+	if ((request_mask & STATX_DIOALIGN) && S_ISREG(inode->i_mode)) {
+		u32 align = ntfs_dio_alignment(inode);
+
+		stat->result_mask |= STATX_DIOALIGN;
+		if (align) {
+			struct block_device *bdev = inode->i_sb->s_bdev;
+
+			stat->dio_mem_align = max(align,
+						  bdev_dma_alignment(bdev) + 1);
+			stat->dio_offset_align = align;
+		}
+	}
+
 	generic_fillattr(idmap, request_mask, inode, stat);
 
 	return 0;
-- 
2.53.0

