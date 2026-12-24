Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106978;
	b=ywxMlw6OKhQ4pEZ5h8qgiaHkJVkzf1eYleVnAn9pi9ZJOyKy91nbMOUnXpa+libYX+NP
	 jSFG1mFiOJEl2ASqYZzmg23MfhO8K9b4oToF3mDCI5QTOtLhCHhIiH3Md3YhHPWwvD6NS
	 /BgZTVTtu4X9W08WtMpdmbUAvjR1xdFmME9xYCVi+TVP4slLf46McadqImLBA26e8gvGK
	 oWS9Y+0WS9xluqMTM5VvpSythByiSks6rz2RedOuHx0ofmF6WC2UXyAezIItTYUrwcyIZ
	 55YN20ClYhsbFkzzjChUzEQeGEaN22Pyop1azjYxSR6yx8ocxb5Au4bsE7o7Z27hxBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106978;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
	b=vv62xTN3U7j5MCnnqfWpvthjetKnnToEy13egCOlpKQ4LmwyhsElJdbcJrPu2vXLYN40
	 giqz3EZu0SXJYC6wLUnH/rjUiKKPA9Y1bbPtmdr0qxTHUKvq7ECVE3QDu7vBvdIM5Dwt3
	 7sKGvI7aFoh8kQT4fdn9GRW+rDu98t08xWRHSv2Je1UPrJxrrIn4JhkNp/06wKMEFkx0F
	 p+nu3u2O7Zxm8muMC30ter3F0oryAbO50zrATldbh1hU1VWxd/PejZj3dvKFknkhb2B8a
	 NlNQkdBuXTEFoZku78x7CDK+dGWeMiWi8xvXgHTx2x8WiwQE28GqOREXW0HBkeOaUuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCzESrLu;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44BAB606A31F
	for <exfat@lists.linux.dev>; Thu, 24 Dec 2026 10:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44BAB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tCzESrLu
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bb68461a86so374224a91.2
        for <exfat@lists.linux.dev>; Thu, 24 Dec 2026 02:09:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798106978; x=1798711778; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=tCzESrLu0wAhyEYZ0t+pw1UFp2nEknvEqg3qqQvZXa1CmlJ9IdaNJp2NDm38gN+kAD
         zHhOEjqlFYXSg3IlynefJYEPJn5QrqzcJti7/KLTJpkVGbOpyfwnPtiQtWe2PjlOnYP5
         wVQxxqueCv5IqEmrL1WeLX38agiVm7f3Fib7do12jJrkzAG95nspqu+D8Gvi8JckddO7
         gYMkJBb+enOuryb0GIM1jJJHVLeyCnsUW47BuEqrvQtUpMn5n/OzPfq7QiC9kGhilQjB
         MdOkTBxsmrbOvad8Zqk2uBIjpPRh/RwQQATMCkqepS2dJ4KaFg9AmK49RP0/GzwHOuu5
         nocA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106978; x=1798711778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2XNk9iETVFgBl0HWr028zuECNcdAldKY94EF/5yqPzc=;
        b=MoOGzTTuDErybhwefh7aVqvid4rbaG8Z5412OCxG8DfZWk1Z8xp8kxXmX1zMJSSzKo
         ZNCmVQimR1rDkGN/GcZ9nrsXX855fdUWvFKvaz2Ej5F+/G+cx68auiJBbo2V2ymqsLdR
         5JpA4wKzNI/y3AWs9FtHqO967JhHn997HvoiL1Ml8UGrVRdhJ2P+dUX3RHUnQ5EslMfJ
         mWXvZrUzLS2ZrjDUBsN259cMFdVT66F/cMfeATHBoKRHeBmhgmzmR2XldcLdZfyNCZnd
         z8XGbYV5rm3Xh4jog3q9BBbxNXG6Go1BQHvQXWtml27gTPUGZ8YaPllIbU9Ad1HW6m4o
         pK1w==
X-Forwarded-Encrypted: i=1; AL+hErFF5mPuYBw9XG5UbMaHmIbrlH04gCUCMMdJO3e6+dg4CFrb1+iBdVtYsCI4+5LgyU6InUApdQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uE9DgjJLfwZaE247s41JeF4el5eMYhx+J8YdZh/u/ZkAmfYY1Vq
	ohRq80Gl6j6HEo/9sPyKk/4hCHygwlFbAiotdcibWuZtfjGs1J2nMVo+
