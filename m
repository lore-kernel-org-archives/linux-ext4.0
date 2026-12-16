Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797422115;
	b=z20Npo0CNQ8Nk7r0AHMBvz0NLBI5epWbI3Xh9h38liFNgz9fOnTzHPQcyFPawt13tTEk
	 Pfz394S4LChw9TGQp1hruSJyzFHsdHmE4YixTzBRWqL5wQ54MZdEbK8iBu80FsPaj/rpb
	 EBixSU0KwJOBgG0OkBtc+A0t8UEtzsI58s6jdXPK6P1OJBETyVRbTR8jWdk1Gv80TPVnl
	 eHqREVNxzZ/NC9kemOltxDcCxtVJIgCbR7thT6ep+7UbKApYeKlHE8Wt59Naz1CCAlYoL
	 MkHeWF0uMp5xsqoiQ2FcYUCz69VI5c9o/illHzQQDJWQSFagGTFx8tXElNfsvuQmoBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797422115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Nb+nDXRmjej4sSRyruxzgbNosXBy8ULRPKcV2eC5uCg=;
	b=v4TzyaorOyfjeyfXbzFRU/7I+kVYFW86abmOTOnQT+Bp3hrZ0CqR1JVfTWIYFVvGpAsG
	 9hUyCeyWcL+B6uorOM8/rhpoOaPB2cKaDgzXsjCrbKWSZurs9Vum/zHQds2bf22THLWP5
	 2hJZx6c0jI2EkD0eAI4q1RgQATXakC/Yt7th/vqtW6XuhrP51CdGigDU2QTMhCPBsE10E
	 +OVF/w1SV2CjjsnU+HBifwxUuV4giPEk9sZvEq+xS/CxIvGa1JFyiS8RHIpX3UKHzE315
	 1gM0Gq2I7wxOqX5pkg8fI15GoiNMLqP6T22j05axv9JaeQBHlIsHt25vFJYfTZxZsgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="n/JYAJsH";
	arc=none smtp.remote-ip=74.125.227.139
