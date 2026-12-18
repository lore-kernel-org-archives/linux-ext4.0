Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592166;
	b=Kq1QkVenQhXSDwpZnyO6rPFuUbZiM/pnmOW8lEFKRaKLyK2zHdomOZvEpfEbKVX/BiSx
	 oU/HX96IgP0vVAhtwiFwkUsvfjRvl7Z2+eql0gHh+9pYyYYML8fjBeAFO/h8kHT53IGth
	 6MM8wxz8SDJMKWMlUio1hWLeNpybJL6ZjOONuzoFf8MdfcUqKxTfETsNgyXv03JS9hYGW
	 FJhi1Nb/tu6BHX8/DxiUVkpGO6UHmCUD8+YimJRGKlDYZv52MksUHsQCgcNYpyOWGa9me
	 Oqx317r4ZpzAZawORAZLfCyXkqaesulcZuwFJRiZ2+HUs6LdgdkNMdzGOAlJyYgfUlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592166;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=y8RBRZ0cMK6+4T+KJkxA3YvHYNdxFc6P3G9FqbQTKSs=;
	b=H8pqbnYjN/1T/Wv3jYs4mF4lwWv2+Gpa3Uz1q111hBQLgj6hI6/b0QNgMvcqfnVRW46k
	 lpyahMxU4N1Z2yUr972MBEGH0Qxc7S30DFtl5l5QsOkkog5GX3p8KJez+SlS1yG4noWmm
	 HysUSZePHid1FpICZz64vybLW4YlKHUM4HQQs8WcxMOg/3Ze0fSrHgs+Dc6tLloaluP34
	 AG3ctiS5e5MYzmyeoTO//KLshzCO12pc/35jmckF19CYA0WRYdGyFWW2LHH4FOHIrkM8Q
	 aM8SkIsvsXI+isq5URgxumka0rr80owkQ5C3BLWKT4VQvCjFyuzFPCuKqQSrbDKFPfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6Gui6KN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3D55606A32D;
	Fri, 18 Dec 2026 11:09:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e6Gui6KN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A8A1F000D9;
	Fri, 18 Dec 2026 11:09:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797592165;
	bh=y8RBRZ0cMK6+4T+KJkxA3YvHYNdxFc6P3G9FqbQTKSs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e6Gui6KNehsCNwRK3z5wChp1dGRXilV2Wv4sSguQ0Sd1UkQpCsC2F95ltV38/pVnE
	 NT0q3AVcOZXB53cxm3WBGzFc2GqZOE/KEFF+0k94BmUGwEVq1XyXUVvGxxmkIOptot
	 rnuvU69WlYWekPRklshzlXMZacnfjALlTIllAa39iHsVqr3jFJfTzjIpEiyNkiZR7P
	 USxD6jsW/8W/C7JMtY8ZtyKG8rdEtWylvB5ZVKrwXooEV/VFOq2jCduMiuVKJo/auL
	 ThOavd+aGqQ+GHH0/1wOyPVTS4/3NILG/XF2jkXJDX7SjVZVGwSL3oXIaijCurqFJE
	 Unyomak5Zr8yw==
Message-ID: <sashiko-outbox-277412@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v7 08/10] ext4: use inode_set_generation() for
 EXT4_IOC_SETVERSION
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org, tytso@mit.edu, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Anna
 Schumaker" <anna@kernel.org>
In-Reply-To: <20261218104355.47010-9-dennylin0707@gmail.com>
References: <20261218104355.47010-1-dennylin0707@gmail.com>
 <20261218104355.47010-9-dennylin0707@gmail.com>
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
Date: Fri, 18 Dec 2026 11:09:24 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] ext4: swap_inode_boot_loader() bypasses
  inode_set_generation()
- [Medium] ext4: EXT4_IOC_SETVERSION can saturate delegation bloom
  filter
- [Medium] nfsd: stale fi_deleg_hash after inode_set_generation() skips
  dir-deleg block
--

commit 321abf4601ca587835aa2e16de571ae6aa2c85c7
Author: Hungyu Lin <dennylin0707@gmail.com>

ext4: use inode_set_generation() for EXT4_IOC_SETVERSION

This commit converts EXT4_IOC_SETVERSION in __ext4_ioctl() to update
inode->i_generation via inode_set_generation() instead of assigning it
directly.

> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index 83630cd40712c..86870fbcd2165 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c

[ ... ]

> @@ -1611,7 +1612,7 @@ static long __ext4_ioctl(struct file *filp, unsigne=
d int cmd, unsigned long arg)
>  		if (err =3D=3D 0) {
>  			inode_set_ctime_current(inode);
>  			inode_inc_iversion(inode);
> -			inode->i_generation =3D generation;
> +			inode_set_generation(inode, generation);
>  			err =3D ext4_mark_iloc_dirty(handle, inode, &iloc);
>  		}
>  		ext4_journal_stop(handle);

[Severity: Medium]
Should swap_inode_boot_loader() in the same file also use
inode_set_generation()?

It assigns inode->i_generation and inode_bl->i_generation directly via
get_random_u32() during EXT4_IOC_SWAP_BOOT while both inodes are already
write-locked by lock_two_nondirectories().

Bypassing inode_set_generation() leaves fl->fl_deleg_hash stale on any
active FL_DELEG lease and skips carrying over an existing
blocked_delegations entry to the new generation hash, defeating the
post-recall cooldown even when metadata_csum is enabled.

[Severity: Medium]
Can an unprivileged file owner saturate the delegation bloom filter by
looping EXT4_IOC_SETVERSION?

On an ext4 mount without metadata_csum, a user can seed one blocked entry
for an owned file by acquiring F_SETDELEG, triggering a recall, and
unlocking with F_UNLCK.  Repeatedly changing its generation then causes
inode_set_generation() to chain-insert new hashes with no cap or rate limit.

This fills the bloom filter and keeps it saturated across the 30-second
rotation window, causing NFSv4 and local F_SETDELEG delegation grants to
fail with -EAGAIN.

Later commits "filelock: enlarge the shared delegation bloom filters" and
"filelock: keep the delegation bloom filters per superblock" limit the blast
radius to one superblock, but a single file can still saturate that
superblock's filter.

[Severity: Medium]
What happens when EXT4_IOC_SETVERSION changes a directory's generation while
an NFSv4 directory delegation is held?

nfsd4_file_set_deleg_key() caches the initial hash in fp->fi_deleg_hash.
The directory owner can open the directory O_RDONLY without breaking a read
delegation and call EXT4_IOC_SETVERSION; inode_set_generation() updates
fl->fl_deleg_hash but leaves fp->fi_deleg_hash stale.

If nfsd recalls the delegation directly without __break_lease() (such as
nfsd_handle_dir_event() -> nfsd_break_deleg_cb() on queue overflow),
nfsd4_cb_recall_prepare() blocks the stale fp->fi_deleg_hash.  Since
lease_breaking(fl) is false, lease_modify() skips fl->fl_deleg_hash too.

The new generation hash is never added to the bloom filter, so new directory
delegations can be granted immediately, bypassing the post-recall cooldown.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218104355.4701=
0-1-dennylin0707@gmail.com?part=3D8
