Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158109;
	b=Gk0s+jhSzMKwRZVQRJY4mqqez4D2Yxka+9DzaorIGjs+3nDQZ8tKuSGtTTpPI9KOLxpF
	 GZ45GKSJtIKVB6QuXSEEd1qHTm4ILe1O6w2QHCKt/4zpp1m67vGi1eXa1r7+tUKA5EdZu
	 lWr/+Rtxi+qsMzqBaPhWhacCIKZkuVKZOe9fbo3uXibgtWm7tSQqiUlVt64gX6Q1emtmw
	 sG1nTGP0EA3u/uojSkqyBa/GXftt/SBXExPSuqWBPzZ3o4o9thsZPVwranaF15oJ6c20d
	 Aa7SNkP5z0bMquQjUKtEi3gyfjKpZG3lDDIykK8lty1wjFaWwOZz7BTL5QM8F2S8uZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158109;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=ldqszqO+TOI1SF3gRBtmRVT8xjO6o5/BUM3aLk2I8jY=;
	b=SCuCx03CD+sDu89KJXGH833ySTAkKRiWj6vUrfDNWjUpQNacmvCHYe6hrCS+Yc+XcPvb
	 mDxarulaY8GlSbyRpwGbH6ly/DyzypjHGHLUTwpwTjDA21mBsGkEynB4QVLf7pCMa15j5
	 qr+dBFKMTFf3BtpoKSC5+nbvXj0a6EXUpIRqa6bnRXkTy1lJrHvg0rYnpYm4Xlp0JXbca
	 RxL2Wt/0NGy6J3HudipuLzB+pnnXTKYR5erdkA8gS9uttjnFBBVTJNyE46X7PCXGb50t1
	 Gu50cbOAfSKP89UUW03JWGqRUgIRs66SMFiUHrvqk5WxcPnXWNmlZmeX4/cKh9G17tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b="gG/0zI2j";
	arc=none smtp.remote-ip=220.197.31.4
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6C18606A31A
	for <exfat@lists.linux.dev>; Tue,  1 Dec 2026 20:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6C18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gG/0zI2j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ld
	qszqO+TOI1SF3gRBtmRVT8xjO6o5/BUM3aLk2I8jY=; b=gG/0zI2j4xFDSLsZxg
	ArGXKwtptbijdoUqwWK7iZZs5g+Yb2PzSDcAmm+Z2Cp4jDLwjrYQJEf5iwKFFiXY
	hippChCV8r6tZnwLO0xd1zaMq8tYvq2aG1hfyeUl99TUrQsGvMJweovyz4cb69Mg
	x36Llt8k1soHC1pGMgkyUuffw=
Received: from ubuntu (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgD3P615Mg9rPtRxJQ--.11761S2;
	Wed, 02 Dec 2026 04:48:03 +0800 (CST)
From: Shaopei Zhu <shaopei_1012@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matthew Wilcox <willy@infradead.org>
Subject: Re: [PATCH v13] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
Date: Wed,  2 Dec 2026 04:47:46 +0800
Message-ID: <20261201204747.1008821-1-shaopei_1012@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAKYAXd_ZOpU+AZ=KuEFg+X+EBLtDVcs4jZ5AcjWFO0B3s5iCEA@mail.gmail.com>
References: <20261128135710.961256-1-shaopei_1012@163.com> <CAKYAXd_ZOpU+AZ=KuEFg+X+EBLtDVcs4jZ5AcjWFO0B3s5iCEA@mail.gmail.com>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PygvCgD3P615Mg9rPtRxJQ--.11761S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUO6wZDUUUU
X-CM-SenderInfo: pvkd01phlbiiirs6il2tof0z/xtbC6QRM2msPMoQ1LwAA3z

On Sun, Nov 29, 2026 at 11:10 AM Namjae Jeon <linkinjeon@kernel.org> wrote:
> > +       err = blkdev_issue_flush(sb->s_bdev);
> Please return the error without updating the source entry when
> blkdev_issue_flush() fails.

Hi Namjae,

Thanks.  You are right: if the flush fails, the destination entry may
not be on the medium, so the source must not be emptied.  v14 returns
the error there without updating the source entry.

Shaopei

