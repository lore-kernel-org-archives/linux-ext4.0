Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.227.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797556824;
	b=zfLw1izySVjge9TunNkvJ5U3V6MXzvQrBQxQoUn2mCKcqK+dLWsETX7W9h2Q1aoDQTLn
	 ZiwUWZ3RjWNTLm/A+fhYXpet8oxfJz0P/R46EIxv/uqRRm3iE2x1vKFqN1tCKnZDk8Onm
	 xIhXz1O1ipVwnGrg79mZ7rhiQQIbM9SCY/Dpjx3wLf0d8BQ/6s9BBPDgjBl3x2AX2CZ2f
	 QBqivraKipQNonPWyxU9SDTcAW8piSAyJ4CGauYbL7PHcJWde4kBjAQSbSm3R92ZFE1Tc
	 r7Zg+S+wegwIOik0ridoiv6NOc46oEeDM23HSL1VOpLWAXLRVydrmpEvp01l7qIUXng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797556824;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PVgubgBHufklmLXLA0jS6zArseUSNOuBp8iO4b7JTEQ=;
	b=VgTaJe1CXVroPvkR1zenf+WHohDrm4BIr4PlOltWp6Qab7nFwme9AZ87XZkk6+t6FiOO
	 XoUFQe+61Njw4ZwjGUyIahGQ80KMKNZtf8VCo4+WLI9dWur9wtmILdwUWBHo+631bjA7g
	 PvOeBbhySiz91Foew+A/LfakIWkPASgmJ+7MxV5qESjuCS/X6h/JJ3D36J7mOhqaUr2Ul
	 tW1MiAjIPInbSlROejP8ZT8QiFKyf54XNUUL5HmPtGgM+IPuei9VUz3kf2ie/D7dn1hz/
	 aTkqBGRAsBOn+wErjwnSj0jyzKoP1ZbpurrsZuwApPA/pRFXPtgJmyOa7IsgVvw6rEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbBLBQDy;
	arc=none smtp.remote-ip=74.125.227.198
