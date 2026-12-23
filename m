Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066295;
	b=PLUEqGcO0qn9uiWAmXub9BGNrnHVu95Y09hZeVoqP9TIB1G7iXpc0LqBxpUaFutbN4Xo
	 7NAk+LMJBJKWARfyQo5AnrJgGFx/gvliobkPL+SHRQN/IU2LGEYYTwC8GirQWyxKTCT6m
	 IFla8capTCDJKRwKDKpNVdmVsbc5oLq5YJAW+kmHgSHKEEdAbbLsHxW6ew1AFB0h6a3tX
	 BdoxW+Uo4IC1rx1Tj4uzCnTMah11Z5AxTpHVtLMzTFB91AOooic0JM4aRDqjkueiXjqsE
	 hW8W9SvgDsWrn7Sk5wf7XWq7bv9wAy9lLHkNKJLno6/MXmvgE65EAzjLcn6OFBbGBow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066295;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
	b=icrH7V5BDItJ7MV2PlaWznbiUpUX+gjoIBpMICs3k0Umf3h+V7EzneS1Qb06kaBHkfOI
	 +6GCjsBELzuyk1pHiAs+8wLZWxp2oRS7L+V4poa5kKPSdYswZCjaMpAU/6eacGgOO06SE
	 jd0e9dOm8aWh01sZbaZNvMFegm+K2HFbvE9DbNi7icKaZMOgGZBFUKuR+21FsB3s5i4JK
	 KP7rtILW43ifde8XOUyX/6Omp+aZfo4CFLSbi15QbyxoYNpdmDSwK8taP8B64F80jPMQG
	 PP9kTIOhszT7DM3XsBAaeUAi7hYwfqXbkHctP11+rZk2qYHV1ufcOOdSi5sgkp0oQEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exkkeLWu;
	arc=none smtp.remote-ip=209.85.222.175
