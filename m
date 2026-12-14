Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797216191;
	b=0Ubdqiu+XYOh9elrGoK0AChj9Lq80e5dzJ/xiVngaqh5dE2MdCaP7MFF7/HQKMBq9SDf
	 qu/yZHmRPFI9/e2VK66GOog4YBeg48/lSfw8X/VUC9q2GbdYly4aDya8cUh0qAPqCuSPc
	 Ewye0hftD9aChl20zoNLgkjm8op05RPzNV8fmL6psvWNqK3eGnD8MlnQWPSpZ+X1mAT+4
	 VtzxM+gQqKX8b/X23g+T2mkIHUg7pe3U8XfGF4ZdpFy1Fwt6LzBI+rzDrhOm6/B2S9v9M
	 HlOuzPtpnIqmkH3ePgExBItXAEcLtPv3oNRf3J9fAVApyrEIigjK4iDEWQdExAw2WRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797216191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=RsjU1LvkI47979HwQd1eDiomNqTuV5hGb+o3MwYkk+c=;
	b=PdSgdkck8BVrm5FlGvrHM+iXnWKHe/K1VxbVPm/tCplrJl79U1lV9lElPAB5aMWAmw3i
	 IkLjLvMCN3UtLm8kACfSFzztt4kEG4OPpfpsrGIZKxmxffJuJ9oyO5V5k3e3HR2pOPZ2x
	 IqHg+RYbSXIw2RHY1C7TVnX+M9u7XojypfDuxQpAwJqDuGbxDjRdJtaLQWYcfVk6BmTfn
	 aKV7jNbNMs60fKhpX5kevxb4shyTPPyeLUim5HsuChpdr/QeS5/y7h8CS7Wss4U4eOuKM
	 Lyw25w4FIjruomh/GXeL1CeQON1D73bsFETnY8CMXEZzjbEksDHAGFX1brPKowJVoXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwBsz3vo;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C9FC606A31D
	for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 02:43:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C9FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bwBsz3vo
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b413997581so1527916a91.2
        for <exfat@lists.linux.dev>; Sun, 13 Dec 2026 18:43:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797216191; x=1797820991; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RsjU1LvkI47979HwQd1eDiomNqTuV5hGb+o3MwYkk+c=;
        b=bwBsz3voGW1SluDdn325yXHiInYKJ7iSSmmSgcsle84foP+C1nyx4Qjf1v+xzgMVet
         hi6rai/kQUVBCbwswQHbG2fa5rNhyT0oE13DbiCK4oFtlV8Gffjh1PMzpI5mtASG+WZH
         vMFVNu62oiVTmclHBjhDHuwn+xKPa7o4sBeaYKmHshxOyVEQtlSUtcpOqpEPPEeh4/+q
         bT0imKEWHf3D4khMhKr6rT8xJ/EXtQPL+hDIMgy3YCngqxe3B39rS8cqI4Lkrv1JVFmP
         kCrdgGdrxzgLZECSKDLoygBnnDLfFPIi9F/Z5zmP5t/qqpNWxRI4akAIxxglf7/x8l42
         aKMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797216191; x=1797820991;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RsjU1LvkI47979HwQd1eDiomNqTuV5hGb+o3MwYkk+c=;
        b=uaz9XUvWvBKaIytNIcCAl2zK8nahLX1DIvkiV0D4Izy+aMqvykSSlXHsyo+REQT3Wo
         N4MufVx8rxlHMcHoBO8G1PhpZVVeZo20oyy7TE5VoKClBuOwSyCdfy9GoOlhnU1Bv02J
         aLNCGFa1vxcb8yAJd5pPC9vPyIEq2brD4dCaam80tyGLQuYGpzb6Rir5NQe89FGPZaG/
         Lg/dRossIXUBkCtT5Og8+gg4aobfHS48RSXf1v1Z40Q3aTwlyIvhgsN0CQfthZBNl5ga
         mdL3pBxRq8Yjdq/49w2HZHSEyyu2BRIYCD/WVy3uRHl2cZ1i8tjUujE9rN30TxDKglXw
         zN2Q==
