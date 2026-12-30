Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613877;
	b=qgm1F5sicq72O0MTSd7Qnm7HZLW3s5pOzqyaNuMEz610lDQaEC3Jpoh1lKOMG9SlMsfe
	 5mi7LdEQFLTLmbYfK2vlajt+BZCGbduswgxcxrcrOLlieZ9qasL2o1B4aqUABSyAlkIPf
	 bKgms3worMtYcaBWIHLSIeA7IkfDgc4k8CX73jTwW8wXZJhjRYYqc8Fur3fh90HZPRPRH
	 DXoU37mPGxbxyddz9Z/OZSZCE723M4iz5Ta4p3fSReefavZzC2Ar4F2VxPvjRWTtPjTBw
	 Z6dQSo5Qn2PF+OvcKqnSa651Tk9nb5VrtvftQ+p1DtZwcfA6fmDHzmrd+WB7qPQQIew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613877;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uTWM8JciWk4qn608GE4h4D1sJZonJh7v+spRuy40IW0=;
	b=bhNXAPsmBBQTv4oXcz7b4KO3cCQIt3LZA5taofY/09meJ4/gmfaknN5rVP7tjF8TPjSx
	 tg8iFCQI0F6VZ70mPjlYLIZ+K2ANiZ9Wijc+QKFQZ1RvYwjvucCCdVHzVqIkOOPNJiAqn
	 hQCsbl5zCL2FyKLqlHgEQPw807dvhVMEH6+R50RgdIrXwnMjVOB2p6X8CL3m92M7zvELu
	 wYQjfG5qAt6aFfrYa5Vu1V1IYx3ShVRoxOPz5wTbiKKGAj9pCFhbQE23m8I4hwS72n8+I
	 L7ikZJpx0zpl9Wj6gOU0n7HiCIiSjJP01YqjBXnD7sw21ExMzldF/Xm6vJcSbg+RF/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEFLb1Tx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B536606A31F
	for <linux-ext4@vger.kernel.org>; Wed, 30 Dec 2026 06:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DEFLb1Tx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A2FC1F000D9;
	Wed, 30 Dec 2026 06:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798613877;
	bh=uTWM8JciWk4qn608GE4h4D1sJZonJh7v+spRuy40IW0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DEFLb1TxgZWShmikf/kPVb5/MeEstE2dWeD9cFmkes4t9H6YJphyq354TpRML9CzC
	 2D5af2pwZitB0sl1j12Dv3yQbUW64NFmUSJ6UQyoXDCDTfjdKIaP/s5pEmEwN6u66u
	 +cVQb8CUTSbcoIDMDgtFO/fNtHK0DBLEFOuHQNtz4BQa4WtA23e0hNp4snElE8F4ze
	 TXZTkwhZ5rFIlahzhofopDldzpyWioL1QW1eFyF/x7NlpZT9GFmdxvVmpx3E4NDwmN
	 9y3qunE+CQv3Zg901uk1owy5oGyxHfZHKliPoFO3kYj7HldOXH/xCWlaA2wKKOIg73
	 9VMotJEE3Y8Aw==
Message-ID: <sashiko-outbox-292400@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: set BH_Unwritten again when unwritten extents
 were not converted
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?WXV4aWFuZyAoS3VyYXRoKSBKaQ==?= <kurath0307@icloud.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261230064411.4064260-1-kurath0307@icloud.com>
References: <20261230143000.417029-1-kurath0307@icloud.com>
 <20261230064411.4064260-1-kurath0307@icloud.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 30 Dec 2026 06:57:53 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] ext4: restoring BH_Unwritten on converted extents breaks
  ordered EOF zeroing
- [Medium] ext4: O(B*V) rescan in ext4_restore_unwritten_buffers() lacks
  cond_resched()
--

commit f2822e5d45bdf156376fa1347a1c61bdc0dd04f9
Author: Yuxiang (Kurath) Ji <kurath0307@icloud.com>

ext4: set BH_Unwritten again when unwritten extents were not converted

This patch adds ext4_restore_unwritten_buffers() and calls it from
ext4_end_io_end() on writeback or extent-conversion failure so that
BH_Unwritten is restored on buffers covered by io_end->list_vec before
writeback completes.

> diff --git a/fs/ext4/page-io.c b/fs/ext4/page-io.c
> index 059827b961ec8..c03e64388cf48 100644
> --- a/fs/ext4/page-io.c
> +++ b/fs/ext4/page-io.c
> @@ -158,6 +158,46 @@ static void ext4_release_io_end(ext4_io_end_t *io_en=
d)

