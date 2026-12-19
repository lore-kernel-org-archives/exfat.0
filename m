Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797676793;
	b=li67nc+w3ssXRyX1pBytQ/jdzW5WKGctOvlg7/yB9OPdfhFwJdHqs5Pjlz04DslW2mI1
	 p1sc9GX0t4p9hXBfrfRTHGIfIzQ5UXrnItd5vyNlxZj7C6eJTwfP5zmxJOC4z+I6K/EyZ
	 Vx0Ax6rnHtv2GbG2mDAkD4Pybm/QkQ3YV8LZ5g4P6V7HS55uTxf1nk7x+PpgAqVTekQqE
	 x0eHHX+m6vlQ6FdM7OQOvwnrioJ+IiPVQAUx31+9pTzk3Kgwrj7hOHwoDmsD/WGMIlkH1
	 /j7oddCfz+UZBACf0MxH7RS75C1Lj5UYYbIcd753sezHM1kVreu74IKukFrVbF29pNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676793;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
	b=Rk2VIsOHHrgOQOexCiOHFOvscC95OiPk3Dvyw8bR0AX+nRFje0zMG1y6MuU3qoLhh2C5
	 dxVJhiLAEWfm/Ba5/wmZ8VVgzfFlsm9BkPS8nHOgIM9hEzGqpuedG1TCZdcZAGS1QbYn+
	 vzlu8nyzUBwjt+N+7MVzcz2k6/sy1ELuZPWdVllLSRg9PefrVx2mEmFoNW67Ne9v/rsb6
	 dW773LD7Oj4mzT53OSTeyhKO99SaZH/7jTpH55sEi3ureqjyBkvejH/00WHlW/6H8/lP8
	 NheEByiJhScbE6lRiz+yLLym1vRYx7Plziym7wiXqOP7oR0CcbhCFAl+nWeaUYeyB/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moYnjSU0;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1C65606A336
	for <exfat@lists.linux.dev>; Sat, 19 Dec 2026 10:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1C65606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=moYnjSU0
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f45de3b78eso5835405ad.2
        for <exfat@lists.linux.dev>; Sat, 19 Dec 2026 02:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676792; x=1798281592; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=moYnjSU0x+jDlRcW/gPzyrGgPidBucTDniDmCLCm66ZQVNCtK4BiLjE9YJ5KS8s7Bw
         9IQH+siISQRPI8ZhMElgu3Kbb4xSxhwU897e/o6AcNNHmvbaq5tywo2FNE8cy0+DeEH2
         fr0RikZAUCxeRiu9gGeeclgAfmQ1/iQrXNDU0jeeXRuSWZdajVcupTywheIekDnnY7kW
         oQl42DfAFbiXP8G+shOr9hXDhyypStMAPLFprHP+FxyH0i38nhXPO7zB6w1RDxnevbfR
         aNpabKX8/NwWN9IXQA7fg1IMOYjxQmYEsf3p22Hn8VYz4J/yGF14nRswylXk1hl64d5K
         0cxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676792; x=1798281592;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FOWxyGSGM2+B1898JDyyFsRfFWlveUC6z/rQUYafrKc=;
        b=D1lDs3tu8SZIzGfi8dcWRCQeVGT3B0hAfno5EsduykJNY96Vdyd0mt1sj9uVkz1nSy
         UcsJIEe9fBIM/lgUyHPQL/BMe4yXcOGW/IS3BDmgA184ceGz7xxPJG727NAfykmlp4ht
         MMSm7W93+tzVwQxcCsPKVIg/HBFKchlh7y9K5pRjHhBFXntwwwus/qL3kY5yS6vQhemP
         D8rrsa5w0TdfIjlP5APA9oue2QiuVA1QCYeE/AIJR0jLWvVTLcojFdYIYWA1VdhVHotQ
         SWwaT/sdKO6NO2cJOux9HcOQFfImpJvDEtjq3Ai0Wc+Hu9JLCp3WGiUcxaR1Vfv4QWgC
         4zIw==
X-Forwarded-Encrypted: i=1; AL+hErGPJYQC1H/0JZgmx3aD6j+v5+bOrMvrz8CUFknWfg8WE9qXctE9GPIck5ep/INPGt2pP/Af8g==@lists.linux.dev
X-Gm-Message-State: AB4q+uFEtLif92lVLfWn8awaaYZOt5RDNJYi2EaC/zHKnY9jWB8DHZoL
	jR1IAFdCd3DsTOoMV1Bd6xoml+YPPM/1bK8HDSZN+j5mSlfGIfcypY/h
