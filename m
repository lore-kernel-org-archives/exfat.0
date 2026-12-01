Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796134716;
	b=xbHKclN/Tox17h4ThzumXe7tMksBWHvw76WfAUKvxefFUYGLmVQNE0sPNM8ssm9vALEd
	 QO/YPq1kXG9FVpGAr4EiOq9iBqETyDEwig42hCIdTiYN8Ce6o2BbqwcGFqwhkPH4GK0Sw
	 JfpmkNAY5T8O3LZXnai0nPyT2RxIlMWQdt8kmSvXUDb3TNUIkrgWG9J7vZ7ePVSO4h82T
	 Oqj5g7FCkHQDieJ65Oc6Kd8DHuVIkQ0zehyusD6RnzgiJ75PrP5llkLDJPgFJonnKKVwx
	 K6WD+jYu+SLUpCEsxK3bb4gcGCoieDQ98LnLZ3JSopuePaOCiQBG5qAELv3RbMdBsog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796134716;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=7fAGQF8oGb5JvrADs58ovvMNZpUkSQAu5OQN6H0aDy8=;
	b=m9Tf3lu6H5NKiMLBAX59y+x2uA6HI6fA2QKol7sYpAytieCZKvbI6xLtn+pK/GMiBylL
	 vuNUnuZvpY1HuptbIi80YL3/XRkIrraMQKw9HzA1HrWPJzuy9AwLcdqre97E9PXUXaJvH
	 dAW1dWjSJukybxjWEL0MI7MFYZ74YTqT/aFc0ealeM5lWn/myr8fAeq6OcVl/qzt4dmSp
	 uhXl2Z6VBkElou7ECzqv2v5JrLEMi02hnTsTjrAzl51x2FQJPF5Wdm6BBKOCGuuesunTI
	 ygXKJLuK0E3pslzhq94bE+fc8YF5fbhdzrNCQlDVn/NNeKQktR6Atu5yGzFDCYh75rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TuvsbfjK;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14332606A32D
	for <exfat@lists.linux.dev>; Tue,  1 Dec 2026 14:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14332606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=TuvsbfjK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID; bh=7fAGQF8oGb5JvrA
	Ds58ovvMNZpUkSQAu5OQN6H0aDy8=; b=TuvsbfjK4+fveA8hY4LNsOaA+pGkFCk
	rkEPqJd++M7zCNLKjRJWAenjWEWofwwNFKr20Iu5nZxzGTuLYd7BNNlh0NVG7Agg
	/wkOI5HBgNRecZqzYqllqe5tDlFIGZA7RX4FX95QfGuu5NKf85Z3fMSjyVaxYSkj
	v06Shis2EiEA=
From: Shawn Shao <shawnq1@163.com>
To: Namjae Jeon <linkinjeon@kernel.org>
Cc: Sungjong Seo <sj1557.seo@samsung.com>,
	Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] exfat: do not free clusters from vendor extensions
In-Reply-To:
 <CAKYAXd-n8fk7=5uYNHc12WHC6FN=h_Le=s5LCSpi_f-4M=9zkA@mail.gmail.com>
References: <20261128082827.3075096-1-shawnq1@163.com>
	<CAKYAXd-n8fk7=5uYNHc12WHC6FN=h_Le=s5LCSpi_f-4M=9zkA@mail.gmail.com>
Date: Tue, 01 Dec 2026 14:18:15 -0000
Message-ID:
 <179613469562.187341.7233634806172445094.1796134695.9-1-shawnq1@163.com>
X-CM-TRANSID:PigvCgB3nS4n1w5rXnmRJQ--.9687S10
X-Coremail-Antispam: 1Uf129KBjvJXoW3ArWruw4kXFy8KrWkJrWDurg_yoW7GF4kpF
	Z0k3yrWr10qF1UJws7KF48Za45uws5Kr1UG3WDWw17ua9xtr1Iyr1Ik34YvFWku395Wr4F
	qFWY9a48W3Z8u3DanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07j3DGnUUUUU=
X-CM-SenderInfo: pvkd40jtr6il2tof0z/xtbCzw1fbWsO1y0lgAAA3K
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list

Hello Namjae,

Sorry, I missed your earlier request to use my real name. This version
corrects the From and Signed-off-by names. The code and the reported
behavior are unchanged.


exfat_remove_entries() treats every benign secondary entry as a possible
cluster allocation descriptor.  TYPE_VENDOR_EXT is also classified as a
benign secondary, but a Vendor Extension entry does not describe an
allocation.  The exFAT specification requires AllocationPossible to be
zero for this entry type (section 7.8.2.1):

