Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522326;
	b=u2Kczv4N7e7cteIPAbQBKfx8k1BhQM+ClbmNyk2zTIi3ejyq6QazY22UJ72uMvd3oVXZ
	 abtjD9LcrXIxR6zLjFNP6ZmpxHhZV+Lwpr0MQlLSqtFRsee7dJOLPjYILWID0YBNpOZbq
	 hhub+WdkyLwceIXuSKSvcorddGGXtfvljqdNcsN1TGypyNOj8lHGosQPBphIfYcIC0+Re
	 4jZ2hvKl/973idYhGTCBxYvmk6Zc3K9ps5yKWO+lImuGAspTJCzGZmmN2gGtGY1uoATE9
	 7ECirUKCEe4xqPZ9DAjt/TnYeoc9g0KL/L/dkEsdhmKv8PheKg1cmMYOddTwbQHpBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X9WbysuAuyXxanrbYpH62YC2LigOBzhEkgS5MhOiepo=;
	b=wXttwfyWqUYrOEsXA0RH5wPrTW1HOcI70zZ203xALZVorKAunqVXUgZ12DRTsSCZM8Hg
	 i9M/R9WvBJI+KaBdc5LBCLS6wlV8AMKC9XEEZkXMCCvHjf3aE3gocnYtQqH91Bi9gWFjz
	 qcOeU9FtG9xmjLOWuARpINNMtVxQb+5y0zN7aFUCQlU9iONcRa+yziSwNFBP6+WsLrviT
	 Ffu0UcLn2AbLJn+VfJ9lPhNs5/kW0VWn9Ja6pBxTyS8F8c1HZ/5qlB5HPa0hSb4YXyhYv
	 LDyABttP0lbGelnc2U3ayESRdItWSsR0sAbL0srUm/02sJ0hCd7dl8jHxLM7I1DQRkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2M7XWZJ;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0126606A32C
	for <exfat@lists.linux.dev>; Thu, 17 Dec 2026 15:45:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0126606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G2M7XWZJ
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso638442b3a.0
        for <exfat@lists.linux.dev>; Thu, 17 Dec 2026 07:45:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522325; x=1798127125; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9WbysuAuyXxanrbYpH62YC2LigOBzhEkgS5MhOiepo=;
        b=G2M7XWZJX5rQQxsbLk6CZ3RzCrNqVq3K3VjNa3bqbqoHlCwT7vFE+kJLA7ZWVfvncB
         AjxOZyP8TLyio8rYVQ3Cb2jVNchBIcVjsVnRbZGX1UM3vYyZ2gR1ZUmQT12XHMxLNM7f
         TP4BgYrGV1WRP+DsYDiverQrF3FMdC9FsPEz8Z+zu/Mxkxb1a6IB7wcdg0U64VBn+owc
         x9A21RTghD+FNyNN91WQ2qfpXqSTQTxZNndKk34bwCFz5f30C0KLFMYGsmM5t+53y8XQ
         SstBIGgWoDSiQ5Sk7vJWphgXDtIGRlNNM7pSKvM9V7qeJdwW1VuBmYDG9gKr26T84Phu
         owlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522325; x=1798127125;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X9WbysuAuyXxanrbYpH62YC2LigOBzhEkgS5MhOiepo=;
        b=hMe442diazUw/qkB5xJ+avgkr+JL8kFSoCGZHAKA9pBFiT+UJBQokZ00xp1qEI7eVI
         Ewcljebh7uUmVoCR3OxswChRCpbNzrdWJlLHKd4m7z12tWVh2zSKAlSOoXaMevKmytLt
         PgIDYkLM6oDqnmS4A3YksFTUM7vdnbvRbq0SwghZFGZ3tNtPUraEOStYbNtAFyFT5Lby
         mlTklQKx0zBBnKX5zVmB1TB7esZMpAROXSsril1v7hM5l9U79nUVmZa+OC3uCIWniO2H
         6umI9qLb8k3a6zHr2KWOZYjjE7TNvWpWbQAe4G4SskopFq4Na1uOaC89IFknf/CdFS4O
         Cfiw==
X-Forwarded-Encrypted: i=1; AL+hErGmlnt/p6Yuq10LYZT5Kcyzl6c4gXBmjRUXsG0Ebx0Vz55gd/vU8BPZ8kzqDeVrN2eO77Af2g==@lists.linux.dev
X-Gm-Message-State: AB4q+uHPyLHq/qpbahbO55gfO+PvRxKRdcxWvc37mgaoAKwaWlQ3bxH9
	SDxLxqwn/4AKDBH+mRh6CRA6KDvtjMftoyXHkfLjinfKJXdCTNbXPlhgjMOejA==
