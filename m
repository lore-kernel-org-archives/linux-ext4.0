Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023923;
	b=u02RmY2bmn5lt3uHpX8HB7k/C96OdNniKO99vlCZmR+xj6nEG6WQeKmVqmZI2xYY6WgW
	 7ARa9EJRPHYy7SeiwqwAjZia6h1sYMG6GWvd+51OKmv8DP9OkkGO9zSdjd0as5tJtdmel
	 iryZslgrcWydS/3UToKGWsJLUR6+SA0V5T3nlFEaiyeQVBWhQ+L0XD4bxcgQJ+l0klYQH
	 DCH+UyIb81+YLT7BfNMcr0UKErVbvzcnElRB86Nxx8VTSednPZ7NKRr3hTAi3Hi4Hb6qi
	 ArTDrhWSL5yHV0dchzWw8C+rZgsC8F1DASHc1pd4/FyOlQEPggltN13JytkrLU1jDEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023923;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BEyUT/qQ84EmpaQCbDl4Z7y4fcYVwhI2eVU4Zwwa7I0=;
	b=E3D4GByvQ4g6uidJXiQsRloJtbxzwuqaeRHk1P3IZTWEPRnB90N6WlYW/kUpfXMWzn5N
	 lLuDNW/YviBmCZimIzqCni6W+Fx5Wvy/vDLoPNI/1myJKvHTUo76ib6tHGDurBLW5XaNF
	 QabQEQf1osYr1nt5bFKXib2O4DZ1nFXVal5TYGjKTBo6wKUeX7HQw+hO3Uv0Pw1+rZNuy
	 UoBtIytPifiGa3I4FZ5JvckX8LYEmYe74lW0k/924/4dGPL9BGAyk5qyvDsm3+16qT7Ft
	 r8Vi7WIk6hDu60GHrMMMqZ4EC7Hqv9p9DQAWKiSvjfuDJu79IRPML+tQk0vM0WCv+aA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b="R/odL21R";
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D35606A31C
	for <linux-ext4@vger.kernel.org>; Mon, 30 Nov 2026 07:32:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D35606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=R/odL21R
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so2125013a91.1
        for <linux-ext4@vger.kernel.org>; Sun, 29 Nov 2026 23:32:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796023922; x=1796628722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BEyUT/qQ84EmpaQCbDl4Z7y4fcYVwhI2eVU4Zwwa7I0=;
        b=R/odL21R/JZ/11jdxiitPpoKat1sK0eFWJ5B4eC+c1zNKOEIo9oov4mfpQk/uKR9KE
         gX46TZAK1hmynsVrKSBpyTDZiIO60DkPLc1bhOfLKqPvw4GgpE2SyXphwDP26+0v2E4u
         +ehzknNCzilgRHwP9LQBRMIoMVKDZp/xB5Se9DQMKZJVd84HWKVuACTnAetTv/Q+YN7t
         9L5Fcg0oe5ZrxCZDYgv/L9vZpLePUXYpFDKALUNBfzQDbs8FToebjYdjpg0LbHieRVLQ
         0KJEUdmNH729YrYpx+jWWxN+7VJqUmdvqEGVvRbHhMVY22Q029Q4EPu4TBYHtSuSwn03
         RlTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023922; x=1796628722;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BEyUT/qQ84EmpaQCbDl4Z7y4fcYVwhI2eVU4Zwwa7I0=;
        b=h2zmISlkFxxdIAWhprbmmo/B9IWFU8JywRMWRQg699Sv6JWCsnFq4dRwbtJxAqObf8
         qOBL32nDcO9F8NVD3Ct2VcQmZ+vJ0IoxXf5q0Bn3UDedbqxZpFWMI/ZhSCDW3sAM1y6q
         THtTZ0HlkSqfKLy3s5tEkoUGX+MVipoCEAGxXHla8T1DD1FuToYGiCF3TUs8c00Wtiih
         ecjFzsEmU1WX4gVT4OFBRXuLzT7UIeDQA6884ULveuPs1JfFnMy08WpF4VC/GJ/maG64
         lXzhmUJIVKwg/GofBrWGFn81m90WP/F1cK/ZclNCHsRIwbw/w15Q7GXMpdZxpBvetdcx
         frUA==
X-Gm-Message-State: APuU4Z9GZLB2ZjyzVDLdPFR137sIIt0gSUYFArW6wbg3tLzBx0Y5T1uH
	rodh+wSj/6czjsZez2XIg6TemRBBW07aC7fMeL7dn7VvLiBqt70pu8SunPOvjNPGRx1Ea43z0dV
	YeH/F2xY=
X-Gm-Gg: AZFdTZeJdqCcSNX3wDMcvW9UUEOEfRMliJJ7+/sG1w9yfJNyE304ozTYKW70tDBXZQ9
	wtctFxLHaan92pSJ5Dhc8NuGcvF8XnhpssWoals4Lk6GLrEvEJUzl+WqYIsiDfEfCEAF/OiQc/I
	Vcs34TndQMdC0MM8D4Z01SQeBwUHE2/Yz5VgBTeWqd14vl4dCLwHtyfjyLw4RZeJAk4yOLul2f9
	HFuwUshWEX0EsdSDN4LBlkKpRsgEfo+jC6E1Axfxqz3aUjyzWqY1BUkFOocPt2dP7m9hSzkiwEA
	PbHl5vhLKM01TclzJHVAgG3DATZlaHYfZksugXatQerQ7YJ9YrXnovRdyBESbtUqsXi5QTQ+O+y
	6XTb/okPyq4Qh41vgYBg6J466oMfoehHEhyVLA8cIWVp7hiQf2kR90WPZqkqFyOxsOppVdPdkw8
	h0DRBF7zIiRfs+jun4AYdeoAectJoIdZuvNGCrNXtSMgjL+lMcYV9l5l7Pj8KQrqyo63WGYFDP6
	dtIP4/shga16O5sk8ox440sADUch9VpuhlB5iRqriGo32a47CxMmnyGVd/h9kFVfxBr1IKz6n8s
	i8Iax0a8kIFRFzPlK5Nd1F7mHa1l1SYewX0=
