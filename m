Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801837;
	b=OV6dCf+bekxY7/dkWMC09hw7GfhRp/hTkPVFkd+xFTiv/dV0doucirHarA/8gstLsMhs
	 P1skUormWIEP+OP+FCsHykZVwBLE3yaiTVGgsSmxz5kGkK/1mqfUOgjmRszSc1VwKKM++
	 SOLiDjk9hFFDXPdz2GcBys14DPW/cPVxkPFR8qr6MKx2MdD9JReeSh9aKnTjwDZcLshRX
	 h+FKyU/o7REnE8hw68bo9ItJWKZkTHngWmTJbnLZvSBKpDGgYRR3BXSuiAzss7aY9v600
	 JRQsA4MpcmdNaYLOCEVB7IGLSybC8iP15jP9eLd6tKaZBoHcg4PI00KIMBYR+wmwdqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=gS02WYO20LGgVHp+DBXS6j+MbE+6GX8A7WGySOS5Pjk=;
	b=KRYWq4bocgFHTGAGFh5Hx6zhse8tXBtmIv2agDI2j9GbLhqtL1a3u4C5S2sgJ+6ETCuH
	 5wIwGjLCGEIpis1m+TmVXkKaFvTOfLgwKae33hE4B5ZJYzjFPZYfEPPP/M4VI/hzS/7wp
	 3bcD1VYFFf1F5ku+mW+Ol6ZVMPr+/CGobLiSR10CwPtdR7lBDOsrk1eXRVnxPIWVFLB5J
	 R8BnyI8E1z3Pk47M5Nlqk6Na6jQryvQJzS9TzhuclBWw9orkEXbxPMavdXNEem5ianwIl
	 Y8TBA7lFzMNy4bvCfx3p5tuPUUIm0Kd6MbGmWl+26gWhMuszchT6PjXr2oS1KEMs99A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=e2b.dev;
	spf=pass smtp.mailfrom=e2b.dev;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57A4E606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 11:10:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57A4E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=e2b.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=e2b.dev
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so59869535e9.0
        for <linux-ext4@vger.kernel.org>; Fri, 01 Jan 2027 03:10:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=e2b.dev; s=google; t=1798801826; x=1799406626; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=gS02WYO20LGgVHp+DBXS6j+MbE+6GX8A7WGySOS5Pjk=;
        b=CKuzJG31q0lSOfhs0wb4zFq5IRu0JH2eQy/bP6E0wGtidgAIe51707E4ZBkMSajjZ1
         cPNZcSaclYl6UJRK9HWttn0i8J8WhHBhoufEN1tzgiXgZpn5WjPZ7ddvF7noVDSz1Ts5
         8Z3zEUg3EQUbzqA/s2Vh1dU1B9DD+A1yEiZBTup992G9fQ31HOo4TVZWzz7Yc8HCTzVw
         Z8sVmFcddPGPF2D658LEY7qVzPyLJzKuTF3A/YQSjaKTnQYTSFAIKljSUwxVhPXXltaI
         Ovg8ShIfpBWYpLOsVba3zTTnJ/HysU7P7tEWa1kepxd7Kfs2UrlddKP04J1oFgaz0REi
         Xs/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801826; x=1799406626;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gS02WYO20LGgVHp+DBXS6j+MbE+6GX8A7WGySOS5Pjk=;
        b=UBIxz/Kg2iLTfPXoEO4u1TFf5MY8iuQublA4b1Xy+F56NUVb0ORdFcmmhDh18c6HCT
         r7vZkq6NQAibqdMxlLs9b8ugu1GPQHzf7za7ZcrGEoUbihSzbImo+seARIW9nvelv2JH
         /oUixPJdUe4+MulBuJtz6q7PKPv5JMfEdUnU780y/+/dzxkqNWLL1dMr32FIuALO07lL
         ofkB7NbdWC772TPcpfsgtOho01ptMIj6r4pCG/EbrGDHPE5P4za24hwKnmAzrL+faFLA
         MK702bGErVUo4p+GphgJnUXM2ZG4aqDU+sGM0tLdMyHDFGnVP9c8j+v29ky1GQnsSp9+
         ldcQ==
X-Forwarded-Encrypted: i=1; AL+hErGo/DflxbVdLYljYN6g7qujkJXmoXYH26jiI4KT39Co5oTm5MByEjEghI0p1jyTB8GPFy0mf2Sqb+R8@vger.kernel.org
X-Gm-Message-State: AB4q+uGxZ/a6mCS5W3Aib75YgRA8Be3EvuvKDF3p06fR4+1TRMlA7/l8
	ttWyz/5LKsT1SG/TWY9g/m50DV6JlXVQQM4yUR/4Ot1CitQAZvB7mWPO43kZKMQrvgc=
