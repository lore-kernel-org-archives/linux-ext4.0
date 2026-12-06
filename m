Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796596267;
	b=2dkKIJ7hKRGfjEWeaUoPL4ez5lLgicliujQ0LgWXHazfhZhuK0CJjSLfRkU6BTMQLT0A
	 qeIgj3oC4wjuAPJSN3GWA9zQgdjgt7HyC88vSKo3HU7r+lee5kHOlp04KIrAzWwod09Np
	 Rvvvv2qPK/faWrdl8kysZYeRC8zGvFbzH71/924hlmg/wGpWceYWGtI5odBnJFpyxQWad
	 g4rflzhtfeGhEi1pZekNk3i379vM/RCI+0bDpKuOVOox1dPnyrEl5QYnqXvW5TO7PCrVA
	 XfjwgGw/HkRB2vR3sU4CSgYpX19ZQi+oRF4OfT7zEH8ae4DmhFeZ2y/2gudl9mgGl5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596267;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=LKVWcT5I+jqjNnoZ0VGeBaMnEzhlOozO3tqjHAkNPvg=;
	b=5Sbhfh5RXsnx69lj6pIklJ89fvboDz9v95xeTqQeXWRJRgmL9zaVftLYkM8w5c+yhxuJ
	 g1bipyY6Jb/448KfV//pJ1P9ZnhRvJ7DK+vKXr/+vz1l2VSC9NGRTVn3DaqAQfi+xsJCl
	 Y5fjmb/eIOzQcrfjksBcE1shj+PJy3Ezgq7JZ9CdMst/GXCof3i7CscbSAUN7VttFv4OK
	 AnKK/8ZLLx3tPNxJuCMNf1SxAZ38znOmDEhGQ2pcnV7I4YNK5SWrK+R0SlnaddoxvUNYA
	 PFOn20XCll6B1xF/ytXuPQ1skfBck0lhsKPdg1dMQhCHGcor1Dvf6tu385vg4PUNOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlfRQqB7;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4095F606A321
	for <linux-ext4@vger.kernel.org>; Sun,  6 Dec 2026 22:31:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4095F606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hlfRQqB7
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bb9d8e8e90so28516575e9.3
        for <linux-ext4@vger.kernel.org>; Sun, 06 Dec 2026 14:31:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796596266; x=1797201066; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LKVWcT5I+jqjNnoZ0VGeBaMnEzhlOozO3tqjHAkNPvg=;
        b=hlfRQqB7xruzirzsrt0E4+THBn9ylrxOhRu9UOUGfUaZmzrW7tWZqyIP4IHWmZ9ZPL
         d1I1FMRBdfPABIky0gx4inM9VAfsCaJP3xdkjDmZnpj9rxp2m2l5ExIXuK0IAF2SNo+j
         GwIZAeqJO2j2EcQJnY53wFeN6TmXyW2sZfmjyvg/D0o372iDBHiqWGyZqTVTDtkpwMUp
         KUTWfI00BWSCfJNnuXzJGsUyhqO52oGiDOrH5C13jOxXtDDFDZp4IzHysnQU8mKTTNe8
         UkVkcSbJHFpFc8+QcKV2Zqz5ZSO/0X8wbphIgjaYAcOVaME4v0j+qmcQlEP9Uzte4ETO
         b5SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796596266; x=1797201066;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LKVWcT5I+jqjNnoZ0VGeBaMnEzhlOozO3tqjHAkNPvg=;
        b=dzqaHikw8NesF3W0wYOQ5DEeVEYhk2HEKCzjbqId958/BgkBMod8NW37UAqOoWJMOq
         kuAxk79nZn/c1ANyF4YsEKpt2YO8h47nRLqHzIn8d59gB7Pr78sDsAZEqeo4izxeXPeN
         89OMoEW1VomIs/q42skOyZ6vIZCKYus40bDe9W2nu5y5TOIuk+S2ESesiRXRortFMduL
         znq/86CVZJgKEAr885kse1JuKXipWNt6J8tIYIvEc+n8Q2jjhV85WtJHhNYkh5WbqPLk
         dIDe2NTsNYzYaoWeit3CRdjwXmDLV4NHsDzntfpu+ZnsQzh+RvIV5d0gJ0exw+AWi5wf
         hHEA==
