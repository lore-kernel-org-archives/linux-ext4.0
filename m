Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433672;
	b=NgUpt+x11fFcvEmOQA8Tb3YWaxWPwlhlbQS64Mpokk40+OPbudcKB5jbx+XZIpbBzmen
	 2Y5AtnwUCE9+KQkYHqU6vQwPa4O3Bfk0+IDGNJZ1cyxwAII4tAwN8ty+ac6/bftx2D8TC
	 NF0nLLEMCvSqvSkRdAZW6KJvXrUbtn5x/0V4RGBjXnjyq5Cpd7sj2JTaNz1JNl5amx0NA
	 1tuBXMPRpvnj0mhfuBRM0vJcWhR3ZDZtK2d35f5Bjzn7xM5uxtcn0QPJD3Hsz+Czxb5Bl
	 WGvDxBL3bGGycFPi12aQ2Ro4AI9HTzSdiXjecbEiiTADubu8eqhfQ0FoSeqYQLGoHIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
	b=pA6uSMzrfwkPzmGA2g2D5rB+MGSEufxta+7LH5P07l9lDKWYgZMBWZDKSKNXzN0bgKPZ
	 Sf7oLecca2uWJNnkhIJ1lQetY7cM6TuTp+BS+qMohTrmhhbYXzsqBNMiCY7/cdlkOAtfi
	 MxtGJ7xawZ0IeTNLQ4jHcscyTAW3Vk0rSyWpGRi3B4EHn1RdoPpdGOKW+KkoYWszpX+v/
	 cpUaP6fcBHU2X9kgs27fMEj2GriCWy47zwMwIY5Wwj+xVXhdym0KFm37nZbed6Uu39W9j
	 YEC0XA/Kx8097B3PRmywvvhtgUei8mqO+6wW+8zV3iIsVKTprtzhHXMLqpSlFIU0bBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP2Ik8RC;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21D260A3814
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 15:07:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F21D260A3814
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LP2Ik8RC
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-38752b8f3c5so964537eec.0
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:07:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433671; x=1798038471; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=LP2Ik8RCGbJJoTNp/MXFEuyEeYDfO2e3CJVLfNL2+2LIjZ1JXawut8/9CWX9KDOT/2
         8sEpMlztDgKTjDiwlgSYg3SA3FyW84f3XnJTAEwBr0Mw6QECOg5JBRvYQnIesUoSCllo
         PFOd9K6sWuP/HdDijd7saBAl9jmzHdyyt/UM4x3DY3R5sofWTQaPcMrOuSve/T9qcxPT
         YymWy6hbMn79xeIJ6QhmVSUEgyAOrX6n5/LR5frwKxUNiijACBDrsK896YLfpvWlILIK
         QxY55e4Qn2wCrPMe3vzfD6olYNCF+wBkUatqb1fsJTwAO0yXBcbkNxpnIbNcYiw4AFIG
         kvjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433671; x=1798038471;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SuCNB/YM3gGC4jUA5udZzIL2lOQRPvkEnwyRIGoQY6o=;
        b=HyNIfQw6vc/grs+ZYO0Kn3XhKrncnJc+or3I/SuuNGN5b1jelUZTpQDZ+gWkqn9wgz
         a3JMV3IPfzsis9Mj7r0EDP12LfoIz3ostvM11DT26M7PsPe889bGXJETCjeB2IN5f/5o
         gyeqBublUbwjXZUR8qXI/+30GlscasVaS0i2FBeu6ZyhciMSdFCNrWQxopHfzwYmfFb1
         AUMg3F3HXW61eqoW0QdPzrLRnUeFH3TJuKIgpQeR3gcslogmaKn7rrNDk1SbMvVyv6Mt
         MdfZR+PAhYitCeA/OhQvwDwuk4b0MRX3lm7vyPB5V8lQiDmcQA4cGmr08TYWhd5t1DWO
         6LBQ==
X-Forwarded-Encrypted: i=1; AL+hErEvprFnEMaVObFDW5O9r6zShFo1v1hJycTmuD93LuLwcG9t0TD4PlosmroiE+RJEhgoiomzcAPBxWAA@vger.kernel.org
X-Gm-Message-State: AB4q+uHh5V6bEF8TiogR1KJMukoJOFnRyS3C6MwVj+VLY4YVqDvRz7GF
	KdjFrTsck4ht1Gjf7L6hGNKddAZNJ6kAESj+wDMDelxKpe1DxptgLH4f
