Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797235707;
	b=F8G05ADnQ5Ye11faXc9TORik/MfnNP3VebSOC7w4bJVvvFrwlSDk1EeDfRMLEkAcdFAU
	 DBl+uh8QRuHG7ij8TLBJtyxxAtabyiT+/fbpb3tuzBXk0MFoU8WobDDG0IaK3us9o9uNF
	 q+xHj2MgMGUhiTIpz2BgXxZ/IwWN6kGJ2t1Ug7M4bkFX1H6yy+IgIqnn3ZwMPPzH/mhm0
	 9Qw5hmN2dXFVlKT+VxaGmdgTpeeR6wFSS4SSDLM5Zxqhpb3c27EN6jwMm0XzgDQHtYoqm
	 R1dIEUKiWPNljLBemiefXtZcRrh/C4F124MjwwMiAIHvHgqJAxgPhd7cTyLf7+RvSiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797235707;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=udH1wbeZpqGOIBSVnrgOcNd4x0786eGFuDl5U4gdzrk=;
	b=OWL27tzVwDcQsldSWD/gv/yDpULDRN/+hZch5Gfan+r5pWk7np5t476sS4YaG1T1mHcc
	 W+/9qfx/SDklPjfeAoFJKIvLcC+o7dsVh1UGg+sZTW3wszdz+NZdsrW+8XV9i7YNXs40s
	 mi19RuAj3WfF72PIFyhkmB662OUdiwkhiVx45mkCbIh1dGtiatJJVTQslU802g7sAgDQS
	 VCS3NvEy+wrio0rhneHuiR7Cp2ENc7TXZsDk7NdmJlawiNlIIxNcbHnjAZ61UoQfiAcrG
	 ybw0XBqjXBCvJmOxQ4RN2Rc3ucSIKWWb8Tq6E6SsStfKZ6z5mfw6clDdk5B8WL2yGtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gJRU0+iY;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86BE9606A31D
	for <exfat@lists.linux.dev>; Mon, 14 Dec 2026 08:08:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86BE9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=gJRU0+iY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=udH1wbeZpqGOIBSVnrgOcNd4x0786eGFuDl5U4gdzrk=;
	b=gJRU0+iYF3yjKWVZqeRil0m4Q0QV0YHe8NzpeX1rh5mL95nGm3Jkn18atNas31
	A+J+iBMdpuwBhnoFv+dmTT95LgJY7HRGNK01bjJwrLwKriZ08da3zRhSpKlPO4Jw
	xsaWKihC9xARDcjB2sJJ9mIxSYlvJtWtkX+4U2Xiy4ENc=
Message-ID: <fa4b52af-a2ab-462d-98e3-4ff44e2edaca@163.com>
Date: Mon, 14 Dec 2026 16:07:59 +0800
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
Subject: Re: [PATCH v3] exfat: do not free clusters from vendor extensions
To: shaos <shawnq1@163.com>, linkinjeon@kernel.org
Cc: sj1557.seo@samsung.com, yuezhang.mo@sony.com, exfat@lists.linux.dev
References: <20261214055757.835197-1-shawnq1@163.com>
From: Chi Zhiling <chizhiling@163.com>
In-Reply-To: <20261214055757.835197-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD3P4Dfox9rneiPOw--.35394S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7tF4DKrW8AF47Xr4DZF1fJFb_yoW8uFWUpF
	W8K345G348X347Awn293WI9ay5urWrKF4UGryjgw1j9F9xZF10kr1jk3WUZFykAw40gr1S
	qFyYg3WI9wsxCaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U20PhUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC2wHDYWsfo+HcwAAA3S

On 12/14/26 1:57 PM, shaos wrote:
> From: Shawn Shao <shawnq1@163.com>
> 
> Removing a file set that contains a benign Vendor Extension entry can
> free clusters described by bytes in the extension. A Vendor Extension
> entry has no allocation fields; section 7.8.2.1 of the exFAT
> specification requires its AllocationPossible flag to be zero. Treating
> the extension as a generic benign secondary can therefore clear
> unrelated clusters in the allocation bitmap and allow a later allocation
> to overwrite existing file data.
> 
> Skip Vendor Extension entries when freeing clusters while preserving the
> existing handling of allocation-bearing benign secondary entries.
> 
> Fixes: 8258ef28001a ("exfat: handle unreconized benign secondary entries")
> Signed-off-by: Shawn Shao <shawnq1@163.com>

Looks good to me:

Reviewed-by: Chi Zhiling <chizhiling@kylinos.cn>

> ---
> Changes in v3:
> - Rebase and retest on Linux 7.4-rc6.
> - Keep the commit message limited to the symptom, cause, and fix.
> 
> Tested: QEMU on Linux 7.4-rc6; the baseline trigger overwrites the original
> data. The patched trigger preserves it, and the control passes.
> 
> Reproduction material: https://gist.github.com/shaos26/fdba1eb6a477a66364db1a5121265afd
> 
>   fs/exfat/dir.c | 6 +++++-
>   1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/fs/exfat/dir.c b/fs/exfat/dir.c
> index 46514b13bebda..3633d33efd5ef 100644
> --- a/fs/exfat/dir.c
> +++ b/fs/exfat/dir.c
> @@ -542,12 +542,16 @@ void exfat_remove_entries(struct inode *inode, struct exfat_entry_set_cache *es,
>   		int order, bool free_benign)
>   {
>   	int i;
> +	unsigned int type;
>   	struct exfat_dentry *ep;
>   
>   	for (i = order; i < es->num_entries; i++) {
>   		ep = exfat_get_dentry_cached(es, i);
> +		type = exfat_get_entry_type(ep);
>   
> -		if (free_benign && (exfat_get_entry_type(ep) & TYPE_BENIGN_SEC))
> +		/* Vendor extensions have no allocation fields. */
> +		if (free_benign && type != TYPE_VENDOR_EXT &&
> +		    (type & TYPE_BENIGN_SEC))
>   			exfat_free_benign_secondary_clusters(inode, ep);
>   
>   		exfat_set_entry_type(ep, TYPE_DELETED);

