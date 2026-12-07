Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796630122;
	b=pNSNVm//I1+U0Klw10Cu9WUqRhIlj0vTCiBDcBpsuLTnNbKL3H0W7kcIdOhvxKaAeklW
	 6yFpf4BixqKhGr2CvApxHh4L9NyxvozW2euHVgz9mhOqAhunJJE+gD+a1vdEfmmytUDYy
	 vobAKaTk601531WSL5nzI3TXkIKj4fRQ4thvj4ioLMWMD5WPhUxG6VCgKyM6fI8B5DOb0
	 Qyi9Ci4DjSGJjukgMFRRtqNhpNekK3mjx1wCTi2Iz/lkCB+htfrcjthiEiuZKmBqdPRo8
	 bODp14RycXtwVj0GIhPZYVHHyo/qheioXzUcoFRluRTiAtDA7ZGUGPtNCyG3kGpMwbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796630122;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=RxcjtgFVT8jEmWroNkqO1GYht4h2QvvxXTXLazSLcDE=;
	b=h/M0Xx7idEOW9JEiOzs2LKABn7Fgqz/9NjjGhML6XyNVAKvDmKRYC0SWYunfLWbOcW+/
	 z4cL9FyZ7NQ17/me3c0AH9tU/Yb3ynE9OB2X/Sus9msTvlrWcPSRQVCIVarkg5pi5m+Kt
	 8mt4l838R0O7OfMmNPBP1Cucwi77mS9gZYykpKp0MzgD2+gL57m8gxJeoiF4jqE5+TUlx
	 58yUMQeYQrD6Kh2P1bpD7IhiBVHz3jY4dRnJhQ7/jPILF6zFQZN0b3aV/FXprtO9HNKfE
	 gimyFLmKGIIWmBA7Uq2JJPO8OZ8IE0cst+f6i0JZPFQCFxEjFHplphI6dnmyKWDGB2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PYWQtbLC;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD0A4606A31D;
	Mon,  7 Dec 2026 07:55:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD0A4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=PYWQtbLC
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7707ME1624404;
	Mon, 7 Dec 2026 07:55:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Rxcjtg
	FVT8jEmWroNkqO1GYht4h2QvvxXTXLazSLcDE=; b=PYWQtbLC4ofXIX3e2+MS7K
	KvI6o7T3nQWTooeiTtYnhANysiUxW4IPqvmhIOjQjlaM5TS3p6RNAFJE0Ji+pjgS
	Na3CBi/ARUQ53fTE3OJbAs/px/NX8tvjHR/JLoEfF2BXM+SdRNB1UJnX4muEVtxl
	KcdedVwriu47qSeTdGbABNqQwUaA+dz6vWK3jg8aWPpas3aCElCgkHsFOY/fFpmI
	Cbh/uvUP8tH3hDIGvxqKpRqZOmaQJlajTWvJfVDshfLPXu+0BbtoTqyrPqR46i7K
	gMmmmBdkqcDG8OeW2Idw5uTux2Su8gj6AIytEcJo77Em2vy2E1cN6HwQTHlsdkug
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca42ys2y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 07:55:12 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76nEZ11397131;
	Mon, 7 Dec 2026 07:55:11 GMT
Received: from smtprelay04.fra02v.mail.ibm.com ([9.218.2.228])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwavm9m6-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 07:55:11 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (smtpav02.fra02v.mail.ibm.com [10.20.54.101])
	by smtprelay04.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B77t7Ef6619578
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 07:55:07 GMT
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 0431E20043;
	Mon,  7 Dec 2026 07:55:07 +0000 (GMT)
Received: from smtpav02.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3475C20040;
	Mon,  7 Dec 2026 07:55:04 +0000 (GMT)
Received: from li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com (unknown [9.124.215.42])
	by smtpav02.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Mon,  7 Dec 2026 07:55:03 +0000 (GMT)
