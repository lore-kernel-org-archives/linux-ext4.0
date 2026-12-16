Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407768;
	b=VJ7BD2BQ0/kpkjyZd/JJi+Y4MNqwPIMFvesRC9fqeezTAWwXsDmo6o6/jkinQ1NDCqyA
	 YSdEuXrkDR6koX2YRfZjmC1pPo5/qVEh4p97zZOLPH+m2WxtsLUIZt2q32Iz9DTmCAP8M
	 fJR/QrosFKY+hGEqi9Ef1yCZ37qZsXLaRfkpc+gGLnpleAhw39+TwKOHPNkL2h74gW+p2
	 hF9uwjTT7NcvspOzRi4lUu/iXAfqiJ3bbdFGMLxXLwaM5wsEAXQK2ZwaSY/indvkhSuHt
	 mocGPeX5vyYLk0csS55QRHoWHsvnJ4oBspqsSHTGjOCttF8syeFvg6xbjwI6mldvuKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407768;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Reinject:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7KVbylYGvNEjY6QUD2cc4cY3N+HXBsjmbvJnwihwPfU=;
	b=J0gY6xigSwyHNr/p5LAI7LdPdLT/16d45pYamoOKZAV0LAin2ULm8RJy6hftIWXfqhx4
	 +IsmhX0aOhp9WQ6x+81Z7lKTMJm7T7dJewgnodeCz0Kr0UIL+swUfkjjwz8voCFY/Er07
	 kslio1XytU6AfuanQu8+fC+M4CGgMNrF5IHREIqlaSwd3GjMbnb14DwDNXwXmpXvlLPyQ
	 lEfMiDXMGa3Ho31UZjESY29BOFTiqSogwSYRXd1RHrjiQvua7in36RA+T8q29DD9j2mB+
	 K1QRBIDozx7lqSB+EOS4gNzl38VLsGbGQCT/n8sb+0BYRJFjrnnEP4JIB85jjDWuBig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b="UFY8/IYu";
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DB39606A31D
	for <linux-ext4@vger.kernel.org>; Wed, 16 Dec 2026 07:56:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DB39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UFY8/IYu
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG20Fvr1086377;
	Wed, 16 Dec 2026 07:55:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=7KVbylYGvNEjY6QUD2cc4cY3N+HXBs
	jmbvJnwihwPfU=; b=UFY8/IYuXiwjX7IFwC9zIXRw3y6TyOLTFTkmHFBH/bi5v8
	24Wb6rQdUi4hFFsQcoVfBbCMmk0xJCcHUhCAUsIuLTP4MJ9JxaZYgZlbs9os9Aig
	1i5rXUzcYO7l75Ddpnc/ocbfgaT5lkG3hfImYxd6Vq3r//G5lQv7oakkbQelaRzB
	c2aD9V1df3t7wpc7VjfSjonr4Yvl+kLfTjUTu8YU3oKYDHPPxQgEH0ytZBMA+Gpw
	ojZotPBtXfowEjd35VY2P5cHFjWO4o+2p8gUxJfXvL46CfEMrin7ftkAxrVoVoBW
	gZKO+1VB9j6c18yKtpUJ6yHpR2oR5kEjhcbeEtww==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfuyh8-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:55:46 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG7Cf1Q3384242;
	Wed, 16 Dec 2026 07:55:45 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725urfu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 16 Dec 2026 07:55:45 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BG7thrJ22545044
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 16 Dec 2026 07:55:43 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 775202004B;
	Wed, 16 Dec 2026 07:55:43 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C8E1920043;
	Wed, 16 Dec 2026 07:55:40 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.217.150])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Wed, 16 Dec 2026 07:55:40 +0000 (GMT)
Date: Wed, 16 Dec 2026 13:25:37 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Yifei Chu <yifeichu24@gmail.com>
Cc: linux-ext4@vger.kernel.org, "Theodore Ts'o" <tytso@mit.edu>,
        Jan Kara <jack@suse.cz>, Zhang Yi <yi.zhang@huawei.com>,
        Baokun Li <libaokun1@huawei.com>, hongao <hongao@uniontech.com>
Subject: Re: [PATCH v4 3/3] ext4: kunit: test a failed ext4_ext_dirty() while
 splitting
