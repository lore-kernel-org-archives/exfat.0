Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.207
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937611;
	b=lNJZwAYKxPHaTNP/s1sUMKCH52HrxhM4B+REP07Q/agTSzy7heGVrClOJIuQGZqUCip2
	 /OxNUrzIlYLbPMqUwulqCkm5EJ4ityLBN3Hmy4CeQTyWm/4M0cnMovxX4M3XXLbWwm+3l
	 wuWZKrNfs4v26PZBBjRbmy/p6injuTLXcleSUXDBRwY+JinQWW6QOKOPwdS0tX733gs+M
	 IZc5KzpVoDX6v+HE67/lDDqrNNHVqOSppmh94C9OdPLjZ81sNBeNvXf05S6BurIV2Bf+F
	 //a0TLVnkLIa1I7T3ThuxK2w/iQdjNWy1wKslG5hWko6j8sLS8g0t5/X6vgPW+jIL0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937611;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:MIME-Version:X-Received:Date:
	 X-Google-Appengine-App-Id:X-Google-Appengine-App-Id-Alias:Message-ID:
	 Subject:From:To:Content-Type:Content-Transfer-Encoding;
	bh=8wscOAXAcguxlF5bu1uIAklO/RL7Pn4Dj0JS33IkllE=;
	b=QpAYwyZKI6wAGyhJ43gtBGG//9DnBxluOVah7XHi2WyK1FKPoY7nT5Mv1Mo9RpJitWzS
	 mUC/LeoUpKvcAA+Fo45VkIQ277zqYcDnRWNPIolKQ3zzTPW+JVLAvoYZ+M8PWhg+j2BD0
	 WpCGwCPmKkIgMyzMLyOr92zZcjzkcRhig8vxizyfuNwIQhq5Z+iEL2vyEr1JgJZpXVgxd
	 aMKy2rh2mkalFpIayKxuzcwpyfHYSqcAHv9TWH2EKYCUMFvtG1TikI7IEPl3RWR3pW5Wc
	 ZUq/lbRJnYYnLaWPmmJ4asG8+MqfHdEb5WXISH1J4E7ZhsJOy9sJArsb86I+JCU+56A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=syzkaller.appspotmail.com;
	spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com;
	arc=none smtp.remote-ip=209.85.167.207
Received: from mail-oi1-f207.google.com (mail-oi1-f207.google.com [209.85.167.207])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ECF1606A333
	for <exfat@lists.linux.dev>; Tue, 22 Dec 2026 11:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9ECF1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=syzkaller.appspotmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=M3KW2WVRGUFZ5GODRSRYTGD7.apphosting.bounces.google.com
Received: by mail-oi1-f207.google.com with SMTP id 5614622812f47-5824dae3648so994865b6e.0
        for <exfat@lists.linux.dev>; Tue, 22 Dec 2026 03:06:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937609; x=1798542409;
        h=content-transfer-encoding:content-type:to:from:subject:message-id
         :date:mime-version:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8wscOAXAcguxlF5bu1uIAklO/RL7Pn4Dj0JS33IkllE=;
        b=hmlx9I5uJmn12fGag1mRq3mpOnSg/fGEfSA2cI2DkyQQt+QpYP3Qrfk+91sRUX6lkL
         NK3ulKLwb45Dii12X0gbBCIOU3QHxjHfkkNaOFluHOytNeyBIgnaPG8oPggaOV5b0SXF
         p7yNQatqQ//L9ixEcaDMaOLxOu4DhwVKZnzAznpBkfB9UCL2xlxhSUUthVhqYPO9aCre
         shNYga0/LBJtX3KkI7/8tovroAsU61pcDQL8GNeMFsRZ4NBTuubkRE45/2N5gAw0VlYj
         F9jN9E4spCAQtxjspYZC429lLIy+U3MxXXvs4IZLwvXOxyxmx7mONTQNaxs5t8ZI4jGZ
         mFvg==
