Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796103099;
	b=j+gBhVfkR0VLzcAtZ2S5ixjZaHSKFnWmRlBScJ8BYJoPF/BXEisNlNmOLTKwybs29Xf0
	 4be9BPYj8yqLE+Joxd27RJOxY+XCmGwW2c8x43T+fBAdTpjbgb1keK5E1ZT9bTyPILP4x
	 F/iL/fcomOWIQD7Kd43e9G6dr3DRP8KSCiEnvWLXrFOKiDLHd2BRHZqMbCCXr0qKJv1Bf
	 dbUL/tuI3o5ejKHUUi5atfSuOT4KWYFA6rJ9j2c+kOnIgmm4ZbhIl08Td9affsTwpbMT7
	 IRLlWoI+yw9ghvYV5670Ul8X4s5HFLHC3Jpk1GnA6XteuQv+TnbXlOAgjtE+MnRkLMg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103099;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=w1s/OjFmk8o7Cv22SjTOYQx7dyCm6wIggY662L6oNv0=;
	b=NF/0fpFqi/gapxCWpKYuchy9NpMSKiQHr7oPM0ZuvweeFilmpZrUtxLGjd0/+Pj7cyHZ
	 gXq8j9fmqR10coLYnprdBir+hk4bH3NNkhTJius+geIx47iaCbUB26OsO1Qqq3JpRmGqd
	 vBX/ySTrjFVUyPz572SC6kEhMSU3wIAnclfJeR9wP6A2M31BdZpttkvP/VrgPvBq+MrFB
	 ox9Wx0zBGLjn9uEeJhbHzF6o1CwbrxAjV4/a1dK/JUxdXuSDmpQjsZSVHdfpwkkbrCfnS
	 hKuPYtkZGKf9yg+Cd9IbD0UHEWG7qtiU7cYMKaKtCBX7sCogVnv8VybH+c8J3zNBmmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mm4BR9Zd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.178
