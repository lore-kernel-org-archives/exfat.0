Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798706187;
	b=eU29h8ym37zLGpClH8TSFQzAVHawKZ9GuK4G3NISeK6TPbcKPkHLxXOLnW5mKGWOkIgh
	 AoC6UqFSX8YdWD6jVQ/4TYroTln51KllO8ycqqFIw774BZQcnQz6Qv5RiLqfJ85SmMewS
	 kXklLygsJY6RSSfBxLrrpb4Qm6beTKTzQCN46Mx2K8kiGJ6XMPPjkr5LObtl5JeHn4RAU
	 /iTLb+0ZMQAwrs1TPyknt+L3KrCOQqFE4aU1EYu8pS+0ZsxvHFtakGCcOwjzXJE5dNovg
	 D6JZncDLR68eBT9Q6PRZ3PS7yilKNrHwS9zm89uU869luTeOd5ZdNspvnL1sf2JzjLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798706187;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=BMqCwuKbkiMzFZmx7dSicrsIihUxYvIka/pUFDJJFsY=;
	b=rPPT9Sw0qnsVg632Wv55T+auhH9NLaZtnkivlAudVK5ugiYa/q2QiodUxHLnu3KG2m6N
	 Uypwkbmk+PXguBfaDaoMt6tLWAvE1czYsVOO/tCISdFJISWD0JHZ578QhEXZoEhilHdSF
	 In5rvZNnibH0NV9nFJCt0oyhp5j+HT6f32UKEOyKFyLjhMHgG+8ekkisSMZS9ZF8mMevf
	 TLmd39kkQiY8Vf9IJjuDM+wzIZ5Bcfgg3foULZJgPzaJ+hUxmGbe6w4Uo61DRzoEpDmX4
	 tUpPOoQsczb3SxwW5MSu44tljXp2p31dyT6sNE/vliQUK7emsJ+WO6QJ6y7k8QlLr7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sz8DJCNY;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B1E9606A31F
	for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 08:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B1E9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=Sz8DJCNY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=BMqCwuKbkiMzFZmx7dSicrsIihUxYvIka/pUFDJJFsY=;
	b=Sz8DJCNYo8e+n1dgUg2gQFQDZD06yu1SzWGRbtP9a4LCdUkreArYYxtS1ie0nK
	Se1IMhRlDrL75xEybhoRjRvxzA4mnAy7MTcFeY8UUs7HBEz2ZA+5JNZevReIFc6p
	WCaejH43+izrELiK/x05T7WkOdqIaf0QyhoJRXyD9lhCg=
Message-ID: <e3fc019f-14e8-4d16-b92a-6c47fcb183f0@163.com>
Date: Thu, 31 Dec 2026 16:36:10 +0800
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
Subject: Re: [PATCH] exfat: report which option cannot be changed on remount
To: Qijun Xie <xqjun0315@gmail.com>, linkinjeon@kernel.org,
 sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com, exfat@lists.linux.dev, linux-fsdevel@vger.kernel.org
References: <20261231010213.255074-1-xqjun0315@gmail.com>
From: Chi Zhiling <chizhiling@163.com>
In-Reply-To: <20261231010213.255074-1-xqjun0315@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:QCgvCgD3X7j6EzZrt4nROw--.60955S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxJw1fCFWUJF4Uuw1rtryUtrb_yoWrXr1Dpr
	ZxK34DGr18t3WfuFs3WF48Wa4Sv3s7A3WrAF92qw4kA3sFk3WUK398try5Wa47uFWSkr12
	qF4rKF4YgwsFkFDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U2JPiUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC9xtrCWs2E-uMwgAA31

On 12/31/26 9:02 AM, Qijun Xie wrote:
> When a remount tries to change a setting cached in inodes or dentries,
> exfat_reconfigure() returns -EINVAL without identifying the setting.
> For example, a caller that passes both errors=continue and a different
> uid gets no indication from the fspick() file descriptor that uid is
> the problem.
> 
> Return the name of the first changed setting from the existing checks
> and report it through invalfc(). Keep the comparison order and report
> the effective mask (fmask or dmask) when umask changes both. The legacy
> mount(2) path gets the same diagnostic in the kernel log.
> 
> Made with an AI coding assistant, reviewed by the submitter.
> 
> Signed-off-by: Qijun Xie <xqjun0315@gmail.com>