Date: Mon, 7 Dec 2026 13:25:01 +0530
From: Ojaswin Mujoo <ojaswin@linux.ibm.com>
To: Venkat Rao Bagalkote <venkat88@linux.ibm.com>
Cc: Ted Tso <tytso@mit.edu>, Jan Kara <jack@suse.cz>,
        Ritesh Harjani <riteshh@linux.ibm.com>,
        Madhavan Srinivasan <maddy@linux.ibm.com>,
        linuxppc-dev <linuxppc-dev@lists.ozlabs.org>,
        LKML <linux-kernel@vger.kernel.org>, linux-ext4@vger.kernel.org
Subject: Re: [next-20261111] ext4: Oops in ext4_writepages() during fast
 commit, replay (generic/483, 64K pagesize, ppc64le)
Message-ID: <axZmVXXRTARwpnPT@li-dc0c254c-257c-11b2-a85c-98b6c1322444.ibm.com>
References: <0d9a9fd6-3824-4709-a7f7-eb1d5849e079@linux.ibm.com>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <0d9a9fd6-3824-4709-a7f7-eb1d5849e079@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfX2bDCkgOqfQHF
 9oB2f6TN3lneBmRlz4KyjsmdA9fuB4heLytjuE2+7gPsfQ8W5PuMUJjf45ienHt6UvhvQfpXDp6
 zGzrkE/syR8E3U34fLXVxv1gBk1sq0bE5f2kyjgIOel59jsTyYr+f/vsG0Xxfk0BXY2M7MDCNWC
 dJVoABZZhftuTr2yizuhuWHX+kuF2Z1wjVPRxGOOesetqlb46oYFXcSUKjnTsjnO48bLqK5tj5g
 09Y9FMUlnXomD+XFRC26dXf5WPp1C9wfz3ghhkcPO2ViWnunmyCpKpaMkEMPXu5RfTwxwLDukwC
 yKtrGYBvWPE5xC1Ssa67WtHThI0m9fAxJf8qsGskHmKPF0dbO/3O0G/cioOwdnkFsDoWDmiFQNx
 eEw7BL7pP+dxtdYBmrL1PcnUE9190M2S8eWvKNuS/wcpRPSQIvqml6gf/pfB/kBDiPEPYBxquhn
 enS8rUoqKaigdMEhIRQ==
X-Proofpoint-GUID: KjzXM1ydfco_1weHPOJ9i5m7RuNySlvF
X-Proofpoint-ORIG-GUID: KjzXM1ydfco_1weHPOJ9i5m7RuNySlvF
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b166660 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=nb4mHdC1gGYaSOJXoIwA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxOSBTYWx0ZWRfXx/sTAtqoaJt7
 MsZ/ym38IEbmYqHQXIrOjmtSHCxDReiJNMmN7uKRqsTauBd/vZi4iN3Y7axAvVlkzXiV5bSDUVe
 s/ujPpza+lsUrDfheUJvDkBDdE4g5t0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1011 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070019

On Thu, Nov 12, 2026 at 12:08:05PM +0530, Venkat Rao Bagalkote wrote:
> Hi,
> 
> While running xfstests on linux-next next-20261111 on a Power9 pSeries
> LPAR with 64K PAGE_SIZE, generic/483 on ext4 (64K block size, fast_commit
> enabled) triggers a kernel oops.
> 
> 
> Reproducer
> ----------
> Kernel:   7.4.0-rc2-next-20261111 (ppc64le, PAGE_SIZE=64K, Hash MMU)
> Hardware: IBM 8375-42A POWER9 (pSeries LPAR)
> 
> xfstests local.config:
>   export FSTYP=ext4
>   export TEST_DEV=/dev/loop0
>   export TEST_DIR=/mnt/test
>   export SCRATCH_DEV=/dev/loop1
>   export SCRATCH_MNT=/mnt/scratch
>   export MKFS_OPTIONS="-b 65536 -O fast_commit"
> 
>   ./check -ext4 generic/483

Hey Venkat, I believe this is already fixed by:

commit aceadbccd428fb8e6593b27a3091d961f80225d1 (HEAD, ext4/dev)
Author: Theodore Ts'o <tytso@mit.edu>
Date:   Wed Nov 25 20:13:01 2026 -0500

    ext4: don't track metadata buffers on an inode during fast commit replay

