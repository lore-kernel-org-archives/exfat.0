Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870719;
	b=PLdNMMfTIX9f/mz/T+NdNmpDiEUdFOPWrE2y6KWy728o2tNHTP0YtUO6sgL6Xfm7ymSz
	 Gu0IjbNMYlDeMrxiQSiyVK4Rk7n4kwXzd5bkeDQUDegz/J9uwS41RrtODw3Ei4wCLLUWj
	 0aZw0OS3tpSpjWf9DF9/vZIxGdBw+7bRiJbn8Za3NJEz1vVam15nNIC0dGy3UXxVvSb79
	 c+KLAd8GZRfd2uKmXjVoG9UZLcGoYnTC66ALmSc/VJgR5lwjSGpzkMIPN3j6Bx5qxtJtc
	 zf+7YKJZ34OA6W4Jh1VdBJJDUzuiFCpznl7zHkv3RgM6ZYzStgYMpNCMau/x1oeK6sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870719;
	h=DMARC-Filter:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Jge8B1fLSDDlkKu2yoVqzwXHQAsPnZlsmhF2xAqr/Lg=;
	b=fbJDUQBHHzyjmzoc64vxjN10dvnarAqDoIKQLB9dhhAY2WdISg3W7utBkgjp7ZELx32q
	 33mGaRfwBGCZAYHTvZqPSBFJmfjz9KsUfslN4a53BcgVSm5W+9NzJwdFdKlDSxUxyBLbk
	 aw3ACYikzQTbLFswwQy1/LOQa/2Kx4pvFURaQzHDbrw4CxhXGUwTtihriQGueHUB6P5Sk
	 99gHt82j5qqP+z7JPo0ITtp2J03c4TJDbc/lS+Emi4CUe8T9FqnruXh4dKPVN3fl9Eq8i
	 6s7SFfN1UDQn69BUhM81BMgry0UmhVNY9550MVaNIzLt7J7goLn8XI5nRfuSg9Jsf+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YKWJ648m;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7968606A325
	for <exfat@lists.linux.dev>; Thu, 10 Dec 2026 02:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7968606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=YKWJ648m
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=Message-ID:Date:MIME-Version:Subject:To:From:
	Content-Type; bh=Jge8B1fLSDDlkKu2yoVqzwXHQAsPnZlsmhF2xAqr/Lg=;
	b=YKWJ648mdgeF95ogY5yGyew0vzMzD/1rsLrLlHyKvP/KlAE14XLQ6llMI1DtAP
	Vp9Irrw83V/LvugxHYuHxAlkjOpWHnKPeA+RIIzXsp7aZXdTcfz9G0Xf9U8ggA0+
	O+zBhfbwRBnLYNVL2mA6xGgUD6sQ7t3E0Ji5pLI1rJmTY=
Message-ID: <f575ee27-2075-42fe-ac58-820447625240@163.com>
Date: Thu, 10 Dec 2026 10:45:03 +0800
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
Subject: Re: [PATCH v2] exfat: do not free clusters from vendor extensions
To: Shawn Shao <shawnq1@163.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Sungjong Seo
 <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>,
 exfat@lists.linux.dev, linux-kernel@vger.kernel.org
References: <20261128082827.3075096-1-shawnq1@163.com>
 <CAKYAXd-n8fk7=5uYNHc12WHC6FN=h_Le=s5LCSpi_f-4M=9zkA@mail.gmail.com>
 <179613469562.187341.7233634806172445094.1796134695.9-1-shawnq1@163.com>
From: Chi Zhiling <chizhiling@163.com>
In-Reply-To: <179613469562.187341.7233634806172445094.1796134695.9-1-shawnq1@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CM-TRANSID:_____wD3xy4vEhpr1C3INg--.50071S2
X-Coremail-Antispam: 1Uf129KBjvJXoW3Gr1DCr4fCFWfXr43KFWfKrg_yoW7CFW7pF
	ZYkw4rXrykJ3WUJws2kF4UZa45uw4kKryUGw1DWw13ua9IqF1IkryxK345ZFykuw4kWr4r
	tF4Yga48Wan8uaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07U20PhUUUUU=
X-CM-SenderInfo: hfkl6xxlol0wi6rwjhhfrp/xtbC+BDxj2saEjBXZQAA33

Hi Shawn,

To reply to both patches you submitted at once: the format of your 
commit messages is incorrect. I suggest you refer to other patches and 
resubmit. The commit message should include the symptom of the problem, 
the cause of the problem, and the fix/solution.