[ ... ]

> +static void ext4_restore_unwritten_buffers(ext4_io_end_t *io_end)
> +{
> +	struct ext4_io_end_vec *vec;
> +	struct folio_iter fi;
> +	struct bio *bio;
> +
> +	for (bio =3D io_end->bio; bio; bio =3D bio->bi_private) {
> +		bio_for_each_folio_all(fi, bio) {
> +			struct buffer_head *head =3D folio_buffers(fi.folio);
> +			struct buffer_head *bh =3D head;
> +
> +			do {
> +				loff_t pos =3D folio_pos(fi.folio) + bh_offset(bh);
> +
> +				if (bh_offset(bh) < fi.offset ||
> +				    bh_offset(bh) >=3D fi.offset + fi.length)
> +					continue;
> +				list_for_each_entry(vec, &io_end->list_vec, list) {
> +					if (pos >=3D vec->offset &&
> +					    pos < vec->offset + vec->size) {
> +						set_buffer_unwritten(bh);
> +						break;
> +					}
> +				}
> +			} while ((bh =3D bh->b_this_page) !=3D head);
> +		}
> +	}
> +}

[Severity: Medium]
Can this nested scan over io_end->list_vec stall the single-threaded
rsv_conversion_wq when an io_end carries many bios and unwritten ranges?

With large folios (up to 2048 blocks), a fragmented folio with alternating
unwritten blocks and gaps can populate io_end->list_vec with up to 1024
entries in mpage_process_folio().  Under WB_SYNC_ALL writeback,
mpage_prepare_extent_to_map() can also chain many preceding already-mapped
dirty folios onto the same io_end before reaching the unwritten folio.

Every buffer in those earlier folios has pos < first_vec->offset, so the
inner list_for_each_entry() walks all entries in io_end->list_vec for every
buffer without breaking early or calling cond_resched().

On a writeback or conversion error, this quadratic loop can stall the CPU
(or trigger a softlockup on non-preemptible kernels) inside
rsv_conversion_wq, blocking all unwritten extent completions on the
filesystem.

Because io_end->list_vec is sorted by vec->offset, skipping folios outside
the overall list_vec range, advancing a single vec cursor across ascending
buffers in each folio, and calling cond_resched() across bios would avoid
the rescan and stall.

[ ... ]

> @@ -202,6 +242,8 @@ static int ext4_end_io_end(ext4_io_end_t *io_end)
>  			 "extents -- potential data loss!  "
>  			 "(inode %llu, error %d)", inode->i_ino, ret);
>  	}
> +	if (ret < 0 && io_end->flag & EXT4_IO_END_UNWRITTEN)
> +		ext4_restore_unwritten_buffers(io_end);

[Severity: Medium]
Is it safe to restore BH_Unwritten on all ranges in io_end->list_vec when
ext4_convert_unwritten_io_end_vec() fails partway through?

ext4_convert_unwritten_io_end_vec() converts entries sequentially and stops
on the first error without removing or trimming ranges already converted on
disk.  If an earlier extent was converted before a later one fails (for
example with -ENOSPC during an extent split), ext4_restore_unwritten_buffer=
s()
sets BH_Unwritten on buffers whose on-disk extents are already written.

Contrary to the commit message, that spurious BH_Unwritten is not harmless
because ext4_block_do_zero_range() checks it before setting *zero_written:

fs/ext4/inode.c:ext4_block_do_zero_range() {
    ...
	if (zero_written && !buffer_unwritten(bh) && !buffer_delay(bh))
		*zero_written =3D true;
    ...
}

If the file is truncated down into the middle of that already-converted
block (zeroing the tail in the page cache without clearing BH_Unwritten)
and then extended via ext4_truncate_up(), ext4_block_zero_eof() sees
zero_written as false and skips ext4_jbd2_inode_add_write().

ext4_truncate_up() then advances i_disksize without ordering writeout of
the zeroed tail, so a crash before later writeback can expose the old
pre-truncate data on disk instead of zeroes.

Tracking the converted block count from ext4_convert_unwritten_extents()
and trimming or advancing io_end->list_vec on error would avoid marking
already-converted buffers unwritten.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230064411.4064=
260-1-kurath0307@icloud.com?part=3D1
