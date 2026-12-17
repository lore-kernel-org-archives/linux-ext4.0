Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500799;
	b=hpsiBqloQWYi5ec3Re6cRhGnxSPUIoJYSCjaIjnybFGn1ZpdlnYVCZ6sUITnIbZi/f3Z
	 uKRUPlphXDVGd/VxqgTBLrGspAT4Tt20Y09zsHcrSKhkHUIr/M0468rt4I3hkwb8Gko+Z
	 aPUE9xekbE58oqmPch+cF+Lv/Ez1VgjxGAIwwEIDIDPM32DwG+oOFh4VBKFiKTP0HU1Iz
	 6ed3+Qp3Uab7XQPINVFYDsBc3AN9LtW9JJkAI5GUuru8DOh1I28/ZrEDvPA4FQ2D2jAWE
	 fOhk40R+aHOw6mLMcIg01bs+hM3VrdOaw8//SRJKwLMcVir65wgC/a+0cOkZ2hpPxAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2OSKSAmYmOg7IOqe/+ImMJlUyNr2FrJFbV5IFGZEuZQ=;
	b=SNCJsc9wdr2lxA6SRlkqfztl4C+LQYhQvBCd+Ik6/tAhMz1bVhF/DdS0W1lh1yES2i70
	 Wjg9IPG1NmtYHmfq3ISy0ipilbPJaMkHNMgDT6nYvRDKYnRP8V05NP+iUalc+Qisjsdam
	 LWLJuMVDfMdDpFBOPNvDibuorJSA1kNlTZU93J+j8zb8CKlqHtgY5FNinBBAk2ISj/R40
	 Qf3jq7xcMWkzppO873e1vf0u/QIyQbpvHFik27NzMbEtfbCUW8EJVPq+jWpGkXvJkfT8K
	 p/T8d9LYV0LguItKQR5MWs0+8XPPjV1bWlN2mmvty/9EvKAz4HjbDFM9AtslnHh+lMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkSBH+rc;
	arc=none smtp.remote-ip=74.125.227.138
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com [74.125.227.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDCC7606A31D
	for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 09:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDCC7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zkSBH+rc
Received: by mail-pj2-f10.google.com with SMTP id d9443c01a7336-2f53ed6114dso2038645ad.1
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 01:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797500798; x=1798105598; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2OSKSAmYmOg7IOqe/+ImMJlUyNr2FrJFbV5IFGZEuZQ=;
        b=zkSBH+rc7BxF1NHHCVRg4fLnAn7UeT1B2JTjZqr0pEO44y09myPgMiIy8ETsQEdnBc
         hLMVgdGBMSECwamTFbmQtoWSxzYC+S0uATSgN0YaJfWml6UZu4pnyvYv/YuH60UtTFFN
         8BEFJBE3aAU9qxi/jKytnYYqbRd4dV3+hgBC55kJIsNsNhwCc9BnaJ9K0WhwvBE257Hd
         y+oYbbZs04EzeyNrsWAktcEvd+EhL2qF05usBlKhy18LNEiE6iMmUdMBT1q+DcAbSZt6
         2Ez8DXqAoZS5RVC9HbaldbFOXkzCffPNon8n+7WT1mp4leJBsPnRX4eOpfm28XHfcSP8
         et7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797500798; x=1798105598;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2OSKSAmYmOg7IOqe/+ImMJlUyNr2FrJFbV5IFGZEuZQ=;
        b=tR9N7X5VMV2wtKYLsHNyzjyXrAJLtXGL+lu1pcioxkRfxfLWW6JyciJ7ov+ymnQesJ
         754tkTtvy+ulHFgUVR9WbC5s+71+yxf9eA+/ZizdNaghzhkf2x4b3/gzWsR2mXZgvFaX
         eEtqL9TvH8swUl0HyZvUvSioKQWx12iQMs336hIHg6M0TV6K930qhujLa98qf903orgH
         PZCtqsbtOA/YIWDUqYZkH+4vzjodRZPa/EAXzLiH5tQ7Gg10ifRH547843gl837u99nT
         kPJ+2UxTcK0rU+NqZiMrZpRL7n9qS/HNrI7aiocIqXCKHVRAX0zlgsM6BF/XGJAXMbaF
         Qlug==
X-Gm-Message-State: AB4q+uH/dY9koNYNXZiA+TWZSnvxuEYNt0B+rISomXCClb1rcM/aZ4Nl
	zjVLw6BbMxoU9hfYKqlxcBlcJvuZt7BgvfWlGz2n5EcHpHkX4dOw1AXV5hE11TxGGeI80Q==
X-Gm-Gg: AZFdTZfIj8xLM3NF9r+P5CjNyxdbofBKpEKtuY5Mj2+Go+29GDoiiiERZwLVIym/KnB
	YtOgNAgE8LnWB4ArcTgm8kkzNnt5yBvsyT1sPDB7JNVhgYiCURP2BtTMJa5KorK2ubRlnB5351f
	yL4SEOv1PFhojGiR8Qdo0DWrkyAhnH/5kAComAMajSmFiy4l3yC474VjmnQlkg6NqvnG5kVBUus
	4FmrrdZdGRea4fgeq512LEBuceyW6M03bxrWFSzgACb52VWNzikq/lop42aXs6qNQhY4BKgMrNh
	BC+L6apZtT27rcAbAs+wTctMwcmPH1iMKJT1qQ7tFlKUto/hntyrLtK9K522LDp1Hzno1CJpgDg
	5hVuvpMcZOihsiJ9enb899KW64lAdlvTT5cHWI24bNiMH6REmIh0gr5KX4flO+4bFSlVGa+TvUG
	VEznhEfsHO1aFuyAVfOwBuPvQlf9V/cbEyc21sFV4QB5KWMsUbaTtwNqe8AM0dNFFtVW0PKXugg
	/7xFgaK40DixZRuhNmlOgD9PtnXdL3geGF8TO16zTNJe+wbv4UeQL7wYUMV5sjI9KQ7eYEIR3sS
	Co5CwzvUYLBUn/V70W2veNHI9JwlcWHj5aQ5GbgyP0fUsKkB68kZwA7pPwRxDcd+SSCj8Wxk
X-Received: by 2002:a05:6a21:e10f:b0:423:693e:eea4 with SMTP id adf61e73a8af0-429e85a712emr1350594637.43.1797500797771;
        Thu, 17 Dec 2026 01:46:37 -0800 (PST)
Received: from yifei-server.wingtecher.com ([166.111.80.238])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3f16579cfsm1855360a12.21.2026.12.17.01.46.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:46:37 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v2] ext4: reject changing delalloc during remount
Date: Thu, 17 Dec 2026 09:46:31 +0000
Message-Id: <20261217094631.873036-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.25.1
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

