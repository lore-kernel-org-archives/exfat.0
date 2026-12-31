Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798693216;
	b=TfAbAVCEuoPM3Y2Mov2eys8oIMoItWwPx5JtgXg4Qx+hLztt97rfElyZ8yd+isoue3OK
	 cyFWaK4vcMYl+QE+neT+JPwEdGIQumB19PUVUmoKzL80JxU5fGhbkdvZd7Fuuk3wzGcT1
	 7ikVkxmZWXL61G4zIpWNSzPeC8SOj7wROsO3IgRrxFTYLhkixa5MACWmk03uADyJiUD5E
	 Q5OX0k6TvEzUUjEv//t+NvEfDLUEbNr0Y0gD5Pqiw0xajiUhh/Ftl2/uppz0RqE/4iFTI
	 R8ACTrTBY5qw2eMdbE09InMV9bUXhU7Z6k62Zp+l/fIqQj+lENErcsL6OuY2p1Eq8KA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798693216;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=qx+wVRMl67PlbPe/3TUB7KuHilNqAP2oucmsHqo1aT0=;
	b=4qGj/c+aX1GhKj9IhhM2MPQtdJ9HCCzlHOumC8SNt/OU0BpEkwjc3yM5IzzYGNzebXax
	 TPz0zvsYAq35823mA/Chh7kLVN7BsHCB9BsfgvK03O5lk+xxEil1CZ4JdoGkSjJF4sHW2
	 GCWJGo9SgCbhuA3RHap4AS9Cb8iRLHoV8XJQjI25AAvIGSyu+8HHeFC0/0TbrrKFsxa1O
	 XbETvHZxQOFmqwZcPIYWajILPPhtd2dlItyFyQFAEItfdQ4zTPcdK26epSJph5FurGcOk
	 Yh+UDMcOS782K6zbesOEX/Mwlhb68S81rezd/T5iEK2RuV8MvGwDxx2fhjn2tuVaufw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6WFr35j;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11D4606A683
	for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 05:00:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h6WFr35j
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81EB81F000DE
	for <exfat@lists.linux.dev>; Thu, 31 Dec 2026 05:00:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798693215;
	bh=qx+wVRMl67PlbPe/3TUB7KuHilNqAP2oucmsHqo1aT0=;
	h=From:Date:Subject:To:Cc;
	b=h6WFr35jk4tOr7CCzLt24HZRFpnuL4xct4A6frZ2n0eZS/7/jaW8XIDI/nxtRzI0w
	 e2Kt0wiiqUkVSGjNMksFjmyRupqlng6ipUrr2EjR8A7WM3vt987GMvHnhWKGSCofmV
	 j8i1NQYjcSLeLS15oXhyrBPK/sRfg/WHI7+ITZ2cfPwg6QXvI0ail0Pu5e3iVW1Xsb
	 sN4WS9XsDVHFkduK5zw6x7gxlNHX6xhjYOfSwbZavoBbAeLeo0PHwIpzlxSl78sZFD
	 a+a2PxeDbWiYq2mqaqhC9H/3oVkqLWGfFyr0ZKlsD6QdwI+AcNwl/oOFVHl13Umyrl
	 MQbWhIOsvMwLw==
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c599178442fso1135056166b.2
        for <exfat@lists.linux.dev>; Wed, 30 Dec 2026 21:00:15 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGRdHvLwNXjkFecO4W5/aPfFYNAoPJNsAP72rKajwJ2vLkqRA2lr8Sz5T7BFuUJwXOqkSXLCA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFkcZ0o1Wzi3UvbvJRvit719DkuoAp8XTgYO66q/mRdKhTGKgie
	acIdRk9nUtBs7SKntkjUiOhPeS+bxl15ieonrA4WxYkpFvrfRf/+xGTl/FUYyXYzfM3ttmJx/bW
	IMMAz3ZGJNN3DnGE2oAyHNedtXW7jefQ=
X-Received: by 2002:a17:907:9624:b0:c55:731f:c5ff with SMTP id
 a640c23a62f3a-c59ea5ff396mr1602814366b.1.1798693214242; Wed, 30 Dec 2026
 21:00:14 -0800 (PST)
X-Mailing-List: exfat@lists.linux.dev
List-Id: <exfat.lists.linux.dev>
List-Post: <mailto:exfat@lists.linux.dev>
List-Help: <mailto:exfat+help@lists.linux.dev>
List-Subscribe: <mailto:exfat+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:exfat+unsubscribe@lists.linux.dev>
List-Owner: <mailto:exfat+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Thu, 31 Dec 2026 14:00:01 +0900
X-Gmail-Original-Message-ID: <CAKYAXd9djZsgs2fGXqjkaUfpWsLe68OhkuVKcJE3h28x9SHckQ@mail.gmail.com>
X-Gm-Features: Aa3M54rp0Rsf9Q-9OHhR6fSZW2f20_Apj6oYce-7JtBm3pqg9k_urlwhiyfkZxc
Message-ID: <CAKYAXd9djZsgs2fGXqjkaUfpWsLe68OhkuVKcJE3h28x9SHckQ@mail.gmail.com>
Subject: [GIT PULL] exfat update for 7.5-rc1
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sungjong Seo <sj1557.seo@samsung.com>, "Yuezhang.Mo" <Yuezhang.Mo@sony.com>, 
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>, exfat@lists.linux.dev, 
	Chi Zhiling <chizhiling@163.com>, Chi Zhiling <chizhiling@kylinos.cn>
