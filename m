Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797672107;
	b=4u/q96HAr/7Bv4iMG/4XcgVWukviY5V0do7cOHpMOZyarzvBQKJNcsygoFMYDvsYvhKp
	 mpbvMzMSxaHhKSi56FTBkvzCfXEmzt1LAtWzzigsr2Ln9TS3WMu/EhoqUbQozeFMZ70jn
	 lm7ay6sNo+XX+RGXjuFQgtnHGMfAwFZs2dHhzfSbPAjqazEyFNAghdlAGHl3y2GS9LKHI
	 hvNv1T8EaKG261E7oBMf9B/MK47YXjuTQN0Zv+8Em96QxPNk0Q5gezDX5U4FVPRxlbe3z
	 xWDLRGmq67IQWgPVDiFjNqOrTXZ6Br5JBqf5Vhq1aDlSkUoJC+0/PXHuQDf3sX5R1ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797672107;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
	b=ya7Osu9x3GGda0lC5V6ZWSyLb8R8cuu9FjJRVMNwqDDvFmCPXViAcIcQoQOoJ+FsIzqL
	 7z8NSV43HEhHYoVMxpTFLuGFMkU4FCoxuRESZ/ul9Yc8r8t1wiPF/jzzoWoP5B/oSZsH7
	 5IX993VnkgXqbJTBvyM60ytKHPRk8rzBjFYe7sMvXUK3JTeVzbERh5/7W5Le6IBIASKbZ
	 CpvlLhPbe9zpK/f9ccBtbEHNnXGrsw1k8YdkkXrx06uyWYoMb52bD+A8Fs8XkbBUV0LUw
	 plr4paW0IaBRdAdt4PUpGMjTCqbWpDrADkOCOVshRrKVoZg7klGjP0IcQjkKiNCQb/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuiRYJHS;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA677606A32F
	for <exfat@lists.linux.dev>; Sat, 19 Dec 2026 09:21:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA677606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xuiRYJHS
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b5912156e9so402148a91.2
        for <exfat@lists.linux.dev>; Sat, 19 Dec 2026 01:21:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797672106; x=1798276906; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=xuiRYJHS88zbSIpJ6M9VBoL55RFV/bfdU7k1SQjBALF/JibTj/WUWeEhPuie50yGFM
         2bYbbQxlzw/hiKu4c4Bp7GY9ZPjW6pvJc8Xn90q40NreWce95d2OddyVYIO0bPvFhRyZ
         uz+GlX9xqCwhGtsgg98JG7p9lfpMMfEf8CG2ROsyB5IAIggyNTnUKVcglYDHpOaYzqfa
         RR9I9wbLWDm1V1UK5EHmdxv6SieK+5pAjD/2dKUzzKRqB54pLdJtEcPtxH3G01rJL7tb
         NHmBqvWBaYFgLKIlM3D7QlsfGS4cH+gDeO36ZHuKAaLEX10EFxFkY3+nuWCtdojIVGep
         B88g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797672106; x=1798276906;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+pgW4xyp1Iv6U5FAgvwxtIZCJXXDnfyuC+omt5PG7Y=;
        b=IoLkZe52nijFsZHAxGVOiMikS5s2y6WQopI7rbR8kjTdf6iYMHhqnNZbYSL2MoQHaS
         W3kQJUq6ucUqntf4GHkICQnFNc8AdgobJFXVRi9o7TzQIW7agnIqml3k9s7SlCaHRcu2
         CtIDKzgvLocuORnX7sQgSG198JWV/t4sgjh6xzKo5LuTSCAKE3hY9iSGt3ffrhMgkW/H
         WBRAOW4LyptTWtOHuZx6D2tEqdLbxFziFSwrgQVXj9nhYKwuuz95AtH8ogTpZ06KOzV0
         45/VPkMGOnpOEoz0LBUMGljr+A17DXg3IWf9Ltj7sA9ImGUiLipjnaa4yV2bGFH/1XPR
         L5Mw==
X-Forwarded-Encrypted: i=1; AL+hErG41kYaKxD8IFZsfklQEhUrke+tehxxNLaKJpZ7Q7uH3We6P7gAtIFYo7KlUs2nK+RZg5skeQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGheMsNE8lqGMX1U6rXJBgZ/hEQprKy+w14Lm7Ixp7nGGyX6R0S
	a8afoR3ttVj4MP7R9TgekeE7liYFKN6DDnNtECasOPN1UrhAXABWmfoy
