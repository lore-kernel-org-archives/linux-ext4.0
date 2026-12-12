Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797092497;
	b=FMHetnZiyZi1iXHf4603nkpZkM43WAQVtRBp0Su2numejnzoSjh3y6bVxc5Cl4PZFJo0
	 /JyhYRNNmJErp29BtmS2cjqnzKBtiOvuXKFPTTFHTchezJhD2bO3sx1446rvBOuKT2Kqe
	 PM+zZSFdxQp8Qwf0jr0RFG38Mv1yjaenvZbR/0r9Ddp47Xak+6bOLKkPNa/cVtB6CxJ2i
	 e6H3kHibvxwXm/Nj1MxmqiNzNEB4w01cdTc2249CLofh7Mq/M2+OrUV09HOhjsDo4QqHG
	 0jCwvALKFT+cmQvd59l+fEXhbhpsJBwfWxu9W/OH0wE9P3x48xJgPAEZKYtyXmXJLBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797092497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4F2bwDTrC8w3Q6VXDQLM5TfAOOeTKzXR46H03c6loOg=;
	b=Rd1XvjoDQUQnY6s53kqEuTj7bkhmbkJkFtz0pjy660FCOqFZbJOikbOhBOC6wTIvxDLQ
	 1c3IxFpAQycusIIJh/Ziomm8tef5ItrUq+PdlWKoMQa5X/RL8N5xlT89WKAYxelNacGs1
	 Uh9qNwpyQTx5XfbRwBKVYgYktYBRs/hLKTPRZDMCmpgCNGeDlVyFwGvEeMe0FmGgoQyVf
	 Enr1m6HrmZq4AWr9n0Z3OnjReIJ6Y/QwWiB5asoLlYhcpe56Iv5wLAxdXbndGUS3DdjPC
	 7V68wbvd+1cUnxkmTqfruaVDQxd+QzCKL1+SE+jemlpMZbInHk9HEJk2nLOKR25zDdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AEjED+YW;
	arc=none smtp.remote-ip=74.125.227.136
