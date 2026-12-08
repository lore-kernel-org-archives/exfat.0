Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796690210;
	b=B30EYrKmRX18w/8hAtUOw7e57zxOzBZW2euxMdaTjwfVW8CKAGjFb0QzlQ1NvLezM09k
	 oqWx2LIiy8nzfcUKbDmxzE49bRaxFiVeYCgKDWibcdlRwQsKpT2/H2R2hp+4gJXuaZNLu
	 YReRIoWY9TptcL28TP+c5EAKBVMHo5HMHPLbAhEgYwjU21567Kf/2x6ZKDjB5rmFRJxAw
	 asKWFes3YiskNx+Ltf5VygVGGSmsF+eYBtfRHicLd47DLfuPmnkgpO5/bl4XVCVY/Kp2L
	 HD9TrF5I0VDp2lcH4wJ9ix9PfkxQV1YuxyK4FpadRBa3HN44vYwqj89B6n7Y2U5+wBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796690210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=+r1jcn3ClE7pLJd0t2KmjqeyNr+zn18pE41l46P6afU=;
	b=kAmUGKtLJ3VCNMTFFVUbdWaHUPSpUya1MTtWT3KJeu2yg5fJ2CkY0SfbKfliZm8VAa+v
	 eLLN74TNRiw0QtKmmlW48n+KdIcsdKaUkqFaZS0sDTdz+P1hW3KiXBSQT8mZjVv3TBVxP
	 aJ9diE0UreRS/m3CgFgtpvbVmbsB9zJlGvmb5Sv4ANBVY6gzXtF0887iflm0qc7v73JFe
	 wLSOjcQqfKbkomiPYNBxy0aonR/PhmUMSwhkiWotKSz6SAudNyXStJPCNyut7+2z9Hxwt
	 bNBU201gZdt2S+Y9ilHV4GqRiZPo2KSXWEeKmBG1lVSMST9k0GDbqADIQW73+nV75wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmys1tnI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEAF1606A32F
	for <exfat@lists.linux.dev>; Tue,  8 Dec 2026 00:36:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BEAF1606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nmys1tnI
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so12027291fa.0
        for <exfat@lists.linux.dev>; Mon, 07 Dec 2026 16:36:49 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796690208; cv=none;
        d=google.com; s=arc-20260327;
        b=HJ2rOH8o3lEDiXC57DZJ5xxLPuwl4w+ebMzy9pJCY32JgRMtnLJvzMIep1EIsVOwSN
         SqPJ2FNGXnP8VWnRp5iE7/HIomcLg2AcGfYpFqGMFPWQIcOtivytE1T4aR8/jfVzuKn5
         34nNNpg/l7bKxrVkl1u5EFQObixUwdBZMlPLNc6HUxu0hme1kZqIMx2I5s5guCI1swVC
         MGuK7vEbsIPluhLAJ+K6P56SkQM608eOxXxGf0XAsIYr29JvXcbFF+/WSozcdFthcsEp
         Z5L0YouMTZpDe9G/IpWcTJLiqNo+laeZuPzMDDCmBFm5sj0IAeQg/9eyC/UdB/bPnEA1
         I8LQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=+r1jcn3ClE7pLJd0t2KmjqeyNr+zn18pE41l46P6afU=;
        fh=3wkB8tmmdUoMpHd7dhzAB7tVpHfIZARLX2CfH4fxDak=;
        b=NsNgVtPjqX8a/h4aQ+1nRzQ25aZNniFaLHlPoxVDeIIbXHofwtmAyHqG9J49gYvtxC
         HhJAyPlSk0QvBnJxDn2IYixgBzXMI2Ndok2rNhw+Ps6Obhz2ld6uTsleQ2yQvIYIF9ef
         cSzPRkf5JZKyAWDdNoidikxEjebGgPaWLOVOF+w32TI0xc+EIUNlZC6CP/SX6QmdZFfm
         +yLJJNEj/u81oCH4Ya5O0Wtu7E+2vKMOqxFW2oeut7+Rgyy28GJSBdmjdP9/6aerd3yW
         3jtrFiC8brrsl5B9DzbDFh6zuUx/Z3bv6u4F91Yv2NCO5GUsm3VwpN+aWbPVnrPZe8WT
         cPMA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796690208; x=1797295008; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+r1jcn3ClE7pLJd0t2KmjqeyNr+zn18pE41l46P6afU=;
        b=nmys1tnIEFY9ejoPd0EKRA+5OIyHL6UdvwvpdmQ8wPATBe2B2x45IpIuFZpJHTJqcr
         g6QlqFjUUdjh8H69wkAsUUT4e9KXk51OvT+zXmKP98Xj+5lfcPgtEY9tY3VQ80zQQogl
         oU4L9ZG61+ph1s3VSvHYswNts7g13TsaH/U8O5KVQO6ooSp1pNCU7gTjOPOTynwbGC1+
         doIoNWO5HXHk95fTLQ+5Au8LTYMzjR+OKoRIg7ETEhaCbi7cOvPizceMH1VDOfpZAn6P
         z8whsbAvF+5mFUCbwhp8ToflgHrAgv9dnN/chdI/EzTbw1HPpDgXmMtiDm3yU50w0/JW
         n7Qw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796690208; x=1797295008;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+r1jcn3ClE7pLJd0t2KmjqeyNr+zn18pE41l46P6afU=;
        b=hcgR6ltvyK5r200cRr1+5jrGCE+Jov76SBHz5XAUV5gaTqMxnyywqQfd2mbiHreZeQ
         rtoAHg8oaUVcWloFV44eHZ9VvrxEbcJ680AfY8MktugLO9eFlPidjOmJ1bDqKfKFD355
         Y8RyT0vZU4k0rkssCI/RLD7IVRCSsU/5H4KckpN57nvVH4aJrJqde6ZMEYQWfn/zaOlc
         6p8cSrcRd1/DZckIKBjFEgFRPq7ulUai4ou5/PqA4feYdiJs5ofCYApM3gPDEDlETjzi
         HmTLgdeAvwm8jy98E5uep2+nmcUgmwxugm/Adh7zAp8ncWxzb0ejvOmYudWnJPEgAjQ2
         2eZw==