X-Received: by 2002:a17:90b:2cce:b0:3b3:c930:35d5 with SMTP id 98e67ed59e1d1-3b41cb45900mr28938347a91.61.1796023922361;
        Sun, 29 Nov 2026 23:32:02 -0800 (PST)
Received: from localhost ([116.132.239.202])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b56bb13205sm7627591a91.14.2026.11.29.23.32.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:32:01 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: yi.zhang@huawei.com,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	riteshh@linux.ibm.com
Subject: [PATCH v4 2/3] ext4: submit mapped buffers after fatal mapping errors
Date: Mon, 30 Nov 2026 15:31:38 +0800
Message-Id: <20261130073139.4183184-3-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261130073139.4183184-1-sunjunchao@bytedance.com>
References: <20261130073139.4183184-1-sunjunchao@bytedance.com>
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

When the block size is smaller than the folio size, mapping an earlier
extent in a folio can succeed before mapping a later extent fails.
mpage_map_and_submit_extent() submits the mapped buffers after retryable
mapping errors, but discards them along with the rest of the folio after
fatal errors. Mapped buffers are also left unsubmitted if allocating an
io_end_vec for a later extent fails.

Besides losing dirty data that could still be submitted, this can expose
stale data with dioread_nolock: the mapped ranges remain in io_end's
unwritten conversion list and can be converted without their data having
been submitted.

A failure to map a later extent does not invalidate the mappings already
established for earlier buffers. Submit those buffers after a fatal
mapping error when the filesystem is not in an emergency state. Also
submit them if allocating an io_end_vec for a later extent fails.

Buffers still needing mapping remain dirty for a later writeback attempt.
Preserve their extent status entries and delayed allocation reservations,
and invalidate only the unused folios after the partially submitted folio
on fatal errors. If a later attempt encounters a fatal mapping error
before making progress, the existing invalidation path can discard the
folio.

Suggested-by: Zhang Yi <yi.zhang@huaweicloud.com>
Fixes: c8cc88163f40 ("ext4: Add support for blocksize < pagesize in dioread_nolock")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/ext4/inode.c |   43 ++++++++++++++++++++++++-------------------
 1 file changed, 24 insertions(+), 19 deletions(-)

diff --git a/fs/ext4/inode.c b/fs/ext4/inode.c
index 407a60ac6b85..ee51b12e31af 100644
--- a/fs/ext4/inode.c
+++ b/fs/ext4/inode.c
@@ -2607,6 +2607,7 @@
 	int progress = 0;
 	ext4_io_end_t *io_end = mpd->io_submit.io_end;
 	struct ext4_io_end_vec *io_end_vec;
+	bool fatal = false;
 
 	io_end_vec = ext4_alloc_io_end_vec(io_end);
 	if (IS_ERR(io_end_vec))
@@ -2617,8 +2618,10 @@
 		if (err < 0) {
 			struct super_block *sb = inode->i_sb;
 
-			if (ext4_emergency_state(sb))
-				goto invalidate_dirty_pages;
+			if (ext4_emergency_state(sb)) {
+				*give_up_on_write = true;
+				return err;
+			}
 			/*
 			 * Let the uper layers retry transient errors.
 			 * In the case of ENOSPC, if ext4_count_free_blocks()
@@ -2626,18 +2629,7 @@
 			 */
 			if ((err == -ENOMEM) || (err == -EAGAIN) ||
 			    (err == -ENOSPC && ext4_count_free_clusters(sb))) {
-				/*
-				 * We may have already allocated extents for
-				 * some bhs inside the folio, issue the
-				 * corresponding data to prevent stale data.
-				 */
-				if (progress) {
-					if (mpage_submit_partial_folio(mpd,
-								       partial_folio_end))
-						goto invalidate_dirty_pages;
-					goto update_disksize;
-				}
-				return err;
+				break;
 			}
 			ext4_msg(sb, KERN_CRIT,
 				 "Delayed block allocation failed for "
@@ -2651,9 +2643,8 @@
 				 "be lost\n");
 			if (err == -ENOSPC)
 				ext4_print_free_blocks(inode);
-		invalidate_dirty_pages:
-			*give_up_on_write = true;
-			return err;
+			fatal = true;
+			break;
 		}
 		progress = 1;
 		/*
@@ -2662,10 +2653,24 @@
 		 */
 		err = mpage_map_and_submit_buffers(mpd);
 		if (err < 0)
-			goto update_disksize;
+			break;
 	} while (map->m_len);
 
-update_disksize:
+	if (err < 0) {
+		/*
+		 * We may have already allocated extents for some bhs inside
+		 * the folio, issue the corresponding data to prevent stale
+		 * data.
+		 */
+		if (progress && mpage_submit_partial_folio(mpd, partial_folio_end))
+			fatal = true;
+
+		if (fatal)
+			*give_up_on_write = true;
+		if (!progress)
+			return err;
+	}
+
 	/*
 	 * Update on-disk size after IO is submitted.  Races with
 	 * truncate are avoided by checking i_size under i_data_sem.
-- 
2.39.5
