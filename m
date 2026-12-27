Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798405103;
	b=qKuT7BkMWbsuswg63J2zR0V8L5R8q7zSehnVadFd+CrVr9EP5dVVsRMGxPA7lQQ6OEU+
	 0YS66IKgMuIxx1axaNC4JSXZkHvChnKv8yqCasANgrbfH32LAG6YF2HWjhlEcszLGMemz
	 LkVNl5NKKzxmmgizxoGAXgtO1vqTiBA2OWkX7lCmYUGTLqHZAOA88eMjfANVVrPXB0uX8
	 QR1M5s9uGbof/DjSF3JP11+a0hsfIintrJzTWkLsDa3pO/lyNnirweETIei9/ftXci9Mt
	 7tx3D3M81AuRywVeJQ0lbcLDrcHCShMn3i/mYnuuyc0aiW/WCIk6XW0v6JJ6O643UMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798405103;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Mime-Version:Subject:From:In-Reply-To:Date:Cc:
	 Content-Transfer-Encoding:Message-Id:References:To:X-Mailer;
	bh=dLR6T/9Or5HlQkMSmuu4wB/8dthByuUOJHsr3do9fPc=;
	b=SwRQBFIZKmmGTnOY2AZKuFCMzzue/Wbc014owlWx5kaqyvNV7e68uRRh3q/nJLh1FoWo
	 IO67vwVsOMxMSzdwPDqzzpBx1Mb6GRZGQNwgfsnOwJKW7tmOdcp+Mmd6yFJfuT3hSoIiU
	 PN9OEOng2pTMgHSKVL8loBIk57CbKXzog9SFGqPuNRFk+wClclcivD9Bpgl8TdzyYdju/
	 PGceV1RkTZJNEODwL8141QUCzMpYUTdybKTDbIpQNyn45Z+AQDf5ON3SvT8nAUs2kGPye
	 Dqdt3SVyW6yxZX7ejdYC0wLcL+LDfhNBdb2073Ud7wJUZ7Knc38ogkdQ2f3xthXfFdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dilger.ca;
	spf=pass smtp.mailfrom=dilger.ca;
	dkim=pass header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C3g+KXrT;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAF6B606A325
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 20:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAF6B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dilger.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=dilger.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=dilger-ca.20260707.gappssmtp.com header.i=@dilger-ca.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=C3g+KXrT
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3bbfd658606so2432454a91.0
        for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 12:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dilger-ca.20260707.gappssmtp.com; s=20260707; t=1798405102; x=1799009902; darn=vger.kernel.org;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dLR6T/9Or5HlQkMSmuu4wB/8dthByuUOJHsr3do9fPc=;
        b=C3g+KXrT3Bruwo8+ExZvbf0hOzekyfTzVhN7HHsIEuXETrgzyME4obhuqi6sKUrFnt
         ZwXP4LCn21qDGkBys3lvko8oK5C4Y7lvCrzmF/D/0XMf5O7Uc9l7F7OaScaal9uBRMQX
         I8Ft4PmGwT4RnGSO5hqRkRWSICyUBRZbZSCy8ZLq9yEE3o746Z5Mkc2l5QmddDPmFim+
         lPqaIAZc+g2vjfdeLQRHYcaxPgHvkwWLR4agjDFbIFx3R84GApRb3RPnuNjcgdqNaSqK
         o9GYe9IZtsmFoIuaH1mVxVSkczlyN8ZTxM/e4mj2YCyrgeyWS6bEQL9ygeiGd9g3e0Tu
         K/gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798405102; x=1799009902;
        h=to:references:message-id:content-transfer-encoding:cc:date
         :in-reply-to:from:subject:mime-version:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dLR6T/9Or5HlQkMSmuu4wB/8dthByuUOJHsr3do9fPc=;
        b=ci1InHia348BpqBW5/08PBc5M9f3GYhppQrSpFvh7BvRSuaLyW4gDvCCrNP4KDd3WG
         o5YSd22aQLmLX5fslPwaRuIBFzaisygJY0cqbGtZ0D53bPSJnvQ5wooDEn2JmihN0CdK
         v25qcq7xPh4YZGTzth07AktdRqKosDHDtFjK29L4fq5pEmq+lqAV5vNe+akf7o+Wp8+i
         iNrCvKT7BbQONxA7iBgZA8xgyVMprnyQk1If3yxJlK9aHaP5ARwYQkbg2KCU04z5ZzBx
         T/pME9kkogQTQpC6dIfdMLjGFvaPpvdsIOpyOAlOEEDGlR7gxvyyzoPmud9KYwtZZ5ee
         JsTw==