X-Gm-Gg: AZFdTZcxvZu7y2ljMnJFSLiaimQ3leg/iFM4G2UcHDzoRd4LzLB6hU35DxY7uniR2eG
	V6e3k/+0PULVg3X1uyn1/NA1YR6XpQORzBD1Ok7KEOKnlYMWpUflgkoxpG7eU4sVHzU7Mlgy4Fa
	Wq+D+6XiMftq0t0s//3gz5UO0nNQhNjTsh6Y4i6Tc4DAQjUTimmMovMJQ7/FVSI7p4tnsZYFQQK
	42JHH5+2XVbLWerRDOn2mq1/OFTBXfG2hy8aeMTO6fBRD7VsvuiklpkuloC1eAhbnzuBmgX1xfZ
	pLGuaqzxjUJjzsKG6pGdXzjFz6HEz2YHJeuTxZdJadebNZA8nGhPjCTK50ZfsA4o75gVQENBdRI
	LUKvthqLJ5ZUqPui/cu2uODYj2whq5aeRzgKpQ2wtdkY6wIEddeis6vlUNrYxtfRZyjrIpBXQBb
	GIq69zJ95+5/cnlEKkUBs4TgUApMuOkMP1GVME59cUQ24yAnwbKsPmZaqaX0+mSsxKAysOYdbxc
	qhldrphpjLcNq+NtvU5D7omsaj0FnasyNhSZCsksyexiTtSvmSC9A9aqMPnIfH12jEi4xZNlcuT
	zmPenmHLLRqP3rKEcp3ZNc4vU5Wd/e1xZnzF7QgMnvUlU0F9zDaWQYOtWYk1ULh7PfHBb4LilHr
	8rcFDdl7FgWOTN0+tcsCkgSQtO4oGzC0+r7Sb
X-Received: by 2002:a17:90b:1c0a:b0:3b9:836b:c850 with SMTP id 98e67ed59e1d1-3b9b405b4e8mr1705936a91.3.1797672106019;
        Sat, 19 Dec 2026 01:21:46 -0800 (PST)
Received: from lima-ssd (60-198-96-189.dynamic.tfn.net.tw. [60.198.96.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b086e607sm2098650a91.7.2026.12.19.01.21.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 01:21:45 -0800 (PST)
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
Subject: Re: [PATCH 09/11] nilfs2: report the direct I/O alignment
Date: Sat, 19 Dec 2026 17:21:28 +0800
Message-ID: <20261219092128.42905-1-zwwe1f@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
References: <c2da13fde2e8be6d06a0b8291fe8acc031d143b9.camel@dubeyko.com>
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

On Fri, Dec 18, 2026 at 02:44:11PM -0800, Viacheslav Dubeyko wrote:
> How did you test it? A line in the commit message, for example the
> xfs_io -c statx output on nilfs2, would be enough.

On arm64 with KASAN and lockdep, on Linus' master 93204efc930b with
and without the series. For a file on nilfs2, on a null_blk device
with 512-byte blocks and a dma_alignment of 1:

  # xfs_io -c "statx -r -m 0x2000" /mnt/f
  stat.mask = 0x37df
  stat.dio_mem_align = 2
  stat.dio_offset_align = 512

Without the series the mask is 0x17df and both are 0. 8 KiB O_DIRECT
reads at that alignment work and leave nothing in the page cache. With
the buffer or the file offset at half of it, they fail with EINVAL,
with and without the series.

But Sashiko found a problem with this patch [1]. nilfs2 turns every
direct write into a buffered write, and STATX_DIOALIGN can't say
"direct reads only". When f2fs can do direct reads but not direct
writes, it reports no direct I/O, see the comment in f2fs_getattr().
And nfsd, when set to use direct I/O, splits writes by STATX_DIOALIGN
into direct and buffered parts, which is wasted work on nilfs2.

So in v2 I'd like nilfs2 to report 0, like f2fs. loop and zloop take 0
as "use the limits of the block device". The commit message gets the
statx output. That changes the patch, so I would drop your
Reviewed-by. Is that OK with you?

[1] https://lore.kernel.org/r/sashiko-outbox-277370@kernel.org

Chung-Wei
