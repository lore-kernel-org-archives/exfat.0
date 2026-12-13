Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797175530;
	b=f/bAAbUkksMerRmQqOTKcSdI9QHhRYHsKX0D6ewEcVDpXZ6d4wGrjfgq4rGlD+1yfjre
	 HlPYppnXbY5MpRlp7oxD5+R1h2jztreiYJoasyYXH1wCVirJ4dOmmA08pVUk25r1yHTNx
	 Ea2J/kdzvp4lO8j8S020JIyrYE1AzHwoNYogqtehCiEiqR0zgZwLdKe/pDWa/qlpZE1mX
	 s67laYs2Dwot8UbtJ+DWa5Px/QvzkNdoERI0Xp30Tt2YkgXewKfnYs+u2ScpxXQqCDkSo
	 NcIJf0NQoxE5ru/ka4xoLjgkhLGTUsmKTRO/b+/VCAS/gS1s1W1G7ViBjrL+LziW0vQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797175530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
	b=z5AlecZ6UFWxFU06Ci+KnIqqCIrYbDJydYdFi/7nMa8aGWnCm4d8pc69RqF6c1Prsktx
	 vvsOEB6xgNFFji5qcX64Cl2F49Dms94oKaSk4tCeM5KTdm3KLHFCB77P7cR6tDNF61hAo
	 xzCuX33ZgEyfeyLZ7WYg43oYDHbkeYR6OYDNv9aew//7muFOcuqTBRLHNbse9PZsJQong
	 9NhbjzJcSqHPkj+vnaZuIvURh7fERt4edq9ATSBcyJ0yuFLvNAFavn6CnnYfMfJ6drWNY
	 X6tvWXjoX1TeuC1HqDPfhgnlr4jEceRMGYamtbQX9kbtBU+Ir86zT7QJfYTF8+zp/FA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=northecho.dev;
	spf=none smtp.mailfrom=northecho.dev;
	dkim=pass header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lXrnFwZZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.176
