Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084132;
	b=ux0/LS3FvfKMeN3cxUm6xV6u07aVhLtU7xe2lDPeSEV/YvNSfhbSUS/qnTMqi4IPdv4h
	 T4o8/x0luuh1yfONPw5hyR76ouJVO+qJ28jsNngD/23SaLP09WAKSnwrjk6Dvi55AoKBv
	 MZaxJPw+EuzLRCKQK63fJa2KMUW1Q0BRytPg5wEoRuPDpR7R906JjBLmhQQG+nSp5yM+E
	 MzT3/GvSAtOBP0F0DIApMl7jPuqOdTL8cU7n4ZLtaJhK94WBf2UqvtOHiUXEak8qXFcdL
	 zbNO+v2/aBcoL+G+qwJvpcVxFK3LroO0ayRx3bbsPmA62JLtwgis06ZtlpfL6BI1F/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084132;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=FpfTUGbISlv73rK5Gkwy5xvLX1dr0KLCZy/8ln0j1BU=;
	b=YB3U/NG6b/DTpvtncjz71YNPKzdNKm/U0Ag7I9SEelLSME31RZgRA2EiUj0FrcTgDw0J
	 5R8Zbu1iK1HHyGOvr5bwrp9vGEMu8USlzpSoQWs/FZcLOdKuFMwhOMSlUDGTHQh/cygEa
	 szJlB8rpbDiAVzroxJfdjeZYzBlbSWr7HZwfOGx+S3CilAM583p0ZFKotpEDCULpb4Plm
	 JHkDhMafjgV5TVUeExy4/V774OeDrH2beDzI81GTIwNtsI3XhI2la/Ocp/XnZqAp6YOF7
	 meFUASYyxtQWs0/C14JXz8ye19znnLZbGnMZA2EQ7tM68ymFtSPxJ+aL9MucpB+fSAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEkhWLgr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97687606A31D
	for <exfat@lists.linux.dev>; Sat, 12 Dec 2026 14:02:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UEkhWLgr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B8A1F01566
	for <exfat@lists.linux.dev>; Sat, 12 Dec 2026 14:02:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797084132;
	bh=FpfTUGbISlv73rK5Gkwy5xvLX1dr0KLCZy/8ln0j1BU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=UEkhWLgrpraL0D8QfJguoMoaDMTaP1ncK/eCtzVKqKQWdILGXDHYFUbU4vC5XNRnH
	 1k1zcxWA4sUOwuQ+miKzFjKa7pi6ujp5SefUX2re8hl1dbJgbizK7WS2ZwKrxDHLTx
	 ZHvJ0PS4Wc0eVs14RaQpcoSYnvX0Hpj9hLcOpPMzUiFIUfBCFtb97JONhcHLsP4smv
	 ZHieLyJqq+Lgah8AzTL3ZNjS+GUjDuoTn5xKpgf68BT2KYioLTZ5xwr0XHw6sXH47q
	 Cz5pwhLXNsFJ+MEvce/6e0xQvns+x6l5SweFlsvSk+dodVc7mBVylqUI/7kimJmQWW
	 cALwCea0I9enA==
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55d67e5a29so256896466b.3
        for <exfat@lists.linux.dev>; Sat, 12 Dec 2026 06:02:12 -0800 (PST)
X-Gm-Message-State: AB4q+uGnPm0G12cqphBYrdPktmxEQA5qBDU00dDM+HQzJNWuBuAbZLQb
	qRMEj+1eIBionjvn0Jcr4dSk+DSXe5aZZx/NgsNlhTYYuNroX3LdZECkrYCCiLOogAtJdddHl7d
	TA6LoOL39/MZdUtc1tK+Fz8VqeN/LKhg=
X-Received: by 2002:a17:906:5194:10b0:c55:f3a0:42f6 with SMTP id
 a640c23a62f3a-c55f3a04580mr42891966b.18.1797084130874; Sat, 12 Dec 2026
 06:02:10 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212030653.176419-1-chizhiling@163.com>
In-Reply-To: <20261212030653.176419-1-chizhiling@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 12 Dec 2026 23:01:57 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-hzKLj0q9+ZRTFU_q7b6etgCC5orERyDOrYeSrn29_DQ@mail.gmail.com>
X-Gm-Features: Aa3M54rQNZBEpny1lWeYEUZyDxmJNcbF5S4zLsJKM_oduoHTU8pFIBlR4EWGl00
Message-ID: <CAKYAXd-hzKLj0q9+ZRTFU_q7b6etgCC5orERyDOrYeSrn29_DQ@mail.gmail.com>
Subject: Re: [PATCH] exfat: hash the full i_pos in the inode hash
To: Chi Zhiling <chizhiling@163.com>
Cc: exfat@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Chi Zhiling <chizhiling@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 12, 2026 at 12:07=E2=80=AFPM Chi Zhiling <chizhiling@163.com> w=
rote:
>
> From: Chi Zhiling <chizhiling@kylinos.cn>
>
> exfat_hash() passes the 64-bit i_pos to hash_32(), which takes a u32
> and therefore drops the cluster number.  i_pos is built as
> (cluster << 32) | entry, where entry is the in-cluster directory entry
> index, so 512-byte clusters only produce 16 distinct hash values and
> 4 KiB clusters 128, leaving most of the 256 buckets unused.
>
> Use hash_64() so that both the cluster number and the in-cluster
> entry index contribute to bucket selection. On a 512-byte-cluster
> volume with 16,000 files and a cold inode cache, du -sh drops from
> 338 ms to 68 ms.
>
> Fixes: 5f2aa075070c ("exfat: add inode operations")
> Signed-off-by: Chi Zhiling <chizhiling@kylinos.cn>
Applied it to #dev.
Thanks!