Received: from mail-qk1-f175.google.com (mail-qk1-f175.google.com [209.85.222.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7EAE0606A689
	for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 22:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7EAE0606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=exkkeLWu
Received: by mail-qk1-f175.google.com with SMTP id af79cd13be357-930c0f9c1b1so288934485a.1
        for <linux-ext4@vger.kernel.org>; Wed, 23 Dec 2026 14:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798066294; x=1798671094; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
        b=exkkeLWuQkle9E+uUSiWUiDL5Jdbg1iM1nAYwp8jrXwNRpdcNOs2rgVCqp8BKikT6U
         hn80t+vdTyni29fo/Za39Psnj9X39lqLbxcuXpFXRfv6UENL4+Nv8CAHD8KIgtKVUgfT
         FXJRma3C9fCrZlEEw8r7NpWFKtiHRaKnecieMprX7Qsaq92dWVqwUln2kn+EMRwpgKoL
         g6SQeLfmXGUhI17l1eJA9tEiYyc6tbQoq6UCWJagDbS0Bo02DeZNAwD8vwwFCnT+JfR3
         EfQVn/vY2xFYaKtUMRGUkO/NqpG88bVQjEW3sw9krP3DduWZ5nrAJerza8JoVjXUvs8E
         Fhrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066294; x=1798671094;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4oXnxd8MLrTh1gDVqOaWnX6UEeaY0tfaMdxrZp4HoRo=;
        b=zV5jXm3r7AihV+ZNWhwX2fDVXv7OKLDje9f0ox09jEFJEUFvNhAwMKfCyle5npxvdH
         Q+HFJC/UAKMaXgOkcL6+gWD1bjJAeCuX5lgL5ON4o/I9V5V4T0hmz/VKnp/v1bGnZLAX
         s29VeUcCvpfTQvJbE5Rmf9m5P/CIZ+0FvmYgiNN4oQcn+jZFIbJIxak6pBqHx1VNgJT/
         YdpETqoqQO7d5XVy5ZzxOeyzxx+dnu230dTEnaIFq1pAR3ve9dMvAt5LSbeADSwhdZjm
         mRVP2sx67qO9CROr5igyetcCI+rwTvL+49Iet4AKMjK0TF2g8JsvfE1nhvgSWBUrlfvD
         pDYg==
X-Forwarded-Encrypted: i=1; AL+hErF8CfWLyylCkvn0lyFZf8pPuGarQVG4/L+yZqKrHwDhZ2FwudjqfR1yh+QbWlou/kpFbqluYJ7YZnuN@vger.kernel.org
X-Gm-Message-State: AB4q+uEF5QxanOfP55IN8cELMKZzRmLJKaLMVy/VwxcNB4EQDyvsDmhh
	DZ7ZM4llp1mT5WzSv9TeYcxBk6S4kZl6Wz3Rc8CV2uVJB7lAPQF94hCB
X-Gm-Gg: AZFdTZddtMWALRUrgJHRfDHgXNU5VrpsSQXJqQIcqz0dcP8l+oII/xKUm/hpTGKh22I
	D/pz1dCRJTii8mdNqTzSouyP9mzFP2tv/HD+zCq1Cso+FHPBEE/U3vVB2XCy1Zind2SZXdI4zGn
	6Bsi/4uS9hb6OrBsdYijkC97PA2h7NzF4x16hMj0LZ9IUJqX9Q68JrgjIZJcUCi/ioatNwAIdqk
	8vgamcWFLIEzLTTuuP1EdMhgs6zoe5Mk3oUCbs99inAHDu5zFXc2IDVUvClRfNKeivRxe/gxwa0
	PweSf2mvNV00HNSych6wC/G3WhL1Z/X5hmHpzY79TIs9PZDQAKflNTvuPWmjRaDNTbPage/cDSf
	MRdwSAFnZH7ryi8RRfgHQCNYBLxa+sByPr+0HxTwhYC8LZkw7d9dUVOJH6iRBJbKErBTZFqftvu
	wJ9yjsYQz/MMIAa9/5pbMKMyDB57ScYACO4ZRGnfUy8zVlmJVkRX1QTFh1ISfqEoA49ByYCScFH
	wHmDADTIWjms40hxDB0iTMW3jKpCDb41nZ/RFXmg56YUCPLbM3Ok1C7ojdY+oTuq6lPpLjWD1cx
	ka4i4x2ZdHutFgMexrP5SuGjVf5Rdo2QfocO0cMGVdDDudND32WC4sjy0PtmbEZjOeW7/cyxkiK
	R1ire/Q8f+Zb8oEYkMu+cxIaacg==
X-Received: by 2002:a05:620a:31a2:b0:955:7112:6f6 with SMTP id af79cd13be357-9562c0009e5mr1273884985a.81.1798066294446;
        Wed, 23 Dec 2026 14:51:34 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924842dca1dsm97576986d6.29.2026.12.23.14.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:51:34 -0800 (PST)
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
Subject: [PATCH v2 04/10] nilfs2: reject directory growth beyond max file size
Date: Thu, 24 Dec 2026 01:51:15 +0300
Message-ID: <20261223225121.304-5-ndokutovich@gmail.com>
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

nilfs_add_link() appends a new chunk at dir_end without checking
s_maxbytes.  With the fixed dir_pages(), at MAX_LFS_FILESIZE on 32-bit
kernels dir_pages() returns ULONG_MAX, so the "for (n = 0; n <= npages;
n++)" loop can reach the page at EOF (n == npages) and append a chunk
there.  That extends i_size past the limit; on the next call dir_pages()
wraps to 0, so the grown directory is treated as empty.

Refuse to append a chunk when it would make the directory exceed
s_maxbytes and return -ENOSPC.

Fixes: 2ba466d74ed7 ("nilfs2: directory entry operations")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 fs/nilfs2/dir.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nilfs2/dir.c b/fs/nilfs2/dir.c
index 30e2ffc13a33..cfb51aeed3e4 100644
--- a/fs/nilfs2/dir.c
+++ b/fs/nilfs2/dir.c
@@ -509,6 +509,10 @@ int nilfs_add_link(struct dentry *dentry, struct inode *inode)
 		kaddr += folio_size(folio) - reclen;
 		while ((char *)de <= kaddr) {
 			if ((char *)de == dir_end) {
+				if (dir->i_size > dir->i_sb->s_maxbytes - chunk_size) {
+					err = -ENOSPC;
+					goto out_unlock;
+				}
 				/* We hit i_size */
 				name_len = 0;
 				rec_len = chunk_size;
-- 
2.43.0

