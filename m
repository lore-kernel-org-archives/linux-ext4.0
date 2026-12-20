Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809348;
	b=Nn0sgLUQZZj3j2kwbm9v98leOMdf14x4ZHMlef2Jt9jfkB0WXVwwOjBjMuzqiBBeOK9u
	 mSwF+f6QJJVW4KRjxwlhXFM7Ts6Wy8nwzJz5TQ6+SdMUzpYs8zNfi7xxbYosrh6mciD6i
	 S/UMOXiqqBopcEyhLRBPv3adQ6NjwpC92jqNhRPxtVUNO07X1jMcjrLlgLHWF3X9aZD4l
	 zqS/rMe/7fygQhDszyqZ0FI34ho9kX2jQXFbhSJbTk8BS6/iRYBZ1fla+CCieuBHotjZe
	 Fc2s4NWjTk6W3sR4wtxpJPa/DEh9EeP4qZXhOMPaO8c7t8t3sOikjR6a6vHtFTLsSqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809348;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=F3sFMe74U53NeUec2ITB3oQa4poa+HhO1J+fW3+eoXA=;
	b=V0jQBunIsVPrRU1IEpri3QMF3f0mBCCmQsk44wcwtFig/qZYPaVUnp0GedqGfB1byo4r
	 3m3LPKtCSMgLyw/2EGvhBLd9Za09gXPYP2j+IP3P0HSKr8DIDQdGcMN8yPH6hPRb4g2TV
	 S5J4s2E1G8kAh0loA2ibtTKyLz+E/eltFMd8FqaMxIPg7utyVZU32zikfC8lreOAPpj2v
	 DJ59w91M1SxBwWGlpzIIJOMA/ga8ZD2ShjoiA7QSA+9XD9IkJkY6yvCbESA3ndfEtO/L5
	 tP3Gi9HBt0vh3zYmGLwzmXhC12ld8tTE1/7YZ5sWMwa9iG/v4725ypx/KwuLSy0qrHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aw70bSvk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD2F606A31A
	for <linux-ext4@vger.kernel.org>; Sun, 20 Dec 2026 23:29:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Aw70bSvk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ED441F000D9;
	Sun, 20 Dec 2026 23:29:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797809347;
	bh=F3sFMe74U53NeUec2ITB3oQa4poa+HhO1J+fW3+eoXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Aw70bSvkaIKnGYglqeuaiZS4QdfOHCggT/bem5Nwd8yTAF1aEtisVKbz6GF19UJnr
	 o53bRWtIZikX32q9gkMssm20LZmfj/To1SxdiMlyzW5AeJW4e2Ujt47fDagX655i99
	 q9YU0Y9nNC6COCa7LCYoODdePe04W4lR3St0xUp2OPsmRZhospDlKZ/ilYglpJ2Eln
	 LQL9dg3pw8uHMdx7OvqUaY3MZviflzA4y8RHBFbSE73hgXPFpD3ZZP3nbb00lqKjq6
	 JRy2IixqCZjpm0erNS8OGan/5lgUL6fuMv1plRUqK8gotHfonYU9bplQjR/eRJXeZX
	 tWy4SvB+sej8Q==
Message-ID: <sashiko-outbox-280714@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/2] ext4: declare the credits of namespace and
 chown handles
Reply-To: sashiko-reviews@lists.linux.dev
To: "Andreas Dilger" <adilger@dilger.ca>
Cc: linux-ext4@vger.kernel.org, tytso@mit.edu
In-Reply-To: <20261220230454.1130621-3-adilger@dilger.ca>
References: <20261220230454.1130621-2-adilger@dilger.ca>
 <20261220230454.1130621-3-adilger@dilger.ca>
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
Date: Sun, 20 Dec 2026 23:29:07 +0000

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [High] ext4: ext4_tcred_new_inode() causes spurious ENOSPC in
  ext4_xattr_set_handle()
- [Medium] ext4: TOCTOU credit clamping and s_gdb_count race in
  ext4_tcred_groups()
- [Medium] ext4: unlocked root i_projid read and TOCTOU race in
  ext4_tcred_xattr_set()
- [Medium] ext4: missing ext4_tcred_orphan() in creation and
  RENAME_WHITEOUT error paths
- [Medium] ext4: ext4_tcred_xattr_set() under-reserves EA inode project
  quota init credits
- [Medium] ext4: ext4_whiteout_for_rename() accumulates mutated tcred on
  ENOSPC retry
- [Medium] ext4: ext4_tcred_map() inflates credits on non-extent fs and
  block 0
--

commit 9a6f8e8e9576e813f9763bdf5b1ec2cdb053e881
Author: Andreas Dilger <adilger@dilger.ca>