Received: from mail-oi1-f176.google.com (mail-oi1-f176.google.com [209.85.167.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7301606A32C
	for <exfat@lists.linux.dev>; Sun, 13 Dec 2026 15:25:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7301606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=northecho.dev
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=northecho.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=northecho-dev.20260707.gappssmtp.com header.i=@northecho-dev.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lXrnFwZZ
Received: by mail-oi1-f176.google.com with SMTP id 5614622812f47-4e5c8b3facaso633585b6e.1
        for <exfat@lists.linux.dev>; Sun, 13 Dec 2026 07:25:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175528; cv=none;
        d=google.com; s=arc-20260327;
        b=rnsmcMLa1OQMCvzYM40jsvcbr83ncP1/dp6c5kUHTAi2G4Urz8xZFsWMlRYL1uismx
         OJBtHcnDdL2j0X9VzvLLEsVsxeptIZC1WITaKhWohbPf22nfa2oavnDdSXNJAFBGySnO
         IdX6cNwzYyKvblM/iJdmqKkfSaz8QPhlBhl8zre37iDUDs+g8WXDY47OazpK9hCOKHrE
         X/3BgXhkjXNRKZ2pbdsLx79dPvEizkY27g7otuyUXbqKe2TaIzsmEOcFHg00VejAXltD
         tNTTaY+tnZi24hFDTSPE1YDgNpX1Tt0vav5JwlU/4Ml+3DlvcoMVjJmw0P/NPMc2AlzC
         BInA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        fh=58Fex2CAA7VdpifiVPpp/C7xCboTgqA1/mRebHN0F5M=;
        b=B1udolUzsG8A5cCByyJnAq7AvK0ngFef56Zk4FKjwdv/rLej6Kn5WK2Sd7iFjDayts
         bwT/p1lNSyilEoZUYGCUbQaO0SmldygBasQmbSJ709OGGoU3VKKTzOq0+kmwdiCRePnw
         6eazhEPM/LKjIDhRkZL25q3WGp13XSnIfxJgWyMdmoZk+BkHE3jblq6s0aS7vbO2Csnm
         TToL35cc4lkrkGv74qEEqeB4qEtsni+5DA6FEW/oIGTbPcEb9u4nSdyqwjqGs6HGykm1
         A66OgapB+6CbSzW4kfhZAH6EY3uCkSWqrcBrOzbv5FRSmTnRHl2YUq7mD1LwnnVLZHlR
         lt2Q==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=northecho-dev.20260707.gappssmtp.com; s=20260707; t=1797175528; x=1797780328; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=lXrnFwZZzmIPSY0y/Jv7kvwBXkGfXj7tDiHBgNXw3Kfc9AJKzfLtFrycM0w2z7s5td
         OebbAObpolwS3aDyoc/uL+fPoUDVbJ191KWJJjSxHa2maYBUzc5i9v0ZYvMpJHlcFl8/
         EaKeG1lu8bbKwfFN89t0wKTeVr0cQpgk8lxcVS3H+0bC80vmgsTT5svwrAfHDibf7vNW
         3UiIFg1SCzS+SxR8M7ju0UrRKPO5C1oehrKaiNZarN6iSuSq4CvzwVBUJIk+FxLcnGFI
         yQ2/9jlQnPdPd/JAvAFVIUZfhFFJmoCZDPuSWMWRi8o81cK6m33Ac8UJnQuAIaH+VY2y
         3TIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797175528; x=1797780328;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OzxIcHvhJJF4UGpj3UJ2ZnPuKJNwU/PR41FuNXweyZM=;
        b=GP33ZeqwcWudmi+PBl+arD659o+v2FmpWISz67moImTOye8aexXhsNuRKeJZvLN3mJ
         MDbXBqs8CaaU/ooC1FeKU/hFq/BpwiHxQFQ/oYagyufbeECP/kBlIvaMfCMW5rcc+a/r
         CqI3nbMawBx1U/jJ84m20kv6lVCmxZspai9Bpn32gc/4cRF2B5N3em5Mgi1oqfegeqkE
         S5dmcmigGcIiYx/A/npeQWZ2aZmMyV6Y45c/PczQZxI3WTQUSFJrznXex7AtbfkwQHVN
         SPNd7AyKtk8g+AMZad/lBdeX0UjUdN2WqKExcyCSmuZys/ugmhJ3YNEe8g/6AuEa9q74
         5LJA==
X-Forwarded-Encrypted: i=1; AL+hErEtcDVnUNtEAfPNgSleLsavNLCVoN9YsNUjqP+k2gwPfIep+NP+OauTYNpUpJ70A5dZs0UCWg==@lists.linux.dev
X-Gm-Message-State: APuU4Z+1VZlYa9e+1eLSlXNWao57wjSge+sj5nNNfhlV5h8P4/GWKzQe
	mMyj91l29ImsXzTUkPLdwr3riU0lAfaA0OmtsjTZhu9QUrNVIJyLRZsbERiMyuiHVhJniP9aZP1
	Oy5GxB4FfPGz2rODxaeN5ZJoBmZh04UrPxog7tjf+6e8=
X-Gm-Gg: AZFdTZe5khDCpvaETtHy/Vt7X3z7yb/s4nc5pn9bnnHtiHHzdiC+ZY+IoL9Oc8HpwM1
	d+fagcWNkAZnl1Ux9eFL/ntQBcy9iqHrSyQPlSH3QSGnVtnbEvrusGWIJxSL+bon7Nbrgl2XVdp
	4XrjiDpHze8/32799hcJiuRJlkBuIlVPUXSx4nu67v586QOEM1yGeMmcG16NNslUKIMGF22TJwa
	LfKrePPVwb5njL/JbiqHfOS4pBQDYQbmohwpA4lNhBzLsTP2LvFvZdirQuu0CCUy6cHvHLotxFK
	OPRi0LbWMJvM5E+biITVsjGSOSO62qbLoYEqpDkOQ/TaHzn+98RxqBdn9o5Th+2dm0VEydWWbMc
	F32X3Em44rv9fYJGm3JdVPO73H8o26UrDUblsxa4PP3WDapazvXzCg3G9
X-Received: by 2002:a05:6808:1a08:b0:574:6f37:6720 with SMTP id
 5614622812f47-57fe171554amr10698202b6e.2.1797175528572; Sun, 13 Dec 2026
 07:25:28 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261212-b4-ext4-eintr-v4-0-08bf52277046@northecho.dev>
 <20261212-b4-ext4-eintr-v4-3-08bf52277046@northecho.dev> <sashiko-outbox-266837@kernel.org>
In-Reply-To: <sashiko-outbox-266837@kernel.org>
From: Christopher Lusk <clusk@northecho.dev>
Date: Sun, 13 Dec 2026 10:25:17 -0500
X-Gm-Features: Aa3M54o8J2O8GprsNv5T81UR7N-KstPI2ReGpYCM969Uxjv9udVlBvNwpo52zBo
Message-ID: <CALgo1C8bp-fQrjqdJ-WUecztyA7T86N_+cuWwji1AdmzBeT3gw@mail.gmail.com>
Subject: Re: [PATCH RFC v4 3/3] iomap: don't stop zeroing for a fatal signal
To: sashiko-reviews@lists.linux.dev
Cc: Christian Brauner <brauner@kernel.org>, "Theodore Ts'o" <tytso@mit.edu>, 
	Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>, 
	Christoph Hellwig <hch@infradead.org>, Michal Hocko <mhocko@suse.com>, 
	Andreas Dilger <adilger.kernel@dilger.ca>, Baokun Li <libaokun@linux.alibaba.com>, 
	Jan Kara <jack@suse.cz>, Ojaswin Mujoo <ojaswin@linux.ibm.com>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Zhang Yi <yi.zhang@huawei.com>, 
	Carlos Maiolino <cem@kernel.org>, Andreas Gruenbacher <agruenba@redhat.com>, 
	Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, 
	Zhan Xusheng <zhanxusheng1024@gmail.com>, linux-ext4@vger.kernel.org, 
	linux-xfs@vger.kernel.org, linux-mm@kvack.org, gfs2@lists.linux.dev, 
	ntfs@lists.linux.dev, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	ntfs3@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Sun, Dec 13, 2026, sashiko-bot wrote:
> [Severity: High]
> Does skipping fatal_signal_pending() here regress unaligned hole punches
> in ntfs_fallocate() into an unkillable, arbitrarily large zeroing loop?

Yes. I missed this caller. On a sparse ntfs3 file with 640 MiB
allocated past the initialized size, a killed unaligned punch exits
3-4 ms after the kill without the series and 152-160 ms after it with
v4, having zeroed the whole range.

v5 will convert this call to iomap_zero_range_killable() in patch 2;
with that change the punch exits 4-6 ms after the kill.

> [Severity: Medium]
> Can this also make XFS realtime hole-punch zeroing unkillable across
> nearly 2 GiB of pagecache on bigrtalloc files?

It can, for up to two realtime extents. But xfs_free_file_space()
zeroes after it has unmapped the full extents, so stopping there
leaves the punch half done, like the other punch paths this series
leaves alone.

Carlos, Christoph: do you want that zeroing to stay killable?

> [Severity: Low]
> Should the Fixes tag cite d1908f52557b

I'd keep 68738d77ce86. Nothing I know of hits this before ext4 started
zeroing through iomap, and d1908f52557b would send the fix back to
v4.10.