X-Gm-Message-State: APuU4Z/7T5yu/1uOF+KmosHiKryIvg8MIsc9thrIq/cLU7EhD2zKICgo
	55rbw+E4BoXO7jLKv83iQFGPPQYUiddgN4uGijzXdLmxzrzfJL696Ev5
X-Gm-Gg: AZFdTZfORYHV1WbMjaBAqCqvBymgHpF2ElF+w4mynHHbFdzKSGyvKdQWEmIdKKN5NRg
	NPw98QdWojA2F9hDgS4QKyEuBHpzQt+m7CZBBMNSyCs4u25R2XGwc5sFng6NKRl+rDCOTux8hKJ
	+Ul8oXrSSgr16IsEEZf4Wi3JptDt83B2q6MwqsJ5Vb50oCfLZim3a9Qs+iRwSKTQLfHsEr4zyaD
	RSx8ouxHiYaTgIZLmGByxcluk6ewwgPoW07smlJI4hy9yZpefk5i5sy6Uy/ZjOsR32t9a9sKIf3
	GeaXoP1tBdhYWMMmB78pep8MsFiKnXgYDO2IRSIM/e+Evrzy5DSIW/EuSVJd7iczPGXvMyHjaNB
	YpcdBiOt3k09VnsQoKrZhra7gkdqbisWh9qBw8i3rveaAX6n9FQWe+MB9QP/XYnqSBy+SdDQ0Ra
	qb+9DDv3JtBs+9KfYsZ/oHqLztPEaQa/FNx/NrEze8s1vOR/shA7l9uMIybgENW4gFqpz8OS827
	baKBLacht7dBslolCYjW2sKvisLdHZNMzCpdpwkGPh3XfmnfXKuUzFjieBWX7HzQV6buojWOh7v
	LYlHcdNlhwfeRtg6aODhSOfa6XwvLTVP
X-Received: by 2002:a05:600c:1d8e:b0:4bb:6687:5386 with SMTP id 5b1f17b1804b1-4bbeb89ba77mr177625745e9.19.1796596265509;
        Sun, 06 Dec 2026 14:31:05 -0800 (PST)
Received: from localhost ([2001:4bb8:19b:27fa:69d7:65fa:80bd:f7da])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf172107bsm67536215e9.1.2026.12.06.14.31.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:31:05 -0800 (PST)
From: Elias Sayed Jamshedi <eliasbrrbrr@gmail.com>
To: Theodore Ts'o <tytso@mit.edu>, Andreas Dilger <adilger.kernel@dilger.ca>
Cc: linux-ext4@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH] docs: fix various typos and grammar issues in ext4/journal.rst
Date: Sun, 06 Dec 2026 23:30:59 +0100
Message-ID: <20261206233059.82791-1-eliasbrrbrr@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix a misspelled field name and several minor spelling, grammar, and
reStructuredText issues in Documentation/filesystems/ext4/journal.rst:

  * "commmit_block" -> "commit_block"
  * "is normal (but hidden) file" -> "is a normal (but hidden) file"
  * "kept within are size of the journal" -> "are the size of the journal"
  * "CSUM_V2 or CSUM_V3 are set" -> "CSUM_V2 or CSUM_V3 is set"
  * "revoke_header_s``, are at least" -> "``, and are at least"
  * "in the beginning which stores" -> "at the beginning which stores"
  * it needs "enforce" this state -> it needs to enforce this state
  * "Consider following sequence" -> "Consider the following sequence"
  * "replay of last inode 11 tag" -> "replay of the last inode 11 tag"
  * "It returns error" -> "It returns an error"
  * lowercase "Ext4" to "ext4" for consistency
  * drop a stray semicolon after "s_feature_compat"
  * remove double spaces after periods and trailing whitespace
  * fix a too-long section underline

No functional change.

