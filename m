Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589441;
	b=sOA3BXNFIeXzjpqU1qkobQRqPN6OyFwtIYwucLp4ppFVi/yCg+ahkYPiN+uRhKDI1mQF
	 ALHZoBYqvsI86yBTulo5dzIQCHPcr9vfhiduronzEk0ccXNJhWA0QFPKo7WOknnZXjqaO
	 v4qPT0elmn7JBcOPKfCSOQVcZlZ1yg5PFm5PdYAAlWWAXx2QTAbkvfjGH2UkdPKeJ3Lsn
	 2qLKfbDhbLgnOqBGgqe8hywaZ+9uwLSkn9+4hDHkO8f8ITdDH2HfjCVdjOLKsiNYOem6L
	 p323SAtO54ehPHMTJv6OV2BP2tm2qm23FP7PvKutQ42okTJ9EWnZsZpcgV4s3ABHgjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=afhFuJJObyg6OlhgJHlSjlbI9pLBVruWymzJJwdOdqU=;
	b=rX3YVyT19cwTzoMsBG9cMZlBMKO8Kb4EokxGex06oVW9dbzKNj6+TQ44p6YZC1BoRVaV
	 sGkXyIygclEA3ptgcQ81cyW8+wGgFiIsU81+Cg4XBAhuQ337Yf9CUbHXbX6XM3SIv45GE
	 +YAWb7qOCHc3m0+ddqwu3kBO8xIAisFTJhEaBuorBPHdOcFubRcfDNRqm39PbCylLsrl4
	 6Rj0Q12PSZmnxgJkj9Gt7fJ2V2elnp9/8vXnpW8nXtMBd2FlY8C4AxvoHRpuLVWG+DIkL
	 fJfLx8I1aYJytkyIC7IJSegkzcXN3mFbCzaUuEhECSLDG5QzLmN8gfx/Xs5tQD8MspQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kp4d9jtS;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A11D7606A33B
	for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 10:24:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A11D7606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=kp4d9jtS
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f04bea9a93so14249255ad.3
        for <linux-ext4@vger.kernel.org>; Fri, 18 Dec 2026 02:24:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797589440; x=1798194240; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=afhFuJJObyg6OlhgJHlSjlbI9pLBVruWymzJJwdOdqU=;
        b=kp4d9jtS9CpBPHgjwCoVKbwpFMuSoOgQ7DLfM6T4D7kHnnQFm5R0KKCdpphzmWji0H
         BQSjpjP7hOCIRp3hL1tcm3h/SM2A6pAwIUPpS4oAx3tlIxa7sKRG0Ek83H9ZajFuVv+O
         KvloVkKUwfg6c+Eq89oK2H6R3XEeJcNszBb9n8BDQwcF17Fik4KRPIT3zMYopFz2Fnxi
         14tn6QVeWph+YQp/oUDEifQvwW3cYbN4OcL8iV5nWXDlzVU9jbwOr9vvKlsiODQEsxsz
         RwT2505EuGp/r7N2IXX77JZQE+vQxMayuTHtrxSVPVwzldGUQlEYxzEJjfx27bOlDwgc
         K+5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589440; x=1798194240;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=afhFuJJObyg6OlhgJHlSjlbI9pLBVruWymzJJwdOdqU=;
        b=leq6aJU6i9hG7FUzGdigSX+pCmhfU+obFaxE8meAfxOM8b+9y5sqsSTVNMH9RC76cX
         VU2MHLgPfzIb3rpl7IPYaVPs2imF2T/zynJqp4j+x6j+udXB/8eHrH1ikzTG8NcH85bb
         Hlwo+E+yDEsxZ5yD5BL0AWu5UVcC2DC/d9dcUD82wGXY0AOBaYyGl0MLdlf9H7gtzs2h
         zqlDGQYyC+2oDwivZ20Qy8MxQ7eR0wqPRooFw2zwyxvAFPZs8FoMku/xbGmI2Vq0fgct
         WJh0EnnCJWeMGjVw+g1uWmwAIWul7u+DQpz7eIJ4Z/5Q4N4uuyQW5OGcLou0kmlkehmA
         JU7g==
X-Gm-Message-State: AB4q+uFjoXmLuEAKGT0FQTsQaILinno/lumzFgXI8D8cTKMsoT/9S9z4
	9LyevOeyAudiJMIa5mpFQtr9UBgx/gYfWMWePSuurfISqxw+IyvE3waPof2/qf0TngbBbdYRYkk
	665cMX6g=