X-Gm-Gg: AZFdTZeeK31iBtc0+SkSWmk5K0BwhJxvSqzib1zIsxs1udtSWMubDPRXrpbORvR5Ry0
	kxR0ognyI4naSOuSbTUyXqVHSW9UdqUS6O1ZQYh9s2UfuksdqM9vpfc/PVE4v6zZ0F7vFTi0SDI
	XrMq+x9BdVqoCV4YO2adi8her1fnZEL37UvryFfN6eHfyXLI6VTsPNz5oNc9b8rySO2jIG0sES7
	R2UbfMu3RtQARyAhEC68jsLV1wv2vTnVZenV+Iq+2IWk+CZJAG6seTcueJZD7GmaquKplhQOBDg
	H2emGxDIOwaYyymvQpTj9Fq26T+08Xq6qcYelqHxV0XDmUAd1VIy+etNbEB/R7aNwfqMtIoz4Oe
	01y1mXylTnQDeA8UDDXDbLKyJM25vu6pn+PkyKlkJPy5a7juN+FCbXv6Y4jbiEhzHPz1n94uCWH
	+q17Ulkyvd8cX3ZEgbX/SSl7bLi4sxGDbyAUl8CEAUNfo48UPEsGSdTPDyOAhB2z+ieiNGQ3h4Y
	qybwA3kUYH1OEvARNhe92P4o6ux0vu4lFYl4EYKArTP2vsFTYPgCg0gVZ5RSNmGS4u9YG0T05Yu
	6LU4GxnGp74KCFVPJDwtZQP9iGD/h4KJ8O/kN+klujqUT5Nh/Umz2qqxf03ph2sZTqLSO5BkmoD
	afRCYB780inxm7UIuI0lPD789bOvtXmuWs+1zDncAKfcsX7TPZH9X3TV7AqQ=
X-Received: by 2002:a05:693c:65c5:b0:389:aa56:1ec8 with SMTP id 5a478bee46e88-38a576638c2mr2373563eec.15.1797433671020;
        Wed, 16 Dec 2026 07:07:51 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:50 -0800 (PST)
From: Hungyu Lin <dennylin0707@gmail.com>
To: jlayton@kernel.org
Cc: cel@kernel.org,
	alex.aring@gmail.com,
	viro@zeniv.linux.org.uk,
	brauner@kernel.org,
	jack@suse.cz,
	tytso@mit.edu,
	adilger.kernel@dilger.ca,
	libaokun@linux.alibaba.com,
	ojaswin@linux.ibm.com,
	ritesh.list@gmail.com,
	yi.zhang@huawei.com,
	neil@brown.name,
	okorniev@redhat.com,
	dai.ngo@oracle.com,
	tom@talpey.com,
	rostedt@goodmis.org,
	mhiramat@kernel.org,
	mathieu.desnoyers@efficios.com,
	mjguzik@gmail.com,
	zhaogongyi@bytedance.com,
	hi@tychen.cc,
	linux-fsdevel@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	linux-ext4@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	dennylin0707@gmail.com
Subject: [PATCH v6 08/10] ext4: use inode_set_generation() for EXT4_IOC_SETVERSION
Date: Wed, 16 Dec 2026 15:07:28 +0000
Message-ID: <20261216150730.96063-9-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261216150730.96063-1-dennylin0707@gmail.com>
References: <20261216150730.96063-1-dennylin0707@gmail.com>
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

Without metadata_csum, EXT4_IOC_SETVERSION lets the owner of a file
change i_generation, which is part of the key of the delegation bloom
filters. Set it with inode_set_generation(), so that an inode that is
blocked from new delegations after a recall stays blocked under its new
generation.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/ext4/ioctl.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
index 83630cd40712..86870fbcd216 100644
--- a/fs/ext4/ioctl.c
+++ b/fs/ext4/ioctl.c
@@ -14,6 +14,7 @@
 #include <linux/compat.h>
 #include <linux/mount.h>
 #include <linux/file.h>
+#include <linux/filelock.h>
 #include <linux/quotaops.h>
 #include <linux/random.h>
 #include <linux/uaccess.h>
@@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigned int cmd, unsigned long arg)
 		if (err == 0) {
 			inode_set_ctime_current(inode);
 			inode_inc_iversion(inode);
-			inode->i_generation = generation;
+			inode_set_generation(inode, generation);
 			err = ext4_mark_iloc_dirty(handle, inode, &iloc);
 		}
 		ext4_journal_stop(handle);
-- 
2.43.0