Signed-off-by: Elias Sayed Jamshedi <eliasbrrbrr@gmail.com>
---
 Documentation/filesystems/ext4/journal.rst | 44 +++++++++++-----------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/Documentation/filesystems/ext4/journal.rst b/Documentation/filesystems/ext4/journal.rst
index 6e8fb2d..b927291 100644
--- a/Documentation/filesystems/ext4/journal.rst
+++ b/Documentation/filesystems/ext4/journal.rst
@@ -12,7 +12,7 @@ data transaction is fully written to the disk and flushed from the disk write
 cache, a record of the data being committed is also written to the journal. At
 some later point in time, the journal code writes the transactions to their
 final locations on disk (this could involve a lot of seeking or a lot of small
-read-write-erases) before erasing the commit record. Should the system
+read-write-erase cycles) before erasing the commit record. Should the system
 crash during the second slow write, the journal can be replayed all the
 way to the latest commit record, guaranteeing the atomicity of whatever
 gets written through the journal to the disk. The effect of this is to
@@ -28,20 +28,20 @@ metadata are written to disk through the journal. This is slower but
 safest. If ``data=writeback``, dirty data blocks are not flushed to the
 disk before the metadata are written to disk through the journal.
 
-In case of ``data=ordered`` mode, Ext4 also supports fast commits which
+In case of ``data=ordered`` mode, ext4 also supports fast commits which
 help reduce commit latency significantly. The default ``data=ordered``
 mode works by logging metadata blocks to the journal. In fast commit
-mode, Ext4 only stores the minimal delta needed to recreate the
+mode, ext4 only stores the minimal delta needed to recreate the
 affected metadata in fast commit space that is shared with JBD2.
 Once the fast commit area fills in or if fast commit is not possible
-or if JBD2 commit timer goes off, Ext4 performs a traditional full commit.
+or if JBD2 commit timer goes off, ext4 performs a traditional full commit.
 A full commit invalidates all the fast commits that happened before
 it and thus it makes the fast commit area empty for further fast
 commits. This feature needs to be enabled at mkfs time.
 
 The journal inode is typically inode 8. The first 68 bytes of the
 journal inode are replicated in the ext4 superblock. The journal itself
-is normal (but hidden) file within the filesystem. The file usually
+is a normal (but hidden) file within the filesystem. The file usually
 consumes an entire block group, though mke2fs tries to put it in the
 middle of the disk.
 
@@ -64,9 +64,9 @@ Generally speaking, the journal has this format:
 
    * - Superblock
      - descriptor_block (data_blocks or revocation_block) [more data or
-       revocations] commmit_block
+       revocations] commit_block
      - [more transactions...]
-   * - 
+   * -
      - One transaction
      -
 
@@ -94,9 +94,9 @@ superblock.
      - ext4 Superblock
      - Journal Superblock
      - descriptor_block (data_blocks or revocation_block) [more data or
-       revocations] commmit_block
+       revocations] commit_block
      - [more transactions...]
-   * - 
+   * -
      -
      -
      - One transaction
@@ -158,7 +158,7 @@ Super Block
 ~~~~~~~~~~~
 
 The super block for the journal is much simpler as compared to ext4's.
-The key data kept within are size of the journal, and where to find the
+The key data kept within are the size of the journal, and where to find the
 start of the log of transactions.
 
 The journal superblock is recorded as ``struct journal_superblock_s``,
@@ -215,7 +215,7 @@ which is 1024 bytes long:
      - The remaining fields are only valid in a v2 superblock.
    * - 0x24
      - __be32
-     - s_feature_compat;
+     - s_feature_compat
      - Compatible feature set. See the table jbd2_compat_ below.
    * - 0x28
      - __be32
@@ -249,7 +249,7 @@ which is 1024 bytes long:
    * - 0x50
      - __u8
      - s_checksum_type
-     - Checksum algorithm used for the journal.  See jbd2_checksum_type_ for
+     - Checksum algorithm used for the journal. See jbd2_checksum_type_ for
        more info.
    * - 0x51
      - __u8[3]
