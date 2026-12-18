Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589446;
	b=cvgPlDihZFdAF27KBzgGcbRW+17Tm0Uaw5YJJR+zmlSgu3cDTuxSoDViuQ4JZLWgi6Se
	 A6iP2IunCzwjS60V+QLBwRtjDMXbSX8CCWvgAfsY8gv6Q1as4SKaFDUw0ryFfOjiG0tf3
	 auht1RDFX6KvWTcj5kRp2Y8NDut963V8YsM+5zl8Q8FMI4ne7fzO3I8qlqawlF6adbJdH
	 0lQ1/aOrmR1Au9QxTJLAVXtReANFgoJ8eILHRwVO7xBkIGQ3wcqrInRkK92U7mdF1JHqC
	 Z/Dugz/0xkUS0kIynxKmCIEWgxbnZhcnvWBdE2PBmhGPRC9Pz3IlQcob41verT/5SKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589446;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=r11tnWizQpWViZZTox0/se5DCuPZ8jC3fxkDf2Ux5Vc=;
	b=jNg3n60bKk6cepP3V1IDGy376xDxCo8g1bCap7ap+BJ1suVyXmQvAS5PCnbnnDlE8jwX
	 3ZKvLndjPOc4OhSdbJ5+ykcw8fxRfjPf2qdrYYF6qpFuNZ8OslUTUj2lM8QlhpEbyknf2
	 LJRdqWc5larZPUIkG9dPTEtWeuIFseVt7W1VYt815/4bDZ45kxHwaBIG2WXJTLA8PnMgX
	 TrS7COxMqnY5HbqyBR2rcAQ+lp8P6Bu827P+5S3tCOfM9VGY51FHH3fNjFRNeLeOCDGpi
	 dj6AAb0BlCHAuyO+vLyze1eAqfLtew4XKuCMwNq/d6/XdCME/ohOBgNJH3sOhpre3Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GAZWXGVi;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22373606A336
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:24:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22373606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=GAZWXGVi
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so1159348b3a.3
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:24:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797589445; x=1798194245; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r11tnWizQpWViZZTox0/se5DCuPZ8jC3fxkDf2Ux5Vc=;
        b=GAZWXGViPRMqn9sZ3wjtJbw1omZQaANkVeqzW5S/ibywOvWn65QRpBwcKjvOvvyFwd
         ffUb2y4/HLBnbpgvZEXOyGMMON2yo5JU+NdsR+C5C9hFfGLnCbRn0o0QL+wR06YorAcl
         Nk1tb1lNZCcqkYph9tWDYrUko4Osg/ohifZkTrSWYkOyxXMqRMEGhntfdNbWjS8k0LSx
         fChPf8MXIUOiU5W2ZTPLOZ2ns4VwkVayysBMRbmOCRo+UOCfOpavHLMq36XRnQ/RdKGd
         aBetLtUvFhjHUouEamhiQOHHPUJIQPaOAR6khh4jfP99y6tJZaAOzavCHBe7xjYUvCtR
         vMyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589445; x=1798194245;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=r11tnWizQpWViZZTox0/se5DCuPZ8jC3fxkDf2Ux5Vc=;
        b=thRxvls75dBU+aFa84fjVE+mRKjV8wELt/gmDDIrDjfxGQIZtr06bCH28zHh0vlmJM
         5uUq/gNIonXFUcWuADdFPzkJl6Bw0loCgacD6anPWyMR9+D2ev0j3RwJ1+npu01Os1+E
         ibwtYzlWzZaUXzEp0FNHw17Eku3dLEquxtOQEKTDEbS84yUUnELP9Z8I3othyZA60lwR
         3xI2WHJrmR2AIrjvzgc/SNaS4tRAjNI0aBAO/E1+th6zaANpIQdwDjjFVunqlHNsS257
         bIKOH614NKAfk4cEkhVlGTfYfyiRrTsd7SOH+3yKV6limrma6r1e6C4sndFXo566ZlO5
         uInQ==
X-Gm-Message-State: AB4q+uG2u9wn/AnuYnK2SNbnaXRBKYI7QvTkB3vwtwlTpILNMobkvPU8
	kvl24c6MM/exibLx+gv0Upm04/eSynx5XZAUatP6c7c5h7ifjy4HRQAkLxFDZItoQUOeqR33SnO
	oY4Y7a2A=