And this has been picked in the latest linux next.

Regards,
ojaswin

> 
> 
> 
> Oops
> ----
> [14844.411091] EXT4-fs (dm-0): mounted filesystem 7ef13de7-... r/w with
> ordered data mode. Quota mode: none.
> [14847.236154] EXT4-fs (dm-0): unmounting filesystem 7ef13de7-...
> [14847.275380] Kernel attempted to read user page (1174770000) - exploit
> attempt? (uid: 0)
> [14847.275406] BUG: Unable to handle kernel data access on read at
> 0x1174770000
> [14847.275414] Faulting instruction address: 0xc00800000ed42f74
> [14847.275423] Oops: Kernel access of bad area, sig: 11 [#1]
> [14847.275430] LE PAGE_SIZE=64K MMU=Hash  SMP NR_CPUS=8192 NUMA pSeries
> [14847.275575] CPU: 26 UID: 0 PID: 53042 Comm: mount Kdump: loaded Not
> tainted 7.4.0-rc2-next-20261111 #1 PREEMPT(lazy)
> [14847.275587] Hardware name: IBM,8375-42A POWER9 (architected) 0x4e0202
> 0xf000005 of:IBM,FW950.80 (VL950_131) hv:phyp pSeries
> [14847.275597] NIP:  c00800000ed42f74 LR: c00800000ed42f70 CTR:
> c0000000009e2a60
> [14847.275647] CFAR: c00000000000db4c DAR: 0000001174770000 DSISR: 40000000
> IRQMASK: 1
> [14847.275771] NIP [c00800000ed42f74] ext4_writepages+0x12c/0x3a0 [ext4]
> [14847.275908] LR [c00800000ed42f70] ext4_writepages+0x128/0x3a0 [ext4]
> [14847.276038] Call Trace:
> [14847.276058]  do_writepages+0x190/0x330
> [14847.276073]  __writeback_single_inode+0x9c/0xa30
> [14847.276087]  writeback_single_inode+0x18c/0x2a0
> [14847.276101]  write_inode_now+0xc0/0x100
> [14847.276114]  iput_final+0x10c/0x300
> [14847.276128]  ext4_fc_replay_add_range+0x2f0/0x5a0 [ext4]
> [14847.276262]  ext4_fc_replay+0x564/0xdd0 [ext4]
> [14847.276394]  do_one_pass+0x9bc/0x1370 [jbd2]
> [14847.276439]  jbd2_journal_recover+0x358/0x400 [jbd2]
> [14847.276481]  jbd2_journal_load+0x28/0x110 [jbd2]
> [14847.276530]  ext4_load_journal+0x7cc/0xc60 [ext4]
> [14847.276664]  ext4_load_and_init_journal+0x6c/0x680 [ext4]
> [14847.276801]  __ext4_fill_super+0x1454/0x2360 [ext4]
> [14847.276937]  ext4_fill_super+0x188/0x4d0 [ext4]
> [14847.277072]  get_tree_bdev_flags+0x250/0x350
> [14847.277086]  ext4_get_tree+0x24/0x40 [ext4]
> [14847.277221]  vfs_get_tree+0x78/0x210
> [14847.277234]  vfs_cmd_create+0x8c/0x1a0
> [14847.277246]  __do_sys_fsconfig+0x58c/0x880
> [14847.277259]  system_call_exception+0x3c4/0x600
> [14847.277273]  system_call_vectored_common+0x15c/0x2ec
> [14847.277477] Code: 387f0740 480b8b11 e8410018 ebff0740 7dbe6b78 386d0030
> 480b8afd e8410018 ebde0030 7c7ff214 480b8b65 e8410018 <7d3ff02e> 7f83e378
> 39290001 7d3ff12e
> 
> If you happen to fix this, Please add below tag.
> 
> Reported-by: Venkat Rao Bagalkote <venkat88@linux.ibm.com>
> 
> Regards,
> 
> Venkat.
> 
> 