X-Forwarded-Encrypted: i=1; AL+hErFKatX0seUVNsECJ+GMEt/ByjxOW6zry0vc/Hg+AqHqYP4jzqCrP0GEuYkkqcHIECrrsVr0MQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGPGWFHalFqOaLQgqdfjORDHxGE4xzJTHTcE6LwgcsI4e+wW413
	QYuXuCYHMEy1uR9dvfavKQW6egeSLiFAWS9rTs2HbgNSug4xCvm/fs0JB1+i+lqoMKxjSZzVtvG
	MEKPPaBbG9aSz7jnup/3TvKyRy0up0xc=
X-Gm-Gg: AZFdTZdfb52tbzi7B3oBGEV9Gh4spRYE6j+JZTGv3PotEkQTB+HLx38FAY/2lOTsRor
	XVPAQiBQ3mAXd7mOFy8iqBoGRpQ6ThQFyJ9fAralyCg2A9m9gsm3hT7hJzzgZPO3f4H6X8u3ru0
	x823t2Lbqc81it+fA6kRiUgZjKSD4nDgFjUEOV8I2uTO3D3CTjruXHZqcsiznyT/VN3OySn44ic
	YogsAucdRDMZ97iG1jWoJSGNCoaySK5iuwtTpeJv6cPTstxEm8LIRyaygqegFn6dojJ7kNPSVCB
	qPf8mbKzowmvzL0L5cEKLR3hrvj49nWa2tdEjoWEwmFVgDoGc8GKFajLo//LFygjLfn32xIlaLO
	8NuSyTf80ue6YWdHAZpT9OFvYzCvXBnlRKLnv/OG2JXeIBZ/3smy9+6mZweMd1h7/C8L4K4XMo2
	nq5e7/NT0CIkhcW+nlew==
X-Received: by 2002:ac2:4e08:0:b0:5c3:4b2a:bb66 with SMTP id
 2adb3069b0e04-5c3861d6e26mr3024981e87.57.1796690207689; Mon, 07 Dec 2026
 16:36:47 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261207153448.2980208-1-anmuxixixi@gmail.com> <20261207153448.2980208-2-anmuxixixi@gmail.com>
In-Reply-To: <20261207153448.2980208-2-anmuxixixi@gmail.com>
From: Hyunchul Lee <hyc.lee@gmail.com>
Date: Tue, 8 Dec 2026 09:36:10 +0900
X-Gm-Features: Aa3M54rIRqCFs0SLGCAseASqHxQ7PS-Jm6-YcC8bt_f1BoQQ_nbpZqE9jlwBToc
Message-ID: <CANFS6bYg2J8gD7u7Jzp6SFmZA=R9AHRUESwQS7G0C4oW+0H+-w@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] fsck: detect case-insensitive duplicate filenames
To: Yang Wen <anmuxixixi@gmail.com>
Cc: linkinjeon@kernel.org, dxdt@dev.snart.me, yuezhang.mo@sony.com, 
	exfat@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 8=EC=9D=BC (=ED=99=94) =EC=98=A4=EC=A0=84 12:35, =
Yang Wen <anmuxixixi@gmail.com>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> exFAT file names are case-insensitive, but filter_lookup_file() compares
> them with memcmp().  This makes fsck miss duplicate names that differ onl=
y
> in case.
>
> Keep memcmp() as the fast path and fall back to the volume upcase table.
> When the table is unavailable, keep exact matching.
>
> With case-insensitive lookup, a regular file named lost+found blocks
> creation of the LOST+FOUND recovery directory. On -EEXIST, find an
> unused LOST+FOUND-N name, then use that directory for orphan recovery.
> Propagate recovery errors to the main fsck path.
>
> In exFAT orphan-recovery tests, Windows CHKDSK created
> FOUND.000/FILE0000.CHK when the directory name was unused. When a
> file or directory named found.000 already existed, CHKDSK preserved
> it and recovered the data into FOUND.001/FILE0000.CHK.
>
> Extend the case-insensitive duplicate-name image with a lost+found
> file and an orphan cluster. Check that the original path and the
> recovered file both exist after repair.
>
> Signed-off-by: Yang Wen <anmuxixixi@gmail.com>

This series looks good to me.

Reviewed-by: Hyuncul Lee <hyc.lee@gmail.com>

--=20
Thanks,
Hyunchul