Message-ID: <ayJD-TtT51LR0aUL@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <20261212162122.916869-1-yifeichu24@gmail.com>
 <20261212162122.916869-4-yifeichu24@gmail.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212162122.916869-4-yifeichu24@gmail.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: GfU6nipPlO0CDIvaA9V32JDDAGkiolXp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfX2ReNO1JLU6ed
 4/YNe+nZadqM+92tE+1+12s8Vjs2N28av2DXwbv8VuiO53zr9PyUYv8xItHqNa0JfMuF6+AcpDf
 BE1r9YBY6Yj3uht+u4tfc2DQytnIwns=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOSBTYWx0ZWRfX2tIF3rV3i9z8
 bXMNj2WVDKGb7UwAAQao6vXIFs59q4+FVLEFJnb4A7+ctyNhfD/Ql/U1hSSskFj6taskTfHiv8u
 h8zewc/1M5GkuK3xHnhWUPpe13Jge+vsIVNkQ4vcg0/QVsm7jB1mEU6EmahB1xjjknNM9HezK+S
 AtdfNUXUzVLdNoDyDWbuftrU0Ba8JoJpZrG5Phe/vtSckldVzV6X+XIx3vl2ijyisUNuk7AAkrv
 BQCOb2kw6CVd9coqljKei5rXsnL+7JWU2coKf11d1Vhny8sbWrLsbEHkq06gbcci/mZ514PgN6X
 5YN3M+8sbwpkSkdPNn7Rs7ZAAK3CC34VWKsRwbviZcx0jeTWLeBpNDc34NNubYiWk/uuw8DvyzP
 SxsHLvQLtO3D+ok9BCdHS3FhmjgtYHEs6Z72KcdtU6bpR0JDdWPjeaiT+6TDtQTLvvYCpXfJu2u
 mujkY1MI4H6TlGYP0MQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b224402 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=pGLkceISAAAA:8
 a=G5gVApG8Tw0HHpEsTeEA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: 46zLwc34EKDG9MDBrLO_JldO4oBJwuMa
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160029

On Sat, Dec 12, 2026 at 04:21:22PM +0000, Yifei Chu wrote:
> Cover a split that cannot complete because the inode could not be dirtied
> with the truncated extent: make __ext4_ext_dirty() fail on its first
> invocation and succeed on the second one, which writes the restored length
> back.
> 
> The case is expressed with the existing test_split_convert() runner -- an
> exp_err field says what the split has to report -- so the parameter fields
> that describe the expected extent tree stay in use, and the path returned
> by ext4_find_extent() is released with the newly exported
> ext4_free_ext_path().
> 
> Without the fix in the previous patch this test fails: err is 0 instead of
> -EIO and the extent is split at map->m_lblk, i.e. the extent tree does not
> reflect the split that failed.  With both patches applied the whole
> ext4_extents_test suite passes (pass:31 fail:0).
> Signed-off-by: Yifei Chu <yifeichu24@gmail.com>

You are adding a lot of code to just test one specific case. I think the
right approach is to add a new test type  TEST_SPLIT_EXTENT_AT and let
it call something like 

ext4_split_extent_at_test() {
	ext4_split_extent_at()
	/* verify the results */
}

We can then add several tests around ext4_split_extent_at() example:

- how it behaves in transient errors (ENOSPC, EDQUOT, ENOMEM)
  - ex len should be restored and error returned
- how it behaves in critical errors (EROFS, EFSCORRUPTED, EIO)
  - dont care about ex len but error should not be overridden
- Also the test this patch adds can go here
- Anything else that might be worth testing

Would you be willing to take something like this up? You can always keep
it as a separate patch from the fix. The fix can go in first and kunit
coverage can go in separately later.

Regards,
ojaswin

