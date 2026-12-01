Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796158130;
	b=smnMVS3peYpJN5KKZYiFANdgiJ7r1lK/SBpzd3stEEG7qKCDGfyQD0QoKaJ9tkWhE0rt
	 zCKM4GPqOU7Zo2xAamxbO15+qcOApD5hcKAZkR5BxX6iRFzYjOlEFIUKzTqc/HcMpfqW+
	 u2c9CPRQQ9F9L7M4QDk469WSWpE5ePIMc1biMGzh+WMWt4LR8i7PWTKtDP/DxImZ2770/
	 YRhcG5bGTCHjLRSLYPR58fD642j1MVK3U1r+6qFSAYiSiicdHoyz5Q0QecI0R/8D3XzuF
	 eDhqpSdqddEyK+ZcdMzV1ZozSDskcrwnN0GzZ/d/fCeMV5Fimc2cfTuwW5UaT4ODH2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796158130;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=4FwfaDwyEy6O3PtDUc2Lng6diztyUhEiUC66htFrTAY=;
	b=IuH8FlenRHe4KRV+isXOas7GIRbzzimdi2JBTJJ8b/0EBDGdSBuqXTETjlbjVXcM37xg
	 uQS1ZsQvzD0DtbEfelERKrgn8xZO8BX0m5+4kRLr925RyNvDjO+3vw3OyZE1urgPfuQ4e
	 8P/RI4S6c9RrBNrSsKQFefvMAG+cGyXavnDZtloeJRXO7ffqn/aRctHvQq7fUSlZuU66T
	 GgV0pbV7sgLbTV/EK+3QzN+5V8vm4Nd2IST9tnGCXEdNRw9g2PHzl/QKFHfJ5LcTfUucG
	 tA7xkoVMC5iIZ92EW/Uk/wWISnzum8fJVOKD5xlLF7DjMGmcunyDZHNTbocg8QSaW0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CwB3gN1s;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EAEA606A31A
	for <exfat@lists.linux.dev>; Tue,  1 Dec 2026 20:48:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EAEA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=CwB3gN1s
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4F
	wfaDwyEy6O3PtDUc2Lng6diztyUhEiUC66htFrTAY=; b=CwB3gN1sjdV8ApMIQ4
	RxO4JEU5Ghs/QWedOoxCHzmg7Rx80HQ4D1VdybEiDAqgCafn0BtUPsqpATDtf67Q
	EFdAXvdbWyG7JzUMF+7FgcmopWXu7FKtTW1Qqdm5DR8vUi4bxaZm8iQaErhG2AK9
	DaDnJ+HjyEtKrhOlRPU2eVLKw=
Received: from ubuntu (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wD3H3uUMg9rNw9vLw--.216S2;
	Wed, 02 Dec 2026 04:48:28 +0800 (CST)
From: Shaopei Zhu <shaopei_1012@163.com>
To: Andy Lutomirski <luto@amacapital.net>
Cc: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	exfat@lists.linux.dev,
	linux-fsdevel@vger.kernel.org,
	linux-api@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Matthew Wilcox <willy@infradead.org>
Subject: Re: [PATCH v12] exfat: add EXFAT_IOC_COMBINE to append a file's clusters to another
Date: Wed,  2 Dec 2026 04:48:13 +0800
Message-ID: <20261201204813.1008839-1-shaopei_1012@163.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <6D1D35CB-7F92-4C56-A691-3D2F67B2597F@amacapital.net>
References: <20261127183351.952174-1-shaopei_1012@163.com> <6D1D35CB-7F92-4C56-A691-3D2F67B2597F@amacapital.net>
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
X-CM-TRANSID:_____wD3H3uUMg9rNw9vLw--.216S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUO6pBDUUUU
X-CM-SenderInfo: pvkd01phlbiiirs6il2tof0z/xtbC6RxS4GsPMpw3GwAA3h

On Sun, Nov 29, 2026, Andy Lutomirski <luto@amacapital.net> wrote:
> This is weird behavior from an otherwise fairly reasonable API. How
> about rejecting a request that would require inserting zeros into the
> middle of the resulting file instead of automatically inserting zeros?

Hi Andy,

Thanks, that makes sense.  v14 refuses a destination that does not end
at a cluster boundary with -EINVAL and leaves the padding to user
space.  That also removes the code that undid the padding.

Shaopei

