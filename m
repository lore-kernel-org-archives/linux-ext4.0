Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322371;
	b=CoUYcRWjUp3YEiPqF0TZ9TAAfrEHVjcdSIVJluQQ5RZjxtIm614ZIYQ6O5RaTV0zh1VO
	 tZU/FCNxcbvDX986Fo+60fLSLdvXmyiJUewZj3tKdzWTLBge5rYPW66Eb0wM7suRu438o
	 6WuQ7b91+EWNE6/eoBdWsLR/0HcaChHgWWNypbJExzYaqxVohukp3sIR3vR4qL0xdvCoW
	 rDnRR66xiCrsFCifwleGVTSyhUDlb7Xg+SFAIrzxeRO6q4C8M3uVWK0KWoKzguOIC3Ma9
	 mUb2rp0jX1ig4ryb8odLzLj1WOUBVYB8hRSHfotWL6AawCsH2JwYbyxumLzQFlwL8dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
	b=F000ywYZn5elRNvyijR1FZZ9udhHQTUx6+kAqyQvHoXojOOqX2BdJKYdYQjoVIrZdq9t
	 1Tz1KelIZ/TwspHrczevwAuWoIzafV852nC56VKZmLX+D+ZodD1xjrdooMZXk0NCmpPPA
	 VnFkfA5cuGfyzjyT9RDqPkhtNEQPgpC++u+EKl6G1LjJCNMxpf0vjb2OfhGZVc2IokYYE
	 r4huCA72mKp9X5yORrDi/jjPOpM8CkUUEU1nQmdIe88Vf2AmKQ0HlImKBU9RdJAAqxLhJ
	 eO6wLKB9HIFv+7jpdCLr/TLf+mke2vLQYVeO/ILOgfhCN6kIpLsAIdIu1TwGSvdPL5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb635R+f;
	arc=none smtp.remote-ip=74.125.229.7
Received: from mail-dy2-f7.google.com (mail-dy2-f7.google.com [74.125.229.7])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D8A60A2603
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 08:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D8A60A2603
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pb635R+f
Received: by mail-dy2-f7.google.com with SMTP id 5a478bee46e88-387362aa672so88171eec.0
        for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 00:12:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797322370; x=1797927170; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
        b=pb635R+f6DFdABWzAguiLzqmZGd/PRCoRCNNBY80hI8buDpqqGSs3YZnE6+a6cm/s1
         tLaV3yAhc0B5PqSREo92UhjNXcjRPxdzdr2tXMdTC3zUHC0QQPCt3c5JQi45kkx9fQpI
         NcoEqEsz6JwTVOjfyj3x2m59agat/TeFamcsUFzGM5eDyGQbEzCmiYbd3TXZPJtp9r+K
         bP2Vvf4yIfNPAYb26LY25lYbz1msu6fWCuxwszd4WjPnUFcM4/R+um8+iKDSV7q+LfRd
         Jmt8Tj6RjiKumkmde1axgnTzfy7i0/W7KHR+tvOCT2lwjfYNXjotYeq3/FoR4cL16Yvy
         oSkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322370; x=1797927170;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xRS7Y09y7nZnMjLGZ9/Jzzc8gFeFnFnocB81o7Bm9HY=;
        b=waHDWER9VqYWuVFfZag6knRPUOWLUUHgM+V5qN1WaFV4E0dGLpXIoh+kiN4YUedIFt
         kz1T+7X1jUIjffnhCJGFCYzWNdOeaVajiXNLmfrkez3j8+Yxz2UbVwaCb8MO74lKs3/5
         Z8btp7cYYPzXzlPCR9cACcwyOr9sdLtC7vH5czxrUxiYKz4kLynwy0Bz/3j1ZKf9uaNz
         L/OKrok2ogYhJxFwNVuktex4WHxfdezMV4rnctikZV8tdD6AozFF/krzjp7DVZTqwo2g
         OnfUU6H7gqQjGYF+PcacOk/N6WS7NQ7fb85isNf6a8u0vd4Gk4t6/HWOBXzqsnk0GkFW
         DpVQ==