> ---
>  fs/ext4/extents-test.c | 62 ++++++++++++++++++++++++++++++++++++++++++
>  1 file changed, 62 insertions(+)
> 
> diff --git a/fs/ext4/extents-test.c b/fs/ext4/extents-test.c
> index 6b53a3f..6bda659 100644
> --- a/fs/ext4/extents-test.c
> +++ b/fs/ext4/extents-test.c
> @@ -101,6 +101,12 @@ struct kunit_ext_test_param {
>  	/* disable zeroout */
>  	bool disable_zeroout;
>  
> +	/* expected error from the split, 0: expect success */
> +	int exp_err;
> +
> +	/* fail the n-th __ext4_ext_dirty() call with -EIO, 0: never */
> +	int dirty_fail_at;
> +
>  	/* no of extents expected after split */
>  	int nr_exp_ext;
>  
> @@ -155,10 +161,26 @@ static void extents_kunit_exit(struct kunit *test)
>  	kfree(k_ctx.k_data);
>  }
>  
> +static int dirty_calls;
> +static unsigned int dirty_seen_len[3];
> +
>  static int __ext4_ext_dirty_stub(const char *where, unsigned int line,
>  				 handle_t *handle, struct inode *inode,
>  				 struct ext4_ext_path *path)
>  {
> +	struct kunit *test = kunit_get_current_test();
> +	const struct kunit_ext_test_param *param;
> +
> +	if (!test)
> +		return 0;
> +
> +	param = test->param_value;
> +	if (dirty_calls < ARRAY_SIZE(dirty_seen_len) && path && path->p_ext)
> +		dirty_seen_len[dirty_calls] = ext4_ext_get_actual_len(path->p_ext);
> +	dirty_calls++;
> +	if (param && param->dirty_fail_at && dirty_calls == param->dirty_fail_at)
> +		return -EIO;
> +
>  	return 0;
>  }
>  
> @@ -314,6 +336,8 @@ static int extents_kunit_init(struct kunit *test)
>  			      0);
>  
>  	/* Add stubs */
> +	dirty_calls = 0;
> +	memset(dirty_seen_len, 0xff, sizeof(dirty_seen_len));
>  	kunit_activate_static_stub(test, __ext4_ext_dirty,
>  				   __ext4_ext_dirty_stub);
>  	kunit_activate_static_stub(test, ext4_ext_zeroout, ext4_ext_zeroout_stub);
> @@ -414,6 +438,16 @@ static void test_split_convert(struct kunit *test)
>  	case TEST_SPLIT_CONVERT:
>  		path = ext4_split_convert_extents_test(NULL, inode, &map,
>  					path, param->split_flags, NULL);
> +		KUNIT_EXPECT_EQ(test, param->exp_err, PTR_ERR_OR_ZERO(path));
> +		if (param->exp_err) {
> +			/*
> +			 * The recovery path must dirty the extent a second time,
> +			 * with the original length restored.
> +			 */
> +			KUNIT_EXPECT_EQ(test, 2, dirty_calls);
> +			KUNIT_EXPECT_EQ(test, 2, dirty_seen_len[0]);
> +			KUNIT_EXPECT_EQ(test, EXT_DATA_LEN, dirty_seen_len[1]);
> +		}
>  		break;
>  	case TEST_CREATE_BLOCKS:
>  		ext4_map_create_blocks_helper(test, inode, &map, param->split_flags);
> @@ -485,6 +519,8 @@ static void test_split_convert(struct kunit *test)
>  		ex = ex + 1;
>  	}
>  
> +	ext4_free_ext_path(path);
> +
>  	if (!param->is_zeroout_test)
>  		return;
>  
> @@ -990,6 +1026,21 @@ static const struct kunit_ext_test_param test_handle_unwritten_params[] = {
>  				.len_blk = 1 } } },
>  };
>  
> +static const struct kunit_ext_test_param test_split_dirty_fail_params[] = {
> +	{ .desc = "split fails because the first ext4_ext_dirty() fails",
> +	  .type = TEST_SPLIT_CONVERT,
> +	  .is_unwrit_at_start = 1,
> +	  .split_flags = EXT4_GET_BLOCKS_CONVERT,
> +	  .split_map = { .m_lblk = EXT_DATA_LBLK + 1, .m_len = 1 },
> +	  .exp_err = -EIO,
> +	  .dirty_fail_at = 1,
> +	  .nr_exp_ext = 1,
> +	  .exp_ext_state = { { .ex_lblk = EXT_DATA_LBLK,
> +			       .ex_len = EXT_DATA_LEN,
> +			       .is_unwrit = 1 } },
> +	  .is_zeroout_test = 0 },
> +};
> +
>  static void ext_get_desc(struct kunit *test, const void *p, char *desc)
>  
>  {
> @@ -1017,6 +1068,15 @@ static int test_convert_initialized_param_init(struct kunit *test)
>  	return 0;
>  }
>  
> +static int test_split_dirty_failure_init(struct kunit *test)
> +{
> +	size_t arr_size = ARRAY_SIZE(test_split_dirty_fail_params);
> +
> +	kunit_register_params_array(test, test_split_dirty_fail_params, arr_size,
> +				    ext_get_desc);
> +	return 0;
> +}
> +
>  static int test_handle_unwritten_init(struct kunit *test)
>  {
>  	size_t arr_size = ARRAY_SIZE(test_handle_unwritten_params);
> @@ -1040,6 +1100,8 @@ static struct kunit_case extents_test_cases[] = {
>  				   test_convert_initialized_param_init, NULL),
>  	KUNIT_CASE_PARAM_WITH_INIT(test_split_convert, kunit_array_gen_params,
>  				   test_handle_unwritten_init, NULL),
> +	KUNIT_CASE_PARAM_WITH_INIT(test_split_convert, kunit_array_gen_params,
> +				   test_split_dirty_failure_init, NULL),
>  	{}
>  };
>  