X-Gm-Gg: AZFdTZer5VsrK18B+zv70Z2zFWXbJl8SXrjMg3X2aOJ8fa0GOjIYtchgxJsaXXjxKMl
	EuVoP1cvFhUJM2KXeZ63P2oKImOTVcWIfblde20GR5Ri2lAMDCO2HcIK8HbvztxVz3uJTZLsX9O
	nS1eKDcq+mceArcumgUTQXxohb1E+PN4/EDaUmvQR2A7zieP6RVwyq0Bq/hpeEswIYBuodJEKFe
	WZ/Bc8MlRARLkW+TguIE2gTNSlsYcyhAZJE5Seffn/MmVt0n0wBhfoccpvs5h9s2KGeQFzXMO7d
	CRze+KNTBSdP/2ok71EpA2iS9xfCHKS37D5IQblGknPtwnh6OPrZ9zWSmAjDuSeDIuGTjC6IRe2
	CE1uKtZdA++ng3wZ5rj0qY2aMY7XRkJelhzSJdGrsdr3tNnd+hClJacZWJOh8p97mfoCOUp+y4d
	yVmxyL+34/uwM/K21321NYLYghL6WykMxaP5QJtEN4tc0X8rP3hBCuxPYt1dNutrHo3uu09Y6MI
	23kgTmg/VBw3kTWMq7Hzl23zm4lJ1v1DVSdWJut1sa7fUgQttERlIDKMlzUxEbUBCbyXi7t8qmi
	tSfSXmMVwtpHkkZhSN5NLlIdg1FyXq7BZ3D+EbtY/wTeE0AiT1HUcbI=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr510749085e9.24.1798801825655;
        Fri, 01 Jan 2027 03:10:25 -0800 (PST)
Received: from fedora (nat-86g.starnet.cz. [109.164.54.86])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1cd030asm80060941f8f.50.2027.01.01.03.10.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 03:10:25 -0800 (PST)
Date: Fri, 1 Jan 2027 12:10:21 +0100
From: Petr =?utf-8?B?VmFuxJtr?= <petr.vanek@e2b.dev>
To: Jan Kara <jack@suse.cz>
Cc: Theodore Ts'o <tytso@mit.edu>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Ojaswin Mujoo <ojaswin@linux.ibm.com>, "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
	Zhang Yi <yi.zhang@huawei.com>, Deepanshu Kartikey <kartikey406@gmail.com>, 
	Arbab Haider <arbabhaider649@gmail.com>, Qing Zhang <diasyzhangqing@gmail.com>, 
	Lingxing Guo <lingxing.guo@linux.dev>, linux-ext4@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 3/8] ext4: restore inline data when converting it to
 an extent fails
Message-ID: <202711104330-azeDUmBbwYv3oVI4-petr.vanek@e2b.dev>
References: <20261222082857.734341-1-petr.vanek@e2b.dev>
 <20261222082857.734341-4-petr.vanek@e2b.dev>
 <5tegzfynstvpreh7zg55ejzhvqb4pijlar5x7ais4ijq5pc5ca@qftb6pmq73fs>
 <iwgz57mteyqy75xe24wa2musacr4n2k7bjrj3n7t6b6u6g7qxc@36ihw43ffvmy>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <iwgz57mteyqy75xe24wa2musacr4n2k7bjrj3n7t6b6u6g7qxc@36ihw43ffvmy>

On Tue, Dec 22, 2026 at 12:21:57PM +0100, Jan Kara wrote:
> Hrm, but I can see Sashiko found a race with ext4_page_mkwrite(). I think
> we need to properly synchronize ext4_convert_inline_data() against an
> already running conversion in ext4_convert_inline_data_to_extent() so that
> it rechecks & returns only once that is finished. Maybe we'll need a new
> inode state for that so that we don't have to grab xattr_sem on each
> ext4_page_mkwrite() call.

Right. The race is there today too, since ext4_convert_inline_data_nolock()
also restores the inline data on failure.

For v4 I'll add a small patch before this one with a new inode state, as you
suggest. It is set while the inline data may still be restored, and
ext4_convert_inline_data() then takes xattr_sem to wait for the outcome.
Otherwise ext4_page_mkwrite() only tests one more bit.

This doesn't cover a small buffered write racing with page_mkwrite, which
checks EXT4_STATE_MAY_INLINE_DATA directly. Arbab's series [1] fixes that one,
and I'd leave it to him.

[1] https://lore.kernel.org/linux-ext4/20261126070748.272109-2-arbabhaider649@gmail.com/

Thanks,
Petr
