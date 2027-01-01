Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762541;
	b=dZrhnhkIFRGzGF5jrv19nEqy+UoBprwsvcgkBju2Kuq8vJrDDGnSAJn95aBybBvoa29s
	 PkV4dlllXS8vchmwcJFj3Chtnd7Yw3cthuO9EVYgdv7l8i72g4gijbtAOG1dlH06Uc5Oc
	 AKdTf5qvBPalICqhgq12iRO78I75Jp2bDh/fbFSs/G2+3HlWjqVaagcnHZIAtJh66YNMO
	 JkD9LIB7wUyOC0QPXo51GUAGibTAKavV6UhJ9XCtAmjeo3ArPagrP3XzElXY7yo9h33oa
	 wwntStw+F3CgXm2KBKDzztpZMzNbKrc+RzbiZ+R0EtKmYzovGP/6hJ/jCZl5rbsNufw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762541;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=AtZ7tsrfn65Mhi++A8FEUJkJp6wqUPvCw1/h60R2xnc=;
	b=MTgAKqE63pWnY1xeoYDC+ua71vPniythEiYrmtd0z5kzDWa6igxnpz23F/9DS1SDbqUS
	 1HqX3LzF62AINOGu8Kbe3NtYpiBgQAWRnN3sVHsEoN7sLsrneD/LSIvW0Kf/DDmal/PXj
	 Dg/vbuo8TX+DywaS/jYX2HQi6Tsef3ZvU8zVlVuXssf4+oq0TKyhxSQm/CnTfsGRbu6i7
	 z5uRJvc4c2jsPoPl565gkV6ihmZ9WMbjgteAbwIUSNVp0bBsfQ3K10pJnAgS/XVoBEfZB
	 QrdtldRT+vjreBOr4QKGSERKZ+sNq5a31kyU+fv5w6JK7tntfPJC/YVVSiv4ZIXwHKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VntRNVzK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FDF606A683
	for <exfat@lists.linux.dev>; Fri,  1 Jan 2027 00:15:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VntRNVzK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0E2E1F000D0
	for <exfat@lists.linux.dev>; Fri,  1 Jan 2027 00:15:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798762541;
	bh=AtZ7tsrfn65Mhi++A8FEUJkJp6wqUPvCw1/h60R2xnc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=VntRNVzK8dstf0g3Ga5YSUgLq6qFDYtQcGy0MUavchtsaniNvmyERqt/PeXrrkm71
	 G4PnsHmolLO5sh8loDxbrx7BtZkv83P8tvKxGMuZO7QbB9kHWRIZnsNNnzESQ1RNV+
	 0ufA7dBWBbS21qP2WDhKEnkdu0V+eul/PYwAWTnay9M/Ft0TqICXeItovJ+dc0w/Xz
	 BOrvGt+eRyYzwz+qUhk6XDR/UR0HGhUZ2Ee6PcgseKv6mnEQ6Vhs4OXtYriNvu/ATh
	 351LyQq+duLgV62KQ9QsXxmOKprCn5csq55j1Q0FCck2LDfe5bqsPhRF8G3JTgZYIA
	 LOCLveP80mYhw==
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c59f8a10782so965882166b.2
        for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 16:15:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGpe6sWT1sTfr0w3JUwv8vijIjcIjijzBOS/u7XvJ3Zj/diFNxqJdyAp5ONkfy0hbbQgzIdQA==@lists.linux.dev
X-Gm-Message-State: AB4q+uGD4pdQPTh02JWq+9nj2GFlxa5ZMIiP5fR3UT6s/GPNyWCLCmb4
	U1ZshStCLqU3oL3ieXseU+uVBW9OnSPLSMYAm4qK++U4cORcojRQWkoj+kZ8SlOkOFptlDPkM34
	EZNGMBBPhmISES2hga+KB3hroSifo9Wo=
X-Received: by 2002:a17:907:9281:b0:c55:455d:18d1 with SMTP id
 a640c23a62f3a-c59ea80eea6mr1887896866b.35.1798762539636; Thu, 31 Dec 2026
 16:15:39 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261231010216.255199-1-xqjun0315@gmail.com>
In-Reply-To: <20261231010216.255199-1-xqjun0315@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Fri, 1 Jan 2027 09:15:26 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-i1DdAdnMDk1T9wVJ_5qTrWBiCXXCkottXhznGyfd7Gg@mail.gmail.com>
X-Gm-Features: Aa3M54qBSfpMeJ8mVl_VD43VQTusb2Rfwww_iUguSHhWuGtI9KMKE-No9clVCn0
Message-ID: <CAKYAXd-i1DdAdnMDk1T9wVJ_5qTrWBiCXXCkottXhznGyfd7Gg@mail.gmail.com>
Subject: Re: [PATCH] exfat: support FS_IOC_GETFSUUID
To: Qijun Xie <xqjun0315@gmail.com>
Cc: sj1557.seo@samsung.com, yuezhang.mo@sony.com, exfat@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 31, 2026 at 10:02=E2=80=AFAM Qijun Xie <xqjun0315@gmail.com> wr=
ote:
>
> FS_IOC_GETFSUUID returns ENOTTY on exFAT because the superblock UUID
> is not set. Use the volume serial number from the boot sector, which
> is also the identifier that libblkid reports as the filesystem UUID.
>
> As on FAT, register the four bytes in on-disk order so the generic
> ioctl returns the same identifier regardless of host endianness.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
Applied it to #dev.
Thanks!