X-Gm-Gg: AZFdTZdw0wkXV5y3FgqwniOI3KNZGUf0p1JdFR6x80RoTKRuPkdlmX9C/CfKUnSMDME
	l1nBA+73AMKwQnurY/AwfZsTE0AF53767+YKZ9H38wtzJtw85j0UOMQqCFuKzUeaWY0MF5Bs+D1
	4SeThluTLqojkqEgcgVMtsLB1jC1g1C5YvFo/owevk/qz1FXKMaozfuz/BjH9tuUyxlr4cpIL52
	/imEPfOHy2g/SL+ABzyJ9U3vbsyce8pKea5jNWPJTCil439BmuDp8ex9r2/eK9okuny6bEpNHBt
	Pwel/Rhmo9Zt44xpwC9VdS/TnVz2UYRDUxCU+psFOiBtOK6FoD2kKIIwCL+F+x1QMoXDKtR48iI
	Pip1PAJ1a2MXMHczMRmhH4wzGtT0ajjG6gzJepiVyHbBK1VShK0c0DI5Im/uH571QoVUZuGX1Be
	ZzFWQLKkUab2fUZQXxvAq1U4maQn2c62VjUbYVuvlU7wxXgTru9gWpXByE3w69+1IFh+nV6kQ72
	Lf+N7rNPW4yemFvc+FGsn1ojX9pvYBEBgVSHexKrzzdm6zsl/6AArrzjJ2iYEkjjPGLgZYnDEj4
	eLXlCaWB/CEuJSOg/GehXyHvhE2q2k2R7v6wj4QhOneZrkv6yCSe8WELgpWLFCAbVrecQ+UxxOg
	4ofnAzBMBiNrvVYOMKSfY8l7wwpYuvuEmgNzV7fzA2Hb4hzWVefEEE9xqEnXL7yC8VX+qa3eLEI
	NIgQ+EcQ==
X-Received: by 2002:a17:90b:3c02:b0:3bb:7067:14ba with SMTP id 98e67ed59e1d1-3bbbadf4261mr11906983a91.0.1798106977527;
        Thu, 24 Dec 2026 02:09:37 -0800 (PST)
Received: from lima-ssd.tail011d47.ts.net (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7a433861sm22247812a91.17.2026.12.24.02.09.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:09:36 -0800 (PST)
From: Chung-Wei Lan <zwwe1f@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: Christian Brauner <brauner@kernel.org>,
	Alexander Viro <viro@zeniv.linux.org.uk>,
	Jan Kara <jack@suse.cz>,
	Keith Busch <kbusch@kernel.org>,
	David Sterba <dsterba@suse.com>,
	Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>,
	OGAWA Hirofumi <hirofumi@mail.parknet.co.jp>,
	Viacheslav Dubeyko <slava@dubeyko.com>,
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
Subject: Re: [PATCH 01/11] fs: add generic_fill_statx_dioalign()
Date: Thu, 24 Dec 2026 18:08:59 +0800
Message-ID: <20261224100859.7555-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222073038.GA9118@lst.de>
References: <20261218101202.241119-1-zwwe1f@gmail.com> <20261218101202.241119-2-zwwe1f@gmail.com> <20261222073038.GA9118@lst.de>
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

On Tue, Dec 22, 2026 at 08:30:38AM +0100, Christoph Hellwig wrote:
> > +	if (inode->i_mapping->a_ops->direct_IO)
> > +		stat->dio_mem_align = max(stat->dio_mem_align,
> > +					  stat->dio_offset_align);
> > +}
> > +EXPORT_SYMBOL_GPL(generic_fill_statx_dioalign);
>
> This is wrong.  __blockdev_direct_IO and the ->direct_IO not quite method
> are deprecated.  I'm also not sure what the check is supposed to do in
> a function that should only be called on inodes that are supposed to
> support direct I/O anyway.

You're right, v2 drops the check. It was meant to tell the two paths
apart: __blockdev_direct_IO() needs memory aligned to the logical block
size, iomap only to the DMA alignment. A generic helper shouldn't care
about the old path.

In v2 the helper only reports what iomap needs, and only file systems
that use iomap call it. That leaves out the six from your July mail [1]
that still use blockdev_direct_IO(): affs, fat, hfs, hfsplus, jfs and
udf.

Should those six wait until they move to iomap, or report the logical
block size in their own ->getattr until then? If you have no
preference, they wait, and v2 only covers exfat, ext2, nilfs2 and
ntfs3.

[1] https://lore.kernel.org/r/20260710050744.GA6720@lst.de

Chung-Wei
