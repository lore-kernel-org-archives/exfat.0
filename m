Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795918037;
	b=Tn/bMx0mvOdEehpKLUs4uddoiMA02J9LvOJG9ODRymxTzqhcdlySQk0JcB77L6AXlFZ0
	 4meiPPkpZSK9xoeFVoG8Kl4TFTSvzUyRxjvXDrrgCpysH6MP25WV9OCogPrFgE2w9F5Ks
	 UQv5Aq4udR6amXIhk5pMph0Tu5fFQEJWAPTk/6lUSxuvfNZxdlJnpg8ozsqy8XshdZn6D
	 RuF1Q3oDgHbc5eZFU2EXxQM98z4kpEKKaRk/wcLav+xmvR0hRUPVZ6guysD7O3yRVbneO
	 VXksubkPzmv1hOr8G7vWfHIHBtZfBKOE7750ym4XbK8hbwdxXHCSlkMWQi/5XowMW5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795918037;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=n7+ptfzoGaMa4c+BrWdxZa3p+3mw4evkBZiicwELTZM=;
	b=VZUcl0CTVZQtMR/6eCrTdn8Tbov8x9MNNZLJBAS+90S9mpBDAhBSxa/CG7lHFB7/n39/
	 gDsKFKBgKCvkyR3H0piKBOa+ZdblPfzjioksg05UP2zg6waRuZAb5PFiaiYnSr79+hTjy
	 O8+NYLRuqLqUGKL8LL87t4siJQj2uGoBg3EiP26B2TtD8BlPSbSoBXcLAmKGI5FLFHR/b
	 HZe+izRGr3BKrqLsKS5mA1yI146XZ33PfaRAm14fQbzTnTB0LLqBANLvCmJBpev7SeAj5
	 GLWMXytHlvLpzj9b9z1VWbxrhxa+4W2iVSOKKKtGHUu6aPKi29Rtl1VVVDT5TIXpQ2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmAA4cTC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B357B606A31C
	for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 02:07:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cmAA4cTC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53D5F1F0089A
	for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 02:07:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795918037;
	bh=n7+ptfzoGaMa4c+BrWdxZa3p+3mw4evkBZiicwELTZM=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=cmAA4cTC630ubF1aPLGpQJwdSRUwBjY1/qbys11Rz4zUMG4IlWimiFerTYgjITlHp
	 vI8BYKeCDomrNxMp3o+jE2HwF6hyQH0RfSEluOTxN+3u/mhErz99/FTI4kPqy/i1Hs
	 MlPbyQFmD1kRKjgID5Xn0OJvQNpUUurfuHODWVzDn7gqWbO20zPL6ZcaGa4tQZv0EQ
	 LjjmlPGTcU4AsUz5lvAld9GXosmU7qZehqZw/ULP9onbwJLCiAyaTSIqoWj7KGFIBU
	 MjWj0bJnuJ/ddNpTwgKx1+akbY37gVpanja3RSKscJLR9AeKGaoQCFmnS6qGnAZ9TR
	 SYpwAiEXhPQyw==
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c50e26763a4so578734766b.1
        for <exfat@lists.linux.dev>; Sat, 28 Nov 2026 18:07:17 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGkBwfcGtpq1s7w0TcD60JgacB/J4r/yJDoXXEjIXoYkQOZkkALYZl+cfd7BhXiBxwzEIoPtA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+5ZlDJkoiB+jLr/W9Yy9lTgliJD1qfce18dSSlPwOJCLCx7XnR
	rawiuY7Wo+Bt6TU1J3A1EB+2e68I60aUG6+J9IR5Ue97tIjdZWVGlD9Hi227KvUJ0xUk464srRy
	fxKoica7URmP4+Ovhj9cV+thCi/OGbuc=
X-Received: by 2002:a17:906:c10f:b0:c51:b21d:72f4 with SMTP id
 a640c23a62f3a-c51b21d76b4mr1092195766b.36.1795918035982; Sat, 28 Nov 2026
 18:07:15 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261128082827.3075096-1-shawnq1@163.com>
In-Reply-To: <20261128082827.3075096-1-shawnq1@163.com>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sun, 29 Nov 2026 11:07:03 +0900
X-Gmail-Original-Message-ID: <CAKYAXd-n8fk7=5uYNHc12WHC6FN=h_Le=s5LCSpi_f-4M=9zkA@mail.gmail.com>
X-Gm-Features: Aa3M54qLUjqBWoSLREd3A1FW0VvRhKFVGN5-MV_mU9HeZdhl3z3Z2IssIBIOCTw
Message-ID: <CAKYAXd-n8fk7=5uYNHc12WHC6FN=h_Le=s5LCSpi_f-4M=9zkA@mail.gmail.com>
Subject: Re: [PATCH] exfat: do not free clusters from vendor extensions
To: shaos <shawnq1@163.com>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, Yuezhang Mo <yuezhang.mo@sony.com>, exfat@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 5:28=E2=80=AFPM shaos <shawnq1@163.com> wrote:
>
> Hello,
>
> exfat_remove_entries() treats every benign secondary entry as a possible
> cluster allocation descriptor.  TYPE_VENDOR_EXT is also classified as a
> benign secondary, but a Vendor Extension entry does not describe an
> allocation.  The exFAT specification requires AllocationPossible to be
> zero for this entry type (section 7.8.2.1):
>
> https://learn.microsoft.com/en-us/windows/win32/fileio/exfat-specificatio=
n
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
>                 GNU ld 2.38
>
> console output:
> https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd=
84/raw/74a0a85aae35462dfd5cdb8dc1ae87ad9226a32a/console-output.txt
> kernel config:
> https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd=
84/raw/d63b446bf570fc993d04b3ffeae979b3db4a6eec/kernel-config.txt
> reproducer:
> https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd=
84/raw/0f93b4c22ac04f5674776f799e449eef097810b8/poc.c
> patched-kernel config:
> https://gist.githubusercontent.com/shaos26/d37a3a0fa824e655160c05e7ada5fd=
84/raw/d204ab19c4a8824c83293b94741f80cc0fa52b0a/patched-kernel-config.txt
>
> Build the kernel at the tested revision with the attached configuration.
> The reproducer builds its image and attaches it through /dev/loop0.  Buil=
d
> it as a static init program and boot it from a minimal initramfs:
>
>     gcc -O2 -Wall -Wextra -static -o poc poc.c
>     mkdir -p rootfs
>     cp poc rootfs/init
>     chmod 0755 rootfs/init
>     (cd rootfs && find . -print0 | cpio --null -o -H newc) |
>         gzip -9 > initramfs.cpio.gz
>     timeout 45 qemu-system-x86_64 -m 2G -smp 1 \
>         -kernel <linux-tree>/arch/x86/boot/bzImage \
>         -initrd initramfs.cpio.gz \
>         -append 'console=3DttyS0 rdinit=3D/init panic=3D-1 oops=3Dpanic q=
uiet loglevel=3D4 acpi=3Doff' \
>         -nographic -monitor none -no-reboot
>
> To run the negative control, compile with -DMODE_CONTROL=3D1 and use that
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
> Fixes: 8258ef28001a ("exfat: handle unreconized benign secondary entries"=
)
> Signed-off-by: shaos <shawnq1@163.com>
I requested in other patches that you use the real name, but you are
ignoring it.
