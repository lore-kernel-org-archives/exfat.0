Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035245;
	b=gDZZPGpY5RNwxsE5AquOirtYaIe6leY8OTl7pzBf370yfYQ/7W5AM7WWKXHIMeIbw6ox
	 XxQ/W7oW2REEBHpg9VzqWSyVH5CLwhItotit6QBszzgy7dBnaIk4BLwVu4PhqevF9Arii
	 u1SMsczK+oE1rsFw2/NLiJKkozvx1d0OCw8pbvMOsU9aNartIADErGWTUD+DDsPn2C0Tu
	 ikI9TpGESn+3m2BfHIJnNvX7Dtt5PWir7CHzDgTlEymwrvDb64ZxRu6DNiRIJzSEI2pU/
	 98FgG8R/WQrU0DporvVTSjio5thda7qAXzRZ19v+bhJ9QWddEcCf2d+GqhnFNhExu6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035245;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=Qjemv3PyOtugNAm0dBPWY5Sif3se+7LAaFKMUzUJAzA=;
	b=AErxOgaZ/KQbqhU+p+BS7o8uGLkt5Ox+Iu3LgWPtqgt7NANR1IP2a6WRno3wVZ2xC8zX
	 9FaSHZ0b0wyoAWTlhZ3GNIMC/MBWDwbcLPTqFNtpQfxyQ+Lj6A9Q0VLls+iPXHKUP3obw
	 olqLvem3VJqwZkTusfNiDtRg0VxJ5JsNw43ERK0JLb1IMWSI9IchAYxkGrEFqmz1rZK1i
	 6w0trQzlRR/6DTNhLUOBULOBC0xlbru+mBtfS0fCuRgfdRiLjLS1dxzfT5Mjh+6TBKXoz
	 ig+nOWsTM17K5TSP7NYy5Myi1uf13sRMLUBmoSZXLyKqs4KSHD9e9zFUm6j2YW6lGig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq8t2Z8B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52C70606A329
	for <exfat@lists.linux.dev>; Mon, 30 Nov 2026 10:40:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bq8t2Z8B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BAA5E1F00919
	for <exfat@lists.linux.dev>; Mon, 30 Nov 2026 10:40:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796035244;
	bh=Qjemv3PyOtugNAm0dBPWY5Sif3se+7LAaFKMUzUJAzA=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=bq8t2Z8ByNNjU68qaf3NPjFydYqy6tGmRTVBhdM/bM9hRMiJXtjL5ARcmMdOxg+r3
	 omPEKBpQlhIgj+cjJffAslNBLaQklURmh6y6mShQ+LcnjfGjzT5qE1U2eoKJRPRJYm
	 4ok+Xd9IEvLUMEDscZ0Q4oy+GHL+PXwfKchmbLgchFf4nGLhxMqCNXBRUFPLUWPBsr
	 xbIlT3uhePe3REr7jSZRVXEZ9VMyVx7gxXNzlgSyNAtu2gzSvMCPZT2QJ7ScTWs1UB
	 DFYLPlYoSvfXZ7+LQKrBCzEg2+h5bbYpx+v4pdk26h+cw6c7EUfD1lmNgdIJgT4iGl
	 58z9aogJSRi9w==
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c4cac7a7d3cso1521857466b.3
        for <exfat@lists.linux.dev>; Mon, 30 Nov 2026 02:40:44 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERO2guyQfJKcTN3FQ6YzUeAEvHaccYFFTetXbUvOBaf356gclxNSVh1ldhsmkBHjGPNyqtgQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9rIjhkH/3F9NO27VT3XZfP9XFdENEkys5AUsQlH1KnBj6Zdtz0
	Lp3XtKy3op+2HC029mplljxsWN+6jQWsbW7Pjs/eVD03iMp3P4wFeRQA9+wBnViz3lUjR054Huy
	dgP1tpDpIaZRKWQe9IrLwSHH2P8U3dbw=
X-Received: by 2002:a17:907:e00b:20b0:c4d:22e2:1a2b with SMTP id
 a640c23a62f3a-c513a47e2ffmr1760124466b.1.1796035243355; Mon, 30 Nov 2026
 02:40:43 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130065620.2178115-1-shawnq1@163.com>
In-Reply-To: <20261130065620.2178115-1-shawnq1@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 30 Nov 2026 19:40:30 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-SFZQj3kBpaRSXSVeThjm3aLJ3QLnP8DE5K53tXHptpg@mail.gmail.com>
X-Gm-Features: Aa3M54oyUh9Dl2Qm0y0BuFf9coEB95fOCWLZJ2ghFd24sGQFbvaopT4uVJgyRoA
Message-ID: <CAKYAXd-SFZQj3kBpaRSXSVeThjm3aLJ3QLnP8DE5K53tXHptpg@mail.gmail.com>
Subject: Re: [PATCH] exfat: skip FAT walk for out-of-range readdir offsets
To: Shawn Shao <shawnq1@163.com>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -90,6 +90,10 @@ static int exfat_readdir(struct inode *inode, loff_t *cpos, struct exfat_dir_ent
>         max_dentries = (unsigned int)min_t(u64, MAX_EXFAT_DENTRIES,
>                         exfat_cluster_to_dentries(sbi, sbi->num_clusters));
sbi->num_clusters includes the two reserved clusters. Please use
EXFAT_DATA_CLUSTER_COUNT(sbi).

>
> +       /* Don't walk the FAT beyond the maximum dentry count. */
> +       if (dentry >= max_dentries)
> +               goto out;
exfat_bytes_to_dentries() has already narrowed the position to u32
here, so an out-of-range offset can appear to be a valid index.
Please compare *cpos against exfat_dentries_to_bytes(max_dentries)
before converting it to an index.

Thanks.
