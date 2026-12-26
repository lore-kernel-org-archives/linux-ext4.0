Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798291810;
	b=c5VbE/b94ho1Vspnvd6qp2EDMEp3sAaRaq5VHVg2zt10Zj8+j5AgcaSfzwX6yZhZkO07
	 TAFYil+h7Hg09WaJQIDOw3wLWLKoI3UGsrqYwFgqOMz164ZSNDHm4QgAC1Jvp4ZI3WnLb
	 gyzl3HG81FNoS9KwY9+XFFs3Ro8Mw3end0L9dx9kbmn5NRg2u2EC5hhYq8EKea6XxDxB1
	 yRCOWOdh6dyuRzssHFulL2CiCHdbdKfpJxD8mXenjRt7kwS0FzH/x5saV4miE98eiuNaz
	 +vqpVh8Wtt56C1oDfV3DMhy4A/T6P0DpSq/LNaP5Zctby7zRZJlCLpNPyJFpSeV/YDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798291810;
	h=DMARC-Filter:DKIM-Signature:X-Pm-Submission-Id:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7tY+94uhm4e2G8n3RnIs5hquZQrSCC0bB6T78+6pv0o=;
	b=FuEk2SNJD0jBo/LWxWWYKAsgGxPpKPrFG3h+/HzeLF8Wwxggb7PS9pyGT1mNCYujjhq5
	 urqXxfJO9e6n59J6X6aGCdscHOytdGHxuMXlGmlXOzR7KdlE7kRND0rOTpYNEMIHnR5i4
	 nhFAElBihk+NEzA8I0k0zBaz1FXB+dDUEVAsCUIcuHm4IZhI1Ta5nnrQcwk1c6YB1oxO/
	 fNGTKAGtf6eLEq6Stvkl+tRXZyeNYAHAr3TzUgCFoxZdrvsSkU9QKGL4P/IfNthVl566E
	 fKsB7Y2CXBaRv3y07vZ9deLUAYfWVgoMMqD7s5BXvMRVeR2wYmCFmxsOM6LJCHTqiwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Bhsawley;
	arc=none smtp.remote-ip=185.70.43.171
Received: from mail-43171.protonmail.ch (mail-43171.protonmail.ch [185.70.43.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E228606A31A
	for <linux-ext4@vger.kernel.org>; Sat, 26 Dec 2026 13:30:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E228606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=Bhsawley
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798291806; x=1798551006;
	bh=7tY+94uhm4e2G8n3RnIs5hquZQrSCC0bB6T78+6pv0o=;
	h=From:To:Cc:Subject:Date:Message-ID:From:To:Cc:Date:Subject:
	 Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=BhsawleyZfIoZP1+KPno9QOinZ3QoTInerCo6uBii9mjldNfBRH8/GBVBE5lMr2Ys
	 S+AEfG+3dsodB8FGl6oaexuzsbkaROa5CTSSoJdj/xmyv1QkuVaxANDHyfJgg1RnT+
	 KrSUpIL0DFm/2bww9ubbtHju5kScJ4zTyBGPJcPK9aef5mEU5nHV1U3Kuhjot1spgk
	 UjBvFg16vwqkkHW8djC7ih0PvlFPLyNLEU+zMqe41kI6JoRUWVJ+dP/kpKvj3fcAw2
	 WDeZQfocILakSzGkXXqLYZ/mUrc21+9V3+qkxaJK78h6WiaHyUPTBdsLHvVr5p0RHG
	 MULhilq14Drmw==
X-Pm-Submission-Id: 4jxNkg50nMz2ScDK
From: Miroslav Cimerman <mc@raidlab.org>
To: Theodore Ts'o <tytso@mit.edu>,
	Jan Kara <jack@suse.cz>
Cc: "Darrick J. Wong" <djwong@kernel.org>,
	linux-ext4@vger.kernel.org
Subject: [PATCH 0/2] jbd2: fix recovery after a power cut with journal_async_commit
Date: Sat, 26 Dec 2026 13:29:49 +0000
Message-ID: <20261226132951.290114-1-mc@raidlab.org>
X-Mailer: git-send-email 2.53.0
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

A power cut with journal_async_commit and metadata_csum can leave an
incomplete last transaction with its commit block on disk. Recovery
should drop it and replay transactions before it, but this fails in two
cases:

- Patch 1: a data block is missing. Part of the transaction is replayed,
  then the mount fails.
- Patch 2: a descriptor or revoke block is torn. Nothing is replayed.
  e2fsck -p then clears the journal, and fsynced files can be lost.

Both issues were hit with FuzzyRAID, my fault injection tester for RAID.
The patches were tested with damaged journals and also with fast_commit.
Without them, the mount fails. With them, only the last transaction is
dropped and the file system mounts. Patch 1 lists the known limits.

e2fsck/recovery.c has the same two bugs. I can send the fixes after
this series is reviewed.

The patches apply with and without Ted's "Add jbd2 KUnit tests" series,
and its tests pass. I also have KUnit tests for both fixes on top of
that series and can send them.

I used an LLM to help me with this series.

Miroslav Cimerman (2):
  jbd2: drop an incomplete last transaction with async commit
  jbd2: treat a torn descriptor block as an interrupted async commit

 fs/jbd2/recovery.c | 148 ++++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 147 insertions(+), 1 deletion(-)


base-commit: aceadbccd428fb8e6593b27a3091d961f80225d1
-- 
2.53.0