X-Gm-Gg: AZFdTZc+A78/jBpPiOpo6l0YTC8ugBbHp4biwoV0bVJbPkaAAlwa242C3EAnoCrMKTo
	BIX4JMY/yYSamPJJjf+yDPrbBH0KGUNyWOwtMpv6RbWJFAcqkFiesCuxArCY+CR63lxzVVqZ3Li
	IWO9I5M239PwyOZJCHlKRG4fGUe9WZgkXwWgN4WUCMQjPX2nmUQUgbzx/qyMaXMLs1DPwVFPQV/
	TSkMv1wBE1WD9y+mz31GW1xCg26O8OjI5ab/DVCYZslEhVXDMDIlUN5rk/kN6cazd3tRMhWuoO4
	Qy6CxP2K/Zj6gN0W0yiYpkP8Qin//fLQjtD99YegMJSJTmxUCohuBXfUQeA8Crftc8QRF5AfVlJ
	vL5w671lHkFzza7YGRudhaOkDO/LX4HhsvjRX8q6tgmo0YQOuKzMUiCSAJ4kDw6CPLzL1K9l8BK
	5Qc8vdtl03BPQDJMIu/h+b7v4Cvv36ghfkv9saw+ESs1oiKnEdh36N/GsS85wu6qS4qOmsDpWMG
	S84mdGbCeqBmsVSsuxWDcqOeMnNNVO4Iech0eHIHjajofwl3cQTBbXgkNK/qWu9+QTjvmroNqNn
	L4pFdwfosZze9h586FaCxwA/sQPysIUCk/qGqWt9aTtkrJMsuEMxRSY=
X-Received: by 2002:a17:90b:52cd:b0:3b5:7d1d:8842 with SMTP id 98e67ed59e1d1-3b96ffa5d5fmr3932662a91.40.1797589444974;
        Fri, 18 Dec 2026 02:24:04 -0800 (PST)
Received: from localhost ([116.132.239.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b950d5bc7csm15223995a91.10.2026.12.18.02.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:24:04 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 1/3] iomap: check ret < 0 before comparing with rlen in iomap_writeback_range()
Date: Fri, 18 Dec 2026 18:23:51 +0800
Message-Id: <20261218102353.2641547-2-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218102353.2641547-1-sunjunchao@bytedance.com>
References: <20261218102353.2641547-1-sunjunchao@bytedance.com>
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

In iomap_writeback_range(), ret has type ssize_t while rlen has type u32.
Currently, WARN_ON_ONCE(ret == 0 || ret > rlen) is evaluated before
checking ret < 0.

On 32-bit architectures where ssize_t is 32-bit signed, a negative error
returned by ->writeback_range() (such as -EIO on filesystem shutdown or
-ENOMEM) is promoted to u32 in ret > rlen, making the comparison true.
This spuriously triggers WARN_ON_ONCE(), renders the subsequent
"if (ret < 0) return ret;" unreachable, and overwrites errors such as
-ENOMEM with -EIO.

Check ret < 0 before validating the positive return length against rlen.

Fixes: fb7399cf2d0b ("iomap: refactor the writeback interface")
Cc: stable@vger.kernel.org
Signed-off-by: Julian Sun <sunjunchao@bytedance.com>
---
 fs/iomap/buffered-io.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/iomap/buffered-io.c b/fs/iomap/buffered-io.c
index 5d789655b860..9e72ab9d56a1 100644
--- a/fs/iomap/buffered-io.c
+++ b/fs/iomap/buffered-io.c
@@ -1926,10 +1926,10 @@ static int iomap_writeback_range(struct iomap_writepage_ctx *wpc,
 		ssize_t ret;
 
 		ret = wpc->ops->writeback_range(wpc, folio, pos, rlen, end_pos);
-		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
-			return -EIO;
 		if (ret < 0)
 			return ret;
+		if (WARN_ON_ONCE(ret == 0 || ret > rlen))
+			return -EIO;
 		rlen -= ret;
 		pos += ret;
 
-- 
2.39.5

