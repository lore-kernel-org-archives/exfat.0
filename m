Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795997048;
	b=VXSYRP8Gi3JEz2rChSgx5IqeJvXsAFNF/E8B5OCBRe3Tsehkx0rj6WJ5HsIZZger2zRu
	 wmK9ltOcOyEgZwFF7BVdKsFMX+RV0XGpKATpPCi2UIAPD9pZaPbXQwkzxLijFvFZLXHDR
	 kUB/5AzO2gWruTNJhQc0jTJ/sHf4dqTP1+9rxFYS6x11sN7obrQG43H2qkpJPWUsxqmiX
	 JW64EX4W5Uu7RuMDu+v0L6B3Vt3NuljQmNXqFV9rJE9z1R8nPpmeGTlEzM+NHHBQGKIM2
	 nlHb55SEmBmSj5mfkeEYd5ioleu/XnZVJUVqma09zUFSxfahd7mpFVqSuDVOeXjLsGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795997048;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=R6/LTfNEt365bzxmKSd1LKdgy5XKAA6o0tEdfk8G4ZM=;
	b=KMLaheUcIzj/z5eq2n0UDXnEDDVE1TTFX6b4fOJVvoJqa/tIo7oBESabgd54X43pzok8
	 AjkiPuotUCRVvCgjaYUVC37oHSRQIWLxQCCepFvqofWpbVnbrJUe1piIrqjQWaBkVvzOa
	 m0vyUG3rRfvSGUWMs56NY07FCjGS1EsnMz+JNNavtopd3C7aYsE39rxeC0O3LONj7+hEK
	 1UlUALvsIJEByBHO2vqe13LTW/r9U8VLleEF9lCDF976/wwg6WS+1ArpbgaVxNddDp9PE
	 1TGlOl6NR5ogVlb6xmJx8fh2U7GMEa4UsCPAxYrqC62d0Zuy0O68+uUnWsVg9nxyiXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hka1QWwA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26973606A31C
	for <exfat@lists.linux.dev>; Mon, 30 Nov 2026 00:04:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Hka1QWwA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEA3D1F000C1
	for <exfat@lists.linux.dev>; Mon, 30 Nov 2026 00:04:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795997047;
	bh=R6/LTfNEt365bzxmKSd1LKdgy5XKAA6o0tEdfk8G4ZM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Hka1QWwANieKAN0tvy9llcHGSWJ6G5q/uCXIDLSPM4UkYF3H0YONAIgbNeydPlae2
	 ZDGf0wjEGn+aHrXfs3QgTlDVsWfqbj+N5LtaTQkE/gVlphU4OsqC35Vzb3g08OdB4+
	 uEHunSVZiiEMBTgF66PjxR6tc9gF2sVQcu84tEahfn1qajoEZ8d2gKHMob3OwL9xfP
	 9+bem0uN8qyKRrHVr5JeddRl34aj0x8iLaA9S/FdHHSwE+tXuRKmEAaIPoWxCVJMt4
	 vsFseJ1vOJdK9MWR8v5Z7eeibYOlkGUpAs3viElzP/v44rtPsTdbjPH7ioFQ3qRfJH
	 gaAG3C76mPoxw==
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b8815693e2so11193428a12.0
        for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 16:04:07 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHAtpBL36NHBZO3e6sGsU8D64aaoUygWPSV3KTi+D0DV+pdqiHk49U0ASEKh530PWP2JVvPIg==@lists.linux.dev
X-Gm-Message-State: APuU4Z9zIr6LVRyPBBc/2kFIwV+Bj7ladnSqzT4c6nIeHrU5bs73Salg
	YGJTDzaR5bIXCMo5ctmpdwCneU/yf43tFZ6jxWpaeRLk8CkU8NWRLwLKGmJJ+y0fiX+rX7VJVUC
	5gHwkb5nBABpaVV5+0svFABvMrfeBJyo=
X-Received: by 2002:aa7:c0d0:0:b0:6ba:144f:ae43 with SMTP id
 4fb4d7f45d1cf-6ba37c7b138mr16990168a12.6.1795997046381; Sun, 29 Nov 2026
 16:04:06 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <kernel-exfat-dir-growth-error-v2-002dfcf028dd@gmail.com>
In-Reply-To: <kernel-exfat-dir-growth-error-v2-002dfcf028dd@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 30 Nov 2026 09:03:54 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_QuFiN_pdLyPr=RPSzcv5p0eZhMjhXi0vRbnW9v+XcPA@mail.gmail.com>
X-Gm-Features: Aa3M54pdzxodeZmOIJsK1AxmhnQF-PUEPaXruXSzeUE8W_r0jFDgEotLezWMRrY
Message-ID: <CAKYAXd_QuFiN_pdLyPr=RPSzcv5p0eZhMjhXi0vRbnW9v+XcPA@mail.gmail.com>
Subject: Re: [PATCH v2] exfat: free directory cluster when zeroing fails
To: Wesley Atwell <atwellwea@gmail.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>, Sungjong Seo <sj1557.seo@samsung.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:31=E2=80=AFAM Wesley Atwell <atwellwea@gmail.com>=
 wrote:
>
> When a synchronous exFAT directory needs another cluster,
> exfat_find_empty_entry() allocates one and zeroes it before linking it
> into the directory. If the zeroing write fails, the function returns an
> error but leaves the new cluster allocated. The directory has not grown,
> so the cluster is unreachable and its space remains unavailable.
>
> In a QEMU guest on the exFAT dev tree, a tar extraction to a dirsync
> volume hit a targeted block write error while extending a directory.
> Tar reported EIO and the new file was absent, but the allocation bitmap
> showed one extra 4 KiB cluster in use after remount. The default
> fsck.exfat check and repair both called the volume clean.
>
> Free only the newly allocated cluster if zeroing fails. Allocation can
> mark the temporary cluster as a FAT chain before it is linked to the
> directory, so set its flag to ALLOC_NO_FAT_CHAIN before freeing it.
> Return EIO as before. With the fix, the failed extraction still reports
> EIO, but the bitmap returns to its original free-cluster count after
> remount. The healthy extraction still grows the directory.
>
> This contribution was developed with AI assistance.
>
> Fixes: 5f2aa075070c ("exfat: add inode operations")
> Link: https://lore.kernel.org/all/kernel-7be3083ed7a0fec5-v1.atwellwea@gm=
ail.com/
> Signed-off-by: Wesley Atwell <atwellwea@gmail.com>
Applied it to #dev.
Thanks!
