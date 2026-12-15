Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335886;
	b=Ve6CQT0BRn16DlvTryUeZig7bgO8eMPuwVjrvbof2c/AMTzhinvj36XV6q8Q9qqJO8Ou
	 47O4YLjDSE31uglFjRbjTNixphbkMR7zMW68B2aF8HRsecZrXym/9ts6EhT+Z8Tmg5437
	 Mab/SR9IinLYLTEC1Gp0Pdckk7j0FOZ2euabr42QtqEnkj4Ui5ASr1icPzgMCcC0GEpWl
	 s+hOz+pR/WVhzpvjnlANi4K1wh5P16pqHdIL1hjGa5BgksJMr+FXYclvQTF+chuXqay+s
	 Me5AaJPJjeHzW2WdOx0SCDZ5ihikQkvMyLgx2e3t1XFgbR40JN0V5xnC24FMiGg8zkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335886;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=JNW98eVO4zRKGvf2pUYdByZezDrzXPMW/W/cHgHpiL0=;
	b=5i0CpP4oUTic4i+iBR+SMJOo1VnGwwTNQB2uPOXD5F6Tu0uNM+brGgQ4JYTnF288k4RH
	 BVqTIS1L1PEjmTJsM4ipHMeloT9VTlgsoTvjqDvVE+Ly8dx0izjiDQGCeeQaOtR7sMRf/
	 a5CfccAFFNBqWSUqE9k7IAmoWG5g4viQDjrkma9zs61EzmZtL6fkTxFi8+6yCnH+7kaD8
	 VjB20wy0tt/IMz8pLO67ZDtt9sTzbzjGNzL8CodLzngOSOvvxL3AJHweCpro7tkJ7oxt/
	 eyPgebxONeRrh/1ZdVolvmitgMlLt4pFMJCyJ+x4/k+zEVhm8CUGd2oEPBWddxXQP/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=tychen.cc;
	spf=pass smtp.mailfrom=tychen.cc;
	dkim=pass header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=hVOCOTFR;
	arc=none smtp.remote-ip=198.54.127.133
Received: from out-2z4y-a133.jellyfish.systems (out-2z4y-a133.jellyfish.systems [198.54.127.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 880B3606A32D
	for <linux-ext4@vger.kernel.org>; Tue, 15 Dec 2026 11:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 880B3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=tychen.cc
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tychen.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tychen.cc header.i=@tychen.cc header.a=rsa-sha256 header.s=spacemail header.b=hVOCOTFR
Received: from [10.18.116.108] (ec2-52-197-241-54.ap-northeast-1.compute.amazonaws.com [52.197.241.54])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jpbCN1317z6tkL;
	Tue, 15 Dec 2026 11:57:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=tychen.cc;
	s=spacemail; t=1797335878;
	bh=JNW98eVO4zRKGvf2pUYdByZezDrzXPMW/W/cHgHpiL0=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:From;
	b=hVOCOTFRO8fzvo0MntNSage5PAT95ima8RN1iVJ820+n7zLx7SHURfKi3mnaQVmYF
	 BLv99K35CwluJvYIuWZ2KNVvLtz5hLJQzH1R2O1s4eyrMkyFBfd2tjfg8ZgNf21vJL
	 /Own7IGC3kB2SYTdDUc67NiTPdDBF+s99xOUF0K3wYXouSZwQ12bCIBQH7CerAgbGn
	 79yIfrRqOwNW+Z4swYhf+abgbMunQKsCmunxkL1uuCn1dmpuw03hU/Nts8IPPOBtWO
	 aG70cyRL7ZTb4/PNcytb9yK9rvVlXGWlwyuyzZNQG09JXnxK7hOcsxZRKOmThXvjpx
	 QIDs9sDOWunQA==
From: Tianyi Chen <hi@tychen.cc>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: Jeff Layton <jlayton@kernel.org>, cel@kernel.org, alex.aring@gmail.com,
    viro@zeniv.linux.org.uk, brauner@kernel.org, jack@suse.cz, tytso@mit.edu,
    adilger.kernel@dilger.ca, libaokun@linux.alibaba.com, ojaswin@linux.ibm.com,
    ritesh.list@gmail.com, yi.zhang@huawei.com, neil@brown.name,
    okorniev@redhat.com, dai.ngo@oracle.com, tom@talpey.com,
    rostedt@goodmis.org, mhiramat@kernel.org, mathieu.desnoyers@efficios.com,
    mjguzik@gmail.com, zhaogongyi@bytedance.com, hi@tychen.cc,
    linux-fsdevel@vger.kernel.org, linux-nfs@vger.kernel.org,
    linux-ext4@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/9] filelock: move nfsd's delegation bloom filters into file locking
In-Reply-To: <20261215081231.96219-2-dennylin0707@gmail.com>
References: <20261215081231.96219-1-dennylin0707@gmail.com>
    <20261215081231.96219-2-dennylin0707@gmail.com>
Date: Tue, 15 Dec 2026 20:57:50 +0900
Message-ID: <179733587047.496706.13511428046225938253@tychen.cc>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
X-Envelope-From: hi@tychen.cc

> +	return jhash_3words(lower_32_bits(inode->i_ino),
> +			    upper_32_bits(inode->i_ino),
> +			    inode->i_generation, inode->i_sb->s_dev);

I tried v5 on btrfs. Only the original got a recall, but the
snapshot copy hit deleg_blocked too. :) F_SETDELEG returned EAGAIN
on the copy and succeeded on a new file in the same snapshot.

The original and its copy share s_dev, i_ino and i_generation.
Their filehandles differ in root_objectid (256 vs 257 here).

I wonder if we can keep that distinction here.

Thanks,
Tianyi