Received: from mail-lj1-f178.google.com (mail-lj1-f178.google.com [209.85.208.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A162F606A31A
	for <exfat@lists.linux.dev>; Tue,  1 Dec 2026 05:31:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A162F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mm4BR9Zd
Received: by mail-lj1-f178.google.com with SMTP id 38308e7fff4ca-3afa1c39d76so59796081fa.0
        for <exfat@lists.linux.dev>; Mon, 30 Nov 2026 21:31:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796103097; cv=none;
        d=google.com; s=arc-20260327;
        b=DHsAL3dggEw5Ax9RoUHt1kk2MvDLA/l6WsmkkHbqoF3tP50z8FXwdOJv8hYtafqSPG
         IEJCOslqiNhh9sMxaesnS3WAYHBG4ukibpDgfEWNHmPNEiuv+r2waocJ8nSre2sg8zCp
         FZGwD2FyNBERbg1JiTB1k3IZaywtXqSiQjZUsjuJfJeJCBamrdM5i+ANCFfoHCkOtrLw
         VMotYnqZ39oknCifWJ2kDvpymrOtZ0UB2fyGVLT2Bff4yje4iOoX9Un3I7RwFmoDQhO3
         GsgosfexvFzlVYWV6v6SiSPuDem6HNNdIfKq2ESXblxRebqvaa/3TlgbEfCRijul16pa
         wC9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=w1s/OjFmk8o7Cv22SjTOYQx7dyCm6wIggY662L6oNv0=;
        fh=E2afnYGwVKLDnwZT0095DpXPr5DJuyFVp7fIlgadkwg=;
        b=V7byfUff9l3ousn5ujDuA+TzygKuhsT5l7U8j+D15iXz+KfP+OnjyvmY54sUpmCkrH
         D0ZAjNMwYGzHtro1dmpQPPzdxGKjvollrioKOPyvId45Hzr84MYIPtCJZF0t2UZfRxnZ
         dr6S0rjTHwCjLlYXF6QssNdV3HP/4m95O+rLVd3Mf3Nfjfg7inBYawLiNv6o9adYGGz3
         evMVowkNQMhEz85kyyAEnwtK43AUrUwd5kd/+UavYRRkVGF+CmmODn1ylz4toZhCnq1Z
         9aPd7KkvDquY6ZbpBWXYM7qEPaGnprTkXjFim0/Den4LvECm7c1xiB3bGEsTV7Gwl1da
         WNkA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796103097; x=1796707897; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w1s/OjFmk8o7Cv22SjTOYQx7dyCm6wIggY662L6oNv0=;
        b=Mm4BR9ZdJWgsKorMqPSqHOHcnEBz5J/0MHcDEdX7Uwrl9qWXdAzvgVkV4m8/Hu31p2
         cbD3Mc1zDaZO4p5GsYMl4NpyPCxaK37D2IxJCsZ++jp7wmW9bWF7BMC7P3o3yip7Iw5L
         LzIj2kCM5PJPG15NHXkow4en0kIVDqLdgBBHGiWrU9kIkjdPQksFYwD0OJjnCNA9YWyB
         6+1XUaY68z7IDZsNYP4b+NfOPx2cSmjLrz3I9t1vHVTFJJlUgTy+8QeJGWxt1PP6NzL7
         4KjCF59Fe/shXRpj126kFMIc2mLqPznF2olK8Cgqgk4AYnNaU7LGZyvFuZVkHlHfv9/S
         y5mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796103097; x=1796707897;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1s/OjFmk8o7Cv22SjTOYQx7dyCm6wIggY662L6oNv0=;
        b=CuwyQEOtpT39pitye6fAgVq0RNM+HMNI9h2+sWh2Mg9rtA4T71T1K7jE0N62pgB2LC
         NHmUSqO2ACcV3Y+CfXBU/0vRYfm5JuYq4HYVHtfGIYDwqLV8NnqnVJaI9DVjF+z7eib+
         dXpFgguivp3XMz7nOQh1FsPcAUwbilRtjUwFfg1Z5wyvNCLnR0axLfKb5GhHs0Iet7LG
         BWpn6IvZVGQLgUA4naZf3zMULOnUaUUxoqNBto/phFf9FYWAWoDtCYf475eUbIyeO5LN
         Z7sDss9mQz08W2IwOH2bVJM/hmTfeMzZjwEES2GrXc5vzbPLCvntYNTTgadtDtVnGQ7L
         dZtA==
X-Forwarded-Encrypted: i=1; AL+hErFp3iYhjUjMvsDII1b2MLMpWEM3xmVwR0xw0rtTf4CdsxJ4WWOQ+ofFoUtK4gSFNcQcpAgpVg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8pCJ0higFWIJ54VW3w7frLtswmqrNczgJSn8MaqAdSitGbGubv
	Dgxa+y1agO4/fd1uGh05FrBVgkPDjzm+gGYX8gLUryQdsPgS4sYg+Lzw0dOgNumbqNVu9ys00Xv
	JyYv/eLRZzkGF0XTx9Y2QqiDvkYGiPbI=
X-Gm-Gg: AZFdTZc67qmlyQsmbZT0Oea/5qq/so6xVoudww+Aj9b6uc3wgVeWa0xk2Gc5L0Ng3mQ
	fS87G7nyXaxbiIpIVozTOqYNLAJmB6oJrm23yKSluEVRhCxLyTy8/z61Fhf0v1y/hriAiXm7yBA
	UVt3fCMFvNJUbE7gvbHMqDosy8nqs3anCq7+v/ns4d/EayOHmH0uLDUAYKiDTU71GQD0ndKzvdd
	7b8FoDQYrtgM6PoRptZRTUANJKHPBu2Ew7u+090Bb8IuoyjIAiYFnhvpqa5DnaDR+CeSFVexi16
	CXMdUelkIIDhE9URcgli+IjrOAvO2ynxUQh2CoAK81F0LPdTwu42GLKNKkUwa8iLaCQP6cxFEcd
	FbosgZjRUwv0mSIF4j9O0WOUpxGySl3HLRrlW
X-Received: by 2002:a05:6512:6602:b0:5bf:bd7e:197a with SMTP id
 2adb3069b0e04-5c1bc8488c3mr9325967e87.16.1796103096592; Mon, 30 Nov 2026
 21:31:36 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261126150920.2761243-1-anmuxixixi@gmail.com>
In-Reply-To: <20261126150920.2761243-1-anmuxixixi@gmail.com>
From: Hyunchul Lee <hyc.lee@gmail.com>
Date: Tue, 1 Dec 2026 14:30:58 +0900
X-Gm-Features: Aa3M54peWE0A-FU7vMRcrMurj5jVf_Q71Y6lehKNO8z6JXTgBQElIwHNMcLsjDg
Message-ID: <CANFS6bbYAzzo2j=Q8SmEFKpdKYf=SmPnmB+0GL-3pQdk0ZWdhQ@mail.gmail.com>
Subject: Re: [PATCH v2] fsck: detect case-insensitive duplicate filenames
To: Yang Wen <anmuxixixi@gmail.com>
Cc: linkinjeon@kernel.org, dxdt@dev.snart.me, yuezhang.mo@sony.com, 
	exfat@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 11=EC=9B=94 27=EC=9D=BC (=EA=B8=88) =EC=98=A4=EC=A0=84 12:09,=
 Yang Wen <anmuxixixi@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> exFAT file names are case-insensitive, but filter_lookup_file() compares
> them with memcmp().  This makes fsck miss duplicate names that differ onl=
y
> in case.
>
> Keep memcmp() as the fast path and fall back to the volume upcase table.
> Add a regression image for case-insensitive duplicate names.
>
> Signed-off-by: Yang Wen <anmuxixixi@gmail.com>

Looks good to me.

Reviewed-by: Hyunchul Lee <hyc.lee@gmail.com>

--=20
Thanks,
Hyunchul
