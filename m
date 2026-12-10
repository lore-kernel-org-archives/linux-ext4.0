Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796904763;
	b=maqyVxaoh2y+Oi2Oe07RNUujDRGG8l5yDXY9TFSqmhzYCtN4G74VTwctBt9n7dQYglo2
	 ntyZeb72wpzw+jrq4RdQpXsMP7MGI78IKLNSAoGsB/Mv1XvCfJ9c+rG5nl+lPLSD1Cflr
	 tBtP4An/NQDevk/qaXgJwRTp3u3pRmTSvT+gUWQL1PI7lc6qAQMTqC6lzzTudEJvuVCnX
	 L2hoavOb0Um5TRtVLXNdgsl1qOj2oV8gTJWsKHjfiMv+t+TkcT92JsRRgltPAyADCaz8A
	 e7qbRe2ShOdXZbWfYssOMKmBLihsfTigs05nE4ytpDHG9Eepd5cuyNP+WJ6FnfMuhOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=72DxzN+RDphe18YhLtqOU85hK1hcEPulh1Wbebi5Nbk=;
	b=iOu/ETB4RQs4D/Sg52lAjX13XxwNsdWcbFgRaxSVXYo6Ob4YAqDlR7/N9Hm7zFFzgQ48
	 AM7GbuPRb5E6e31sW6pbN4uRBPeAP7VjziAioe0DjsPk09m9Hh5OspRJGG3PbvXK5Ujak
	 cT+sSjD3boXN4D7Qw0lvWgig4NDRB9ZN2ZRVljjGJRQfjaKRulnpdrdbne4e8HK/LAWqZ
	 Z8AhA4sqQp8/RCFz96+/oji4GoOs5HGpwNNxzdpLgVrFMNFyN31nFXTaSoMPHwtXC+w4A
	 8Mb043hyHH9tgSfCWFvz0t8sxBARlcJjDlzn6MTruzXJ2taNtFbnQsj9eHfuUyGdeBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veZRuoMw;
	arc=none smtp.remote-ip=74.125.227.203