X-Forwarded-Encrypted: i=1; AL+hErGqQBaCUh38axld0P4suFFajrzyzgRgV5qBm8RINCKGXgbzpyH2gAxRri8CZv+Vuj7NmhvYlQbOkjgR@vger.kernel.org
X-Gm-Message-State: AB4q+uG4rX6ZBfuGn0soewHxz1ypKM23K32deRYnHwFLaWUdZYet0Dj6
	scFF4TYPQCx0zsTK1IkVEgAPSxOxwIxSWoXiHBMSByHsjZmsQxx2/BmXRBWtgE52jgU=
X-Gm-Gg: AZFdTZeG8LIrMpjK7vrIvaOgxKT2BCCNwY6DQ+STcxzt1T4IMmZbAtnd+bI17dvqz00
	L+3CrkJC0cloRxsBoWQtS18OTIZTwKBHBrlz6X49aGI44qhfJGrAzhcRTl2jRmX8yV/PZexvwDJ
	mO8WFTUqnew0NdW275vZXXStrPzZ/UvVd/qrav1yTqYzaG6X7U8Ohcgy7jc5RU8qljrqpIRUsHe
	ZMA29QH5NhbWIRcYXqAO0LA0OgFDqkChvWsXYTcslLI44w6XoKdw4hNwree3Oz42JRTXrctP4de
	ZMOQwAHow515XZdqavHH6RwHIWEZkgj8bhLQaubpL7H0qhim2igWHqSnn8K5NxqyYSuM+R6ooAn
	EPVIhfJk0sj7XBllUmLE0cw1qWVVStLRCDOVs9uwhImbSTOGPM8uZlMW9hQhkVFuaqcJZEe23WF
	iaAyNAZ3QEhT8QUabLUc8cBqknOeL010sxGfXPzDg8flf0O0vfpnnHqknyvexM4It9lVFIN0i2n
	bJNRvaCJkwSL9r2+pGlyE048akOXuSM2BG6tycLtTWm6qW/pQx3sdioXybpAsRi1SlNrT8wqTCZ
	A8B1UTNvOCkhTS+k7Rq+Vi2I229kNXZjkvfNNxQ/pMQVeQwW86XtNZ+7Af/+QulZMQ2ykB64Vzv
	HR1hFwVdHUe+1ssrLbc/4bI/DMzHuJ6sbjymCHZB5oRWGftfLHSA=
X-Received: by 2002:a17:90a:eb03:b0:3b3:cae0:2b6c with SMTP id 98e67ed59e1d1-3bbbb7c28ddmr10610795a91.34.1798405101945;
        Sun, 27 Dec 2026 12:58:21 -0800 (PST)
Received: from smtpclient.apple (S01068c763f81ca4b.cg.shawcable.net. [24.64.171.237])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm21310412a91.3.2026.12.27.12.58.20
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Sun, 27 Dec 2026 12:58:21 -0800 (PST)
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3864.700.51.1.3\))
Subject: Re: [PATCH] ext4: reject inode creation exceeding journal credit
 limit
From: Andreas Dilger <adilger@dilger.ca>
In-Reply-To: <20261227081438.3016431-1-shawnq1@163.com>
Date: Sun, 27 Dec 2026 14:58:12 -0600
Cc: tytso@mit.edu,
 jack@suse.cz,
 libaokun@linux.alibaba.com,
 ojaswin@linux.ibm.com,
 ritesh.list@gmail.com,
 yi.zhang@huawei.com,
 linux-ext4@vger.kernel.org,
 stable@vger.kernel.org
Content-Transfer-Encoding: quoted-printable
Message-Id: <FC00E8F2-7559-405E-A560-D6C69AC09A79@dilger.ca>
References: <20261227081438.3016431-1-shawnq1@163.com>
To: Shawn Shao <shawnq1@163.com>
X-Mailer: Apple Mail (2.3864.700.51.1.3)

On Dec 27, 2026, at 02:14, Shawn Shao <shawnq1@163.com> wrote:
>=20
>=20
> When creating a directory with a default POSIX ACL, ext4 reserves =
credits
> for copying both the access and default ACL to the new directory.  =
With
> the ea_inode feature, the credits needed for each ACL grow with the =
ACL
> value size.  A sufficiently large inherited ACL can therefore make the
> requested transaction larger than the maximum user transaction =
supported
> by a small journal.
>=20
> JBD2 rounds the revoke-record count passed to jbd2__journal_start() up =
to
> the number of revoke descriptor blocks needed to store the records.  =
The
> resulting credits are checked against the per-handle limit in
> start_this_handle().  An oversized request currently triggers a JBD2
> WARN_ON(), and __ext4_new_inode() reports the resulting -ENOSPC =
through
> ext4_std_error().  A normal user request can therefore force an =
otherwise
> healthy filesystem read-only, or panic with errors=3Dpanic or =
panic_on_warn.
>=20
> Add a JBD2 helper that rounds revoke records into blocks and applies =
the
> same reserved and total credit limits used when starting a handle.  =
Use it
> to reject an oversized inode-creation request before JBD2 warns.  =
Check
> ext4's journal state first so an already-aborted journal still follows
> ext4's normal error handling.  The credit check only examines the =
request;
> it does not reserve credits or start a handle.