@@ -324,7 +324,7 @@ The journal incompat features are any combination of the following:
 
 .. _jbd2_checksum_type:
 
-Journal checksum type codes are one of the following.  crc32 or crc32c are the
+Journal checksum type codes are one of the following. crc32 or crc32c are the
 most likely choices.
 
 .. list-table::
@@ -489,7 +489,7 @@ following. The size is 8, 12, 24, or 28 bytes:
        field.
 
 If JBD2_FEATURE_INCOMPAT_CSUM_V2 or
-JBD2_FEATURE_INCOMPAT_CSUM_V3 are set, the end of the block is a
+JBD2_FEATURE_INCOMPAT_CSUM_V3 is set, the end of the block is a
 ``struct jbd2_journal_block_tail``, which looks like this:
 
 .. list-table::
@@ -531,7 +531,7 @@ mistakenly thought. Any block being added to a transaction will cause
 the removal of all existing revocation records for that block.
 
 Revocation blocks are described in
-``struct jbd2_journal_revoke_header_s``, are at least 16 bytes in
+``struct jbd2_journal_revoke_header_s``, and are at least 16 bytes in
 length, but use a full block:
 
 .. list-table::
@@ -561,7 +561,7 @@ the superblock advertises 64-bit block number support, or 4 bytes
 otherwise.
 
 If JBD2_FEATURE_INCOMPAT_CSUM_V2 or
-JBD2_FEATURE_INCOMPAT_CSUM_V3 are set, the end of the revocation
+JBD2_FEATURE_INCOMPAT_CSUM_V3 is set, the end of the revocation
 block is a ``struct jbd2_journal_revoke_tail``, which has this format:
 
 .. list-table::
@@ -635,7 +635,7 @@ Fast commits
 ~~~~~~~~~~~~
 
 Fast commit area is organized as a log of tag length values. Each TLV has
-a ``struct ext4_fc_tl`` in the beginning which stores the tag and the length
+a ``struct ext4_fc_tl`` at the beginning which stores the tag and the length
 of the entire field. It is followed by variable length tag specific value.
 Here is the list of supported tags and their meanings:
 
@@ -703,11 +703,11 @@ state as a "series" of outcomes:
 - Unlink dirent a
 - Inode 10 with valid refcount
 
-Now when recovery code runs, it needs "enforce" this state on the file
+Now when recovery code runs, it needs to enforce this state on the file
 system. This is what guarantees idempotence of fast commit replay.
 
 Let's take an example of a procedure that is not idempotent and see how fast
-commits make it idempotent. Consider following sequence of operations:
+commits make it idempotent. Consider the following sequence of operations:
 
 1) rm A
 2) mv B A
@@ -733,12 +733,12 @@ If we crash after (3) we will have file A linked to inode 11. During the second
 replay, we will remove file A (inode 11). But we will create it back and make
 it point to inode 11. We won't find B, so we'll just skip that step. At this
 point, the refcount for inode 11 is not reliable, but that gets fixed by the
-replay of last inode 11 tag. Thus, by converting a non-idempotent procedure
+replay of the last inode 11 tag. Thus, by converting a non-idempotent procedure
 into a series of idempotent outcomes, fast commits ensured idempotence during
 the replay.
 
 Journal Checkpoint
-~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
+~~~~~~~~~~~~~~~~~~
 
 Checkpointing the journal ensures all transactions and their associated buffers
 are submitted to the disk. In-progress transactions are waited upon and included
@@ -749,7 +749,7 @@ the journal_t structure.
 A journal checkpoint can be triggered from userspace via the ioctl
 EXT4_IOC_CHECKPOINT. This ioctl takes a single, u64 argument for flags.
 Currently, three flags are supported. First, EXT4_IOC_CHECKPOINT_FLAG_DRY_RUN
-can be used to verify input to the ioctl. It returns error if there is any
+can be used to verify input to the ioctl. It returns an error if there is any
 invalid input, otherwise it returns success without performing
 any checkpointing. This can be used to check whether the ioctl exists on a
 system and to verify there are no issues with arguments or flags. The
-- 
2.56.1