Received: from mail-pj2-f11.google.com (mail-pj2-f11.google.com [74.125.227.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF162606A31D
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 11:55:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF162606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n/JYAJsH
Received: by mail-pj2-f11.google.com with SMTP id 98e67ed59e1d1-3b509dc9d79so535883a91.1
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 03:55:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797422114; x=1798026914; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Nb+nDXRmjej4sSRyruxzgbNosXBy8ULRPKcV2eC5uCg=;
        b=n/JYAJsHvutOyRJnmaQaybO1LOn26Sqc/6fFlbewRe2FJD5XkMaXkENwn9x9xaraQD
         O6iFgUneiPtmD8j6Ud3Ax9Me6d4oAAZxNyW57TUg00+8i1dG+QsTcBgwy6M3Qrqs74fB
         fabkghKIo9nNcrPdqvG8PcQ7Nrh2LZq9msJA1ZnHDyWOVUEpZBMhYxwLKv0TYW/45g+l
         uTeocdr/pnorelGauwWubNX2UKHsiKjecsIn/7p6MlmbFAyFV/slk02eCmVeweZxpJW0
         8myrfVTooLl3d3P4nlh7UefxkydBy4WVDsrv3FAgtf43BrmA/JuaeVfNYjMGdOth2mGG
         ySTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797422114; x=1798026914;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nb+nDXRmjej4sSRyruxzgbNosXBy8ULRPKcV2eC5uCg=;
        b=gNSHE6I/R6QC1IKDRXfiBc9zbv2vtn9VNsVCDg+ldio4moH6gvYPvx4FP6AaSzGnur
         ME52EH5w2JtKXpevRjyFy0uKFdmLsDkH6slNVta+4vIvwj/lf5NMss73W/7b+31YNBlQ
         pOdVW5TncxHSB3tl6uiCXpXOu+bXx0K/D1gqouHsmDPJgKaZS+yenUoSuDN2YWMpB1UN
         JXf29Zv1sMqwS/MG3j1m7SwQcrY7RUR5pEquUCqJUihUzFXehDnljRJweny1YPMvl9uh
         +YbDUxrSt0y5dIyCjKRVm9IyU9PJJljAHvUEP/BNgfaaONc71/HuOMTF5CuyozsIHzWD
         wUSg==
X-Gm-Message-State: AB4q+uFyf+0m/O3CU7p7OErXcePPZhIYgmp+O2Ibxe2CSF6fqAJ7Smgo
	dEEO3B09HfEv0S0l/Tdf9Ztz1V6oRA5iGhj86urQwBrYZRYu9BLt4wtdOS00RGkOKdo=
X-Gm-Gg: AZFdTZdTir39jviQlZGASm3oJCU9C0djgvGo1NBMYepv/5gahiRS8uB0O6b+5RBbTtX
	qBEtjVm2OW2m0GccBlydn3hDyp/BHAudCyLrzXM2PMcGK2BuEvE+j92lejTDN+a6zzUJ50uG7HT
	l/WVzzS7KE4dgh1qbDsPRd9V6AjKmznPwpmrwLgYd6GttQKCXCdVsPAznnne4fZwr5NJ8cy7/TS
	KNwtXnrTwADu4DDpF85VrrEZcOJXVG688TPANFICZ8lvzjzZzjPBG7XB/kvDlLHYKKWnWQtj8gK
	yfpO2F66qftWEgvZKbpgNSLr+jnOxwAVVpfcg5lkc2l4UOg3y4nHIZLNzrYuBiG2GzyQXi7kLwT
	yJImK36U+/WReQLcFbB7HABEtW1UV2l2C/PU1371fXvO50mmLxRJQIAL1ji3R29bIjRCVgqb/dn
	hNsJrdgX9E0+IEGSv0uDQ1INjHiyeKmMe4s12Ei6vgivBI31t0wXIfiyRqgr5bl0/9SaadYx9j+
	/fOOdXCP6V//LDnx7d3MwrX2KpLXY0AI+45RoYZ7qYrSgkJUl5XMTvdfGGPKJcDUD+MZGZbKgvN
	nYQ9aQyUSocYHBhbnPI3nOX1K7iIkL3Amo6VYDJc+Oe0BRdo3OyGcNIbrWrZd88=
X-Received: by 2002:a17:90b:4c87:b0:3b9:587b:e3e1 with SMTP id 98e67ed59e1d1-3b9587be87amr519759a91.11.1797422113743;
        Wed, 16 Dec 2026 03:55:13 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae66eaesm2570402a12.8.2026.12.16.03.55.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 03:55:13 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v5] ext4: don't lose the split error when restoring the extent length
Date: Wed, 16 Dec 2026 11:55:07 +0000
Message-Id: <20261216115507.997320-1-yifeichu24@gmail.com>
X-Mailer: git-send-email 2.34.1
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

ext4_split_extent_at() truncates the extent and journals it before
inserting the second half. When that first ext4_ext_dirty() fails, it
restores the extent back and calls ext4_ext_dirty() again. Since we
reuse err here, a successful ext4_ext_dirty() here can overwrite the
original error and return success to the caller even though the extent was
not split.

Fix this by using a dedicated variable for the 2nd ext4_ext_dirty()
call.

Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
Changes in v5:
 - shorten the commit message and drop the error-precedence reasoning
 - remove the comment added to fix_extent_len
 - split the fix out of the series; the kunit coverage will be sent
   separately, as suggested in review

 fs/ext4/extents.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 125f628..e31297f 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3200,6 +3200,7 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	struct ext4_extent *ex2 = NULL;
 	unsigned int ee_len, depth;
 	int err = 0, insert_err = 0, is_unwrit = 0;
+	int restore_err;
 
 	/* Do not cache extents that are in the process of being modified. */
 	flags |= EXT4_EX_NOCACHE;
@@ -3289,7 +3290,9 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 
 fix_extent_len:
 	ex->ee_len = orig_ex.ee_len;
-	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
+	restore_err = ext4_ext_dirty(handle, inode, path + path->p_depth);
+	if (restore_err)
+		err = restore_err;
 out:
 	if (err || insert_err) {
 		ext4_free_ext_path(path);