Looks good to me:

Reviewed-by: Chi Zhiling <chizhiling@kylinos.cn>

> ---
> Tested on x86-64 under QEMU with lockdep on exFAT volumes with 512-byte
> and 4096-byte sectors. Checked all nine fixed settings via fspick() and
> fsconfig(), including mixed options and umask. Rejected changes still
> returned EINVAL, with a diagnostic readable from the context fd. Also
> checked unchanged settings, changes to errors= and legacy mount(2).
> 
>   fs/exfat/super.c | 44 +++++++++++++++++++++++++++++---------------
>   1 file changed, 29 insertions(+), 15 deletions(-)
> 
> diff --git a/fs/exfat/super.c b/fs/exfat/super.c
> index b6e826e4a..b440a8706 100644
> --- a/fs/exfat/super.c
> +++ b/fs/exfat/super.c
> @@ -789,6 +789,31 @@ static void exfat_free(struct fs_context *fc)
>   		exfat_free_sbi(sbi);
>   }
>   
> +/* Settings cached in inodes or dentries cannot change on remount. */
> +static const char *exfat_changed_fixed_option(const struct exfat_mount_options *old,
> +					      const struct exfat_mount_options *new)
> +{
> +	if (new->iocharset && strcmp(new->iocharset, old->iocharset))
> +		return "iocharset";
> +	if (new->keep_last_dots != old->keep_last_dots)
> +		return "keep_last_dots";
> +	if (new->sys_tz != old->sys_tz)
> +		return "sys_tz";
> +	if (new->time_offset != old->time_offset)
> +		return "time_offset";
> +	if (!uid_eq(new->fs_uid, old->fs_uid))
> +		return "uid";
> +	if (!gid_eq(new->fs_gid, old->fs_gid))
> +		return "gid";
> +	if (new->fs_fmask != old->fs_fmask)
> +		return "fmask";
> +	if (new->fs_dmask != old->fs_dmask)
> +		return "dmask";
> +	if (new->allow_utime != old->allow_utime)
> +		return "allow_utime";
> +	return NULL;
> +}
> +
>   static int exfat_reconfigure(struct fs_context *fc)
>   {
>   	struct super_block *sb = fc->root->d_sb;
> @@ -796,6 +821,7 @@ static int exfat_reconfigure(struct fs_context *fc)
>   	struct exfat_sb_info *sbi = EXFAT_SB(sb);
>   	struct exfat_mount_options *new_opts = &remount_sbi->options;
>   	struct exfat_mount_options *cur_opts = &sbi->options;
> +	const char *opt;
>   
>   	fc->sb_flags |= SB_NODIRATIME;
>   
> @@ -808,21 +834,9 @@ static int exfat_reconfigure(struct fs_context *fc)
>   		mutex_unlock(&sbi->s_lock);
>   	}
>   
> -	/*
> -	 * Since the old settings of these mount options are cached in
> -	 * inodes or dentries, they cannot be modified dynamically.
> -	 */
> -	if ((new_opts->iocharset &&
> -	     strcmp(new_opts->iocharset, cur_opts->iocharset)) ||
> -	    new_opts->keep_last_dots != cur_opts->keep_last_dots ||
> -	    new_opts->sys_tz != cur_opts->sys_tz ||
> -	    new_opts->time_offset != cur_opts->time_offset ||
> -	    !uid_eq(new_opts->fs_uid, cur_opts->fs_uid) ||
> -	    !gid_eq(new_opts->fs_gid, cur_opts->fs_gid) ||
> -	    new_opts->fs_fmask != cur_opts->fs_fmask ||
> -	    new_opts->fs_dmask != cur_opts->fs_dmask ||
> -	    new_opts->allow_utime != cur_opts->allow_utime)
> -		return -EINVAL;
> +	opt = exfat_changed_fixed_option(cur_opts, new_opts);
> +	if (opt)
> +		return invalfc(fc, "Cannot change %s on remount", opt);
>   
>   	/* A shutdown turned discard off for good. */
>   	if (exfat_forced_shutdown(sb))