Content-Type: text/plain; charset="UTF-8"

Hi Linus,

This is exfat update pull request for v7.5-rc1. I add a description of
this pull request below. Please pull exfat with following ones.

Thanks!

The following changes since commit c912c0c963de8cfd561de2f7711a06eb3a623f6c:

  Merge tag 'for-linus' of
git://git.kernel.org/pub/scm/linux/kernel/git/rdma/rdma (2026-12-21
17:16:03 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/linkinjeon/exfat.git
tags/exfat-for-7.5-rc1

for you to fetch changes up to 5dc3ce679ee3f4328953a3c9cb9ecdb6220adddb:

  exfat: skip same-block stream lookups in exfat_readdir() (2026-12-27
08:42:52 +0900)

----------------------------------------------------------------
- Advance the valid data length (VDL) before unlocking initialized
  folios so racing reads cannot cache zeros over newly written data.
  Zero invalid block tails on buffered reads and fall back to buffered
  I/O when direct reads cross an unaligned VDL.

- Serialize file expansion and extending direct writes with mmap
  write faults so gap zeroing cannot overwrite data in flight.
  Update i_size and VDL after direct I/O completes. Allow concurrent
  asynchronous overwrites within the VDL.

- Fix writeback races with truncate and file expansion. Read i_size
  once per mapping and hold s_lock while updating the cluster chain.
  Map the allocated part of ranges that cross the end of the chain
  and report the remaining blocks as holes.

- Let iomap drain dirty folios without issuing I/O after forced
  shutdown so writers do not hang in balance_dirty_pages().

- Enable RWF_DONTCACHE for buffered reads and writes to reduce
  page cache usage during streaming I/O.

- Validate the upcase table length and bounds. Check the cluster
  count against the exFAT limit before adding reserved clusters.

- Skip Vendor Extension entries when freeing clusters to prevent
  malformed entries from freeing unrelated clusters. Free the newly
  allocated cluster if zeroing fails during directory expansion.

- Keep creation times unchanged on rename and fix the parent link
  count when replacing sibling directories.

- Use the full 64-bit directory entry position for inode hashing
  to reduce collisions on volumes with small clusters. Skip redundant
  stream entry lookups in exfat_readdir() when the file and stream
  entries share the same block.

- Avoid truncating the FITRIM minimum length to 32 bits. Prevent
  volume label changes through read-only mounts, including read-only
  bind mounts.

----------------------------------------------------------------
Andrew Stellman (1):
      exfat: reject cluster counts above the exFAT maximum

Chi Zhiling (4):
      exfat: drain dirty pages after forced shutdown
      exfat: increase VDL before unlocking initialized folios
      exfat: zero invalid VDL tails in buffered and direct reads
      exfat: hash the full i_pos in the inode hash

Hengyu Liang (1):
      exfat: do not change the volume label of a read-only mount

Hungyu Lin (3):
      exfat: preserve creation times during rename
      exfat: fix parent link count when replacing a sibling directory
      exfat: preserve the 64-bit FITRIM minimum length

Namjae Jeon (3):
      exfat: validate upcase table bounds and length
      exfat: serialize file expansion with mmap write faults
      exfat: coordinate direct writes with mmap faults

Qijun Xie (1):
      exfat: skip same-block stream lookups in exfat_readdir()

Shawn Shao (1):
      exfat: skip vendor extensions when freeing clusters

Wenjie Qi (1):
      exfat: enable buffered RWF_DONTCACHE

Wesley Atwell (1):
      exfat: free directory cluster when zeroing fails

Youling Tang (3):
      exfat: fix iomap mapping when writeback races with truncate
      exfat: don't map EXFAT_EOF_CLUSTER as a physical cluster
      exfat: hold s_lock for cluster-chain updates in __exfat_cont_expand()

 fs/exfat/dir.c      |  14 +-
 fs/exfat/exfat_fs.h |   2 +-
 fs/exfat/fatent.c   |   6 +-
 fs/exfat/file.c     | 457 +++++++++++++++++++++++++++++++++++++++-------------
 fs/exfat/inode.c    |  42 +++--
 fs/exfat/iomap.c    | 395 ++++++++++++++++++++++++++++++---------------
 fs/exfat/iomap.h    |  10 +-
 fs/exfat/namei.c    |   9 +-
 fs/exfat/nls.c      |  38 ++---
 fs/exfat/super.c    |   9 +-
 10 files changed, 687 insertions(+), 295 deletions(-)