X-Forwarded-Encrypted: i=1; AL+hErGz69jrgQ6wmFDj3N+09G46y4ObdNpg2quTp0zuNI3KhGqLWIAPHs/iMGvDBrX0dbld7s6SXj+sPWOg@vger.kernel.org
X-Gm-Message-State: AB4q+uH4TRzwBDSSsBJ57m9B47NwYL4vkqYOv966YMVV91ao98tFyFIP
	jAJTy2DE9uQNSKu1GsLhlfR6eJPcjj3eMoDTT+ivYzl13EgnRzRALjeC
X-Gm-Gg: AZFdTZeVIOXFbh+ii6EIRSWOBl66EL2+id/yEWqfjuB+V1BLGXQv8dPbMAtIPa4IYDO
	FT9pEK80pa7iEqVdspWWbT+W7KtJBlFSP3GvICRfZ2FDomVVJAukXR70OIgg8I3pHWIHJTkkZXG
	ambkgn0I19cLzRdA6YPCGGKwq+MeeSNBaVyd0A0AxpTTCepyNpaahK4Y5kfD+HKNmGdDqwpF0wr
	bXWxH2lK2pRxnEoB03QoaU9OItkSR56QFbMEpy3MuZ9i/2ArhoYjc3NMxNcZoFechgOMTCfiDjF
	aMDgW14lMp4sZIP3DUrpR5AJ/CwNdGkc5hFCQHnB/FIPgqq4Elz6s7Z7nf91i3mqapHKqM1iqWj
	kgPxo6xG9OVroDX96wT8CvXUjWGubc0m8UYbPAbfiEP6wy4NxFxPT8J5Xbk0uT0pANeVvCIJ25/
	mIFe+7DOs27XCifAuMNJ+/C7Fsw8ySkHi60/E9b0jFQB/GzXlwh17JZkfxZ7jlXU15kC/8TkDVd
	FtKokyA3A+i/2GxAqG3dveM2nJjwPjwQ7J82bAueYI4xTxYDN3tqghDaN3VzEZUitIbHZjzXUL0
	+6Lg35aBiZ1bL2HdJe067s9It+xi9LllRwBmL6UnvvK+QJcuGhZ6XVNRN1bNVBG2eZZ6m8MpiYQ
	z2zIlGaRLRtKA4Rz6vl8Dtfygy/yZV/wnoQxBAHVPcVgjh1r1tWiCOXgKmFI=
X-Received: by 2002:a05:7300:4350:b0:389:cb97:4b9b with SMTP id 5a478bee46e88-389fc807428mr11348435eec.5.1797322370124;
        Tue, 15 Dec 2026 00:12:50 -0800 (PST)
Received: from localhost.localdomain ([76.91.113.9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419cb72dsm3340554eec.8.2026.12.15.00.12.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:12:49 -0800 (PST)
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
Subject: [PATCH v5 4/9] filelock: reject changes to delegations pending unlock
Date: Tue, 15 Dec 2026 08:12:26 +0000
Message-ID: <20261215081231.96219-5-dennylin0707@gmail.com>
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

generic_add_lease() lets a holder change a lease it already owns before
checking whether a new delegation is blocked. A holder can use that
path to change a delegation marked FL_UNLOCK_PENDING while a VFS
operation waits for its return. Each change wakes the waiting operation
without removing the delegation, so it goes back to waiting and can
wait for another lease break time.

Return -EAGAIN for changes to such a delegation. F_UNLCK still takes
the removal path, which records the inode before clearing the pending
break.

Fixes: 1602bad16d7d ("vfs: expose delegation support to userland")
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
---
 fs/locks.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/fs/locks.c b/fs/locks.c
index 640117dad3ca..62d89d133ef7 100644
--- a/fs/locks.c
+++ b/fs/locks.c
@@ -2085,6 +2085,9 @@ generic_add_lease(struct file *filp, int arg, struct file_lease **flp, void **pr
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

