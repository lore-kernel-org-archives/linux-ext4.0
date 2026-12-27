Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360114;
	b=qYFC9PZhsdB2AUAe3I4fp/R8N6cHCHGABqzMF6VA0NESsUbwqpz/JHrGynz6Mn3/CFmZ
	 O2h1XTPgK8A206esQaEK/apRgFCpuy/WrZXAvU+awDuMZ1O88OK3OiTIwzX/D6eY8X+nZ
	 vDr2HXa8qK11fc4185JAzJp+8TwLQZK4uxARe7vBNOQEuk8mvGziKZK0ErpJDMzeGAdyo
	 9fmbwkzXEPM4EVZr/c4eEWHFJC8L6U1KcnK1D4NSgGNPENQ6WUvijfWJjk377IL3ddAWH
	 IF2gX8mpyrJ3dnMyFzGnWZG3DxmaNkQogQBa/cb5K5GFb/h4woqL57aSm+jVm2UjjSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360114;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iVoyzb+cXjnbgyP4afGMBko0whPFSla3/OcP5BQ3n74=;
	b=UhOGbQhRJmwxYfT5dXtUUD4x9C0KUFrLIBYdMZwWUXRquKsL4rxU13S3g7AxGdH6BLxv
	 5JBI0iTiFubn8K3iJ3MCBpV+Tb4Ga4GfknbtrQver4FAg8SXDC9XeNtamYR5VNWRxeK0W
	 zN1WB1+yuEegvw9PXxV4HJE50ZViszPEemDiXwhIv2ugM0pI6uyrCuo98vgOz9FkFy//c
	 ajWAk2lp9hKc4HcgRKuUdNWmoEi9SLZIpR1aUOYW4OQWmOIaRXk4J8ofKQiQu6QBDfo3w
	 cnxNE8znPwTDj7IynBsg6z/oXMC8CMjKcVBcA7S4WOVaEpS6mCNe0adkO8m1Fv2Eiiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2fokShC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BE7606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 27 Dec 2026 08:28:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A2fokShC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 216381F000DE;
	Sun, 27 Dec 2026 08:28:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798360114;
	bh=iVoyzb+cXjnbgyP4afGMBko0whPFSla3/OcP5BQ3n74=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=A2fokShClhFRxJ1D8pbMphNNFmEOqd+7YEWANwSsWG4L95eWo/2AHV9xCxpkpSB+F
	 YKuqLUbKDvAwnfxY+TrAeT2jfSzw514hDXBFTDqZ6hlUloO8Z7N0hS0ECYn75y+6gQ
	 0bO9JjVEblF9MErsyY+fZAEZvKkcehF8q94IrhNfll9UrrytazrxRV2O9morn6sD1T
	 E7+5DdX+7mRR8cLVlQlPNyS4b86X8LSY+e70bH9/3zTeu1BqTF5EctHhd2S08SjosX
	 /MEuo8j+rgUV/GA9Gqn8AOzm1fXI0Ddcnhabyy+lsbYQVXtRBBbU0CjZHFUhaLtsce
	 STz0XVk5l6Nnw==
Message-ID: <sashiko-outbox-289482@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] ext4: persist feature state when enabling features
 online
Reply-To: sashiko-reviews@lists.linux.dev
To: "Shawn Shao" <shawnq1@163.com>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261227081440.3016454-1-shawnq1@163.com>
References: <20261227081440.3016454-1-shawnq1@163.com>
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
Date: Sun, 27 Dec 2026 08:28:33 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] ext4: ext4_sb_setparams() clobbers live sbi state during backup
  SB updates
- [Medium] ext4: test_sb_callbacks_and_setparams() expects stale
  DX_HASH_TEA value
- [Medium] ext4: ext4_sb_setparams() publishes sbi seeds without
  barriers before features
--

commit 01f994e555e8f8b0e0923d9f956d3fab478865f7
Author: Shawn Shao <shawnq1@163.com>

ext4: persist feature state when enabling features online

