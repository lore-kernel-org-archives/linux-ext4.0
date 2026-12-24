Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798075248;
	b=hP9lMRjfWQ3QftJGkw0gNdrpmp/TTWMR2vvJ+rn0JgQFDVRGXsuRSp33zFu3I/bD5eFb
	 iXp88XjmBGLb+Vcg5j5rNGdUxZkSGjo7uXCqvA8fg1XQHHbxeozq8H6MUx0+2QIg/wKBB
	 KEcCFdNmwwmdXIJLRhYCuCQ9vS48wBynnXRCCL8A3riiEpiiJVCAVKfAok8KJL3vQjDYb
	 5TBn6iwxM9CdVquROIfFDiIQyampCCJ5EFAlx8yMQF2XSwyzgvT6yHR0RKnWZ2T3ui0mV
	 yybXIc6OI6bIg3L7qh/dFTDFV7jn+JT1cEB1EciTGAZRuS3yclzPhoYl/wNlUqDRPRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798075248;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=V+WAyg1h/9THQlEbBsw20fNUWHDId4yBWn0norubYK8=;
	b=fZ5eUDgQJmtcTLThQQvPGWfogutyI7vVB5AF7lpSbEOE8YAe2myNtzesH67cT4tX6FY+
	 7A2NEZl9LVR4/lA+RUmECXoi88yFUWU0EbwysVMoapsiy9eI5QqO5i+0ORsM5jjw6xnuN
	 qRlzetUM/168UcfHiGWIeybuvi4Kee4zMUf2nk0Hfz0QtAYAVs4lY0aUIVzL6Cr1jjaTp
	 8PbClt8/fTyQGCZ9BNzRlfxPF/JSgeL6Q5JBLsNUpnTWqPF6ilpQhVRcXzPUAMx3wEhEQ
	 amVrXSP7UbOKPQiajOG7vTwGJdyzWo6J1we2D5L+4uCvKU2sz2BRX/uhE9UBuTwt7oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n52smmDu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29789606A31A
	for <linux-ext4@vger.kernel.org>; Thu, 24 Dec 2026 01:20:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n52smmDu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 928981F000D9;
	Thu, 24 Dec 2026 01:20:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798075247;
	bh=V+WAyg1h/9THQlEbBsw20fNUWHDId4yBWn0norubYK8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n52smmDuaki2rW4OfVYv7EOlOiRt2j+h21iHMkVod/EmDRVlAXNSd5hOn5/eOqwB9
	 nHVGFpBk3Zf75lGNFrf5cCuumZI2LCNK1Sf7wj+BCKn52WaY/towUapCyRHlxmVWIL
	 SJz6b29kIbRZVIyYuMf39b++Cu1iu9s/kY3r9on0UcwYsFPC5Cn3p5NVVzqBCFz/fg
	 mRgBYk4uZfqgT+BVsnwN+rgFWIDjZTTIeZsqFrgGMxAfPg7cWeMJ3v8a5pSymFu7vl
	 ZJKsQqxDuFr8/aGfkElbMl3kDe4NlLdhMJCvn2SeHjPz/eMItmECwyAqDinCtSlFyL
	 S3/7W2IhEBzQQ==
Message-ID: <sashiko-outbox-286696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] ext4: test the fixes for block handling in fast
 commit replay
Reply-To: sashiko-reviews@lists.linux.dev
To: "Daejun Park" <daejun7.park@samsung.com>, linux-ext4@vger.kernel.org
Cc: tytso@mit.edu
In-Reply-To: <20261224-ext4-fc-replay-blocks-v1-7-d7d9c0b6c54f@samsung.com>
References: <20261224-ext4-fc-replay-blocks-v1-0-d7d9c0b6c54f@samsung.com>
 <20261224-ext4-fc-replay-blocks-v1-7-d7d9c0b6c54f@samsung.com>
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
Date: Thu, 24 Dec 2026 01:20:47 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ext4: sub-cluster DEL_RANGE KUnit test runs on
  already-unmapped blocks
--

commit 705c45ecf8cf49573275023f00ab573a4179bd76
Author: Daejun Park <daejun7.park@samsung.com>

ext4: test the fixes for block handling in fast commit replay

This commit expands the ext4 fast commit and mballoc KUnit tests to cover
unaligned bigalloc ranges, block reuse and exclusion during fast commit
replay, and DEL_RANGE bigalloc cluster handling.

> diff --git a/fs/ext4/fast_commit-test.c b/fs/ext4/fast_commit-test.c
> index 07cb9c043cd2c..7bb62a9de5ed9 100644
> --- a/fs/ext4/fast_commit-test.c
> +++ b/fs/ext4/fast_commit-test.c