Received: from mail-pi2-f6.google.com (mail-pi2-f6.google.com [74.125.227.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64532606A684
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 01:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64532606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BbBLBQDy
Received: by mail-pi2-f6.google.com with SMTP id 41be03b00d2f7-ce3c846dcccso357782a12.0
        for <linux-ext4@vger.kernel.org>; Thu, 17 Dec 2026 17:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797556822; x=1798161622; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVgubgBHufklmLXLA0jS6zArseUSNOuBp8iO4b7JTEQ=;
        b=BbBLBQDyoRuhw3p/hJi37Vn9oT+4oRepyv0qru/436HIJflKNT6q5rGxoIThO8PDyb
         88zA6hBNkJwh84Y4ssS/AnHFB052m01dnXFv+vtT+BlJ2OeeGXy8fx12MwCvGFdutfcq
         EKHN/5L7ZDsa6PfLDTnDmfQ9uJhaGfhIRrOOWn5hsouKd5QeB9GuO6L9OBPGuUTFAuh4
         DPpcvIGzknlPAaV6EfwlymrUiHouXqqHGxXAWAn+VFYcZ9Dy9Jzns3iQo1i7FZpXtZP0
         myF4JFjWuHSDrt6XU5dV+uFWFsDVCKOFokvJxhBIXWwJReqIKhSm+oEix/pUM91HVxdl
         A+/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797556822; x=1798161622;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVgubgBHufklmLXLA0jS6zArseUSNOuBp8iO4b7JTEQ=;
        b=k4LTZT0msyGTmENqKJXT9npGHQLPM01uqm5mc5fXpvloI9TQ+73De6bzioXQ/TNImS
         9j3Bbvu5IMmu8+odvCGGwinz8aOj6f83xO67uEtYYh3y2mNPMVNJx/QWiGJVrGX1BEOP
         /hb/EMRlRVwspxdyeD5UFJ7eSPShot0PupOOe52bDUtq3I3J5mE3vcsmTX0e4YewoSgH
         Eq7YwShR/C1poTaX1/Hh57NmNmVLrvKEt+cybj20DsncOaurtzvPRvWLBWh6oF+Cqtoy
         PxBn3047eY4UXFc9Na8XJX94DD1p7ng98pgHSRCTelvf+mLeNJkGI5wdTYI8xOncG7wi
         G61w==
X-Gm-Message-State: AB4q+uFUSp2BY91k70Ke9yVXRVpDLa3IkxuLEVnTrglo1xz0r7hseGyp
	aB2UZfnXAysnZ1ZwGrS1G9RRPrwkrBILBD67wSNeoNX1XSOrunm+3siWLMLusxqOWhUBsQ==
X-Gm-Gg: AZFdTZcnrZOQETklIh/C7N4CfwuPt6OjhIfHV8kFjZJQY1SsuXw2jULJAZ1kQVg4bBo
	uJqzUk0ALfhV88N1crxnNHU2GchVIxwCdcZAKgRC9GwGWFobZQ+VBfue2ytP0eowkNoG7fL/ApT
	36dJcEPbhFn6du/B//zqne/DM7KCPRFc9Hz+ITNFv6b6dD3uNXiWvDb49Gb0bt/PUritpE4tgCT
	JHAD4W13sgPgvgh2Q2AdLq9MDXcQFzyhVQMxhg6Wg1FBLfENTqzrntjC0VN8gYfqWmf078LzI6G
	T/xkg3L/sKRfjU4A/fdkxGo5TReGg0etN2gV+FnKd/jdy1Rfgb9LyCtiREHQl16QmDTwubho2xi
	QLAiLVbAH9xYvVK0z63wqNAvsGZNZ36CUTF1cICfRnL/DJ2z5OA2rTrvWMgX5VjKWzp1non8Dsp
	Q4vtX4MdifEpz99g2Yk3qOyyCqfOiDN6/lJSmlGLMvTwxI+FwO/jli6a04hQRyAWuh36QA0q8aI
	IpbTC6aVbc0YkBSz9J+exMv8zRRqy1kxC//020AmJw8c6JsIAqQardF4reU+f6+c1NHGDQstFj0
	zTndEkYPGQQaeZNfMbqk54zynsSSbdzTKSl/dOuFH1L59j62KQSWkrKw4NHbByE=
X-Received: by 2002:a05:6a20:94cb:b0:428:53d7:1252 with SMTP id adf61e73a8af0-429ea59187amr3927291637.64.1797556821508;
        Thu, 17 Dec 2026 17:20:21 -0800 (PST)
Received: from localhost.localdomain ([61.149.15.167])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf8c3e9sm7401768a12.24.2026.12.17.17.20.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 17:20:21 -0800 (PST)
From: Yifei Chu <yifeichu24@gmail.com>
To: linux-ext4@vger.kernel.org
Cc: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>,
	Zhang Yi <yi.zhang@huawei.com>,
	Ojaswin Mujoo <ojaswin@linux.ibm.com>,
	Baokun Li <libaokun1@huawei.com>,
	hongao <hongao@uniontech.com>,
	Yifei Chu <yifeichu24@gmail.com>
Subject: [PATCH v7] ext4: don't lose the split error when restoring the extent length
Date: Fri, 18 Dec 2026 01:20:16 +0000
Message-Id: <20261218012016.1086664-1-yifeichu24@gmail.com>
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
inserting the second half.  When that first ext4_ext_dirty() fails, it
restores the extent back and calls ext4_ext_dirty() again.  Since we
reuse err here, a successful ext4_ext_dirty() here can overwrite the
original error and return success to the caller even though the extent was
not split.

Fix this by restoring the extent length inline when the first
ext4_ext_dirty() fails.  This keeps the original error instead of
overwriting it with the result of the second ext4_ext_dirty().

Fixes: a985e07c2645 ("ext4: refactor zeroout path and handle all cases")
Signed-off-by: Yifei Chu <yifeichu24@gmail.com>
---
Changes in v7:
 - keep the extent length restore for the insert-error fall-through path;
   only remove the fix_extent_len label, fixing the regression in v6

 fs/ext4/extents.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/fs/ext4/extents.c b/fs/ext4/extents.c
index 125f628..73dcf58 100644
--- a/fs/ext4/extents.c
+++ b/fs/ext4/extents.c
@@ -3238,8 +3238,11 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	 * after ext4_ext_insert_extent() returns,
 	 */
 	err = ext4_ext_dirty(handle, inode, path + depth);
-	if (err)
-		goto fix_extent_len;
+	if (err) {
+		ex->ee_len = orig_ex.ee_len;
+		ext4_ext_dirty(handle, inode, path + depth);
+		goto out;
+	}
 
 	ex2 = &newex;
 	ex2->ee_block = cpu_to_le32(split);
@@ -3287,7 +3290,6 @@ static struct ext4_ext_path *ext4_split_extent_at(handle_t *handle,
 	if (err)
 		goto out;
 
-fix_extent_len:
 	ex->ee_len = orig_ex.ee_len;
 	err = ext4_ext_dirty(handle, inode, path + path->p_depth);
 out:
-- 
2.34.1

