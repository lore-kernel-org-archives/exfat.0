Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796632580;
	b=jvnSbA9oWZ6cf48OOSotH2vNyomwCbx++7LBlNuo8PBD2xytd1xLQKBY6FF0ehbwaS5z
	 LaL1sRzg+A4yc2+aRNODxM8W2y/+2yaHoRliwH6dL9eUGM36FGSqucY4cPZOfRXEzYX5f
	 S7btv4T7/uQt0V6yEkCdl6LP9URaJ5BD4nZRl0AKY/v9NfvsaFmK74aa1jwZfFAd6+gyM
	 ewfU/ErvBP9ERDefblxLIbsgvr4aXeH9sbaBfnI4P9sIMnVn3Y22QiB29WZTKyGLdz8Ey
	 ez19J4sGEIdIYsx6Wt8aQelvlatiJXF6LziYMvIyIAOvavw9vgBe2zy2w4aO9RbGUZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796632580;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ys783UFe0N+fb+1nk7tXsbEipHP2BF1oVkocUNonO2s=;
	b=njoAxLqUxuNn/Vm3OHFMQy4t+ctkrL0t8FRW3KBoeMqh9CQkp2JS6P/Ua8ySavuTobWB
	 jCF66VO3tZxgVBwlMbfZFaKL34MSw9S8zv6j37CKyShMnAwG1pxXCBeE6kc4+oW2U5GyR
	 FX+s4qt33JQwyd5Kk2vn46T1PKD4yfChBoLw/QIShUxfvuKHLOMx7bm48QMU6A6Xf47Ih
	 lZmFco+ogcij7U27LsGdDTDERKGnk4ONCJ0p9ZgMkXgcWmtB5RtX4RxgWunH/zk/IHf+M
	 lnOOL8RZXFAbZLLxmwdHJXSVrKKqcwIkhEECMo600bnt8NPHjFpHHqUl5DDkSg7+gOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uaku96cy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0B6D606A322
	for <exfat@lists.linux.dev>; Mon,  7 Dec 2026 08:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Uaku96cy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9A9C61F00A10
	for <exfat@lists.linux.dev>; Mon,  7 Dec 2026 08:36:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796632579;
	bh=ys783UFe0N+fb+1nk7tXsbEipHP2BF1oVkocUNonO2s=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Uaku96cyv94kO/6XYAznDPzPE88VL6O1BKGgAMoMfVdynwlZom85Wp4KnD+psiRqH
	 eyivSdvVOwoNPk2eJkH03SRdiwgDMYEwxS7VYRF4WuXRqUQEL8jY9lRSVEyC2shNnX
	 BWvyKuQE74hf6XLngQqt+wwlCO9Ob9kzXh1PWoQ23rIOtvA35LIxE/lhaVaGG2K2Mc
	 XRNc1Slq0L2MxTFAfA7o29rE4ILZva2Fib0CxhftRoSK1YDuP10u11jyOS7s7ud2LQ
	 7gl7wRxTxEXxEP3o7unBfHAgC/9bwSlQRitM97LImWqmx232dWB5Y6/lghwmCilfD6
	 sKXILIzvNdReQ==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c5551b16381so118033466b.1
        for <exfat@lists.linux.dev>; Mon, 07 Dec 2026 00:36:19 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEugWKuA+0SrNSQ5oiJGdKuz4/gT2lxudza6BRleP87Bm9jEYXwu0yT4MqbjaUa6LDzeoMFUA==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Xg1VynelA6lZeoM6J+AJUhIV1dXfBg4adzTbU7f70VLIVRQsv
	vo+5ayPVpQWZYjZQkCZMMonBsdCm+0/Eq3kYQ2VepU/yhSytbmYSAhJx3Bk0A0ItldyMIq2hAaz
	C/vl2hf2awg7Fw/YflkEFmm7Ykq8nJ24=
X-Received: by 2002:a17:907:5c5:b0:c2e:317e:d711 with SMTP id
 a640c23a62f3a-c52624738a9mr574518866b.27.1796632578290; Mon, 07 Dec 2026
 00:36:18 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207044845.814798-1-hengyul@cs.unc.edu>
In-Reply-To: <20261207044845.814798-1-hengyul@cs.unc.edu>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Mon, 7 Dec 2026 17:36:04 +0900
X-Gmail-Original-Message-ID: <CAKYAXd82C5jW3Rgu+yoLjUaL-oPRassEJosUhdcCx_mmjGQDqg@mail.gmail.com>
X-Gm-Features: Aa3M54qtICbi0OPGEYuBcf8GIhrQXyPrS0HF9tN5heOzcKnpPbLLtqVH4pQ4jGc
Message-ID: <CAKYAXd82C5jW3Rgu+yoLjUaL-oPRassEJosUhdcCx_mmjGQDqg@mail.gmail.com>
Subject: Re: [PATCH] exfat: do not change the volume label of a read-only mount
To: Hengyu Liang <hengyul@cs.unc.edu>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Ethan Ferguson <ethan.ferguson@zetier.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:48=E2=80=AFPM Hengyu Liang <hengyul@cs.unc.edu> wr=
ote:
>
> Commit d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
> added the FS_IOC_SETFSLABEL ioctl to exfat.
>
> However, exfat_ioctl_set_volume_label() does not ask for write access
> to the mount. As of now, the ioctl changes the label on disk when the
> volume is mounted read-only, and when it is called through a read-only
> bind mount.
>
> The issue can be reproduced with:
>
>     mkfs.exfat -L OLD /dev/vda
>     mount -o ro /dev/vda /mnt
>     xfs_io -r -c "label -s NEW" /mnt
>     xfs_io -r -c "label" /mnt
>
> The result is:
>
>     label =3D "NEW"
>     label =3D "NEW"
>
> On xfs, the same commands give:
>
>     label: Read-only file system
>     label =3D "OLD"
>
> This patch will call mnt_want_write_file() before the label is
> written, as FAT_IOCTL_SET_ATTRIBUTES does.
>
> Fixes: d01579d590f7 ("exfat: Add support for FS_IOC_{GET,SET}FSLABEL")
> Cc: stable@vger.kernel.org # v6.18
> Signed-off-by: Hengyu Liang <hengyul@cs.unc.edu>
Applied it to #dev.
Thanks!