X-Gm-Gg: AZFdTZcbY9FQmF9kHwIAzEPLpOk7tpCEIL7EMW8NklkWpS9ZA0IBvddpRnJnDxWalWE
	k6sDqFzD78DWe/AqSga6ZbwEkfvL9PIlx74GvKK3ZTLh2brFQyIRea0T6fGP8lEnArJ7++oV1PB
	j2p+k2W4bhVpbrb5X13IsTAwI99UUJywJOY/3BIq0tYKI0Je1bj79fG0RicAPJnO4LzYw+8bNS0
	WHyn/c0e3L8dS0mhQu5D/Dtd4zKt+Jn43utFwp7RdooCcC7ypWJ/0heuqBCGI4xq1mrff+SH2xt
	havGT9QIeRIxSpL1T/2Pi9/JhZZzrHeRW8zR8GXKwk0tLhqauXGZBBqaZlXoF58ThEoy5ccZqfU
	+yJSXgiBtFhaRpN613bNRfNlpcV31Cs+5Fphxu/MHdsnPHHKM6V8uteHJ+DzddajDTF2k5eM6lw
	lLbJSEOpEY1YJ6ys3JHeYKPMG38T21EhrGt/krKES0kdEjFNd59HMcP20Cw12ciYhufzqnKqv9e
	FGSPy8AWtk3EiQSS4iYVbyFDv9kKXCJDN0VgV1wkuWHDX3CC6FVV++i/7UN3MGlL1temc+mzn3K
	m+KUggGcfn0d4k+HhzfIByyN5Z4/1H5NoYDPNkzz/Xq58zfhJPQTlXbh
X-Received: by 2002:a17:902:dacb:b0:2f3:fe85:1a2 with SMTP id d9443c01a7336-2f548c7792emr46201435ad.23.1797589439959;
        Fri, 18 Dec 2026 02:23:59 -0800 (PST)
Received: from localhost ([116.132.239.157])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ba0d91sm96085765ad.53.2026.12.18.02.23.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:23:59 -0800 (PST)
From: Julian Sun <sunjunchao@bytedance.com>
To: linux-ext4@vger.kernel.org
Cc: tytso@mit.edu,
	adilger.kernel@dilger.ca,
	jack@suse.cz,
	yi.zhang@huawei.com,
	brauner@kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-xfs@vger.kernel.org
Subject: [PATCH 0/3] ext4: clear dirty folios during writeback on shutdown
Date: Fri, 18 Dec 2026 18:23:50 +0800
Message-Id: <20261218102353.2641547-1-sunjunchao@bytedance.com>
X-Mailer: git-send-email 2.39.5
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

Following the recent discussion with Jan and Yi, this series clears
pre-existing dirty folios during writeback when the filesystem is in
EXT4_FLAGS_SHUTDOWN state, while keeping EXT4_FLAGS_EMERGENCY_RO
behavior unchanged so users can still read and back up dirty pagecache.

Patch 1 fixes a 32-bit signed/unsigned comparison bug in
iomap_writeback_range() where a negative error from ->writeback_range()
(such as -EIO on shutdown) spuriously triggers WARN_ON_ONCE() and
bypasses the ret < 0 return path.

Patch 2 discards dirty folios on forced shutdown in the legacy
buffer_head path (ext4_writepages()) so they become reclaimable.

Patch 3 handles the buffered_iomap path (ext4_iomap_writepages()) by
allowing shutdown writeback with dirty folios to run iomap_writepages(),
matching XFS's behavior.

Tested in KVM across default (delalloc and mapped overwrite),
buffered_iomap, data=journal, and errors=remount-ro mounts (verifying
that dirty folios are cleared and reclaimed on shutdown without memcg
OOM, while remaining pinned and readable under EXT4_FLAGS_EMERGENCY_RO).

Julian Sun (3):
  iomap: check ret < 0 before comparing with rlen in
    iomap_writeback_range()
  ext4: clear dirty folios in ext4_writepages() on shutdown
  ext4: clear dirty folios in ext4_iomap_writepages() on shutdown

 fs/ext4/inode.c        | 94 +++++++++++++++++++++++++++++++++++++++---
 fs/iomap/buffered-io.c |  4 +-
 2 files changed, 91 insertions(+), 7 deletions(-)

-- 
2.39.5

