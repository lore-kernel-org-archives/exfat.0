Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798328669;
	b=3/QQeShR/aZqvq2cIT7dhZSV1kzPC4eHaYkGMSrNJUvz3h3E2+GgJvz9gjaCIWi3TZ+n
	 ibzJZXKdPrh3pfCQyWnaqKLklXplhXsPOlrzJiwTusT+1SG+sVqOLaFw7xXUgUZstV59u
	 upCrDHjUAqt4BHAtqHoP9qtpDq6qMG3e8NiWXeot8s6UrnEPwXblnW+I2Vq10X1wamD6V
	 8ddXY63/VF/OpJeEla5giUIdgPeMKtBzCbZ2/8a40vdtEbPB2U/VZIxZb3pZHRJWHoAoP
	 DNtNFyTw+nS6J7bOApM+fckv5R4MU0ODL9kSwmFBLff3kmFisZsE9PXIMmvkYMDMK3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798328669;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MK5Hj9cLqWGfsnWAOQy13O43sm+JRvLPA3wC/ydRu8Y=;
	b=ZI0K+P3u2ss+8Yl6n6TwoMiZ7Zb6ZX6GXrPfA/Z/9JLpyq6lvjAUAz6pIudTUugPFIrD
	 fu1UWFwtDoU4lGR7cQ0hU3XRHE9+v3x6dtWsSs8P4oOIT9kiauJZemG5ukACxcDZABByX
	 SOWKUNDRw6EkgYvBzwdSY3h919Zzdmkpyoc9U/QHwp8husr9zkcggAFkeVrqn8/9aPaag
	 IyGU4q3WoHSyD1doWFku/Yo+SxPJHEDgG4v47gLMScfcAvSGemMlwHG8oYJ+/w//q4uwe
	 cineOtg6qqmumuwAl2n/oS9PvAZgnrJbvZ9/mtPJfzhuuwZeBit7aHzV417RJ0hGftg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQbYV2SP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00E11606A31F
	for <exfat@lists.linux.dev>; Sat, 26 Dec 2026 23:44:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CQbYV2SP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91C3D1F000DD
	for <exfat@lists.linux.dev>; Sat, 26 Dec 2026 23:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798328668;
	bh=MK5Hj9cLqWGfsnWAOQy13O43sm+JRvLPA3wC/ydRu8Y=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=CQbYV2SPEdpRz1xkOi1AK2Am1Sc4OYKDhuUgw3wnImUpjJyt9xjlXggBoXxN5yq1V
	 imU5D2nOdG9wy6V2lQW6dX4i4sHyG3Rlmx7OPKJ0M1XOv7EoKCTcrsLImOH2JLnUog
	 oFtj1CRmWTYxANd5NfII7Zu7G4s2xU/RSz6YNdOKoiTpR253oo9T64Qx+vRBLzRFCz
	 ZYCMJfjavs5KUbxuMttQXNWc5ek7RNZmzIFp5S6bYEIaN0qzQA7g2yZq+tD0hkTqsO
	 5q5MydlKNNYjsVx4XL2suImGXygXXzXB/Ot8o3W3eED2M+J33Yk8yrqiPlpNAahdMP
	 kEBbNuqDOZYXw==
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c566eb60272so672333566b.1
        for <exfat@lists.linux.dev>; Sat, 26 Dec 2026 15:44:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFugNJ2F53+aBLC/Yw67+E80SIcT/Bqhf5Nn3UbmaMvYQ/dBgJAQl3rmKcrHzUCBqpBbfXZ/A==@lists.linux.dev
X-Gm-Message-State: AB4q+uFsmXQcyYwoSeIfyXoG5Hcx2S6pIeeRoUujFyt3IC2sUciW4Srt
	sFiMxwr33Ays8qyn1dsCFMCEAbJPeBRTu8yQXczU12rRfQ26HG/syu6TIfx9DiBNYhcS/4WxRNk
	/JutzgdaZh0DIF2cDGq+cBxtpuSrE1SY=
X-Received: by 2002:a17:907:3f8d:b0:c4c:eb16:4014 with SMTP id
 a640c23a62f3a-c59ea5e3064mr876775666b.1.1798328667265; Sat, 26 Dec 2026
 15:44:27 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261226065325.379610-1-xqjun0315@gmail.com>
In-Reply-To: <20261226065325.379610-1-xqjun0315@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 27 Dec 2026 08:44:14 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8hd6jDBRAuvXS5wCWEc4RdeK3EHBFJV5gRHW68n_ZTFQ@mail.gmail.com>
X-Gm-Features: Aa3M54po8SnQ059PH8vX85dSLwrqLIgKPK39qeqTnLyiF_-HU4Z-Im__ZfRRDEc
Message-ID: <CAKYAXd8hd6jDBRAuvXS5wCWEc4RdeK3EHBFJV5gRHW68n_ZTFQ@mail.gmail.com>
Subject: Re: [PATCH] exfat: skip same-block stream lookups in exfat_readdir()
To: Qijun Xie <xqjun0315@gmail.com>
Cc: sj1557.seo@samsung.com, yuezhang.mo@sony.com, exfat@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 26, 2026 at 3:53=E2=80=AFPM Qijun Xie <xqjun0315@gmail.com> wro=
te:
>
> Commit 6b151eb5df78 ("exfat: code cleanup for exfat_readdir()")
> stopped reading valid_size from the stream entry. After extracting
> the name, exfat_readdir() still looks up the stream entry only to
> drop the buffer without using its contents.
>
> When the two entries share a block, the file entry lookup has
> already checked the cluster bitmap and read that block. Skip the
> redundant location lookup and buffer acquisition in this case.
>
> Keep the lookup when the stream entry starts a block. This preserves
> the bitmap check when crossing a cluster boundary and the readahead
> at page boundaries. The entry set validation is unchanged.
>
> Made with an AI coding assistant, reviewed by the submitter.
>
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
Applied it to #dev.
Thanks!