[ ... ]

> @@ -2645,6 +2654,71 @@ static void test_fc_replay_ranges_and_end_to_end(s=
truct kunit *test)
>  				-EIO);
>  		ctx->fail_map_blocks =3D 0;
> =20
> +		/*
> +		 * DEL_RANGE with 2 blocks per cluster: only the whole cluster
> +		 * in [1, 3] and in [6, 8] is freed before the extents are
> +		 * removed.
> +		 */
> +		sbi->s_cluster_bits =3D 1;
> +		sbi->s_cluster_ratio =3D 2;
> +		for (i =3D 0; i < 2; i++) {
> +			sbi->s_fc_bh =3D NULL;
> +			sbi->s_fc_bytes =3D 0;
> +			ctx->journal.j_fc_off =3D 0;
> +			del_arg.fc_lblk =3D cpu_to_le32(i ? 6 : 1);
> +			del_arg.fc_len =3D cpu_to_le32(3);
> +			KUNIT_ASSERT_TRUE(test,
> +					  ext4_fc_add_tlv_test(sb, EXT4_FC_TAG_DEL_RANGE,
> +							       sizeof(del_arg),
> +							       (u8 *)&del_arg, &crc));
> +
> +			sbi->s_fc_replay_state.fc_replay_num_tags =3D 1;
> +			ctx->nr_bb_marks =3D 0;
> +			KUNIT_EXPECT_EQ(test,
> +					ext4_fc_replay_test(&ctx->journal,
> +							    &ctx->fc_bhs[0],
> +							    PASS_REPLAY, 0, 10),
> +					0);
> +			KUNIT_ASSERT_GT(test, ctx->nr_bb_marks, 0U);
> +			KUNIT_EXPECT_FALSE(test, ctx->bb_marks[0].state);
> +			KUNIT_EXPECT_EQ(test, ctx->bb_marks[0].block, i ? 310 : 302);
> +			KUNIT_EXPECT_EQ(test, ctx->bb_marks[0].len, 2);
> +		}
> +
> +		/*
> +		 * With 4 blocks per cluster, a range that is too long is
> +		 * refused before it is mapped, and a range inside of one
> +		 * cluster frees nothing.
> +		 */
> +		sbi->s_cluster_bits =3D 2;
> +		sbi->s_cluster_ratio =3D 4;
> +		for (i =3D 0; i < 2; i++) {
> +			unsigned int j;
> +
> +			sbi->s_fc_bh =3D NULL;
> +			sbi->s_fc_bytes =3D 0;
> +			ctx->journal.j_fc_off =3D 0;
> +			del_arg.fc_lblk =3D cpu_to_le32(i ? 1 : EXT_MAX_BLOCKS);
> +			del_arg.fc_len =3D cpu_to_le32(i ? 2 : 3);
> +			KUNIT_ASSERT_TRUE(test,
> +					  ext4_fc_add_tlv_test(sb, EXT4_FC_TAG_DEL_RANGE,
> +							       sizeof(del_arg),
> +							       (u8 *)&del_arg, &crc));
> +
> +			sbi->s_fc_replay_state.fc_replay_num_tags =3D 1;
> +			ctx->nr_bb_marks =3D 0;
> +			ctx->fail_map_blocks =3D i ? 0 : -EIO;
> +			KUNIT_EXPECT_EQ(test,
> +					ext4_fc_replay_test(&ctx->journal,
> +							    &ctx->fc_bhs[0],
> +							    PASS_REPLAY, 0, 10),
> +					i ? 0 : -EFSCORRUPTED);
> +			for (j =3D 0; j < min(ctx->nr_bb_marks, ARRAY_SIZE(ctx->bb_marks)); j=
++)
> +				KUNIT_EXPECT_TRUE(test, ctx->bb_marks[j].state);
> +		}

[Severity: Medium]
Are logical blocks [1, 2] already unmapped when the i =3D=3D 1 iteration of
the second loop runs?

The previous loop replays DEL_RANGE for [1, 3], which runs
ext4_ext_remove_space() on file1 and removes those extents.  Because
ctx->fail_map_blocks is set to 0 for i =3D=3D 1, even if
ext4_fc_replay_del_range() did not skip the sub-cluster range,
ext4_map_blocks() would just see a hole and never call
ext4_mb_mark_bb(..., false), so the test would still pass.

Keeping ctx->fail_map_blocks =3D -EIO for both iterations (and clearing it
after the loop), or testing a range that is still mapped, would ensure
the sub-cluster skip is actually exercised.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-ext4-fc-re=
play-blocks-v1-0-d7d9c0b6c54f@samsung.com?part=3D7