X-Forwarded-Encrypted: i=1; AL+hErEM9AsxLCkTX/ZN/BqAZut4gjEn1nD8VTM0EU+LLZ2e+HAr6zabnRJK0ZZ3/hs11WXiL1WCfQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG2+RUIcIKGQQObqq3NruX1K6juGwWN0BZK28b45qdKyhoSH5ox
	uZnCK6DskfxX3fR0HigzKtDdTwIO26o8bDxwY4GkzWn5XK4bF/9/E4mkPRkpI0Iis55U3r+xLaF
	UJwCiVu95xTW5Gq0r5w2Nftxy9gOiho/wKD1RAOqNX5ZKUs1dFY6JCKZ+xig=
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Received: by 2002:a05:6808:5086:b0:568:195a:3bb0 with SMTP id
 5614622812f47-5892d1906afmr1798088b6e.23.1797937609709; Tue, 22 Dec 2026
 03:06:49 -0800 (PST)
Date: Tue, 22 Dec 2026 03:06:49 -0800
X-Google-Appengine-App-Id: s~syzkaller
X-Google-Appengine-App-Id-Alias: syzkaller
Message-ID: <6b2a59c9.2b5b5d80.356c7.0a17.GAE@google.com>
Subject: [syzbot] [exfat?] KCSAN: data-race in copy_folio_from_iter_atomic / fat_time_unix2fat
From: syzbot <syzbot+76cd21d4c2f8abc1ab77@syzkaller.appspotmail.com>
To: akpm@linux-foundation.org, baolin.wang@linux.alibaba.com, david@kernel.org, 
	exfat@lists.linux.dev, hughd@google.com, linkinjeon@kernel.org, 
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, sj1557.seo@samsung.com, 
	syzkaller-bugs@googlegroups.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello,

syzbot found the following issue on:

HEAD commit:    015013480955 Merge tag 'riscv-for-linus-7.4-rc8' of git://.=
.
git tree:       upstream
console output: https://syzkaller.appspot.com/x/log.txt?x=3D137308ed580000
kernel config:  https://syzkaller.appspot.com/x/.config?x=3D56904b035e217f5=
a
dashboard link: https://syzkaller.appspot.com/bug?extid=3D76cd21d4c2f8abc1a=
b77
compiler:       Debian clang version 22.1.8 (1~deb13u5), Debian LLD 22.1.8

Unfortunately, I don't have any reproducer for this issue yet.

Downloadable assets:
disk image: https://storage.googleapis.com/syzbot-assets/9fc7ea5478db/disk-=
01501348.raw.xz
vmlinux: https://storage.googleapis.com/syzbot-assets/6176813a0b9b/vmlinux-=
01501348.xz
kernel image: https://storage.googleapis.com/syzbot-assets/4c1ae3d93c81/bzI=
mage-01501348.xz

