Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=111.202.70.125
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810095;
	b=Z+JoE5xDQu0XbtaS/ty07exe5DbbFxuL4kosPcv8nxt5NoGB6dRpyBCE9j0lwOUldMge
	 bOXGyV3QSiC4I3Q5N40Ic+NdzBDPV0GAioAhSACzgcMoy2m6AXXnmrKUFdO4xGm5XHNLj
	 5W9ywUozGbN1+w09FHYg1WASr/HQ8P58FNzYMJivN782Vywy7ByN5rIhMWYjbhN2dBDmg
	 P4liI+DW2rDtxWqKBbsn7s1C7Z06Pme0ZH9T24Y4Hy/RjwZuFZJeGWOL+REgp6y564Rm1
	 bMC49OumDkpcBOrIS1lc2tg9K8AAnshmJX7ZIPW1+npyUsSyXPDN+SB+2bEj+7bI4cQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810095;
	h=DMARC-Filter:Received:Received:Received:Date:X-MD-Sfrom:X-MD-SrcIP:
	 From:To:CC:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:User-Agent:X-Originating-IP:
	 X-ClientProxiedBy:DKIM-Signature;
	bh=e97ASPKzLgRhnK90x6bCwBwP8L2bRgqqBCCHfYv5rd4=;
	b=lDYah1URjb7/SEYaAhi09vnjPFDaA6fFfEYiaaakctAB6wo8seHf0wxYS/Uhpp6DzSZS
	 3GIGSH9MLnJTKN+h//EFqkJolRiK6sLDhGj+B8MWPCAlAvcWXSGY3XwDz4Ih1TuNremc1
	 WfUfVdsFTSniFBok7b8n8oLg4dHfThqF8/LTF+xp4Ka6yhNQWekQzdxMUFo5uhQVzMbEf
	 R+TCJPs2Iu62nqluoxcKtJpVhbV2dU2zBmQtfqc8nja0EN1nxT7mWC/MpqnmqS85hoJYg
	 c+e0O0omrU+2bNG/vfHziOvfq6xo5u6n+HieYYvEvFrFnilyjU7yWSLGwmaN3IKjNBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=didiglobal.com;
	spf=pass smtp.mailfrom=didiglobal.com;
	dkim=pass header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=e9yui9mE;
	arc=none smtp.remote-ip=111.202.70.125
Received: from mx10.didiglobal.com (mx10.didiglobal.com [111.202.70.125])
	by smtp.subspace.kernel.org (Postfix) with SMTP id 6B30A606A31F
	for <linux-ext4@vger.kernel.org>; Fri,  1 Jan 2027 13:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B30A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=didiglobal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=didiglobal.com header.i=@didiglobal.com header.a=rsa-sha256 header.s=2026 header.b=e9yui9mE
Received: from mail.didiglobal.com (unknown [10.79.65.19])
	by mx10.didiglobal.com (MailData Gateway V2.8.8) with ESMTPS id CAAE4180813DCC;
	Fri,  1 Jan 2027 21:27:59 +0800 (CST)
Received: from BJ01-ACTMBX-04.didichuxing.com (10.79.64.12) by
 BJ02-ACTMBX-01.didichuxing.com (10.79.65.19) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.45; Fri, 1 Jan 2027 21:27:59 +0800
Received: from didi-ThinkCentre-M920t-N000 (10.79.64.102) by
 BJ01-ACTMBX-04.didichuxing.com (10.79.64.12) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256) id
 15.2.2562.45; Fri, 1 Jan 2027 21:27:59 +0800
Date: Fri, 1 Jan 2027 21:27:49 +0800
X-MD-Sfrom: jinkehan@didiglobal.com
X-MD-SrcIP: 10.79.65.19
From: Jinke Han <jinkehan@didiglobal.com>
To: <linux-ext4@vger.kernel.org>
CC: <tytso@mit.edu>, <adilger.kernel@dilger.ca>, <jack@suse.cz>
Subject: Re: [PATCH] ext4: Fix missing set of trimmed flag in jbd2 discard
 path
Message-ID: <20270101132749.GA20866@didi-ThinkCentre-M920t-N000>
X-Mailing-List: linux-ext4@vger.kernel.org
List-Id: <linux-ext4.vger.kernel.org>
List-Post: <mailto:linux-ext4@vger.kernel.org>
List-Help: <mailto:linux-ext4+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ext4+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ext4+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ext4+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="us-ascii"
Content-Disposition: inline
In-Reply-To: <20270101105643.GA17779@didi-ThinkCentre-M920t-N000>
User-Agent: Mutt/1.9.4 (2018-02-28)
X-ClientProxiedBy: BJ02-PUBMBX-01.didichuxing.com (10.79.65.22) To
 BJ01-ACTMBX-04.didichuxing.com (10.79.64.12)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=didiglobal.com;
	s=2026; t=1798810082;
	bh=e97ASPKzLgRhnK90x6bCwBwP8L2bRgqqBCCHfYv5rd4=;
	h=Date:From:To:CC:Subject:Message-ID:Content-Type;
	b=e9yui9mExhvK1YbPhu8wm68so/7CRw4z2LECMJlhKuCbMotGY5PY6eoaMxmL+PINO
	 b75ydmJ7bOZS7opJt/kJxcoHccED8PcBCnV+qKxPYCNdW4cpPeY/Ro4+HUqPP1oKwi
	 peGYJuS+gOhdY08uLTGk951A0sfRYwez4TTA/jGc=

Hi all,

I just noticed Xing Ma's patch ("ext4: bound online discard scan and keep
WAS_TRIMMED in FITRIM"), which modifies the same area and addresses a more
important issue by bounding the online discard scan to `max + 1`.

Please consider this patch withdrawn; I'll rebase/re-evaluate if
there is still an independent gap after that fix lands.

Thanks,
Jinke
