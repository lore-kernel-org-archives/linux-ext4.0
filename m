Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322373;
	b=5PCO1+NXrZsKIOW6aSBiuiXRMRT4CPkf/BpW5xnKEw5w1C+nJ8GB7+00hhzmldZB1DZ8
	 0G6Mp8dQ8PhWDcGCyazgG3TCt8rmSXeS7FI+7DllRUDjtjujnd59SWiQz9JxtUmhmfCTb
	 jwuNG6mTbxhBeasITGXsyn2WsYrcT8zPLmMtYgY9kVpux2CgklLz5zeqlvZtQzNpi9lUI
	 Xb/7bkXlI5+V/0a2STR8psCx9EiVz/QQpJpdwvi/oTuiw3GFsDaa+jLUyZolNXnRLzfyk
	 tUE+AiMdQIgvjJefyODa80Ur9p+z4g3LaMX+41Dkv9KOHOvWebbnj4MxYLCkvc6Y/yQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322373;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
	b=CT16GoP69ScYlbwG3AAlvHM2M5Fh/koRWJnGENliG9Tm9hessV2tZlbfro6j7Ewz4Trd
	 nVgGNqev5stsbVpIUocGV4OAxV4hadm4KRbNtInleNJCsqvJRTIV39+Xugr/YmCxMENVa
	 5Qzyc2NIKpcHcvUBl96Lkt7piGNVnZi6wnqIBmJni45Ez0fn+oghbZLU22If2GkelQwoX
	 mnQFLRv0tqUFddvdrpWLR2nBgxtUyA+mzIhw432/vCHJzAPDIyQ/0AWeaLKiVs1ufcweZ
	 TR89UVJahwHun3Az7T/W84eRijYvKvaTH0CNyzKWFESviQLarD2/tMA9hM1EvkJerPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xW2ruRl/";
	arc=none smtp.remote-ip=74.125.229.5
Received: from mail-dy2-f5.google.com (mail-dy2-f5.google.com [74.125.229.5])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30E2C60A262C
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 08:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30E2C60A262C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xW2ruRl/
Received: by mail-dy2-f5.google.com with SMTP id 5a478bee46e88-386a9c93b4eso301978eec.1
        for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 00:12:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322371; x=1797927171; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
        b=xW2ruRl/lQ/fbP0HHdMfAOWWrm3WsgpwFqQs5mzPBaUqnCmAZLR4/mXuQTkH0RiDM7
         6EZ3UEJc8IUsYcVIaA5vzrvIA1eiCc3FAGIjJmR2SdIJdo+AVVivnFbh+q4+Bd0sKp27
         W2E1pnXLahP1iRF5PzLNof18CjqwNpqloRMI+aNQa0CrE6YtiVaZc1J6+40l1JrHD79q
         gXekHREMYrzgJT7wk8n/fGms5YBNUAGpmkfJ7XE5cx2JJx2lkAyPuhOWk4YKKZB0rTqz
         5sjlwlzl/fkSBwonKXqwXeOV+IX6yb7XVWoJvTnh/leWrar3rkplUc03atZ6oekwF+T7
         eaDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322371; x=1797927171;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jeNxosIiFGBWtS4f/hhebjQ2NYyTbs49Ng8POAzASKU=;
        b=p8ykXBmOUAYhICS6fc0XNL6Ah8CDv2UScEOVXFPI+KJOqyx7Wl9KsD3BK+Bi1VsRsR
         EVSIQhbKh96YqEsYFyuSCZmrEKqwmimn8Jlg6Ljc/x+BRNpDuAaYui2a+BKXnwl24aNY
         iQYgri420mU3Vl+uSBC/dR7HqD6l9HfSxpTC2snTT0uHSGeixD4sFdgJtbeo5AJSp+48
         BQz2xT6GdORMhhMmypHzFZ4NSxxq09ClGLsb9Cp9SqmjVeEdFNtJltZRbIl4kdbASO2+
         5dlsZrAxVAkC1adBBhBtaqI4htCInJbqLiWULjuXyvwSWe/xiFhmR7gksex8ejrgQpbe
         LSFA==
X-Forwarded-Encrypted: i=1; AL+hErFlCsGojM38fQwpZmIH+J8KYaVkcGQ2wjv8vb975ULh5+gYwo2yQc1vrJYOPNQoyIiqjS8PCVjNea0K@vger.kernel.org
X-Gm-Message-State: AB4q+uF35nl8dUMPRKKK9bbATaN4L5S0I1aN4B8tIfx6DdtlFlGVMB4M
	+lph+HJe5nOXvnqnInvch5HsspJhh1On9xX7dg39u07aWWasqqzNHUZA
