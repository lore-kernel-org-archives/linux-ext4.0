Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589002;
	b=stCMnkGV8KsM2jKRumzIL4riAsqH7ACuIP1uPshSe9afa8EMRRumXRH1q1KQnMNxn5SC
	 rL2s7+8dVz9a05qyKor7Ipjj7FqJ8pmGr8WPGI04b2sEDbqByHXL0ApsoxttF9JjfdINY
	 Msp7P+NTs6JwyiFwfpZYkrbcRQV5DT9NeiOlJiQS5uOnkrbg+1pR7vnDZaXYUstcgis5y
	 YseQiMO3cmslGjUJ/zJaHIToSbE9X+mBZnSetezY3JUEMfZdoYbkzwBK6mKqtilqxH98W
	 dEQhhAnTB0K45qibMefZTquZM9nVRvOr2V8n6XYOJNFoBsdeTGynJBd1XFoZHwGN9mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589002;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
	b=duql8d24f1WxRw10GhQBngmqlLeupx/9UunAwz7kp6tkjuqOYjizItkt2WIod11RLwPR
	 gnYlLjf50DAbHbqXcx1FDLj8Jaa9aIGielHGBCtTLxzMZQhyE37H2IFD1hQ7l7X17z9iz
	 TgZO6fq8TSgnU/Jldq/a04Gdsa4vzOs36rlc371BEhEijk0HCUDtjbYvPfbWLuZJ/50ZB
	 +WMSi1SkY5ExANOvn4nZdk6C6GJYY5nv+jszn4/i3mMMHQQKvCzdCt3dYDohFdML+pAXo
	 5/DcFm0TZAUaAiuLWPaLuTX4InxgkWBz7+H9zcV9015XM92yFsG+DhfyvwHaaz8GwNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQUHYggo;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 456A6606A32F
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:16:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 456A6606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LQUHYggo
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce3dcc8d9f3so68002a12.3
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797589002; x=1798193802; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
        b=LQUHYggoCuGuqDMczpSm/pAXQnZVkdSFOh9qJTTs5UTrbEdQY+4YkTBFA1qpzokyEI
         UJrRFxa2fyOmAE8O3XkbyPmSZX4PTEEFY2UTggRD+mpXRxfn4hsOs4RX/1nNMX+ErEsK
         Q115iAi7lIh0EvrwtEQxENTfdOVk5z341RX5pQz0YWTvFCy8x5JwP0GbLhejSAqhfH0g
         81TkQTDHhNPrJUWwc3tr2G1nsGliAXMujGeXzWZYbI+PuXqvQiV0nIGffq8YMkBiCKiZ
         AUZMxovCGDm6sCgv4NjtclCSTrDHbBGS2lnTBp2C71QAN0Sfk6uTVoQRbs3Jx2D3ybiR
         nd2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589002; x=1798193802;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ie8UncrtSSkceAWtJjwsMLPeE88qsfGLzuhbyI+vtuo=;
        b=CFdj5ssNOBat5/K43K6l6MA4AXD5h35RhuIhzZOu7rmmo0qJ9kgofVA7KwA+/i/3R+
         9tTsv6a4hpWi4XYWby4jU4x7h3GL+phz8ytJGZuNg3B5etfTCigYEL4gdL7ek9gsGDvv
         nK5rjDwyFGkeuiF2jev48DSWWMmX/znfhP4s10j7bvW5FU6FJoOOLzyzhQXgStGkKreh
         8H8y7hBG8BgvXAMDb/RdmHFrZ9+8kWBlt0s6VCfwrGjMEhqYtoCoNoosCxW9M0nD8wX5
         EnN5h3Q63t6PBhcAnOV09Sz+TjqX5V20TheBz5q7wvn159vKZ0nm/5OmDZ770IVFLHSb
         XeMg==
X-Forwarded-Encrypted: i=1; AL+hErEqd/I3FxRoo0AGMWIzlyVSKqbeE3CD6cfdi2NrfE4/AvxF8yuD08YfgCed03175iFlc86kxxryqMaL@vger.kernel.org
X-Gm-Message-State: AB4q+uH3c51Pc+SZvJHbA5LNUB0A8o+u3YU2fsndPU0zMVGnt/v4GgWK
	2E7ADJmIv3tkYESID8ZbnFyRas49Z0EgSt+OOH7vlNgRoInX/wcr1Yl5
X-Gm-Gg: AZFdTZeFo/3rS4kvWjZgwWBqLQJC7oxlcRseU+y1LjHwjGyxamDFvlzum3taOmJdQRd
	VhXTnPbbXCGsrK5KOtkRIzXfy/8g64YI1HRSMsKWPQmI2dlKQuzj3ZqLKoxFGrkJTvwfeC2P9CX
	rWtqZ9TQFUoXfCcyjt6N2jO80ydMuUSMIWTiyJnPlvT4dlfuvqgJemu/15PvTNfByzW41Z1uzhH
	JjMK7z96oi82irexzS7zNcvemKacV7S5FyYMp4PoDM43V1dwyuZ04TVXdrARwWeb1K5npjYJuZM
	EJnCOteRGONwO9OxFFMbxMdLJ8l6pfKrcKYIliWYyEGYx2Hy2IDwNZJ+yNahEUMisDFXnl5bCoU
	Fh4/mLfDU3uUHo6SuhGl3zKxcYkwSIq5Z1F8YrEP2hikgpRuc2mKIG+3M44glupuYFxGCyZkMWR
	lS7O7SWcw2jLfqhqrPj9QJjAxO/RqJGfbICgVuyzClAv2Wh5BVabnsit/DgNIGZoM6QIhDkS8X0
	2eW/JUgSNy2Q5Izcn3FfnNQL4weDSh4kdjBJLB+h0d2dl6LY3KML6bOhJZBWNYrepqGG2vR1JzO
	RgY1x+7I1lS07v0P8DGC2CwVDncI+z9iBfEoBz/05Ium9qx8HWAaXQB/MELvrSGjPzYyd3P7uMo
	75YJDO9pzOGL7ttKhyN+6tjeJNQwYKjCJNcjc
X-Received: by 2002:a17:90b:1802:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3b97013b327mr6645105a91.6.1797589001586;
        Fri, 18 Dec 2026 02:16:41 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:41 -0800 (PST)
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
Subject: [PATCH 08/11] jfs: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:59 +0800
Message-ID: <20261218101202.241119-9-zwwe1f@gmail.com>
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

jfs does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Add a ->getattr for regular files that reports the
alignment that needs with generic_fill_statx_dioalign(): the logical
block size of the device, for memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/jfs/file.c | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/fs/jfs/file.c b/fs/jfs/file.c
index 2f5bb79c0591..23628e5aee38 100644
--- a/fs/jfs/file.c
+++ b/fs/jfs/file.c
@@ -131,9 +131,21 @@ int jfs_setattr(const struct mnt_idmap *idmap, struct dentry *dentry,
 	return rc;
 }
 
+static int jfs_getattr(const struct mnt_idmap *idmap, const struct path *path,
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
 const struct inode_operations jfs_file_inode_operations = {
 	.listxattr	= jfs_listxattr,
 	.setattr	= jfs_setattr,
+	.getattr	= jfs_getattr,
 	.fileattr_get	= jfs_fileattr_get,
 	.fileattr_set	= jfs_fileattr_set,
 #ifdef CONFIG_JFS_POSIX_ACL
-- 
2.53.0