This commit moves DIR_INDEX hash state initialization from parameter
validation into ext4_sb_setparams() and persists the hash seed and
signedness flags on disk.  It also initializes sbi->s_csum_seed when
enabling EA_INODE without metadata_csum or csum_seed, rejects EA_INODE on
Hurd filesystems, and updates the ext4 ioctl KUnit tests.

> diff --git a/fs/ext4/ioctl-test.c b/fs/ext4/ioctl-test.c
> index 8cdb4f7dd639b..ad40742268d1e 100644
> --- a/fs/ext4/ioctl-test.c
> +++ b/fs/ext4/ioctl-test.c

[ ... ]

> @@ -571,8 +574,13 @@ static void test_sb_callbacks_and_setparams(struct k=
unit *test)
>  	KUNIT_EXPECT_EQ(test, ext4_get_resgid(es), 0x87654321U);
>  	KUNIT_EXPECT_EQ(test, le32_to_cpu(es->s_default_mount_opts),
>  			(u32)(EXT4_DEFM_ACL | EXT4_DEFM_XATTR_USER));
> -	/* EDIT_FEATURES + DIR_INDEX overrides s_def_hash_version from sbi */
> +	/* EDIT_FEATURES + DIR_INDEX persists the hash state used in memory. */
>  	KUNIT_EXPECT_EQ(test, es->s_def_hash_version, DX_HASH_TEA);

[Severity: Medium]
Will this KUnit assertion now fail unconditionally?

Earlier in test_sb_callbacks_and_setparams(), params.set_flags includes
EXT4_TUNE_FL_DEF_HASH_ALG with params.def_hash_alg set to DX_HASH_HALF_MD4.
Because ext4_sb_setparams() now updates sbi->s_def_hash_version from
params->def_hash_alg before writing es->s_def_hash_version,
es->s_def_hash_version becomes DX_HASH_HALF_MD4 rather than DX_HASH_TEA.

[ ... ]