The v2 patch should be sent separately, not as a reply email.

Thanks,


On 12/1/26 10:18 PM, Shawn Shao wrote:
> Hello Namjae,
> 
> Sorry, I missed your earlier request to use my real name. This version
> corrects the From and Signed-off-by names. The code and the reported
> behavior are unchanged.
> 
> 
> exfat_remove_entries() treats every benign secondary entry as a possible
> cluster allocation descriptor.  TYPE_VENDOR_EXT is also classified as a
> benign secondary, but a Vendor Extension entry does not describe an
> allocation.  The exFAT specification requires AllocationPossible to be
> zero for this entry type (section 7.8.2.1):
> 
> https://learn.microsoft.com/en-us/windows/win32/fileio/exfat-specification
> 
> A crafted image with a Vendor Extension entry whose AllocationPossible
> bit is set makes exfat_free_benign_secondary_clusters() interpret bytes
> in the extension as a start cluster and size.  Removing the entry frees
> those clusters in the allocation bitmap.  A later file allocation can
> then reuse and overwrite clusters belonging to another file.
> 
> The reproducer mounts a small crafted image writable, removes the planted
> entry, creates a replacement file, and remounts the image.  On the
> vulnerable kernel, the replacement data overwrites the original contents
> of /mnt/userdata.  The patch excludes only TYPE_VENDOR_EXT; other benign
> secondary entries retain the existing cleanup behavior.
> 
> Validation for TYPE_VENDOR_ALLOC is separate: the malformed entry here is
> TYPE_VENDOR_EXT, whose payload does not describe a cluster allocation.
> 
> This requires a privileged writable mount of a crafted exFAT image and
> causes data corruption within that volume.  It does not demonstrate
> memory corruption or access outside the mounted filesystem.
> 
> Tested source revision:
> HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
> git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
> source version: Linux 7.4.0-rc4
> compiler:       gcc (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0,
>                  GNU ld 2.38
> 
> console output:
> https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd84/raw/74a0a85aae35462dfd5cdb8dc1ae87ad9226a32a/console-output.txt
> kernel config:
> https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd84/raw/d63b446bf570fc993d04b3ffeae979b3db4a6eec/kernel-config.txt
> reproducer:
> https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd84/raw/0f93b4c22ac04f5674776f799e449eef097810b8/poc.c
> patched-kernel config:
> https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd84/raw/d204ab19c4a8824c83293b94741f80cc0fa52b0a/patched-kernel-config.txt
> 
> Build the kernel at the tested revision with the attached configuration.
> The reproducer builds its image and attaches it through /dev/loop0.  Build
> it as a static init program and boot it from a minimal initramfs:
> 
>      gcc -O2 -Wall -Wextra -static -o poc poc.c
>      mkdir -p rootfs
>      cp poc rootfs/init
>      chmod 0755 rootfs/init
>      (cd rootfs && find . -print0 | cpio --null -o -H newc) |
>          gzip -9 > initramfs.cpio.gz
>      timeout 45 qemu-system-x86_64 -m 2G -smp 1 \
>          -kernel <linux-tree>/arch/x86/boot/bzImage \
>          -initrd initramfs.cpio.gz \
>          -append 'console=ttyS0 rdinit=/init panic=-1 oops=panic quiet loglevel=4 acpi=off' \
>          -nographic -monitor none -no-reboot
> 
> To run the negative control, compile with -DMODE_CONTROL=1 and use that
> binary as /init.  On the vulnerable kernel, the trigger reports
> RESULT TRIGGER PASS and /mnt/userdata contains OVERWRITE_PATTERN.  With
> this patch, the trigger reports RESULT TRIGGER FAIL because the original
> data remains intact; the negative control reports RESULT CONTROL PASS.
> 
> Do not interpret the fixed trigger's FAIL as a patch failure: the
> reproducer defines PASS as observing the corruption.  The fixed-kernel
> console log confirms that ORIGINAL_USER_DATA_0123456789AB is preserved.
> 
> Do not pass Vendor Extension entries to the cluster-freeing helper:
> 
> Fixes: 8258ef28001a ("exfat: handle unreconized benign secondary entries")
> Changes in v2:
> - Use my full name in From and Signed-off-by.
> 
> Thanks,
> Shawn Shao
> 
> Signed-off-by: Shawn Shao <shawnq1@163.com>
> ---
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

