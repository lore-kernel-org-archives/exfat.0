Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680837;
	b=Zg5K+JG/46Po15eV+sFd5dY8iP8hKlcqRRsI0qwHBud5uhgtj6R7QRDhDNUEO6JU8oym
	 r0Wgtj4lVYWQ9WsFMOEBbFyKG/z/RmwOQouixkTsL9id7nuD/bFpVc/z5bLAY1J/D3xME
	 4wzEL0z2u99qrkVxPKbCS5tHMQeWICclVZKN2E3B+NKXUJpK2ErfkYs+vih5X6E0DTk2R
	 RVUWmljKDvaF6HlKdRsL/WuPcF1UtDRrxJ9TEdzjM4YGm7P3VfDHNdJw4+RZXDSp54w2W
	 eeDO9FLqd+bYr/f9Gjwxu07Poh+9lRQWKzyWwwBW1meGsOxzUxFHrMV6+sZV7RAoHrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680837;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R943wDlV4h9V+a+SgLEaVv5BrBGOg0aDkGCSyOFuEns=;
	b=AIW0/xCIf6x24LGXRJ1sFXcEUPl7+AYcrSVemXDZVmECXpeFzCmjvwYS6KqnKsSTjsmG
	 K+GG8hfPz5kc7VjzBy8AtmNe4qjumQukg0PVCmc0pSefYDy6/B5l/9miF2kMpfMqTmvOH
	 84SXvURVsnkT5JNsq2lZxaNmmsiQOdUf+/m+jCzQNVG7pHOb5CZAkFetpM6fh3VEnrz79
	 /HutaCEEW20vI2M+BncwVeyg6jsad2jqHt1o10gOv6MK0hCfli8j+Ax8dpyRWyS+H2THZ
	 4FZhJAU2jiLssNPBXtDdTwLqcLTN23HLy8QVcPPlpNTIkHTTE+5nJeo0je530i9WaWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jDtC/K2q";
	arc=none smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 821B7606A332
	for <exfat@lists.linux.dev>; Sat, 19 Dec 2026 11:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 821B7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jDtC/K2q
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3bec8902627so1654361fa.1
        for <exfat@lists.linux.dev>; Sat, 19 Dec 2026 03:47:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797680836; x=1798285636; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R943wDlV4h9V+a+SgLEaVv5BrBGOg0aDkGCSyOFuEns=;
        b=jDtC/K2qG9wOcwnVZjtyMMPITjybgSd9uvWU9cCHRtnOahZEY0PCPbRVTNl0Zh4iFj
         8jJY5bX7cNYf+/QUPW9VP+D0/P4V2WZWoOFFMia8+J3+n9Bn7jP/TAvJFf5IW4Mw2JY2
         o7Rq76BBkc/OjRfam2tptgm24itJd9kL/E4jg8yZrOYPwKCg/5GEW/BhO8XI8KnmSomn
         w8m/AyrGCSe6uk182XlACkCVBZRCAiwzL+XaKbsa26D9lMrKMQbHseZ1CjOxtd77AQLh
         KNyTRR3/8sVTzH+/LARZVc4I7MBCl30mpYPqFL8XD9eLEceowMT6rmISfPAQmltfJLte
         e/EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680836; x=1798285636;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R943wDlV4h9V+a+SgLEaVv5BrBGOg0aDkGCSyOFuEns=;
        b=X+4sx0hBDdV7aaYyQIb5xuNrVWSdI7njdH3mUK3XMB7uY/h6AyYNCF4+gHbK6p+xLz
         GaGIXD+yJTpdzgBKcZ8xFzcjNXmLv6EKkI0c/aqOWHirOhJY0OJ31kgmlIevT6JWkCZd
         Tl93L+5trhBh7WKJItTK/7WAR1aoQr84wqwqoDKyp9/d2qYq1iDshft7vNaX8h5ScR6+
         +pKcaig84DUb/S996xEuMf+lfa2MtR429W8be0sjy3iu+PTtTVxTBSfanFhC6OQ8aPyn
         /85JMC8crnchiveyrj+AHEgni9zJmY1t24Tz3ayQ7Y98RMu4yEo5Tr3DJQL4yQHRautc
         GjfQ==
X-Forwarded-Encrypted: i=1; AL+hErG6uxRlyI2le59eNdG2zBrlzAOruQ1+iMOuM3kQ37+0JfpLEFmYexUpafszn25FWMXG5nJtPw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHjUM/eyYtiD4269vP81D1/9VTI619tZcik6+j5pwciwy8tmp81
	fYBgpEHsQcEP2KcZUSwTtWOVIAQyfYzDvYL+DnCIP70XhkJSfmtBLDxx
X-Gm-Gg: AZFdTZdGTMmXL2Ey3FUW1p+Z3D9GBDEmtzRC+v/2zYyH/AIK7tQuH43zGNyQ3u5mCgE
	wc5GplhcvrUTGfudlIKeGB39Ry24PYpcQ9R6V1YoOGCnKT0KAqjjkAHi4OJUspSC/l8v7DSU/lo
	VNGtgd13Ibup11W0aLQT73AMY/VwLDZEYNfyF0Uk1qO/5yHq6isT7w2s9ECVWgCwnkr3WMXEcI9
	O6tNDzdhTyfdL9q8d5r6mf4o2sf5Z3SaQ23NhSRQV3pcaBBO0C8LPQDPftg2XQN/Sb10/Zk30Kl
	O3UxE49+Uxfd8E+STkwdO2VTO+RjlQkiK5iGLOWTd8CX77e9/1+pQrjmgLK0EiJl+2XBdvuiNNs
	6HBTwOOHS/DI5kLDaMCKK6dNhd0imsWWLA5SQoQJ1jRntJRkEmHx1YKsJib+XTwShzwPWELlU5C
	98jdJJHeZdS/qXY9Y90+wHDXh7ZRFFk53znULTAFH0e2vKFunIjiU1za+DQWlbc2IwT93fSbNpo
	7iTWRN/Cqt11VpU0DefOS3iSuerW/KPL8oCWhFVbppww7eGXZyw3+jalPUfj+/bj4WuDy5+DqhX
	moLcu5vbHDvaGRXbZ6JqHSd7nOlVpauGObYswq7qwe+d
X-Received: by 2002:a05:6512:10d6:b0:5bf:b144:fcbb with SMTP id 2adb3069b0e04-5c580a3c1d2mr282967e87.28.1797680835367;
        Sat, 19 Dec 2026 03:47:15 -0800 (PST)
Received: from thinkpad ([92.36.75.173])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9e5f5fsm323191e87.41.2026.12.19.03.47.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:47:14 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] exfat: add KUnit tests for checksum and entry count helpers
Date: Sat, 19 Dec 2026 14:46:59 +0300
Message-ID: <20261219114659.83985-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130014448.2114125-1-dedemorow@gmail.com>
References: <20261130014448.2114125-1-dedemorow@gmail.com>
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

Hi Namjae, Sungjong,

> Add a small KUnit suite covering exfat_calc_chksum16(),
> exfat_calc_chksum32() and exfat_calc_num_entries(), which have no
> tests so far. The tests check that the skipped byte offsets depend on
> the checksum type, that a checksum carried over between two calls
> matches a single call, and the boundary values of the entry count.
>
> The three helpers are exported with EXPORT_SYMBOL_IF_KUNIT() so the
> test can be built as a separate module, as done for hfs and hfsplus.

A gentle ping on this one, in case it got lost in the traffic.

Is there anything you would like me to change or check? I'm happy to
respin it, split it up, or run it on another configuration if that
helps.

Thanks,
Andrey