> diff --git a/fs/ext4/ioctl.c b/fs/ext4/ioctl.c
> index 83630cd40712c..09aba81b675c1 100644
> --- a/fs/ext4/ioctl.c
> +++ b/fs/ext4/ioctl.c
> @@ -1377,6 +1377,48 @@ static void ext4_sb_setparams(struct ext4_sb_info =
*sbi,
>  	if (params->set_flags & EXT4_TUNE_FL_MOUNT_OPTS)
>  		strscpy_pad(es->s_mount_opts, params->mount_opts);
>  	if (params->set_flags & EXT4_TUNE_FL_EDIT_FEATURES) {
> +		if (params->set_feature_compat_mask &
> +		    EXT4_FEATURE_COMPAT_DIR_INDEX) {
> +			uuid_t uu;
> +			int i;
> +
> +			memcpy(&uu, sbi->s_hash_seed, UUID_SIZE);
> +			if (uuid_is_null(&uu))
> +				generate_random_uuid((char *)&sbi->s_hash_seed);
> +			if (params->set_flags & EXT4_TUNE_FL_DEF_HASH_ALG)
> +				sbi->s_def_hash_version =3D params->def_hash_alg;
> +			else if (!sbi->s_def_hash_version)
> +				sbi->s_def_hash_version =3D DX_HASH_HALF_MD4;
> +
> +			if (le32_to_cpu(es->s_flags) & EXT2_FLAGS_UNSIGNED_HASH) {
> +				sbi->s_hash_unsigned =3D 3;
> +			} else if (le32_to_cpu(es->s_flags) &
> +				   EXT2_FLAGS_SIGNED_HASH) {
> +				sbi->s_hash_unsigned =3D 0;
> +			} else {
> +#ifdef __CHAR_UNSIGNED__
> +				es->s_flags |=3D cpu_to_le32(EXT2_FLAGS_UNSIGNED_HASH);
> +				sbi->s_hash_unsigned =3D 3;
> +#else
> +				es->s_flags |=3D cpu_to_le32(EXT2_FLAGS_SIGNED_HASH);
> +				sbi->s_hash_unsigned =3D 0;
> +#endif
> +			}
> +			for (i =3D 0; i < 4; i++)
> +				es->s_hash_seed[i] =3D cpu_to_le32(sbi->s_hash_seed[i]);
> +			es->s_def_hash_version =3D sbi->s_def_hash_version;
> +		}
> +		if (params->set_feature_incompat_mask &
> +		    EXT4_FEATURE_INCOMPAT_EA_INODE) {
> +			u32 metadata_csum =3D le32_to_cpu(es->s_feature_ro_compat) &
> +					    EXT4_FEATURE_RO_COMPAT_METADATA_CSUM;
> +			u32 csum_seed =3D le32_to_cpu(es->s_feature_incompat) &
> +					EXT4_FEATURE_INCOMPAT_CSUM_SEED;
> +
> +			if (!metadata_csum && !csum_seed)
> +				sbi->s_csum_seed =3D ext4_chksum(~0, es->s_uuid,
> +							       sizeof(es->s_uuid));
> +		}

[Severity: High]
Can backup superblock passes clobber live sbi->s_hash_unsigned and
sbi->s_csum_seed here?

ext4_update_superblocks_fn() invokes ext4_sb_setparams() on the primary
superblock first, unlocks sbi->s_sbh, and then invokes it again for each
backup superblock via ext4_update_backup_sb().  Because this code does not
check es =3D=3D sbi->s_es, each backup pass overwrites live sbi fields from=
 the
backup buffer:

- ext4_hash_info_init() only updates es->s_flags on the primary superblock,
  so a backup superblock can still have neither hash flag set (or the
  opposite flag).  On a host with the opposite __CHAR_UNSIGNED__ default,
  the backup pass writes the host default flag into the backup superblock
  and overwrites sbi->s_hash_unsigned, causing live directory hashing to
  disagree with the primary superblock and break non-ASCII lookups after
  remount.
- When metadata_csum is off, ext4_update_backup_sb() does not verify backup
  superblock checksums, so a stale backup superblock with a different
  s_uuid or missing CSUM_SEED can overwrite sbi->s_csum_seed while EA_INODE
  is already active, causing EA inode hash verification to fail with
  -EFSCORRUPTED after remount.

Live sbi state should be initialized only when es =3D=3D sbi->s_es, with ba=
ckup
passes mirroring the primary state into es without mutating sbi.

>  		es->s_feature_compat |=3D
>  			cpu_to_le32(params->set_feature_compat_mask);
>  		es->s_feature_incompat |=3D
>  			cpu_to_le32(params->set_feature_incompat_mask);

[Severity: Medium]
Are the new sbi hash and checksum-seed writes ordered before publishing the
DIR_INDEX and EA_INODE feature bits?

Concurrent readers check ext4_has_feature_dir_index() and
ext4_has_feature_ea_inode() without holding lock_buffer(sbi->s_sbh) or
EXT4_FLAGS_RESIZING, and load the sbi fields without barriers.  On weakly
ordered CPUs, a concurrent writer can observe the new feature bit before
the initialized sbi fields:

CPU0                                  CPU1
ext4_sb_setparams()
  generate_random_uuid(&s_hash_seed)
  sbi->s_def_hash_version =3D ...
  sbi->s_hash_unsigned =3D ...
  es->s_feature_compat |=3D DIR_INDEX
                                      __ext4_add_entry()
                                        ext4_has_feature_dir_index() =3D=3D=
 true
                                        make_indexed_dir()
                                          reads stale/torn sbi->s_hash_seed,
                                          s_def_hash_version, s_hash_unsign=
ed
                                            <-- persists bad htree hashes

The same reordering applies to sbi->s_csum_seed and EA_INODE between
ext4_sb_setparams() and ext4_xattr_inode_hash(), which can persist EA
inodes that later fail verification with -EFSCORRUPTED.  In addition,
find_group_orlov() reads sbi->s_hash_seed unconditionally even when
DIR_INDEX is off, racing directly with generate_random_uuid().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261227081440.3016=
454-1-shawnq1@163.com?part=3D1