X-Forwarded-Encrypted: i=1; AL+hErFnaOTVLQD0LngyMmpWZ+sWASrA4QCNqygN0tFL+gJ0BoZ/e0dVFkdIYPxDW7oejOMZZxOziw==@lists.linux.dev
X-Gm-Message-State: AB4q+uE1RkWdxESC2MhoCkQTuG4nlGakaq63qW7setWbgo2KSrDrhSn7
	4x37co8e1kcKj1c6Mg7RoWexNseCgzOTkY708ZyxepcjIq/YFULK1N6A
X-Gm-Gg: AZFdTZePAIv5g/gyo1xwfptajmceEp2fowG2eIyJALVCdcFB6WS7xQy7V/hVvjJCrQh
	CYSfluysP9+iZHgadwFjhDGPCH346OUWti+KzSCAHR512hrLakHFFC3AGQJdsfF8GAyHuscA7GH
	uF6CUuOePdRZekx5K4RejQszDWp7jH53YgIzH/6W6z6BpxJ9OYb9BnNeqnVtaakCghHtW6fac12
	r0PU+pGw4whQJkUMWF9C+fLGrXQxgL9mLQQEcZJW298JOO4QZydW/yhEJMG1a3xR/+SBbrYtHTC
	mQDpZlLCHm3EorYjnzIFBJVT19UqRuH0QvUAJSUgwiFsAUkq9Ppa/vXU5AefCbCgACzq770dc3J
	4QWT6LwfYNyENlCH8SgVFIU7titX8PdL0yizKI7OyHpymGvPgZ4gZDsNQ0p7z2zcU0J9kys4KIU
	6gf6RI5yeepJbv1MBV7i0jqlph8tewMpc288W76DocUCwqlmzDTxa94Xa3CZjxVI/hidk7W4JDr
	a/OUTqOvalZqusjLmwycLYCdC+IcmWelmsQJaLeSEAJj+3uQRPDTg8Gf8jhreZHlliLPrONqLMy
	XFXUpewZwxuhOGBuZq6E46248dU7kgKzrgILhzm1zyRE1ITLoDKtfHRyI44=
X-Received: by 2002:a17:90b:2d82:b0:3b8:b7c8:a857 with SMTP id 98e67ed59e1d1-3b8e03e330amr3895223a91.1.1797216190723;
        Sun, 13 Dec 2026 18:43:10 -0800 (PST)
Received: from localhost ([211.173.3.137])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b927fbd8sm9363563a91.1.2026.12.13.18.43.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:43:10 -0800 (PST)
Date: Mon, 14 Dec 2026 11:43:06 +0900
From: hyunchul <hyc.lee@gmail.com>
To: Yang Wen <anmuxixixi@gmail.com>
Cc: linkinjeon@kernel.org, dxdt@dev.snart.me, yuezhang.mo@sony.com,
	exfat@lists.linux.dev
Subject: Re: [PATCH v4 1/2] fsck: detect case-insensitive duplicate filenames
Message-ID: <ax9XuksV0eVwNphJ@hyunchul-PC01>
References: <20261207153448.2980208-1-anmuxixixi@gmail.com>
 <20261207153448.2980208-2-anmuxixixi@gmail.com>
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207153448.2980208-2-anmuxixixi@gmail.com>

Hi Yang, 

I took another look at this series and found some issues.

>  	dset[1].dentry.stream.flags |= EXFAT_SF_CONTIGUOUS;
> @@ -2260,7 +2287,9 @@ int main(int argc, char * const argv[])
>  		goto out;
>  
>  	if (exfat_fsck.options & FSCK_OPTS_RESCUE_CLUS) {
> -		rescue_orphan_clusters(&exfat_fsck);
> +		ret = rescue_orphan_clusters(&exfat_fsck);
> +		if (ret)
> +			goto out;

this new early exit skips write_bitmap(). This leaves allocation bitmap
corrections uwritten.

--
Thanks,
Hyunchul Lee