AI-generated root cause summary:
`__fat_write_inode()` in `fs/fat/inode.c` reads the directory block via
`sb_bread()` and modifies the `struct msdos_dir_entry` fields (including
timestamps via `fat_time_unix2fat()`) in `bh->b_data` without acquiring
`lock_buffer(bh)` or waiting for in-flight writeback. When the underlying b=
lock
device's writeback path (`blkdev_writepages()` -> `__block_write_full_folio=
()`)
has already locked `bh` (`BH_Lock`) and submitted it for asynchronous
writeback=E2=80=94which is read in software by the `loop` driver via
`copy_folio_from_iter_atomic()`=E2=80=94CPU 0 reads `bh->b_data` concurrent=
ly with CPU
1's updates in `__fat_write_inode()`.

full analysis:  https://syzkaller.appspot.com/x/ai_root_cause?x=3D76cd21d4c=
2f8abc1ab77

IMPORTANT: if you fix the issue, please add the following tag to the commit=
:
Reported-by: syzbot+76cd21d4c2f8abc1ab77@syzkaller.appspotmail.com

loop8: detected capacity change from 0 to 512
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
BUG: KCSAN: data-race in copy_folio_from_iter_atomic / fat_time_unix2fat

read to 0xffff888123c4e600 of 512 bytes by task 4653 on cpu 0:
 memcpy_from_iter lib/iov_iter.c:85 [inline]
 iterate_bvec include/linux/iov_iter.h:123 [inline]
 iterate_and_advance2 include/linux/iov_iter.h:306 [inline]
 iterate_and_advance include/linux/iov_iter.h:332 [inline]
 __copy_from_iter lib/iov_iter.c:261 [inline]
 copy_folio_from_iter_atomic+0x73a/0x1050 lib/iov_iter.c:491
 generic_perform_write+0x36a/0x580 mm/filemap.c:4435
 shmem_file_write_iter+0xc5/0xf0 mm/shmem.c:3726
 lo_rw_aio+0x6e9/0x7a0 drivers/block/loop.c:-1
 do_req_filebacked drivers/block/loop.c:-1 [inline]
 loop_handle_cmd drivers/block/loop.c:1847 [inline]
 loop_process_work+0x569/0xb00 drivers/block/loop.c:1882
 loop_workfn+0x31/0x40 drivers/block/loop.c:1906
 process_one_work kernel/workqueue.c:3512 [inline]
 process_scheduled_works+0x583/0xa90 kernel/workqueue.c:3595
 worker_thread+0x56c/0x770 kernel/workqueue.c:3676
 kthread+0x248/0x2a0 kernel/kthread.c:436
 ret_from_fork+0x146/0x330 arch/x86/kernel/process.c:158
 ret_from_fork_asm+0x1a/0x30 arch/x86/entry/entry_64.S:245

write to 0xffff888123c4e6b6 of 2 bytes by task 11761 on cpu 1:
 fat_time_unix2fat+0x1c5/0x2a0 fs/fat/misc.c:276
 __fat_write_inode fs/fat/inode.c:937 [inline]
 fat_write_inode+0x40e/0x580 fs/fat/inode.c:965
 write_inode fs/fs-writeback.c:1634 [inline]
 __writeback_single_inode+0x33a/0x7f0 fs/fs-writeback.c:1877
 writeback_single_inode+0x182/0x430 fs/fs-writeback.c:1952
 sync_inode_metadata+0x6e/0xa0 fs/fs-writeback.c:3127
 writeback_inode fs/fat/inode.c:1928 [inline]
 fat_flush_inodes+0x77/0x150 fs/fat/inode.c:1948
 fat_truncate_blocks+0x53f/0x5b0 fs/fat/file.c:429
 fat_write_failed fs/fat/inode.c:221 [inline]
 fat_write_end+0xc7/0x170 fs/fat/inode.c:250
 generic_perform_write+0x3bc/0x580 mm/filemap.c:4438
 __generic_file_write_iter+0x9e/0x120 mm/filemap.c:4534
 generic_file_write_iter+0x77/0x1f0 mm/filemap.c:4560
 new_sync_write fs/read_write.c:575 [inline]
 vfs_write+0x57a/0x9b0 fs/read_write.c:667
 ksys_write+0xdc/0x1a0 fs/read_write.c:719
 __do_sys_write fs/read_write.c:730 [inline]
 __se_sys_write fs/read_write.c:727 [inline]
 __x64_sys_write+0x40/0x50 fs/read_write.c:727
 x64_sys_call+0x154e/0x2550 arch/x86/include/generated/asm/syscalls_64.h:2
 do_syscall_x64 arch/x86/entry/syscall_64.c:61 [inline]
 do_syscall_64+0x11e/0x3a0 arch/x86/entry/syscall_64.c:89
 entry_SYSCALL_64_after_hwframe+0x77/0x7f

Reported by Kernel Concurrency Sanitizer on:
CPU: 1 UID: 0 PID: 11761 Comm: syz.8.2191 Not tainted syzkaller #0 PREEMPT(=
lazy)=20
Hardware name: Google Google Compute Engine/Google Compute Engine, BIOS Goo=
gle 12/15/2026
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D


---
This report is generated by a bot. It may contain errors.
See https://goo.gl/tpsmEJ for more information about syzbot.
syzbot engineers can be reached at syzkaller@googlegroups.com.

syzbot will keep track of this issue. See:
https://goo.gl/tpsmEJ#status for how to communicate with syzbot.

If the report is already addressed, let syzbot know by replying with:
#syz fix: exact-commit-title

If you want to overwrite report's subsystems, reply with:
#syz set subsystems: new-subsystem
(See the list of subsystem names on the web dashboard)

If the report is a duplicate of another one, reply with:
#syz dup: exact-subject-of-another-report

If you want to undo deduplication, reply with:
#syz undup