ext4: declare the credits of namespace and chown handles

This commit converts the namespace creation, unlink, rmdir, link, rename,
and chown paths to compute JBD2 handle credits via struct ext4_tcred
instead of sums of EXT4_*_TRANS_BLOCKS macros.

[ ... ]

> diff --git a/fs/ext4/ialloc.c b/fs/ext4/ialloc.c
> index 3f24063d50e80..7199644dc51af 100644
> --- a/fs/ext4/ialloc.c
> +++ b/fs/ext4/ialloc.c
> @@ -988,6 +988,48 @@ static int ext4_xattr_credits_for_new_inode(struct i=
node *dir, mode_t mode,
>  	return nblocks;
>  }
> =20
> +/*
> + * Declare the allocation of @inode, its owner's quota and the xattrs set
> + * at creation, as ext4_xattr_credits_for_new_inode() counts them.  The
> + * caller names the new inode with etc_new_key in its own declarations.
> + */
> +static int ext4_tcred_new_inode(struct ext4_tcred *tc, struct inode *dir,
> +				struct inode *inode, mode_t mode, bool encrypt)
> +{
> +	const void *key =3D tc->etc_new_key ?: inode;
> +
> +	ext4_tcred_inode_alloc(tc, key);
> +	ext4_tcred_quota_inode(tc, inode, EXT4_TCRED_QUOTA_UPDATE);

[Severity: Medium]
Should ext4_tcred_new_inode() also call ext4_tcred_orphan(tc, key, NULL)?

Every caller of ext4_new_inode_start_handle_tc() invokes
ext4_orphan_add(handle, inode) inside the running handle on error teardown
after inode allocation (for example in ext4_add_nondir() or ext4_mkdir()
after ext4_add_entry() fails, and in ext4_rename() for RENAME_WHITEOUT
when new.inode is NULL).  With the orphan_file feature enabled,
ext4_orphan_file_add() dirties an orphan file block distinct from the
superblock.  If preceding operations already consumed the handle's credit
slack, jbd2_journal_dirty_metadata() hits WARN_ON_ONCE and returns
-ENOSPC, aborting the journal and remounting read-only.

> +#ifdef CONFIG_EXT4_FS_POSIX_ACL
> +	{
> +		struct posix_acl *p =3D get_inode_acl(dir, ACL_TYPE_DEFAULT);
> +
> +		if (IS_ERR(p))
> +			return PTR_ERR(p);
> +		if (p) {
> +			size_t acl_size =3D p->a_count * sizeof(ext4_acl_entry);
> +
> +			ext4_tcred_xattr_set(tc, key, NULL, acl_size, true);
> +			if (S_ISDIR(mode))
> +				ext4_tcred_xattr_set(tc, key, NULL, acl_size,
> +						     true);
> +			posix_acl_release(p);
> +		}
> +	}
> +#endif

[Severity: High]
Can ext4_tcred_new_inode() reserve fewer credits than
ext4_xattr_set_handle() requires, causing permanent spurious -ENOSPC on
inode creation?

ext4_tcred_xattr_set() deduplicates the inode, old xattr block, and quota
entries across the handle, omits sizeof(ext4_acl_header) from acl_size,
and caps bitmap and group-descriptor credits to ngroups and s_gdb_count in
ext4_tcred_groups_sum().  Because the xattr path is not yet converted,
ext4_xattr_set_handle() still enforces the uncapped, un-deduplicated
__ext4_xattr_set_credits():

fs/ext4/xattr.c:ext4_xattr_set_handle() {
    ...
		credits =3D __ext4_xattr_set_credits(inode->i_sb, inode, bh,
						   value_len,
						   flags & XATTR_CREATE);
		brelse(bh);

		if (jbd2_handle_buffer_credits(handle) < credits) {
			error =3D -ENOSPC;
			goto cleanup;
		}
    ...
}

On a 4GiB 4KiB-block 64-bit extents filesystem (s_gdb_count =3D=3D 1) with
ea_inode enabled, no quotas, CONFIG_SECURITY=3Dn, and a 60KiB default ACL,
ext4_create() reserves 59 credits (at most 57 left after dirtying the
inode bitmap and group descriptor), while ext4_init_acl() passes 61444
bytes including ext4_acl_header and __ext4_xattr_set_credits() demands 62.
Every open(O_CREAT) in that directory then fails with -ENOSPC even on an
empty filesystem.

> +#ifdef CONFIG_SECURITY
> +	/* security xattrs are assumed to be at most 1KiB */
> +	ext4_tcred_xattr_set(tc, key, NULL, 1024, true);
> +#ifdef CONFIG_INTEGRITY
> +	ext4_tcred_xattr_set(tc, key, NULL, 1024, true);
> +#endif
> +#endif

[Severity: Medium]
Can concurrent FS_IOC_FSSETXATTR on the root directory race with
ext4_tcred_xattr_set()'s unlocked read of EXT4_I(root)->i_projid and
under-reserve PRJQUOTA credits?

With ea_inode and project quotas enabled, ext4_tcred_xattr_set() reads
EXT4_I(d_inode(sb->s_root))->i_projid without holding inode_lock(root) and
deduplicates all PRJQUOTA declarations in tc->etc_qids[] onto that value:

CPU0 (ext4_create in subdir)      CPU1 (FS_IOC_FSSETXATTR on root)
ext4_tcred_new_inode()
  ext4_tcred_xattr_set() -> P1
  ext4_tcred_xattr_set() -> P1
    (deduplicated to 1 credit)
ext4_init_acl()
  ext4_xattr_inode_create()
    inherits P1, dirties P1 dquot
                                  ext4_ioctl_setproject()
                                    inode_lock(root)
                                    root->i_projid =3D P2  <-- data race
                                    inode_unlock(root)
ext4_init_security()
  ext4_xattr_inode_create()
    inherits P2, dirties P2 dquot <-- exceeds reserved PRJQUOTA credit

Dirtying a second project quota block inside the handle can exhaust handle
credits in jbd2_journal_dirty_metadata() and abort the journal.

> +	if (encrypt)
> +		ext4_tcred_xattr_set(tc, key, NULL,
> +				     FSCRYPT_SET_CONTEXT_MAX_SIZE, true);
> +	return 0;
> +}

