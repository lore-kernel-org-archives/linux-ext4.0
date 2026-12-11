Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.129
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998828;
	b=y7U23YZs2dP2phHzy9LU4fnV4dxGS4OrS0DSGuropG8Hl1cxMISmkWhJIJIoKHGWnDAn
	 As+lqFtS+tVoPsSLnt1MHQd4rcJTu5tC9YQTII26Ex/ZVqD2pXSC+oeSF3a5OCa5B4nfR
	 AVfGOGWfPlhq0WMA6ARtUn7J5X0cQPiRE9M8qw2EdFimI6BA5XfJ/JqZNOsNi9ck4AvSo
	 gNmjzOSZyJkCuSP3eBYVq6PnJxW7wuPBqeYFAox80BO4rztv5Mf63BHw1mrl76U+UaB3o
	 2f87JOUMl3dSm3MQ5ZYCVXgGyUO147h93DYquBjDGtFKBycOAJZCQ8aSIQx9ZXfr98A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998828;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B9V4DQFaawmF9nX+GqPQFz/Qgka4x3QVLSQlLN/my8U=;
	b=h3tEYliH9V9UBLN9BUNYHVP9PkRaqfJ3iXcTEP6QCjol6bWm2A/Uf+L7ON++lW+4SNgh
	 tE9g289gZH0vuDT8J0SURZPd5zD+wMEHYw75hjzN63nljmPIPNNqMeGjY+nPSO84wq2F9
	 KXn6EMxOmRqqG+bo75s2uuT1oREanZi79BMpS/SRJeYzp7NnXkMLPQh4GVmIQdkyQ2w39
	 69i5b5TNedOReeJLRg+WPmVk+qbkljVlkpxcvTwhmCoIljKaaXmarPF1gspLIv3NoRfjO
	 A01UTj81hipfgMWdYI1vc4Ztyk2Tldu6/QA0gW1pN2+X5n0bYZwAd1+pFVZyX/lyApA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lO4yECsx;
	arc=none smtp.remote-ip=74.125.227.129
Received: from mail-pj2-f1.google.com (mail-pj2-f1.google.com [74.125.227.129])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBA08606A336
	for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 14:20:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBA08606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lO4yECsx
Received: by mail-pj2-f1.google.com with SMTP id 98e67ed59e1d1-3b863a0a63cso374928a91.1
        for <linux-ext4@vger.kernel.org>; Fri, 11 Dec 2026 06:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796998827; x=1797603627; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B9V4DQFaawmF9nX+GqPQFz/Qgka4x3QVLSQlLN/my8U=;
        b=lO4yECsxtv67D6tcKCL+cJtE//hWmtl08p7UaSH4rqrlkXxTwJKaOsXO/9vq3L1BIU
         hfA5IE71K/pCt+BMpPnLsIQztifccx+CgcjjcPMHUFU2GKH+8i3dB5qqyBKGVdj1Npgl
         6+BmgsXhNNBU8npKfJ/ayadrwR2dWfIlAnQOGihErmZK2hbH1k3amS665jLsoka+VvTI
         yN9N+2j/oxKgp5iIdy/wenrwzC2Z51qPtg9BJdP+a8p33wydKYbxEAO+tH5IY/WABIw0
         NSZa03rStP9RaRAOvEvdpOPuHJBaSEVTj2mSYYIpno+/9fWtNC5S/QHxZcqhAgmlzaa1
         cvrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796998827; x=1797603627;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B9V4DQFaawmF9nX+GqPQFz/Qgka4x3QVLSQlLN/my8U=;
        b=Sfx20Bs02EY2DEHJEZLR7yQOwJI4t2xUl7PQTCrgI4vxrJdvH/jdBeCFKoe2BKBaGS
         9FdpJIyPt+csMFAuOZUIEqb8W97OEjyhhgqJQAyusZpsoVEZnaZtECeFPVLCgOOi/VZm
         yXfqBUBzpeOw6cMfNq5ussaY9hC6l8MnXrtMyh5FkGyoOaafL0Cmj0T/AEJWPs0UzbL5
         Y5sKdQqHaxq3C6MROZHdhebD73jWP4vm91x4evzFpP4fEDE+BtcjhwR3tbZIgzaNuEJp
         TZEQsa0JBpUTVu39JyOywggNWHCktRyFAPYNK+Ic/S9EwPQ+iKJuunWMf8A0qStJsxM7
         TQ/w==
X-Gm-Message-State: AB4q+uE2rvtukKpzD+vW5YWD9KtvSiBwk+kVe7vAw3+LBOr9cnLUwgEk
	Yi/i43m0A76s2IU6/NZZp8dlH6dWwHuq0O7kswxUQzrbd8thP3dKkNukZHIiiqKdwsU=
X-Gm-Gg: AZFdTZeYWC6Q6wLu46lSXkLRjB4S8OchhOIdfzdUe5FVCMFDVUiuj4B/f14ZufzBv6j
	I6WU0Bu7K5P2haDWf0lMJvAHzNORQM6ZlzY4fUBcSq9X894WzQCvKn772IzgcBSQ8f9oqUzs2Q9
	OrHGAQ04fUM5Cyyu57GuOUFFElskpFsIEp0iL09tlHwYOhR3YKMvtCtPRgGfrBs2wsbXXwB2mxW
	HEdUUNzC+joZgfF0DRgnhJMB6C8NVQVXYTYKTVA2bTOOwDkUqVU34/JZoQ2ClkEoN+bESV0YY2n
	Gq5qMOVVy+uvQSQA0yZa1vMqraTxiucgGvmvg4j2h3Ng3gpnBiBcbACHvUP5+6KSjzTTNHLXYP3
	18BRGoMS7vqk21ste/CcWWclzcMzEt6dI4WzraDsnnhM0kzolSP+QLgw+rnaIweZFUCyquZXEHd
	IaZsAl06vzp/U+HVS2L0F6Id+w4rw3kafbks8x4lhFzZQBqL1+Ta8IeLDw18yTz6FJtVYlJr102
	fKiidlJBy8qx4XaiYGu0kWFpMHJBREcT+cCVvEQorhA4k0f8o7V4nRPTnmZ2qwKIsO5IG6SCf+L
	oybVnUrDa19GTEpwMct795XB1NM35mR+0aSF04N9KA==
X-Received: by 2002:a17:90b:1642:b0:3ac:9c37:9426 with SMTP id 98e67ed59e1d1-3b8ba6bcc26mr2605179a91.31.1796998826953;
        Fri, 11 Dec 2026 06:20:26 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf002b59sm3934077a91.4.2026.12.11.06.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:20:26 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v3 2/3] ext4: don't lose the split error when restoring the extent length
Date: Fri, 11 Dec 2026 14:20:09 +0000
Message-Id: <20261211142010.720179-3-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261211142010.720179-1-yifeichu24@gmail.com>
References: <20261211142010.720179-1-yifeichu24@gmail.com>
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
reporting -ENOSPC
after the journal was aborted would send ext4_split_extent() into the
zeroout fallback, which issues I/O on a filesystem that is now read-only.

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