https://learn.microsoft.com/en-us/windows/win32/fileio/exfat-specification

A crafted image with a Vendor Extension entry whose AllocationPossible
bit is set makes exfat_free_benign_secondary_clusters() interpret bytes
in the extension as a start cluster and size.  Removing the entry frees
those clusters in the allocation bitmap.  A later file allocation can
then reuse and overwrite clusters belonging to another file.

The reproducer mounts a small crafted image writable, removes the planted
entry, creates a replacement file, and remounts the image.  On the
vulnerable kernel, the replacement data overwrites the original contents
of /mnt/userdata.  The patch excludes only TYPE_VENDOR_EXT; other benign
secondary entries retain the existing cleanup behavior.

Validation for TYPE_VENDOR_ALLOC is separate: the malformed entry here is
TYPE_VENDOR_EXT, whose payload does not describe a cluster allocation.

This requires a privileged writable mount of a crafted exFAT image and
causes data corruption within that volume.  It does not demonstrate
memory corruption or access outside the mounted filesystem.

Tested source revision:
HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc (Ubuntu 11.4.0-1ubuntu1~22.04.3) 11.4.0,
                GNU ld 2.38

console output:
https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd84/raw/74a0a85aae35462dfd5cdb8dc1ae87ad9226a32a/console-output.txt
kernel config:
https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd84/raw/d63b446bf570fc993d04b3ffeae979b3db4a6eec/kernel-config.txt
reproducer:
https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd84/raw/0f93b4c22ac04f5674776f799e449eef097810b8/poc.c
patched-kernel config:
https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd84/raw/d204ab19c4a8824c83293b94741f80cc0fa52b0a/patched-kernel-config.txt

Build the kernel at the tested revision with the attached configuration.
The reproducer builds its image and attaches it through /dev/loop0.  Build
it as a static init program and boot it from a minimal initramfs:

    gcc -O2 -Wall -Wextra -static -o poc poc.c
    mkdir -p rootfs
    cp poc rootfs/init
    chmod 0755 rootfs/init
    (cd rootfs && find . -print0 | cpio --null -o -H newc) |
        gzip -9 > initramfs.cpio.gz
    timeout 45 qemu-system-x86_64 -m 2G -smp 1 \
        -kernel <linux-tree>/arch/x86/boot/bzImage \
        -initrd initramfs.cpio.gz \
        -append 'console=ttyS0 rdinit=/init panic=-1 oops=panic quiet loglevel=4 acpi=off' \
        -nographic -monitor none -no-reboot

To run the negative control, compile with -DMODE_CONTROL=1 and use that
binary as /init.  On the vulnerable kernel, the trigger reports
RESULT TRIGGER PASS and /mnt/userdata contains OVERWRITE_PATTERN.  With
this patch, the trigger reports RESULT TRIGGER FAIL because the original
data remains intact; the negative control reports RESULT CONTROL PASS.

Do not interpret the fixed trigger's FAIL as a patch failure: the
reproducer defines PASS as observing the corruption.  The fixed-kernel
console log confirms that ORIGINAL_USER_DATA_0123456789AB is preserved.

Do not pass Vendor Extension entries to the cluster-freeing helper:

Fixes: 8258ef28001a ("exfat: handle unreconized benign secondary entries")
Changes in v2:
- Use my full name in From and Signed-off-by.

Thanks,
Shawn Shao

Signed-off-by: Shawn Shao <shawnq1@163.com>
---
 fs/exfat/dir.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/fs/exfat/dir.c b/fs/exfat/dir.c
index 46514b13bebda..3633d33efd5ef 100644
--- a/fs/exfat/dir.c
+++ b/fs/exfat/dir.c
@@ -542,12 +542,16 @@ void exfat_remove_entries(struct inode *inode, struct exfat_entry_set_cache *es,
 		int order, bool free_benign)
 {
 	int i;
+	unsigned int type;
 	struct exfat_dentry *ep;
 
 	for (i = order; i < es->num_entries; i++) {
 		ep = exfat_get_dentry_cached(es, i);
+		type = exfat_get_entry_type(ep);
 
-		if (free_benign && (exfat_get_entry_type(ep) & TYPE_BENIGN_SEC))
+		/* Vendor extensions have no allocation fields. */
+		if (free_benign && type != TYPE_VENDOR_EXT &&
+		    (type & TYPE_BENIGN_SEC))
 			exfat_free_benign_secondary_clusters(inode, ep);
 
 		exfat_set_entry_type(ep, TYPE_DELETED);
-- 
2.34.1

