Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705405;
	b=vZT4QcpqTmjRRVxJppEd4nvdnsngJbACtql7K+hDCCkkt8X8ssvfCPRVEIIndovhOG5v
	 x9zdHs2OdXZvqSZMmrksSAdICL5GgNIu1eAVnJx7JAJvAqPvzEuy3uigDzma5dsRDFoKA
	 ZaTVjOokLvRKeSjWpkfRFkxzOpOvhFgJXuPHJTh8Dzbjjnxor1VF1dDiP0MU4m1jsZNeb
	 pxNK8KVlU9su1B0ZyugO/qKGEuWBkZIjuAAuyXAAPg553XR1D+C1oIwxXQDVwbg4Oos13
	 u2YrVtVBN8wHbKCTauUaa3RvGD/HcV21SSfBhIiU+HZb3BwcGAkMC0wDdbLoAQ3VaGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705405;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=6ziNOkhow+uchJ5hu6GrKDhV+T/U8gdf9uyrgazifa4=;
	b=PAzhB5a32Ye1HK7BceUoj2WaYfbVOLcMQJx9JQNAPwo1eWbt5UKs4OPbTRGBrGVu4VGb
	 DuVyctGQP0k5/COeppSpiX3+T1uRmvxmrxoEjkaO+TIHKJc352N7to7RrH67777R1e7Z9
	 ahG9sKD/xjkpq2k6UieCHIvFNiDGRBb3MfcuRJRbw9R2jtyoEJ4zTyTId9+WBcbJjBo16
	 XBWJmd3+PhUFZv3kiMrrW+hWAIu5LPXqd/5MFC+7LFOE+ewA7MrdfUe4hZ+ea/t9V4+eY
	 mXkTX7lZQ7equ6siZL/yhAq3Na4+Hnh3yaXYEwahc4EcCsTJs37YEDpA8ubBZisgO9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VKLK2k+N;
	arc=none smtp.remote-ip=117.135.210.4
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C224606A684
	for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 08:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C224606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=VKLK2k+N
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=6ziNOkhow+uchJ5hu6GrKDhV+T/U8gdf9uyrgazifa4=;
	b=VKLK2k+NbfA0LBDkP9aXGTf1brs561+gpSgZaBFRob1of+rbOld4aPl3+NTgel
	d/uMfyVhza4Q295QoHC6eCkiMO/K7CUG0hgq8Sc0HOKRAIgYuF08SHVFkDokbAPL
	l+EpYw8kK5f/M4UY/h4kJo8eQjN4mVSCEDiPSaIrIochA=
Message-ID: <c43f67ea-ef5c-44d8-964d-a2aee3635dbc@163.com>
Date: Thu, 31 Dec 2026 16:23:04 +0800
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] exfat: support FS_IOC_GETFSUUID
To: Qijun Xie <xqjun0315@gmail.com>, linkinjeon@kernel.org,
 sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org
References: <20261231010216.255199-1-xqjun0315@gmail.com>
From: Chi Zhiling <chizhiling@163.com>
In-Reply-To: <20261231010216.255199-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:PygvCgDHwX7oEDZruhQoPA--.64829S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJrW3Gr43Jw48Xrykuw1xZrb_yoW8WF1DpF
	Z2ka9xJrWkXw17uw12qF48Jr1ru3sakF4UGF48Xr13Jr1kXr4S9FWUKFyjgayUXw1kCw4j
	qa1UuF97A39rWrJanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0zRaLvNUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC9wqmRGs2EOpalwAA31

On 12/31/26 9:02 AM, Qijun Xie wrote:
> FS_IOC_GETFSUUID returns ENOTTY on exFAT because the superblock UUID
> is not set. Use the volume serial number from the boot sector, which
> is also the identifier that libblkid reports as the filesystem UUID.
> 
> As on FAT, register the four bytes in on-disk order so the generic
> ioctl returns the same identifier regardless of host endianness.
> 
> Made with an AI coding assistant, reviewed by the submitter.
> 
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Looks good to me:

Reviewed-by: Chi Zhiling <chizhiling@kylinos.cn>

> ---
> Tested on x86-64 under QEMU with lockdep. On seven exFAT images with
> 512 to 4096-byte sectors, FS_IOC_GETFSUUID on files and directories
> returned ENOTTY before the change and the four on-disk serial bytes
> afterwards. The cases included a zero serial and a volume with a
> Volume GUID entry. The result persisted across read-only remounts
> and fresh mounts, and statfs reported the same f_fsid as before.
> 
>   fs/exfat/super.c | 3 +++
>   1 file changed, 3 insertions(+)
> 
> diff --git a/fs/exfat/super.c b/fs/exfat/super.c
> index b6e826e4a..052f88e45 100644
> --- a/fs/exfat/super.c
> +++ b/fs/exfat/super.c
> @@ -565,6 +565,9 @@ static int exfat_read_boot_sector(struct super_block *sb)
>   	sb->s_maxbytes = min(MAX_LFS_FILESIZE,
>   			     exfat_cluster_to_bytes(sbi, (loff_t)EXFAT_MAX_NUM_CLUSTER));
>   
> +	super_set_uuid(sb, (const u8 *)&p_boot->vol_serial,
> +		       sizeof(p_boot->vol_serial));
> +
>   	/* check logical sector size */
>   	if (exfat_calibrate_blocksize(sb, 1 << p_boot->sect_size_bits))
>   		return -EIO;

