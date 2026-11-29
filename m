Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795934583;
	b=CZL6HCa4v71SaGOxB+yfVkWeiRtPLkEPr6NPW+BkmCTfkZgZlmW7yKSIQw4+XrHrJobG
	 EwSikXefWg/oiJmu8zPwNy0lhKyt7fvU6c05McZODbH+HbZ3Hg1uUeid7URasx7GypQ16
	 umQlxWpliEUWoGrepg8JUdyT2O+DHsTGNlX1cKMpizeVJ9UnYBtIpUfaFa5N9hRU6Dv+o
	 rnZTlKlJcpQmKO+uW3kBzVL8vzdMeSOUq0a+svobMHNsTpoE+nsCsB9pzBJCQijqJT1v2
	 yNi2zNmIX6i2mvxIg5SNZEoNB7cV27knBqSdh3Oq3tCUXGss+frJTfHRM9H/5QGCNAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795934583;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=UVXUOJt0eR5RDXsbAH/vSjESyUu+BNsL9MbujG/5ohI=;
	b=sJ311uXRYY+8eW0hWI0Yy07w5/9KiSZdFB+lFivDUGBWnIMFuBGyvwfrrfUoS+ZBxbGF
	 z934CTZIGhf74T6SPdxHWg/f7Cm/ZX09h9qcX/uhAssJEQMUATbRmCI18edA48H3yGNm4
	 LM+s8Z+HRunEq4+n3Pgd2lqPzEvXhNtjH9dYx++4Hd1h9TrbeRtrrCGvB/d7hP56mtTCP
	 EVJyT60d8IJyFEeHNv4z4qImHBCj0SNDM+5NF55afMyd2qyVhg6U7rABaih8gswJNa0/W
	 DnvfXbtqPpnxU+4y21cEglh7VeuuN6CnMMb7IoQW9J0eHZi3ofzarxVCvC1LqOLq0Gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlpNB1Ll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDC76606A324
	for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 06:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OlpNB1Ll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59EA21F00898
	for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 06:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795934583;
	bh=UVXUOJt0eR5RDXsbAH/vSjESyUu+BNsL9MbujG/5ohI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=OlpNB1LlCLpL0dsis6thUvUffX67V1tCnT+7NvTja+CZmNQb8S43/7fAasbwkOtWN
	 BtYz++wIQzMyETaqxv4NRR+1HwnlSGFjoiXe6cIBPUdQF+bUR6yuXxWT9/6MjSNSMG
	 T6JUI+l8Ahs6zqWWcWKr4JvvTaQ+cv+TGeqUcgZ3K1tvE7plhSDISSQ9D5cOtSLnjc
	 0OjeBTG8mIAjwA/j9OCwNct829knXbn7r+w6bCmMVDZNGNIXKyBLLqAm3PcRFRrYTQ
	 csZdAUO9EmichAF8AkXO+d5g1u7+rMaAZj0Cz/Vknqy/4JuGTcWzhA7HvosrggVYRq
	 PAPifaatCjMzg==
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so7664487a12.1
        for <exfat@lists.linux.dev>; Sat, 28 Nov 2026 22:43:03 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErF3znJg9VHfMQkvowQQEfKOc/VaIX9v2Otgcm+rPfoMtsjZijtXs1p3HuHctyyWcBwIZLWAPQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z8+/csbeEJarVrkfg5G6wT3ZQTWePWQmbk5G7ZE/QHq7nvmifm8
	pAIIidVjbjTJL23KIJUHKJCQ95bojcnHZJoBXOiitKBKMnIArFMCRry9XsRw6xsyzlm85+g6jGm
	NzCPWHNEMDrjx+uLVWgrX/sXfziUeMPY=
X-Received: by 2002:a05:6402:5486:b0:6bb:33c1:ccee with SMTP id
 4fb4d7f45d1cf-6bb33c1cfbemr9803707a12.14.1795934581970; Sat, 28 Nov 2026
 22:43:01 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <kernel-7be3083ed7a0fec5-v1.atwellwea@gmail.com>
In-Reply-To: <kernel-7be3083ed7a0fec5-v1.atwellwea@gmail.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 15:42:49 +0900
X-Gmail-Original-Message-ID: <CAKYAXd_DU9ax6Qvg77eFNGeSroCv1_SqDossiN1xU2d2pymZJg@mail.gmail.com>
X-Gm-Features: Aa3M54qeT8f_RAbsSnTIOY3IdZ0dG13A_w-2kE-vnEQ2_swIHo7HbU1rJxuEn20
Message-ID: <CAKYAXd_DU9ax6Qvg77eFNGeSroCv1_SqDossiN1xU2d2pymZJg@mail.gmail.com>
Subject: Re: [PATCH] exfat: free directory cluster when zeroing fails
To: Wesley Atwell <atwellwea@gmail.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>, Sungjong Seo <sj1557.seo@samsung.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> @@ -345,8 +345,11 @@ int exfat_find_empty_entry(struct inode *inode,
>                 if (ret)
>                         return ret;
>
> -               if (exfat_zeroed_cluster(inode, clu.dir))
> -                       return -EIO;
> +               ret = exfat_zeroed_cluster(inode, clu.dir);
> +               if (ret) {
> +                       exfat_free_cluster(inode, &clu);
If clu.flags is ALLOC_FAT_CHAIN, exfat_free_cluster() follows the FAT
to EOF. We need to set clu.flags to ALLOC_NO_FAT_CHAIN before calling
exfat_free_cluster().

> +                       return ret;
This also propagates -ENOMEM from exfat_zeroed_cluster(). Please drop
the /* -EIO or -ENOSPC */ comments at the exfat_find_empty_entry()
call sites in exfat_add_entry(), exfat_rename_file(), and
exfat_move_file() or leave the existing -EIO return here.

> +               }
>
>                 if (ei->start_clu == EXFAT_EOF_CLUSTER) {
>                         ei->start_clu = clu.dir;
>
> base-commit: 36edb65f309977762fc001c17dcab748bad4b7c1