Received: from mail-pj2-f8.google.com (mail-pj2-f8.google.com [74.125.227.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98E11606A31D
	for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 16:21:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E11606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AEjED+YW
Received: by mail-pj2-f8.google.com with SMTP id d9443c01a7336-2f47db694b9so7536395ad.0
        for <linux-ext4@vger.kernel.org>; Sat, 12 Dec 2026 08:21:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797092496; x=1797697296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4F2bwDTrC8w3Q6VXDQLM5TfAOOeTKzXR46H03c6loOg=;
        b=AEjED+YWfI1S23DHoZuCa0zSW0nJ6DYI7NBYX/qO3ozL5XlCWZcymiWczJhLIsuYDL
         7gdD8ug2xnvV8uSPyOT85QuDB8euw09Dn4+K9RhivV/WbeYqQ26j/28s9qlikDARn/SN
         Swi5OYgCcAmAyP/2Iv9CzHaLCe/fcF/A2ryKH2HeIcaEz6sKGSSqidsOyM/ww5fIwYg9
         o9oB/7ur4JPz/T/RF45t7cMCfhYIllAyG9Tq99lz/rPWw21lnqYri2W5fcU/+NgCQDp/
         TtvB57faTdDiOluTmy3CRaM497+hd1AuU6aktawRaFuw9jhEQuMnmu0C2K9NyLsgumCW
         ZyxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797092496; x=1797697296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4F2bwDTrC8w3Q6VXDQLM5TfAOOeTKzXR46H03c6loOg=;
        b=pzc5zFkQ7AhXKmmpHZY59E8lsSmOOsV3Ea+6CwjB0fBizVgSLlPbIrkOP4e7V9UZUM
         YsC/2o4pKh7wnOFrvAIhHKxTV8c6tXsa/3COdWMLCLOHbp5HRGDIzhaFRCDGcDdyWNoD
         LWGEUbOps0xFyfo/q1p91m1riXLi7hPPyfIbMY7R3qxk2YCl4t6fMZt0GbZwOxwrGpo8
         GLzDNGyeNnJI89Isbqdgr+wnbGW/JyekE0WLT4r/So9+xcVBdS0D7BClyqGVKoaZ47r1
         VRwCEiAiY2biBUOE5hrijITH84bRVgo4CRL3PVTVJKNNBv4SkFam9Eyy51WDT4prFYKL
         12Mg==
X-Gm-Message-State: AB4q+uF0DGyMgUfm6qTi105OX1PG9nlESngUHy/uIAyPcvLot/JjnhLS
	M8vD/3h2Wm4SILdUgYxgEhuM56rGeNmfDDvx09swEdyQDowR7qaRzVNkS/+ujC6zeis=
X-Gm-Gg: AZFdTZfgrsE3Anx/G3o4Jhr2j9ykl8XbdazvCgtwmj6MNFm1V10Al7PuRVZoeJIPIwo
	IqDD+4OAQToOqbvNAC4Lu9gKt4dxTnf+Ad1CxYf9nnKEyFM/P8Ald4xBVzamB7jDVcOkp70SlNU
	EMUDlVoy4TK+dwsP49HVzo/MDWA9CtH5TJuvu/GNGHHLqI8egXcwIiLDthLLpL6Psn6mtCaGGgJ
	Nisqtuy1B8S37BAfz3vDoxyXZAEYq9hl0VQL8oKu7dHFywdm/pqHaLkgMVdTv+v9UlszqE8cvHT
	TRYnmP8TEdmUuIKCbnqUDkoyvuCpu2tJZWj7et4hyUPZ584VxPBICSaXct4uRdXU5dJtc1cT6dd
	mIMT+LDKfCyM/UKKhTDgBv5CuxV1guRUMZ/D3FkSTYysS//jkKY996IKxfS1EuFNMY473PzED55
	tvQe0VOqIcLW4ftDZa+9PQb4OS0jcQC1BcWUSLz8SF8gRgoadm0udwtTN9nz2bbIkjU3G5+1R5+
	zOyLOjdu+HyJ8d8ZeypNH4BRYlQ1SigvjlsQNDnuKc3Ui3r0R4rEgMtCy/chU2l+20YbH8P4yqr
	X+glHNXgQYnd1SxN0FP8S1rWSuxSiGskEeQ2p3bpj7/MInivKESNxu2/9pp2e/I=
X-Received: by 2002:a17:902:e5c4:b0:2f0:7707:22a0 with SMTP id d9443c01a7336-2f49f52870cmr15464805ad.16.1797092495856;
        Sat, 12 Dec 2026 08:21:35 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3079f9dsm5219095ad.23.2026.12.12.08.21.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 08:21:35 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v4 2/3] ext4: don't lose the split error when restoring the extent length
Date: Sat, 12 Dec 2026 16:21:21 +0000
Message-Id: <20261212162122.916869-3-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212162122.916869-1-yifeichu24@gmail.com>
References: <20261212162122.916869-1-yifeichu24@gmail.com>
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

ext4_split_extent_at() truncates the extent and dirties the inode before
inserting the second half.  When that first ext4_ext_dirty() fails, it
jumps to fix_extent_len, restores ee_len and dirties the inode again, but
stores the return value of that second call into @err, replacing the error
that made it take the recovery path.

If the second dirtying succeeds, @err and @insert_err are both zero, so
the "if (err || insert_err)" check at the out label does not trigger and a
valid path is returned although the extent was not split.  The callers
then continue as if the split had happened: ext4_split_convert_extents()
converts the range it finds in the tree.

Keep the first error when the write-back succeeds.  When the write-back
itself fails, its error describes the more severe condition -- the length
was not restored on disk either -- and it must replace a transient one:
reporting -ENOSPC after the journal was aborted would send
ext4_split_extent() into the zeroout fallback, which issues I/O on a
filesystem that is now read-only.

The kunit test added by the next patch checks the two things a caller
depends on: ext4_split_convert_extents() reports -EIO, and the extent
starting at EXT_DATA_LBLK keeps its original length.
Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
 fs/ext4/extents.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 54a51da..b3bbe6e 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3200,6 +3200,7 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	struct ext4_extent *ex2 = NULL;
 	unsigned int ee_len, depth;
 	int err = 0, insert_err = 0, is_unwrit = 0;
+	int restore_err;
 
 	/* Do not cache extents that are in the process of being modified. */
 	flags |= EXT4_EX_NOCACHE;
@@ -3289,7 +3290,18 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 
 fix_extent_len:
 	ex->ee_len = orig_ex.ee_len;
-	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
+	/*
+	 * Restoring the length is best effort.  A successful write-back must
+	 * not replace the error that made us restore it, or a valid path would
+	 * be returned although the extent is back at its original length and
+	 * the caller would convert a range it never prepared.  A failed
+	 * write-back means the length was not restored on disk either, so its
+	 * error describes the more severe condition and takes precedence over
+	 * a transient one from the first call.
+	 */
+	restore_err = ext4_ext_dirty(handle, inode, path + path->p_depth);
+	if (restore_err)
+		err = restore_err;
 out:
 	if (err || insert_err) {
 		ext4_free_ext_path(path);
