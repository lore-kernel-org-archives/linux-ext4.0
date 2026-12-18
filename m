Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588997;
	b=iLcfXlX4hNYMNOayQGQ98oFDXuDoWAjr3k++8GvidUAqxxXtX3I88OmfiyjH9fmlqXmP
	 5V14zI0vm2Bc/y7hu66xBU1L6faiJ1UFAIWG2ckmFptuckrLAzIPphlGXQElJ+nc/RifN
	 w3Llr3EMP9lyFIPHmTO6CDYHBXJlDLFbDjL/Y7DZmqBsLplHeOQ8fsW9zNyGFM38DR4xU
	 Qs4b0IpY4pRTlWiuC3ptcT9rHzKpk6hNFDVZC5GTMscuJe72fjpQRCQO283R19pPlIIhj
	 6iiRps4HSZDe2dlQpF8Rvt/L5HKCYN6xFEpzUTj8hIX0eEzPvddEtetY+q40hXENJeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588997;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
	b=U/fjUmhb3j2ZNCQwjMMk1cPveCWPeqm8DM2xtLpppDhK+zqggaKmDMgSAaMZlnmQ1pzi
	 ODP+sNrhPt+ZzufRIO5t/6wljp+bAwvQ8hUzKnhDM3o6cWp4t7Ea003oGyRRV0jDuF09K
	 dTlv0cvQ/sRAv8aqt7bNf0pcpqADk72r4dQmt9rjvITUeeEFNIV+nSUqKTLuCf1L++4u9
	 94dMBxqy50muslrADfymd1M1CjUc3AF9VYI6OPvrZeSii/duKCQjdVaCSKIsmIELVzn+0
	 mwhpNPeQZPI85aMacEpZ0GxE4pEis36vSM8p2sqAgayrfdWBgFpShoWODFacbi2yDiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7wWoGRf;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE13E606A331
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:16:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE13E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M7wWoGRf
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f45de3b78eso3719895ad.2
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:16:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797588996; x=1798193796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=M7wWoGRforX3SGLW6KRcFkk9eob2m03cGBMoY5rf776Vgr4GkAaaQwdXE+SKwB8RBJ
         R9AqgxNjG6W4sWmtViRP+W9U36WjLCLQZ5t1OAamEONx+4hJyR0oxwONoVv52Sey4MCl
         ze2QBXOiwt3V+EGZnqa2Cv4mr0g+QXn1pVBWfpmD8/lBqdTPRDd/DsWL84+kmGgfqO3b
         g6NpQ/SFZi4EJcfSY4XK8aTw3lz9/EvBb8YrCtBPX0Izu55jn6GIi+Q/1IJLkJkbKwGK
         4mryXU2tHJ7StRSF02T5e4V5Ma7UsKrQ0LBkT7ZaCBdRBoebHUWGCWR8yajQp5tQxLY6
         oAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588996; x=1798193796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sQVcGLo5FghjqI7ir2ldXGaoZs9Z/s4Z1qpQYx4Ohzk=;
        b=ehD+cr3GKdU9kEuQ8oKes8ujQdxbjBxGdj5WBCujGpHyOcizeqzDxaocPjc76kzCOO
         iVHCI3Sb7lvpeXNLElGTbOCeQO/p4qGjR236XFgCylQ+2uQn0yMBaN2DbrNjoGZy/m5N
         3vnNN0Lxxw6xKTAufCNaVzV/srx4FwWcShrG+KwudXKFhJwnLOeFLLln0WuPniX1TLK9
         FUBFiAWP5w7rWBgd3JxMjWslfYEr5syAS+XMGkO4Dgt3HyD5rmrGJ9YhYk/CVQH1lSWW
         HcZfZ6mcktCSbGfVW08BGY841OCXWvsSdVfmmc8e3Jhd8NqAp0d5e/g+ufY3Cj7enVbe
         cBjg==
X-Forwarded-Encrypted: i=1; AL+hErEhRO7k1E7TLxehSi9KYLECzJprTeveRGR5m2ar6m4bKmIH/Oe7yp9mHOAbFvZCtgdN+yPCZunoppW1@vger.kernel.org
X-Gm-Message-State: AB4q+uHUt00UxJ3fHqnpds582NEbzIIzN+mUJd1sbtMDBIIwGvThAAd5
	eRFLL7asJa63GH9qmCJoMSfOph5MKBNbEahTXtH/COYjy14dSdkSs32h
X-Gm-Gg: AZFdTZeO9wVUZ75VyGXmV5RJwYQ40feRVFihY4Oc4FBfRr1c7WaAh8ETnQRD8OiJXUD
	7iu+QNWu14Tn5DIkWJIj78Vh5OUzlxnyrgux6AZKodvJbqJAg3pBvnzRiQ6JIxmslVpyxfYmEvt
	DcBPsL+7meK4tww/5QXNmzeWY7/pS0ZP1upeex1qGT7QyqWOFVWkMgeYhJcUTkbF6QcccPvaAGp
	neC50lpOCpwKnMsk6Nlah1WTkp1MTlA4g6KdLqkx/rb+k6qQLAgs7IAfpGz1dV/XMtOy3M01yLk
	kHwV6nGr3CHYHL6JR6LbTnMwZr3dboxKr8dD33rooEA1dP2e9aN0hZ8MTWzvuuAAHdixuOK6BDK
	RkpNg72YwvssF+2rHgqnyUvBbzCqRmqTT9DPkfMcL5VHEn2PHe5f4/cXyVJuppGqcPPI2sAycxK
	hKDBCyHegjaFO0Ihn6YhYcxxs3T4RItTtqHi67+Avuffk6cyff+F8nGbPEgy2jwg5VGFnwHEuOu
	9r6Kp66pOg6gXTKmdepk3aMh1ELPRjvRtWJ5jGDXLbGCOGNOa96MwlLNTz+b/TBTWcEf3ZHLf23
	CA+Wc9vVkE8NsDQLF2POt0/C78lxHC3r6pu4mvNt1+qzcnu5aZAKjACZXc4YSgLQwTjCSFDa4TF
	QeN4zJiGN8RCvDq8vO9FRokItgRymDYx0/J08
X-Received: by 2002:a17:90b:590f:b0:3ae:629:ca12 with SMTP id 98e67ed59e1d1-3b96fe7c6e5mr6702401a91.3.1797588996138;
        Fri, 18 Dec 2026 02:16:36 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b96e788d9asm8247342a91.16.2026.12.18.02.16.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:16:35 -0800 (PST)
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
Subject: [PATCH 07/11] hfsplus: report the direct I/O alignment
Date: Fri, 18 Dec 2026 18:11:58 +0800
Message-ID: <20261218101202.241119-8-zwwe1f@gmail.com>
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

hfsplus does direct I/O with __blockdev_direct_IO() to the block device it
is mounted on.  Report the alignment that needs with
generic_fill_statx_dioalign(): the logical block size of the device, for
memory and for file offsets.

Signed-off-by: Chung-Wei Lan <zwwe1f@gmail.com>
---
 fs/hfsplus/inode.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/hfsplus/inode.c b/fs/hfsplus/inode.c
index aed0866499b2..13837b4cb7ef 100644
--- a/fs/hfsplus/inode.c
+++ b/fs/hfsplus/inode.c
@@ -358,6 +358,7 @@ int hfsplus_getattr(const struct mnt_idmap *idmap, const struct path *path,
 				 STATX_ATTR_NODUMP;
 
 	generic_fillattr(&nop_mnt_idmap, request_mask, inode, stat);
+	generic_fill_statx_dioalign(inode, stat, request_mask);
 	return 0;
 }
 
-- 
2.53.0