X-Gm-Gg: AZFdTZeEnOjexTHJEk5BLmpgoe5h9FVS1cejZ4t+0astDLKbTTCaVemmZe48OMp0MCM
	gGCimCD1ibVuykSgAi8dCrVjn8j7L5Rr2qq2pIP+4zyty53A7Ow3I+b21yWhChwTqHM555I6BWC
	zcSv2Cmj4z8QgDc1OexH7J3SrBXp/+kZDoyLXhy/+fzR8zF2cToim0XWppUEon/uw5gtbFadIXz
	jfASoZRJn8qB4vBLh1kutreS91g9Dg4IIYugNH1UTA8OVFmBbEuLFEqPwR43vZwRQZtJGbCcekk
	jxbOew0EspAzkRNxbk900sypuXY+CFNx8XKT9gEepsqanhfR9qYii3YFSXVka88hMaX23VuUmOs
	BPCKTWUsbGrPP59D0alJMEt3Q2qsavB3cEHynpQ0Q6bS+GxgQRLH8e0je5Myyvvl8gyr1+m7I6C
	b2jszQvqfTlt7BY0XPY6KaLFmz0Bl0MvRFCNpEWcb6EIKsWbGrg8YiChAwTXAPgPrSP5IfPLbPY
	kyzGxj0n1kJMkqVMSG0cjQp+zwNvtN5UwguTuJzzzUIpsHjSbgvTsMn+0GYhMty14uSQ4IxCut8
	FE8OvjPk7Sy4TxgltdcgB7cHOMOWcTWYW8f8E91UWJSLodrdYb4qABEksRJkcXUs0XeT875fN+L
	d8NtfzWgsew==
X-Received: by 2002:a17:90b:2681:b0:3b4:e19:e127 with SMTP id 98e67ed59e1d1-3b9700298a0mr1965181a91.63.1797522325070;
        Thu, 17 Dec 2026 07:45:25 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703654sm9096730b3a.19.2026.12.17.07.45.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:45:24 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: hyc.lee@gmail.com
Cc: anmuxixixi@gmail.com,
	dxdt@dev.snart.me,
	exfat@lists.linux.dev,
	linkinjeon@kernel.org,
	yuezhang.mo@sony.com
Subject: Re: [PATCH v5 2/2] fsck: preserve original names when renaming duplicates
Date: Thu, 17 Dec 2026 23:45:07 +0800
Message-Id: <20261217154507.3162674-1-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ayHwwDmqOLm2Xuno@hyunchul-PC01>
References: <ayHwwDmqOLm2Xuno@hyunchul-PC01>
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

Hi Hyunchul,

> Could you measure the performance impact of this change and share the
> result?
> 
> It would be useful to test both a small and a large number of
> duplicates in a directory containing 100k files?

I tested fsck.exfat -a with 100,000 empty files in one exFAT directory.

Base is c79c942e4091. I also ran CHKDSK /f on the same test data
on a separate Windows PC.

  Duplicate layout       Renames    CHKDSK   fsck base   fsck v5
  No duplicates                0     0.169       0.149     0.160
  Independent pairs           10     0.260       0.451     0.425
  Independent pairs          100     1.092       2.933     2.895
  Independent pairs        1,000     8.897      28.997    31.231
  Independent pairs       10,000    96.692     282.632   284.523
  One shared name             10     0.302       0.426     0.788
  One shared name             50     2.205       1.511    12.586
  One shared name            100     8.202       2.859    45.320
  One shared name          1,000   714.207      28.085 4,559.676
  Case-only pairs             10     0.239      missed     0.432
  Case-only pairs            100     1.035      missed     3.183
  Case-only pairs          1,000     9.522      missed    28.530
  Case-only pairs         10,000    94.361      missed   279.999

Times are medians in seconds, except for the single v5 run
with 1,000 renames under one shared name. The base version missed
all case-only duplicates.

- Independent pairs each contain two adjacent files with identical
  names. The pairs are evenly spaced and each needs one rename.
- One shared name means N+1 consecutive files have the same name.
  The first keeps its name and the remaining N need renaming.
- Case-only pairs differ only in case, e.g., DVR005000.TXT and
  dvr005000.txt.

Thanks.