ext4_inode_journal_mode() uses the current DELALLOC mount option, while
the address_space operations are set when the inode is loaded, created,
or chattr changes the journal flag.  Enabling delalloc on remount thus
changes the data journalling mode of a cached inode with
EXT4_INODE_JOURNAL_DATA without updating its aops.  A buffered write
then reaches ext4_journalled_write_end() without having journaled the
data buffers, which aborts the journal, and unlinking or truncating the
inode can skip the revoke of previously journaled data blocks.  A
failed remount can also expose the reverse mismatch after options are
rolled back, and an evicted inode reloads in the new mode while old
journal records are still outstanding.

Reject changing DELALLOC on remount in either direction so the mount
option cannot diverge from the installed address_space operations.
Disabling delalloc was already rejected.

Fixes: 3d2b15826282 ("ext4: ignore EXT4_INODE_JOURNAL_DATA flag with delalloc")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
Changes in v2:
 - add Fixes trailer

Tested on 7.4.0-rc7 with KASAN in QEMU.  The reproducer mounts with
"nodelalloc,data=ordered,errors=continue", sets EXT4_JOURNAL_DATA_FL on
a file, and then remounts with "delalloc,data=ordered,errors=continue".

Before: WARNING in __ext4_handle_dirty_metadata(), the journal aborts with
-EUCLEAN, and the filesystem is remounted read-only.
After: the remount is rejected with -EINVAL and no WARNING or journal
abort is seen.

 fs/ext4/super.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/fs/ext4/super.c b/fs/ext4/super.c
index 880f664d6..843e0ee87 100644
--- a/fs/ext4/super.c
+++ b/fs/ext4/super.c
@@ -2910,11 +2910,11 @@ static int ext4_check_opt_consistency(struct fs_context *fc,
 	}
 
 	if (is_remount) {
-		if (test_opt(sb, DELALLOC) &&
-		    (ctx->mask_s_mount_opt & EXT4_MOUNT_DELALLOC) &&
-		    !ctx_test_mount_opt(ctx, EXT4_MOUNT_DELALLOC)) {
+		if ((ctx->mask_s_mount_opt & EXT4_MOUNT_DELALLOC) &&
+		    ctx_test_mount_opt(ctx, EXT4_MOUNT_DELALLOC) !=
+		    test_opt(sb, DELALLOC)) {
 			ext4_msg(sb, KERN_ERR,
-				 "can't disable delalloc during remount");
+				 "can't change delalloc during remount");
 			return -EINVAL;
 		}
 
-- 
2.25.1