Received: from mail-pi2-f11.google.com (mail-pi2-f11.google.com [74.125.227.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC868606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 12:12:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC868606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=veZRuoMw
Received: by mail-pi2-f11.google.com with SMTP id 41be03b00d2f7-ce13044ebbcso165327a12.1
        for <linux-ext4@vger.kernel.org>; Thu, 10 Dec 2026 04:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904762; x=1797509562; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=72DxzN+RDphe18YhLtqOU85hK1hcEPulh1Wbebi5Nbk=;
        b=veZRuoMwUhI1kZmh1JqHje47grpJ8CWOy+2O9QwIEr3TCwrsQc7ynRL8I+C7CXiKp3
         MX0cPXxZLhoeRVQ+WTjL1RW1zUQC202ee3QCQsW/aHHGHwl10R1hhj3CXp2cNXVAAcox
         ZEooWQoYB7XxeDsz5fs6Z6X5cBrIpscoP8YGNdM8UVGJ/fnadMldgwfmoPwe5yJNAndq
         5VBJt+zgMdzQOS7VOSAZp9E/FWbtZPph8dZ5AiV74H+Cu7zYF5M9zj9e2lZMGnesalgZ
         V7/5NJBJH8vt1/4ULExhueBFFAQStesAvuuw9pggFFdL0rqJmi+LlpOEjua5mpRGtihg
         T/gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904762; x=1797509562;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=72DxzN+RDphe18YhLtqOU85hK1hcEPulh1Wbebi5Nbk=;
        b=qRokgzNQgABi5jak5Ht3yWMCOf+YvPRY6t9rOMG1To5zKDliwnvi9mu5EXCjdekUEm
         dJRt+eZmHdDrcBg96RGh5YpEjFItCBU7EyZfksznnKw+QSc+Fj9mjXwgKWFQ6Lb4kaVa
         UA3j9BHbwAB3lIE0lE9giCsZGMkA/yBWgmRt26mgkKrWpM84TvfzrnFC8N9joFU3YChC
         dZeg9spVhOSEe935/cWdSmPdaBinehXKRllf82qR2/+nOEKPakYvOswj06MkkWXg5ODm
         lB0zc3muZpQaHoax8Ye7/ZhMEmBgHNUyre1pDsN/vTbON/TGA+XcnA1xGgW2WVxUL4hv
         PAhw==
X-Gm-Message-State: APuU4Z9ln6UCu+QlfDVM2gNPMYh4LuDbrneNWd+kfsU9aPcrV8mCp1Kb
	87M4fRu79uHu+6Js72vvq8hySmY338lMqw4mqsjH9t7rCkj8/51yhXn1VnCHFD/xZ/o=
X-Gm-Gg: AZFdTZd2d6tF6TfBv5PgNJCFxHWhIaTWnOzz7ZqbHZJv6O9oP3V5vjpo+FgNaaezLaj
	kX2GWLVb2xoKbNy+/76dJz9NH6607rFvzS65vQBiZGgIdmmGXcsZcoF7Bo1izzPc+kLv9O2mYD+
	/TLbjqiN3junXuSXpxXNWwchFCpK5cx2nUyHZdHpcpQfZbLQWIorRbzJSRPyaIq4s0AYeN/2rES
	TFUawkDqIUvGccC4VBW0ALqVVMBoSY34Xj1pAc0qGYJejLvhwK/nRep2/uNyqjvadgzpGNaEZjP
	hCvi6E5dpTTQGuwYJz39rGuKglbp+RnEIWbzn4oEsim/dvJkegroJ0zJZxeVbbgGwOb3MILLeyt
	DNt4Wy1U8M8T1566mUI+xbXPepUz7pw+KOlQ278yuN3HTUAnnh6/ooz7Agr82bYQG3NxsG1WQWK
	tjQ6cyjWu1lzF4scQaZU6oYolzSf8gfZ5QiVdint5FYxPIlKAkyzlO+QVMLmo57O4aE3oTDLYRe
	xzrdZdfKHrDh2kWQpQn5hYQHIIfo+hXyzi9825jJIZTaMP6t9/v9JD0m97QA3sIenQK/7FheAxo
	mqCk2zB1+YZG+5+VD3WXc30+SNGmNcl4S9CAdQQixQ==
X-Received: by 2002:a05:6a20:6a09:b0:41e:880c:5150 with SMTP id adf61e73a8af0-41e880c52cdmr950915637.67.1796904762053;
        Thu, 10 Dec 2026 04:12:42 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce17475a365sm3375564a12.28.2026.12.10.04.12.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:12:41 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v2 1/2] ext4: don't lose the split error when restoring the extent length
Date: Thu, 10 Dec 2026 12:12:27 +0000
Message-Id: <20261210121228.584946-2-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210121228.584946-1-yifeichu24@gmail.com>
References: <20261210121228.584946-1-yifeichu24@gmail.com>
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

The kunit test added by the next patch checks the two things a caller
depends on: ext4_split_convert_extents() reports -EIO, and the extent
starting at EXT_DATA_LBLK keeps its original length.  With the fix
removed, the same test observes err 0 and a length of one block instead,
i.e. a truncated extent is reported as a successful split.

Keep the first error: the split did not happen and the caller has to know
that.  Hitting this needs the first write-back to fail while the second
one succeeds, which is why the regression test forces exactly that
sequence through the kunit dirty stub instead of relying on a real
failure.

Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

---
 fs/ext4/extents.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 125f628..3ac3a29 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3199,7 +3199,7 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	struct ext4_extent *ex, newex, orig_ex;
 	struct ext4_extent *ex2 = NULL;
 	unsigned int ee_len, depth;
-	int err = 0, insert_err = 0, is_unwrit = 0;
+	int err = 0, insert_err = 0, is_unwrit = 0, restore_err = 0;
 
 	/* Do not cache extents that are in the process of being modified. */
 	flags |= EXT4_EX_NOCACHE;
@@ -3289,7 +3289,16 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 
 fix_extent_len:
 	ex->ee_len = orig_ex.ee_len;
-	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
+	/*
+	 * Restoring the length is best effort, but the failure that made us
+	 * restore it must not be lost: if this write-back succeeds while a
+	 * previous error is pending, a valid path would be returned although
+	 * the extent is back at its original length, and the caller would go
+	 * on and convert or zeroout a range it never prepared.
+	 */
+	restore_err = ext4_ext_dirty(handle, inode, path + path->p_depth);
+	if (!err)
+		err = restore_err;
 out:
 	if (err || insert_err) {
 		ext4_free_ext_path(path);