This is moree likely to be an over-accounting of transaction credits for
what is being done (e.g. accounting 4-5 metadata blocks for each xattr =
block
being allocated), rather than the journal being too small.  Rather than
returning an error for what is a reasonable operation, it would be =
better
to fix the transaction credit accounting for this case.

I pushed a patch series in another thread that improves credit =
calculations,
so that e.g. allocating 16 data blocks for the xattr isn't 16x the =
credits
for allocating a single xattr block...

Cheers, Andreas

> Do not report -ENOSPC or -ENOMEM from a failed journal start as a
> filesystem error; the transaction has not started and the inode bitmap =
has
> not been modified.  Continue to report other failures, such as -EROFS =
if
> the journal aborts after ext4_journal_check_start() succeeds, so the
> configured filesystem error policy is still applied in that case.  The
> journal limits used by this check are fixed for the lifetime of the =
mounted
> journal, so the preflight check requires no additional locking.
>=20
> Fixes: af65207c76ce ("ext4: fix __ext4_new_inode() journal credits =
calculation")
> Cc: stable@vger.kernel.org
>=20
> Tested: build of fs/ext4/ialloc.o, fs/ext4/ext4_jbd2.o, and =
fs/jbd2/transaction.o.
> Signed-off-by: Shawn Shao <shawnq1@163.com>
>=20
> ---
> fs/ext4/ext4_jbd2.c   |  2 +-
> fs/ext4/ext4_jbd2.h   |  1 +
> fs/ext4/ialloc.c      | 12 +++++++++++-
> fs/jbd2/transaction.c | 23 +++++++++++++++++++----
> include/linux/jbd2.h  | 23 +++++++++++++++++++++++
> 5 files changed, 55 insertions(+), 6 deletions(-)
>=20
> diff --git a/fs/ext4/ext4_jbd2.c b/fs/ext4/ext4_jbd2.c
> index a52998c709da9..0e0cad488750d 100644
> --- a/fs/ext4/ext4_jbd2.c
> +++ b/fs/ext4/ext4_jbd2.c
> @@ -76,7 +76,7 @@ static void ext4_put_nojournal(handle_t *handle)
> /*
>  * Wrappers for jbd2_journal_start/end.
>  */
> -static int ext4_journal_check_start(struct super_block *sb)
> +int ext4_journal_check_start(struct super_block *sb)
> {
> int ret;
> journal_t *journal;
> diff --git a/fs/ext4/ext4_jbd2.h b/fs/ext4/ext4_jbd2.h
> index be54e93bde0b1..5fbe5518847da 100644
> --- a/fs/ext4/ext4_jbd2.h
> +++ b/fs/ext4/ext4_jbd2.h
> @@ -180,6 +180,7 @@ int __ext4_handle_dirty_metadata(const char =
*where, unsigned int line,
> handle_t *__ext4_journal_start_sb(struct inode *inode, struct =
super_block *sb,
>  unsigned int line, int type, int blocks,
>  int rsv_blocks, int revoke_creds);
> +int ext4_journal_check_start(struct super_block *sb);
> int __ext4_journal_stop(const char *where, unsigned int line, handle_t =
*handle);
>=20
> /* Note:  Do not use this for NULL handles.  This is only to determine =
if
> diff --git a/fs/ext4/ialloc.c b/fs/ext4/ialloc.c
> index 3f24063d50e80..0d8e93993cb67 100644
> --- a/fs/ext4/ialloc.c
> +++ b/fs/ext4/ialloc.c
> @@ -1084,6 +1084,15 @@ struct inode *__ext4_new_inode(const struct =
mnt_idmap *idmap,
> goto out;
> }
> nblocks +=3D ret2;
> + if (!(sbi->s_mount_state & EXT4_FC_REPLAY)) {
> + err =3D ext4_journal_check_start(sb);
> + if (err)
> + goto out;
> + err =3D jbd2_journal_check_start(sbi->s_journal, nblocks, 0,
> +       ext4_trans_default_revoke_credits(sb));
> + if (err)
> + goto out;
> + }
> }
>=20
> if (!goal)
> @@ -1165,7 +1174,8 @@ struct inode *__ext4_new_inode(const struct =
mnt_idmap *idmap,
> ext4_trans_default_revoke_credits(sb));
> if (IS_ERR(handle)) {
> err =3D PTR_ERR(handle);
> - ext4_std_error(sb, err);
> + if (err !=3D -ENOSPC && err !=3D -ENOMEM)
> + ext4_std_error(sb, err);
> goto out;
> }
> }
> diff --git a/fs/jbd2/transaction.c b/fs/jbd2/transaction.c
> index 85d84d909f785..5555c70a4d214 100644
> --- a/fs/jbd2/transaction.c
> +++ b/fs/jbd2/transaction.c
> @@ -194,6 +194,23 @@ static int jbd2_max_user_trans_buffers(journal_t =
*journal)
> journal->j_transaction_overhead_buffers;
> }
>=20
> +static int jbd2_check_start(journal_t *journal, int blocks, int =
rsv_blocks)
> +{
> + int max =3D jbd2_max_user_trans_buffers(journal);
> +
> + if (rsv_blocks > max / 2 || rsv_blocks + blocks > max)
> + return -ENOSPC;
> + return 0;
> +}
> +
> +int jbd2_journal_check_start(journal_t *journal, int blocks, int =
rsv_blocks,
> +     int revoke_records)
> +{
> + blocks +=3D jbd2_revoke_records_to_blocks(journal, revoke_records);
> + return jbd2_check_start(journal, blocks, rsv_blocks);
> +}
> +EXPORT_SYMBOL_GPL(jbd2_journal_check_start);
> +
> /*
>  * Wait until we can add credits for handle to the running =
transaction.  Called
>  * with j_state_lock held for reading. Returns 0 if handle joined the =
running
> @@ -325,8 +342,7 @@ static int start_this_handle(journal_t *journal, =
handle_t *handle,
> * size and limit the number of total credits to not exceed maximum
> * transaction size per operation.
> */
> - if (rsv_blocks > jbd2_max_user_trans_buffers(journal) / 2 ||
> -    rsv_blocks + blocks > jbd2_max_user_trans_buffers(journal)) {
> + if (jbd2_check_start(journal, blocks, rsv_blocks)) {
> printk(KERN_ERR "JBD2: %s wants too many credits "
>       "credits:%d rsv_credits:%d max:%d\n",
>       current->comm, blocks, rsv_blocks,
> @@ -480,8 +496,7 @@ handle_t *jbd2__journal_start(journal_t *journal, =
int nblocks, int rsv_blocks,
> return handle;
> }
>=20
> - nblocks +=3D DIV_ROUND_UP(revoke_records,
> - journal->j_revoke_records_per_block);
> + nblocks +=3D jbd2_revoke_records_to_blocks(journal, revoke_records);
> handle =3D new_handle(nblocks);
> if (!handle)
> return ERR_PTR(-ENOMEM);
> diff --git a/include/linux/jbd2.h b/include/linux/jbd2.h
> index 94f71291ba1fb..877c1308f799e 100644
> --- a/include/linux/jbd2.h
> +++ b/include/linux/jbd2.h
> @@ -1523,6 +1523,22 @@ static inline handle_t =
*journal_current_handle(void)
>  * Register buffer modifications against the current transaction.
>  */
>=20
> +/**
> + * jbd2_journal_check_start - check whether a handle fits the journal =
limits
> + * @journal: initialized, live journal
> + * @blocks: requested buffer credits
> + * @rsv_blocks: requested reserved buffer credits
> + * @revoke_records: requested revoke records
> + *
> + * Checks the same per-handle limits as jbd2__journal_start(), =
including
> + * converting revoke records to revoke descriptor blocks.  Returns 0 =
if the
> + * request fits, or -ENOSPC otherwise.  The check does not reserve =
credits,
> + * start a handle, or check the journal's health.  A subsequent =
journal start
> + * may still fail for other reasons.  The journal's credit limits are =
fixed
> + * while it is live, so callers do not need to hold j_state_lock.
> + */
> +int jbd2_journal_check_start(journal_t *journal, int blocks, int =
rsv_blocks,
> +     int revoke_records);
> extern handle_t *jbd2_journal_start(journal_t *, int nblocks);
> extern handle_t *jbd2__journal_start(journal_t *, int blocks, int =
rsv_blocks,
>     int revoke_records, gfp_t gfp_mask,
> @@ -1814,6 +1830,13 @@ static inline tid_t  =
jbd2_get_latest_transaction(journal_t *journal)
> return tid;
> }
>=20
> +static inline int jbd2_revoke_records_to_blocks(journal_t *journal,
> + int revoke_records)
> +{
> + return DIV_ROUND_UP(revoke_records,
> +    journal->j_revoke_records_per_block);
> +}
> +
> static inline int jbd2_handle_buffer_credits(handle_t *handle)
> {
> journal_t *journal;
> --=20
> 2.47.1
>=20


Cheers, Andreas





