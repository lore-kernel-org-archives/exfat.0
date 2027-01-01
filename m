Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798805608;
	b=foeXGBaSG11UXKgLCrGVb00uL24kapFGaOJf9FwGguYsJeXHohynmLxUUJdu3FIHENWr
	 azFbm8/RbVDS4QzrcGjzvJCtHJpYms2AHv2EKuk5gFd555xqfnul0vWvKs4PA+PMMHOVe
	 Fum53ydETaiPSkXqhm5N07M8tADXUqek9o3hg2TIT/QPmRklnsy2Rag/p3ZtNOWBrHI9R
	 pCer76n+8uiSdBoXjZuCPCTRmavia+JhNGqVxKu5G1uRlSleF2wNE6f8LWKv0+jo2dc5o
	 4T1J20gjjya5fleAaNFSd1IZjlWMt7doWtqt6WOETZ3k2EgT8N1W/tEMU8Nfu5tuoSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798805608;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID;
	bh=6bhUMg77/hjQcmUrEh9zfdHXNRVsXnCcaaNtb3UL+3Y=;
	b=e5eGUFNDqqqY+M3cgRj2UEXsa9x6iGwyEArc94eIG+beSmIu7nhNcvwzQvQjVZtVxZg6
	 SxApiJZBbVaxpCxNuLr5/OpgwtGccxbN7e1B6IjtxEA6Hc9q23mMPrJvle4xq0p5+lBS/
	 cTPBFVwORL6rQxVhTlJFlliYE28DvkGQ7dNkrVFLvVqew0g9oF088u86o6TVL4KtdW6dH
	 /oUSDpFVOZn53ZHvOzl/I1/c1iaIMlVwsFF0TB9IxNnHX4eAZVKYMIrj94VIxqq6jojUq
	 3ho28/RBK1zkXVOKdaN3XEVs3mwzze4as+ba9nN8v8znSrdFLJ4HjZajmbTn80lMjhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCSIZC8Y;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F4221606A683
	for <exfat@lists.linux.dev>; Fri,  1 Jan 2027 12:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F4221606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NCSIZC8Y
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-cc4be0e5351so3211069a12.0
        for <exfat@lists.linux.dev>; Fri, 01 Jan 2027 04:13:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798805607; x=1799410407; darn=lists.linux.dev;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=6bhUMg77/hjQcmUrEh9zfdHXNRVsXnCcaaNtb3UL+3Y=;
        b=NCSIZC8YqEsd3DnFe2q1RdUhMTpiPJ2Xxhmf4nHtt4zHJDZVRjDXoWzlpead8r2nxX
         DTH/Xaq/Z8ryQw9cistHxa4EgfBVRh4htZO+UWZuTQoNDuwJxxjlqfUB9yjnDZauLDAl
         sgBTgWzhNErbxv3mz85jt9TcfieoEhi9jhBwgY3hZHTBTJWx9EyrtkBZ+CAayRZLNm4T
         w9TxyPmdbbvM9VmdnrC/Zb0wFQVnLm3roq7e7fFBYI7c6ERGLUXVSQBVnccRE2swuFaO
         NFMLeo4y2TZpEnqs1cfrV7EitD4TNj2lRQ7DsnDrgFpqYFZ88ouILBBu0hWI2ZcEWBlX
         5WEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798805607; x=1799410407;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6bhUMg77/hjQcmUrEh9zfdHXNRVsXnCcaaNtb3UL+3Y=;
        b=I/XWHI9GfnT7dyBoqdyO/QrXmu4LU6H3YJNIkdN75zXyCEN8aZXoHqWmgSNlIom0jD
         xPrJuZEU16+xiQLl3nS1KByA+oc977DbQH7h6bqJKsTvw/Zhn3HOD56V6OSGo+FnFkMp
         oZgEXNic7fU/ALvDdLmgBmx3bEO4CW5IBU2YEn0LYidOJss5ieZ1pZtRYHwRSHMx38eF
         5fjtpUJad1/C8rO6yXg/0PAJrGO2wM14TDJNV936RecfpOg8xcVyIGS562bNzPjGXjVh
         XP/AR+Qb8P6PoFOppSlXMG6JL2fRdTRRqD6UQcNTZDMWhvB+cquIbXqcSnni5oe89rRG
         iC3A==