X-Gm-Gg: AZFdTZeIxwjxU7r99dl5z6eiyA/P7GXfLWl0xScwc7agkSd5ZC3bHOw7hbFE51ABi3P
	k7OxnHU3ziGeFpq//UIsaH3ZxL/PUDkjSpVMGww78gvH18GQJDloxxfE9Ze7c2U5jAAUyNHDoDr
	zuJ6X8jmRTXQi6pU09fuqqJ0JmFvyo/m9aqODmpkX46osT5D51jWWfUO8JcN2bCXtk3SM1MPZTC
	1Qgus63K7arpGqq88tTBvHRQLpNgoTEvHGT68a4R5EJO2WQn+5agGGe/D66yyO+vto3yvqzGjO9
	r8yzv2BLG2wer8XIB0mNKatQi1RwGMgTxdDAGmJ7gwZLspUyNCFl3cQs6pf3TB4VgwSF4lJ322L
	zZSVbDV7sXjdrZ5jPconl3uAKrHQNIRmModAs/6T2Leqa8o6N+NcgBBSBIDRz/iYsQPHiHF7Pzj
	kanzkRNciutGRGc2OJZ68wwUKR8qLLqxjeo5Tmd2z6lvb9uRNm7jMJH+IDNGJeWoSJ0y696iHoy
	mEeCNYF+l3iDO/G/rbJ9xrvub6LPbNW4qaaKNYwmPFVOfMI0VbmfAZkMWGUITSvnfYIK94b1ot5
	HoXRwe6nGVIszXH89/Ru/LdLUPmRY5EpccWjA9sNCMWkodsGOAFdyXmZY+rzHNUe/SaRrynj+0D
	BKyQoBz2Rra9hSir1/OuhOstF7m5B5Yl5i30A
X-Received: by 2002:a17:90b:3c8d:b0:3b8:b407:300 with SMTP id 98e67ed59e1d1-3b9b41b3f98mr2036514a91.4.1797676792184;
        Sat, 19 Dec 2026 02:39:52 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9893b2baasm4695281a91.1.2026.12.19.02.39.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 02:39:51 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Christoph Hellwig <hch@lst.de>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	Yangtao Li <frank.li@vivo.com>,
	Dave Kleikamp <shaggy@kernel.org>,
	Ryusuke Konishi <konishi.ryusuke@gmail.com>,
	Konstantin Komarov <almaz.alexandrovich@paragon-software.com>,
	linux-fsdevel@vger.kernel.org,
	exfat@lists.linux.dev,
	linux-ext4@vger.kernel.org,
	jfs-discussion@lists.sourceforge.net,
	linux-nilfs@vger.kernel.org,
	ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 06/11] hfs: report the direct I/O alignment
Date: Sat, 19 Dec 2026 18:39:35 +0800
Message-ID: <20261219103935.44634-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
References: <d5ffbf7eb080aa8d023a5988951754455ff65b21.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 03:05:53PM -0800, Viacheslav Dubeyko wrote:
> The series moves hfs_file_operations to fs/hfs/file.c. Sop, I will
> need to align this if your series goes first upstream.

Thanks for checking it against your series.

> Have you tested your patch? Have you run the xfstests?

Yes. On arm64 with KASAN and lockdep, on Linus' master 93204efc930b
with and without the series.

For a file on hfs, on a null_blk device with 512-byte blocks and a
dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 512
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
writes and reads at that alignment work. With the buffer or the file
offset at half of it, they fail with EINVAL, with and without the
series.

xfstests -g quick (master 71641219), with 1 GiB brd devices as
TEST_DEV and SCRATCH_DEV, with and without the series:

- hfsplus: the same 156 tests run, and the same 13 fail: generic/091,
  128, 193, 258, 263, 294, 394, 465, 563, 597, 634, 740 and 760.

- hfs: the same 35 tests pass. 93 fail without the series and 98 with
  it: generic/016, 022, 032, 058, 061 and 064 fail with it and don't
  run without it, and generic/020 the other way round. fsck finds
  TEST_DEV inconsistent after generic/006 and 013 in both runs, and
  what these seven tests check before they start depends on what is
  left there; generic/013 runs fsstress with a new seed each time. On
  new devices, all seven are "not run" with and without the series,
  for the same reasons.

dmesg has no warnings in any of these runs.

Chung-Wei