[Severity: Medium]
Does ext4_tcred_xattr_set() under-reserve EA inode quota credits when
dquot_initialize() has to allocate a project dquot inside the handle?

ext4_tcred_xattr_set() declares only EXT4_TCRED_QUOTA_UPDATE (1 credit)
for current_fsuid(), current_fsgid(), and EXT4_I(root)->i_projid.  When
ext4_xattr_inode_create() calls ext4_new_inode(handle, root, ...,
EXT4_EA_INODE_FL) inside the active handle, __ext4_new_inode() assigns
EXT4_DEF_PROJID (not root->i_projid) whenever root lacks
EXT4_INODE_PROJINHERIT, and uses the parent inode's uid/gid rather than
current_fsuid()/current_fsgid() (which can differ on setgid directories).

If that project ID has no on-disk dquot yet, dquot_initialize(ea_inode) ->
ext4_acquire_dquot() nests into the active handle (where
jbd2__journal_start() only bumps h_ref without adding credits) and
dquot_acquire() -> commit_dqblk() allocates up to DQUOT_INIT_ALLOC (4)
quota tree blocks, which can exhaust handle credits and abort the journal.

[ ... ]

> diff --git a/fs/ext4/namei.c b/fs/ext4/namei.c
> index b2753daad49f4..a939eaf1e9b35 100644
> --- a/fs/ext4/namei.c
> +++ b/fs/ext4/namei.c
> @@ -2664,22 +2664,38 @@ static int ext4_add_nondir(handle_t *handle,
>   * If the create succeeds, we fill in the inode information
>   * with d_instantiate().
>   */
> +/*
> + * Declare the credits to add a new inode named @dentry to @dir: the new
> + * directory entry and its quota charge.  __ext4_new_inode() declares the
> + * inode itself, its quota and its initial xattrs, under @dentry as key.
> + */
> +static void ext4_tcred_new_entry(struct ext4_tcred *tc, struct inode *di=
r,
> +				 struct dentry *dentry)
> +{
> +	ext4_tcred_init(tc, dir->i_sb);
> +	tc->etc_new_key =3D dentry;
> +	ext4_tcred_dir_add(tc, NULL, dir);
> +	ext4_tcred_quota_inode(tc, dir, EXT4_TCRED_QUOTA_UPDATE);
> +}

[Severity: Medium]
Can online resize race with ext4_tcred_groups_sum() clamping bitmap and
GDT credits to pre-resize counts?

ext4_tcred_groups_sum() reads s_groups_count and performs an unlocked load
of sbi->s_gdb_count, clamping etc_bbitmaps/etc_ibitmaps to ngroups and
etc_gdescs to s_gdb_count.  Online resize via EXT4_IOC_RESIZE_FS does not
block concurrent namespace or chown handles:

CPU0 (ext4_mkdir on 1-group fs)   CPU1 (EXT4_IOC_RESIZE_FS)
ext4_tcred_groups_sum()
  ngroups =3D 1, gdb =3D 1
  clamps bitmap & GDT credits to 1
__ext4_journal_start_sb()
                                  add_new_gdb()
                                    sbi->s_gdb_count++   <-- data race
                                  ext4_update_super()
                                    smp_store_release(&s_groups_count, ...)
allocates across new groups/GDTs
  jbd2_journal_dirty_metadata()   <-- credits exhausted, -ENOSPC

Exhausting handle credits emits WARN_ON_ONCE and triggers
ext4_journal_abort(), remounting the filesystem read-only.

[ ... ]

> @@ -2862,12 +2881,14 @@ static struct dentry *ext4_mkdir(const struct mnt=
_idmap *idmap, struct inode *di
>  	if (err)
>  		return ERR_PTR(err);
> =20
> -	credits =3D (EXT4_DATA_TRANS_BLOCKS(dir->i_sb) +
> -		   EXT4_INDEX_EXTRA_TRANS_BLOCKS + 3);
>  retry:
> -	inode =3D ext4_new_inode_start_handle(idmap, dir, mode,
> -					    &dentry->d_name,
> -					    0, NULL, EXT4_HT_DIR, credits);
> +	ext4_tcred_new_entry(&tc, dir, dentry);
> +	/* the new directory's first block */
> +	ext4_tcred_map(&tc, dentry, NULL, 1, 1, 1);
> +	inode =3D ext4_new_inode_start_handle_tc(idmap, dir, mode,
> +					       &dentry->d_name,
> +					       EXT4_HT_DIR, &tc);
> +	ext4_tcred_fini(&tc);

[Severity: Medium]
Does passing inode=3DNULL to ext4_tcred_map() here (and in slow
ext4_symlink()) over-reserve credits for logical block 0 of a new inode?

Block 0 of a brand-new directory or symlink always fits directly in i_data
and needs only 3 credits (1 data block, 1 block bitmap, 1 group
descriptor).  ext4_tcred_map() instead forces depth =3D 2 on extent
filesystems (charging 11 net credits, 8 wasted) and charges 5 indirect
blocks plus 6 bitmap/gdesc pairs on non-extent filesystems (18 net
credits, 15 wasted).

On non-extent filesystems, ext4_tcred_map() also charges 19 credits for a
single block (versus 8 in EXT4_SINGLEDATA_TRANS_BLOCKS()), increasing
per-handle reservations by 14% to 85% across create, mknod, mkdir,
symlink, and link.  Larger handle reservations hit
journal->j_max_transaction_buffers sooner in add_transaction_credits(),
reducing concurrent namespace batching per transaction.

[ ... ]

> @@ -3613,23 +3654,19 @@ static void ext4_update_dir_count(handle_t *handl=
e, struct ext4_renament *ent)
> =20
>  static struct inode *ext4_whiteout_for_rename(const struct mnt_idmap *id=
map,
>  					      struct ext4_renament *ent,
> -					      int credits, handle_t **h)
> +					      handle_t **h,
> +					      struct ext4_tcred *tc)
>  {
>  	struct inode *wh;
>  	handle_t *handle;
>  	int retries =3D 0;
> =20
> -	/*
> -	 * for inode block, sb block, group summaries,
> -	 * and inode bitmap
> -	 */
> -	credits +=3D (EXT4_MAXQUOTAS_TRANS_BLOCKS(ent->dir->i_sb) +
> -		    EXT4_XATTR_TRANS_BLOCKS + 4);
>  retry:
> -	wh =3D ext4_new_inode_start_handle(idmap, ent->dir,
> -					 S_IFCHR | WHITEOUT_MODE,
> -					 &ent->dentry->d_name, 0, NULL,
> -					 EXT4_HT_DIR, credits);
> +	/* __ext4_new_inode() declares the whiteout inode itself */
> +	wh =3D ext4_new_inode_start_handle_tc(idmap, ent->dir,
> +					    S_IFCHR | WHITEOUT_MODE,
> +					    &ent->dentry->d_name,
> +					    EXT4_HT_DIR, tc);

[Severity: Medium]
Does retrying on -ENOSPC here keep accumulating credits into the same
mutated struct ext4_tcred?

ext4_rename() initializes tc once (with etc_new_key left NULL) before
calling ext4_whiteout_for_rename().  On each -ENOSPC retry,
__ext4_new_inode() allocates a fresh struct inode and calls
ext4_tcred_new_inode(tc, ...), which keys on the transient inode pointer,
appends a new entry to tc->etc_objs, and re-adds inode, xattr, and group
credits.  On small journals or ea_inode filesystems with initial xattrs,
the growing credit total can exceed jbd2_max_user_trans_buffers(journal)
in start_this_handle(), triggering WARN_ON(1) and persistent -ENOSPC.
Resetting or copying tc inside the retry loop (as ext4_create() does)
would avoid accumulating credits across retries.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220230454.1130=
621-2-adilger@dilger.ca?part=3D2