X-Forwarded-Encrypted: i=1; AL+hErGgOic+huo/93Jh9lrATpe5D5ghKbAF21QRsd5bhi0cJEtIhY3OgNZWH+h5jPslJmrP+TqD1Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uHcQzSbVV8UKAk+RqoNW3cpNJ+rBs5Wcy48Kqj+6puUaXGvtlRt
	dfA5AtYtmIBKoFBvlP9+W8VnKHe7i8XOpN+8yEW8pkEiNjITYoik0scL
X-Gm-Gg: AZFdTZetRCfdSfT5IrNT6YptzH4J4OHQjr6DvQ1ZNhvCE7IxAZgMrkir29gYovi1Fx7
	a6gT5+LJMSQxpnbaFeALpE69/VkJIHuSWaIF50lPOFsB9XtLGhwuZtowvFzNE0hRlwemP44T9V2
	zSRXD+2nhdvyyZbCEs+S9zsc8MiNdUwPJ6F78glpY2sua/PQcj2ZIk/OFcJ3FYprfc9EEXCo4gL
	CABdGcM+Ww7sGMXXMMLo4+UGB0zwBqkpUkBvBAgXAcLqq197RB/35wO3mQzYsR606CoWG+xcSHl
	vCU87LGjLZgS50rRnK+1gIyUQhQUMtWdSX6GRRk7cH643yS/Ki7HFcL2kP0Wie1LgNcoBoHjN+j
	8ePlcEsHXvSv/KGdDWZk/64Iw6ZPo4+BBtvSYM4Aqc8+GJPc5uGs/P0nI3rGVPActO4dRI7fROb
	9OJoOsa8KxCeJxjsbgUkARcj+RKXKVVoObxppzlV4tfJyPrDykiYcG2boCZb0bKjOzZMMPZu2Lv
	H8u3si38ifuutKSpjX7a9tigr7RADab2ztKT6c73E8cqJT9lOlIAGNcFD2rppx0nGCcY2jo/SlE
	cfCbg5BIiM1/pdPPAKpnqEzRtb26itnJv7DkdRlkb/RE+9CvPuAc
X-Received: by 2002:a05:6a21:8286:b0:425:6231:4bab with SMTP id adf61e73a8af0-430daed86bemr29730179637.7.1798805607071;
        Fri, 01 Jan 2027 04:13:27 -0800 (PST)
Received: from [172.25.0.2] ([112.10.199.210])
        by smtp.googlemail.com with ESMTPSA id 41be03b00d2f7-ce47a0ecf04sm10892143a12.28.2027.01.01.04.13.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 04:13:26 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: Chi Zhiling <chizhiling@163.com>
Cc: linkinjeon@kernel.org, sj1557.seo@samsung.com, yuezhang.mo@sony.com,
 exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, hch@lst.de,
 preichl@redhat.com
Subject: Re: [PATCH] exfat: support FIEMAP for regular files
In-Reply-To: <c352b51c-6572-4157-8f71-72c8137728b1@163.com>
References: <20261231010318.257832-1-xqjun0315@gmail.com>
 <ba81c951-8da6-4fa7-b1af-1b096fabe7a1@163.com>
 <c352b51c-6572-4157-8f71-72c8137728b1@163.com>
Date: Fri, 01 Jan 2027 12:13:20 +0000
Message-ID: <179880560033.951534.6783026256117838143@gmail.com>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list

Hi Chi,

> When the VDL is not block-aligned, we could simply return byte-granular
> mappings and set the FIEMAP_EXTENT_NOT_ALIGNED flag.

Thanks for the suggestion. I tried this and confirmed that v1 loses
the boundary. With a 4 KiB block size and a valid data length of 4097
bytes in an 8 MiB preallocated file, v1 reported the first 8192 bytes
as written.

The prototype now returns [0, 4097) as mapped and [4097, 8388608) as
unwritten. Both extents have FIEMAP_EXTENT_NOT_ALIGNED. In this
contiguous file the second physical offset is exactly 4097 bytes past
the first. I also checked a fragmented file and queries starting on
either side of the split, including resuming at the VDL with room for
only one extent.

I think FIEMAP is still useful here: SEEK_HOLE tells us where valid
data ends, but not where the preallocated tail is on disk or whether
it is fragmented. FIEMAP can report both without treating the tail as
a hole.

To keep using iomap_fiemap(), I split the mapping at the VDL in exFAT
and set NOT_ALIGNED in iomap_to_fiemap() when any of the exported
offsets or the length is not block aligned. This would also flag such
mappings from other iomap users. Does that division of work make sense
to you, or would you prefer an explicit filesystem opt-in?

Thanks,
Qijun
