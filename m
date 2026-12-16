Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433667;
	b=OsGKAMF2IqRgtbvi/CBFYAm7M+AQ1lhFr8OJrx8PPQ51fGhFA1+Q518IgwskJ0CBeLXD
	 8AjvgEFJGe+Q7F/FHUlnp3CrUULaW0ltTMUv9+VlfxsLY0Ux2X20JamBMf+abD3SUh+ib
	 AYQOzbMfyttSrTMb9tnJOCd71GjXKhbfWvdMra5/DzhJ6tbs8E+RswF4nE4kgDGjt4Kqf
	 tC9N6nxw+bXHGM/F+gD7maqKTe9BytW8LFac5RD8qei6zcgygXjEdSPwlVmnD7SPbFFZH
	 qnFaVy4VGmSweBiV0++cwlbNL2S6sSaR6L+dFJH381GsBIY7sbFvuq/z+3nTu+64yQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
	b=ULb+v+hTj3PGT9Cx0mlH3PBGPMVbP2lEPlHrtW8AC3z+QsCpaNzcj7LaeuqNgFOsBdJU
	 ZXF+SLSa7wLlQYjKBL1dQAUACKvXioksqgO+cDWb+p6OlcbHMHJu1y9yiioRLYXVwsk6k
	 Hd7i7iLK7yO8B7zRzMyh9rGpWV3pKx6+Ue4c2U1YaRawsmg63NsyCNTwfJ0BL4DRZBBIy
	 AnsYgwZpp9jdR9E3uHnDTFyM0vZ1wIzkok04O7f/Xu+6zpym8iJtFsUJMPTgeY/7EaUzm
	 f0YSvo/uX/vWxVq+PZVneAVdapOyNQ+5+0fARErVBiNA/iMko6cmyvTgzsiYN7or3Kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwHwbICl;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE75B606A697
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 15:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE75B606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwHwbICl
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-389a8a5cb5bso333042eec.1
        for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:07:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797433666; x=1798038466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
        b=fwHwbIClyWBRig6J1yL0LTdQLMF5HWg1vSknC3wr6XsPQEDqUJ12tPUIcqibcj/Lo9
         Bup8g31khWWELalTY2Lght/iPj0F3jqlMLSxWgYY2owe/og/oQBrcAEOXZ+xbaoYK7R8
         0SDgxxR1KK9SYCzu+4glJopX8QNjFUlFkX+OAPbrexSozsx5ozM7P0+LQdxTLmgqEnxs
         tCAc0H79qt97bntktqphuu/0A+tpQkcbGwaxOgdQ6c+ZQnW7HU/ab5MBZHCIJYbmOOsb
         SnpM6L569TvU1VS+ld7hWnT06CTscX8JDKOCl7bjmdUKNLUwOGBYjQWuTW/57fNLCF2F
         rjdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797433666; x=1798038466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=12d8FbOKIcFVSZrUdOCB9TBjbZS5/AfI3yDaEqr6/ko=;
        b=1m5eKpI1Psckd7oucueoK43i7NGtk+D4WC4bFsjCPjx/sTg9YceQaVMf0MEzAExkZj
         ltQGAefLrbAlvPIAh1K9RHw284CoWI4PVbWBZl80LgnWC/NKtzsENIJNkf8A+CnAeDRQ
         S5OAKd290HV/9Z9xia0fLhP6pilv/tD7dqTDSVGuoVKWlq7MnRoAQ6GSTuZA8fFHgMZH
         mQLz3cKCrISQny7xwZ06NU+dcZMfO3jtl5ffhforl/hyFtgOxIff+SyOWeNv7zoMRdLH
         cqr0rOlQuQUXWNrNIi+2gM0zLexuBMP53QTGWJgYfGyMeLorbSNqe6+u8py+U2r4ifNm
         1XwQ==
X-Forwarded-Encrypted: i=1; AL+hErG798182MifwWfPAYna2oRq+vxsRWspJ3K0qNlYWNCs65C2mpjCMIC4Xy3Mn6SMpfBhsci1N428HLmk@vger.kernel.org
X-Gm-Message-State: AB4q+uE2ksnHrCoLTUrvpaalxeTRzq1Hm6QQq0GkxbuaRh6nhCWLf1TJ
	p8HQni/CPN93h84P85vS+W7ZUL68wcm0rM8psBpDYEj8A9iEMEakbeTU
X-Gm-Gg: AZFdTZc1CME/h3WVnEaOKNLMcHPlL1LTiwhgDwal3wmh92+oFHqLmTPqjNdiYJea8eE
	pg9attWYJwLkxJGtvPC6ilTTO7ZY4ahL6AvO81Tq3ph/Xck1g+LgAyTun+IJZIED9Fo6PcZQ28r
	VFpoWhRapfkPLFIhpM4T0HoJnXl8elXoB1voruHjiTUCGWhOUS3V55gpN9nMQSeNr5/5fifk94N
	gVM1frhUF4mkIheg0nIj+HONE+Vt0fb1K9RSWhsD7YDcpDSzay/m8c+jsYoyfASFn0082GHKnse
	MSLBUkxRcpzojZwhrO1QRUHzRdIH/QOH0CoaahafwBmIY9R56V0PZ6wfsaVWnjLfy/Hw+IOJUc5
	KCYHxB9H7ullRX1Z7u4JDVX4UyC6hE1SNXbRm12MhifFL60fMBoEh44l1yG2RaA0VYzjt8mfzxa
	wVvHXGo9x01k6g05yf3+Zuoi5BTLzvOkSU0mUiS3lGLbDQlliJi/3IXD5rWWPzrMoltNLLmo6Gx
	d6CRfV4DWsRINsK9+0vxFcytGEQLqIglW8sYMQYG6smSDr4E19StgoO1oSwwSGgJkXuAjOsKhdQ
	Z2GULezF+P0oO0SdoVIExCYlxin6nmY6ih19/8GfZ/dgXf9Tl9zCIZU6rfn+FWW4w80ynDmQUJ/
	5WBTFp3qcTzb4tzdPuza1Bhq8o5TlgNJ3cxM78skuW/JfYItV99Ql1AP0foY=
X-Received: by 2002:a05:7300:bc10:b0:387:4e5c:397d with SMTP id 5a478bee46e88-38a54377313mr4279570eec.11.1797433665966;
        Wed, 16 Dec 2026 07:07:45 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a6622fc84sm273477eec.23.2026.12.16.07.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:07:45 -0800 (PST)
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
Subject: [PATCH v6 04/10] filelock: reject changes to delegations pending unlock
Date: Wed, 16 Dec 2026 15:07:24 +0000
Message-ID: <20261216150730.96063-5-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records its key before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 1ea8a3809004..3f414a72a51f 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2099,6 +2099,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
 	}
 
 	if (my_fl != NULL) {
+		if ((my_fl->c.flc_flags & FL_DELEG) &&
+		    (my_fl->c.flc_flags & FL_UNLOCK_PENDING))
+			goto out;
 		lease = my_fl;
 		error = lease->fl_lmops->lm_change(lease, arg, &dispose);
 		if (error)
-- 
2.43.0