X-Gm-Gg: AZFdTZes3iHyLI8NzdShtcD1VCWvQuVBjDRwiB8bkZ58KOpOzwSujJTjDVWMafjZiHC
	hGJCX+cYaa10/HVVfN4e5DNnH6A1HgRbKcby5d40Fm3yReOm/W7QEnEi/EcDDTjaEDAYnRkCB1h
	P4lz/jn1HIpbgsGPnJmN+c6xGphIpLORaWOOcjVrP8YGTuXFjs/V6HyycaIOMAXc+ZT7gzYBbaF
	DEG8AiAimelwLhpPhLM9YJHVw0EwpihUY+R77FRro54QYZ2o5gMa8NMlAkhvMlRBVTFns4VHtmQ
	fgvBB5EcEMk9JF7JmCitDu36cxBiwEUus+07U9w2M1BZ7LatUWrkArvKzqDAC4WlKRN+W7DTt5H
	cxSBjOS0pcsyzUGbQK5+zMKqlRfIycnrbW6yRd+IF9K37qwheFm+O5eNYKuulw47yJGvjh5yVxo
	IBGXM8OBkv97C5hnpX3fcMcl7GnkBD12yf/u9XWpdA2AKZ9HErKao1mecVqcnfWtMOkzXj3qc6B
	6laI+Z+S8QImt8yBRHrMTWyFS5BNmjw16/CrzKM7omUvEIIPmyeq84BRZ49YjWIqZ3j1qfYqCIQ
	yOhaAanGb5q+FGo2Hluc3sP8DDj3z/c1JCkP48B83TOM8V2q//mAhcHxR41d2h5BB7eLGXVDRfB
	0Ny2pIwfha7jRKbRL/ls8PcDvGWNKdfKDDLapddGgH24OybSJ2rKMYuf9X4Py
X-Received: by 2002:a05:7300:2153:b0:386:e392:5031 with SMTP id 5a478bee46e88-389fc93bf25mr12471201eec.14.1797322371259;
        Tue, 15 Dec 2026 00:12:51 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:50 -0800 (PST)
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
Subject: [PATCH v5 5/9] filelock: trace delegation grants blocked by the bloom filter
Date: Tue, 15 Dec 2026 08:12:27 +0000
Message-ID: <20261215081231.96219-6-dennylin0707@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261215081231.96219-1-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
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

The shared filter can refuse requests from both nfsd and F_SETDELEG.
Add a tracepoint at the common lookup result so each refusal caused by
a filter hit is reported once, with the device and full inode number.

Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c                      |  5 ++++-
 include/trace/events/filelock.h | 20 ++++++++++++++++++++
 2 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/fs/locks.c b/fs/locks.c
index 62d89d133ef7..8faeeb3f0695 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -1585,7 +1585,10 @@ static bool delegation_hash_blocked(u32 hash)
  */
 bool delegation_blocked(struct inode *inode)
 {
-	return delegation_hash_blocked(delegation_hash(inode));
+	if (!delegation_hash_blocked(delegation_hash(inode)))
+		return false;
+	trace_deleg_blocked(inode);
+	return true;
 }
 EXPORT_SYMBOL_GPL(delegation_blocked);
 
diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
index f11284be01ea..b9a04be37aae 100644
--- a/include/trace/events/filelock.h
+++ b/include/trace/events/filelock.h
@@ -275,6 +275,26 @@ TRACE_EVENT(leases_conflict,
 		show_fl_type(__entry->b_fl_type))
 );
 
+TRACE_EVENT(deleg_blocked,
+	TP_PROTO(struct inode *inode),
+
+	TP_ARGS(inode),
+
+	TP_STRUCT__entry(
+		__field(u64, i_ino)
+		__field(dev_t, s_dev)
+	),
+
+	TP_fast_assign(
+		__entry->s_dev = inode->i_sb->s_dev;
+		__entry->i_ino = inode->i_ino;
+	),
+
+	TP_printk("dev=0x%x:0x%x ino=0x%llx",
+		  MAJOR(__entry->s_dev), MINOR(__entry->s_dev),
+		  __entry->i_ino)
+);
+
 #endif /* _TRACE_FILELOCK_H */
 
 /* This part must be outside protection */
-- 
2.43.0

