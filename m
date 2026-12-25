Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798203990;
	b=xdh5vhwckf1mX8xiXQdtZtKfR0FevS6m8XXgPhmf/CdkizUY52LqjV3kJ0USlJKnJiwp
	 URVGD1YC/gYkjFqmbscs9j/YOAIuuAhRZC22Z6GzToPJwoUy715+TXOiGrTFLry5Z7XPA
	 ULEHTsHLsb9JbU366KjxIlTcIbbDA3mdiEaEYQ9WUu4mVVCiJjIwvrAGPK0KdHAQlSSLq
	 q6muC8ESKu8B/oYVsE73rg9Z8j+jKqYktfklDgvWhdu98s1+ZbHiMxFMrEaiB805ysBWi
	 YRuVlNEsU6r2JMT1ifc0SqmA3q1MRyQSkVOcrudOX8o0I78aYv3IodC0Zd7MWe3tawg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798203990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HlvwJUZXqFrMzucIouF0SsEjfBS5tHz5ijivhzYh1r0=;
	b=E7lq60/DoKNHHwVMiPeOuBtl6V3ZiJg0DmfzfAV1LxvpbH5z4dmxtIM70QyIdXDvZBUU
	 wY9o5HEBN5QKeuI5Xt2AwSKo+3Qaat0A5bvsm9xP0vAMTF/ROUcr45FLAJ+j6pc7s2arn
	 1+wcx/QX9+jHoShEnBMsTRddyJsOuuBClm4zvM/prCQNyYV99f8n/+vqaTo4yThCqHVds
	 dsfmywGJPKDky6ykYiujGpAiBsxfrT/oV48+ma+QzFl/uDfStcuWZ+YRQNkwaBmF6jrVo
	 6x6PKkh+087YfGPvx1snyTZgTPLARky118g2Tm1lmAc3LD5oSXrIU/ycSANr0Wgwa3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hq70lRTj;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80D4606A31A
	for <exfat@lists.linux.dev>; Fri, 25 Dec 2026 13:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B80D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Hq70lRTj
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4ef905a69b2so2197600f8f.1
        for <exfat@lists.linux.dev>; Fri, 25 Dec 2026 05:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798203988; x=1798808788; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HlvwJUZXqFrMzucIouF0SsEjfBS5tHz5ijivhzYh1r0=;
        b=Hq70lRTjPoZNLSAybwHdNiJxpdLkCwr09Muh6IZ4F5VsvfOFTlEq1Lc8gIgdsR3Q6y
         jfSPUVk/hXCjSeCaRZdoBK+AVRTULcld2l8N8eMXz2cghTGJw8W+GAoe9Tdrcm2kqXZz
         lMfDDwvzfRiJarFd0hFVJp38w1HqxZcDP02yn4ZgMTbSeoM9X/+gaP5zMDEkWiVvyFkF
         v9pSbzcKa+GywODHoK640SyfqdLTBdHO5qAtFG20CCgQfLjtpRsB/RfAXr4xjGoq3Dxx
         nxz8jIew1u2wKKYXaeRTb1lVRqWrvFdfrbhwX9PpE3DPtVqmyB7cYn9upYAW/9piCJHG
         +rjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798203988; x=1798808788;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HlvwJUZXqFrMzucIouF0SsEjfBS5tHz5ijivhzYh1r0=;
        b=hUIDwPMP7ytB3A2ev+xvfHXCGKoz39w2aUBpQDuxupFxiQJkw0Uyg/Y8hKt2RajJWM
         iLOpjdqtRc+kF+nO4WwJiuXSZIke3sulJfciluWR6T4uUlx4okSGkvwAbaqJuHhCU8K7
         IT4ayUf/1ugQiWZ8A905Pgry2145x34gjqnRwx/tmoZiC2Sm8fMpFBZZhR17etHiML8O
         v8oZp6MiXpziqpDE6TO+iOrAc3LgWnGFCYiKjAX6GbNZIR5xO+h43ngjjHuh5suNR1+e
         nYVgWyjM7Z9CMs1n2MjCAefrKQwKVUoSjI3Igm8GFdJ3BMq/Ey+KvRs/1syCm7xWxhk0
         VTQQ==
X-Forwarded-Encrypted: i=1; AL+hErFk8fEKt1Tc9MfyTlvCzWGa2G0Y4DSa1s43C0IEqO8mkRFx/usqeiCQabQvl1yWXccetXfK0g==@lists.linux.dev
X-Gm-Message-State: AB4q+uEg0apE5cNXk3mhjX9vDHPNyeYHwCpt1RuSZ/kPrF4oVqRhATcZ
	SsqGheJs0I9aeUS5GmUuueLDQKBAiit61dPwbpG5G1JkbSXWmp3k/48N
X-Gm-Gg: AZFdTZe5FGHqQph1jugOzI7Drlx1uhXkR6P/K8cJy5Q6Ug/S9McDTzXnx0s6KNu8XLR
	7qE7l2AKQRviBIaVU7fDOLBAp0yUQdqLVkTkE8yoIX2ZvjUBsqM+WeO17SBNzz65+ELkcXnCJx9
	8EFTUmPQkwfbtH1IF899qqUZM9gtR7phOhUfkaBNLfUaS0qnTnDF6xIcT0vjz6NuxirSkWcT7Ke
	gbRTkQ01qhiwHyDxv3h2N4t9J1iSo27y4ThjgunaKJyp6pTK8ePkojjxYomiSyk5VydwXaAVuFF
	o6v9ZXB8K1qGYWRhTVHJ7nKntL1Haog8lCyeH67/obpGr94Ep4KFtsM41Nr64l0b4XWEwOIXiGN
	sktGpouSVXd4QGapU80zbWaOHhwOgMUBBRN7lgpFKAAJoY2iZUzf0zMaNITuRAy48hw04bbcNqw
	q2ueD0cf9OMb9dChiaAENG8w4zjnnTxLrWxS1hAD541W6GQuXfubY/lYKgUWNaY00+P0lZveHxQ
	AmgvLm4DxeBq0sGz6kQwh8++ilR6CkWwnAybvS/lmcMZJ3f/r0yt/O+nv+eR25G4dfFC4n5r+PV
	5ea37dPnpNei6vvlLWbiC94x1JG9OEUD8Z1Vx9FTZLK45zDYK2M=
X-Received: by 2002:a05:6000:40c7:b0:4f1:5f1d:567c with SMTP id ffacd0b85a97d-4f15f1d5edfmr314407f8f.10.1798203987799;
        Fri, 25 Dec 2026 05:06:27 -0800 (PST)
Received: from thinkpad ([2a00:1370:81ac:4181:10b1:754b:3cfe:5139])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f14e68a588sm11531138f8f.5.2026.12.25.05.06.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:06:27 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: linkinjeon@kernel.org,
	sj1557.seo@samsung.com
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] exfat: add KUnit tests for checksums, timestamps and names
Date: Fri, 25 Dec 2026 16:06:13 +0300
Message-ID: <20261225130613.391157-1-dedemorow@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Add a KUnit suite for helpers that produce or interpret values stored on
disk, so that an accidental change to them is caught without mounting an
image:

 - exfat_calc_chksum16() and exfat_calc_chksum32(): which bytes are
   skipped for directory entries and for the boot sector, and carrying a
   checksum over between two calls.
 - exfat_calc_num_entries(): boundary values of the entry count.
 - exfat_get_entry_time() and exfat_set_entry_time(): the date, time and
   10 ms fields, the UTC offset (valid flag, sign, 15 minute units), the
   mount's time_offset, a round trip, and the 1980 and 2107 ends of the
   format.
 - exfat_nls_to_utf16() and exfat_utf16_to_nls(): the name hash (over the
   upcased name), the limit of 255 UTF-16 code units (a surrogate pair
   counts as two), the lossy flag for characters that exFAT forbids,
   rejection of malformed UTF-8, and a UTF-8 round trip.

The expected values were computed with a separate implementation of the
algorithms, not by running the code under test. For example, each of
these changes to the code makes the matching test fail: other skipped
bytes in either checksum, a flipped sign of the UTC offset or of
time_offset, seconds that are not doubled, a wrong 10 ms increment, a
name hash computed without the upcase table, a name limit of 256 instead
of 255, and a forbidden character missing from the lossy list.

The helpers are exported with EXPORT_SYMBOL_IF_KUNIT() so that the tests
can be built as a separate module, as done for hfs and hfsplus. The
upcase table of the test is filled by hand for the characters it uses.

Tested with kunit.py on UML (x86_64) with W=1 and on i386 under QEMU: 10
tests pass in both, and there are no warnings in fs/exfat. Not tested:
the iocharset (non-UTF-8) conversion path, big-endian, and a real exFAT
volume.

Signed-off-by: Andrey Zakharov <dedemorow@gmail.com>
---
Changes in v2:
- Add tests for the timestamp and name conversion helpers, and say in
  the description which kinds of changes the tests catch.
- Compute the expected values with a separate implementation of the
  algorithms.
- Export four more helpers with EXPORT_SYMBOL_IF_KUNIT().
- Link to v1: https://patch.msgid.link/20261130014448.2114125-1-dedemorow@gmail.com

 fs/exfat/.kunitconfig |   6 +
 fs/exfat/Kconfig      |  13 ++
 fs/exfat/Makefile     |   3 +
 fs/exfat/dir.c        |   2 +
 fs/exfat/exfat_test.c | 332 ++++++++++++++++++++++++++++++++++++++++++
 fs/exfat/misc.c       |   5 +
 fs/exfat/nls.c        |   3 +
 7 files changed, 364 insertions(+)
 create mode 100644 fs/exfat/.kunitconfig
 create mode 100644 fs/exfat/exfat_test.c

diff --git a/fs/exfat/.kunitconfig b/fs/exfat/.kunitconfig
new file mode 100644
index 000000000000..e5e77d8e72d9
--- /dev/null
+++ b/fs/exfat/.kunitconfig
@@ -0,0 +1,6 @@
+CONFIG_KUNIT=y
+CONFIG_EXFAT_FS=y
+CONFIG_EXFAT_KUNIT_TEST=y
+CONFIG_BLOCK=y
+CONFIG_BUFFER_HEAD=y
+CONFIG_NLS=y
diff --git a/fs/exfat/Kconfig b/fs/exfat/Kconfig
index 1fcb10c8d7bc..765a594a1c99 100644
--- a/fs/exfat/Kconfig
+++ b/fs/exfat/Kconfig
@@ -22,3 +22,16 @@ config EXFAT_DEFAULT_IOCHARSET
 	  filenames and the UTF-16 character encoding that the exFAT
 	  filesystem uses.  This can be overridden with the "iocharset" mount
 	  option for the exFAT filesystems.
+
+config EXFAT_KUNIT_TEST
+	tristate "KUnit tests for exFAT helper functions" if !KUNIT_ALL_TESTS
+	depends on EXFAT_FS && KUNIT
+	default KUNIT_ALL_TESTS
+	help
+	  This builds KUnit tests for exFAT helper functions. Only useful
+	  for kernel developers running the KUnit test harness.
+
+	  For more information on KUnit and unit tests in general, please
+	  refer to the KUnit documentation in Documentation/dev-tools/kunit/.
+
+	  If unsure, say N.
diff --git a/fs/exfat/Makefile b/fs/exfat/Makefile
index e06bf85870ae..dea1e80efc6a 100644
--- a/fs/exfat/Makefile
+++ b/fs/exfat/Makefile
@@ -6,3 +6,6 @@ obj-$(CONFIG_EXFAT_FS) += exfat.o
 
 exfat-y	:= inode.o namei.o dir.o super.o fatent.o cache.o nls.o misc.o \
 	   file.o balloc.o iomap.o
+
+# KUnit tests
+obj-$(CONFIG_EXFAT_KUNIT_TEST) += exfat_test.o
diff --git a/fs/exfat/dir.c b/fs/exfat/dir.c
index 46514b13bebd..1048e6c28e2a 100644
--- a/fs/exfat/dir.c
+++ b/fs/exfat/dir.c
@@ -8,6 +8,7 @@
 #include <linux/bio.h>
 #include <linux/buffer_head.h>
 #include <linux/filelock.h>
+#include <kunit/visibility.h>
 
 #include "exfat_raw.h"
 #include "exfat_fs.h"
@@ -319,6 +320,7 @@ int exfat_calc_num_entries(struct exfat_uni_name *p_uniname)
 	/* 1 file entry + 1 stream entry + name entries */
 	return ES_ENTRY_NUM(len);
 }
+EXPORT_SYMBOL_IF_KUNIT(exfat_calc_num_entries);
 
 unsigned int exfat_get_entry_type(struct exfat_dentry *ep)
 {
diff --git a/fs/exfat/exfat_test.c b/fs/exfat/exfat_test.c
new file mode 100644
index 000000000000..e82684acdac1
--- /dev/null
+++ b/fs/exfat/exfat_test.c
@@ -0,0 +1,332 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit tests for exFAT helper functions
+ *
+ * The expected values were computed with a separate implementation of the
+ * same algorithms, not by running the code under test.
+ */
+
+#include <kunit/test.h>
+#include <linux/slab.h>
+#include <linux/string.h>
+
+#include "exfat_raw.h"
+#include "exfat_fs.h"
+
+struct exfat_test_ctx {
+	struct super_block *sb;
+	struct exfat_sb_info *sbi;
+};
+
+static int exfat_test_init(struct kunit *test)
+{
+	struct exfat_test_ctx *ctx;
+	unsigned short *utbl;
+	int c;
+
+	ctx = kunit_kzalloc(test, sizeof(*ctx), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx);
+	ctx->sb = kunit_kzalloc(test, sizeof(*ctx->sb), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->sb);
+	ctx->sbi = kunit_kzalloc(test, sizeof(*ctx->sbi), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, ctx->sbi);
+	/* The upcase table is indexed by a 16-bit code unit. */
+	utbl = kunit_kcalloc(test, 0x10000, sizeof(*utbl), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, utbl);
+
+	/* Just enough of an upcase table for the names used below. */
+	for (c = 'a'; c <= 'z'; c++)
+		utbl[c] = c - 'a' + 'A';
+	utbl[0xe9] = 0xc9;	/* e with acute -> E with acute */
+
+	ctx->sbi->vol_utbl = utbl;
+	ctx->sbi->options.utf8 = 1;
+	ctx->sb->s_fs_info = ctx->sbi;
+	test->priv = ctx;
+	return 0;
+}
+
+static void exfat_chksum16_test(struct kunit *test)
+{
+	u8 a[32], b[32];
+	int i;
+
+	for (i = 0; i < 32; i++)
+		a[i] = i;
+	memcpy(b, a, sizeof(a));
+	b[2] ^= 0xff;
+	b[3] ^= 0x55;
+
+	/* Bytes 2 and 3 are skipped for directory entries only. */
+	KUNIT_EXPECT_EQ(test, exfat_calc_chksum16(a, 32, 0, CS_DIR_ENTRY), (u16)0x9);
+	KUNIT_EXPECT_EQ(test, exfat_calc_chksum16(b, 32, 0, CS_DIR_ENTRY), (u16)0x9);
+	KUNIT_EXPECT_EQ(test, exfat_calc_chksum16(a, 32, 0, CS_DEFAULT), (u16)0x40);
+	KUNIT_EXPECT_EQ(test, exfat_calc_chksum16(b, 32, 0, CS_DEFAULT), (u16)0xd48);
+
+	/* Splitting a buffer must give the same result. */
+	KUNIT_EXPECT_EQ(test,
+			exfat_calc_chksum16(a + 16, 16,
+					    exfat_calc_chksum16(a, 16, 0, CS_DEFAULT),
+					    CS_DEFAULT),
+			(u16)0x40);
+}
+
+static void exfat_chksum32_test(struct kunit *test)
+{
+	u8 x[128], y[128];
+	int i;
+
+	for (i = 0; i < 128; i++)
+		x[i] = i;
+	memcpy(y, x, sizeof(x));
+	y[106] ^= 0xff;
+	y[107] ^= 0xff;
+	y[112] ^= 0xff;
+
+	/* Bytes 106, 107 and 112 are skipped for the boot sector only. */
+	KUNIT_EXPECT_EQ(test, exfat_calc_chksum32(x, 128, 0, CS_BOOT_SECTOR), 0xfffb811bU);
+	KUNIT_EXPECT_EQ(test, exfat_calc_chksum32(y, 128, 0, CS_BOOT_SECTOR), 0xfffb811bU);
+	KUNIT_EXPECT_EQ(test, exfat_calc_chksum32(x, 128, 0, CS_DEFAULT), 0x100U);
+	KUNIT_EXPECT_EQ(test, exfat_calc_chksum32(y, 128, 0, CS_DEFAULT), 0x41e900U);
+	KUNIT_EXPECT_EQ(test, exfat_calc_chksum32(x, 0, 0x1234, CS_DEFAULT), 0x1234U);
+}
+
+static void exfat_calc_num_entries_test(struct kunit *test)
+{
+	struct exfat_uni_name name = {};
+
+	name.name_len = 0;
+	KUNIT_EXPECT_EQ(test, exfat_calc_num_entries(&name), -EINVAL);
+	name.name_len = 1;
+	KUNIT_EXPECT_EQ(test, exfat_calc_num_entries(&name), 3);
+	name.name_len = 15;
+	KUNIT_EXPECT_EQ(test, exfat_calc_num_entries(&name), 3);
+	name.name_len = 16;
+	KUNIT_EXPECT_EQ(test, exfat_calc_num_entries(&name), 4);
+	name.name_len = MAX_NAME_LENGTH;
+	KUNIT_EXPECT_EQ(test, exfat_calc_num_entries(&name), 19);
+}
+
+struct exfat_time_case {
+	const char *name;
+	u16 date;
+	u16 time;
+	u8 time_cs;
+	time64_t sec;
+	long nsec;
+};
+
+static const struct exfat_time_case exfat_time_cases[] = {
+	{ "1980-01-01 00:00:00", 0x0021, 0x0000, 0, 315532800LL, 0 },
+	{ "2000-01-01 00:00:00", 0x2821, 0x0000, 0, 946684800LL, 0 },
+	{ "2026-12-21 12:34:57.23", 0x5d95, 0x645c, 123, 1797856497LL, 230000000 },
+	{ "2107-12-31 23:59:58", 0xff9f, 0xbf7d, 0, 4354819198LL, 0 },
+};
+
+/* A zero UTC offset with the valid flag set: the fields hold UTC. */
+static void exfat_get_entry_time_test(struct kunit *test)
+{
+	struct exfat_test_ctx *ctx = test->priv;
+	struct timespec64 ts;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(exfat_time_cases); i++) {
+		const struct exfat_time_case *c = &exfat_time_cases[i];
+
+		exfat_get_entry_time(ctx->sbi, &ts, EXFAT_TZ_VALID,
+				     cpu_to_le16(c->time), cpu_to_le16(c->date),
+				     c->time_cs);
+		KUNIT_EXPECT_EQ_MSG(test, ts.tv_sec, c->sec, "case %s", c->name);
+		KUNIT_EXPECT_EQ_MSG(test, ts.tv_nsec, c->nsec, "case %s", c->name);
+	}
+}
+
+/*
+ * The offset from UTC is a 7-bit two's complement count of 15 minute units.
+ * Without the valid flag the mount's time_offset (in minutes) is used.
+ */
+static void exfat_get_entry_time_tz_test(struct kunit *test)
+{
+	struct exfat_test_ctx *ctx = test->priv;
+	/* Local time 2000-01-01 12:00:00 */
+	static const struct {
+		u8 tz;
+		int time_offset;
+		time64_t sec;
+	} c[] = {
+		{ EXFAT_TZ_VALID,        0,    946728000LL },	/* UTC+0 */
+		{ EXFAT_TZ_VALID | 0x04, 0,    946724400LL },	/* UTC+1 */
+		{ EXFAT_TZ_VALID | 0x50, 0,    946771200LL },	/* UTC-12 */
+		{ EXFAT_TZ_VALID | 0x38, 0,    946677600LL },	/* UTC+14 */
+		{ EXFAT_TZ_VALID | 0x7f, 0,    946728900LL },	/* UTC-15 min */
+		{ 0,                     60,   946724400LL },
+		{ 0,                     -120, 946735200LL },
+	};
+	struct timespec64 ts;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(c); i++) {
+		ctx->sbi->options.time_offset = c[i].time_offset;
+		exfat_get_entry_time(ctx->sbi, &ts, c[i].tz,
+				     cpu_to_le16(0x6000), cpu_to_le16(0x2821), 0);
+		KUNIT_EXPECT_EQ_MSG(test, ts.tv_sec, c[i].sec, "case %d", i);
+		KUNIT_EXPECT_EQ_MSG(test, ts.tv_nsec, 0L, "case %d", i);
+	}
+}
+
+static void exfat_set_entry_time_test(struct kunit *test)
+{
+	struct exfat_test_ctx *ctx = test->priv;
+	struct timespec64 ts, back;
+	__le16 t, d;
+	u8 tz, cs;
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(exfat_time_cases); i++) {
+		const struct exfat_time_case *c = &exfat_time_cases[i];
+
+		ts.tv_sec = c->sec;
+		ts.tv_nsec = c->nsec;
+		exfat_set_entry_time(ctx->sbi, &ts, &tz, &t, &d, &cs);
+		KUNIT_EXPECT_EQ_MSG(test, tz, (u8)EXFAT_TZ_VALID, "case %s", c->name);
+		KUNIT_EXPECT_EQ_MSG(test, le16_to_cpu(t), c->time, "case %s", c->name);
+		KUNIT_EXPECT_EQ_MSG(test, le16_to_cpu(d), c->date, "case %s", c->name);
+		KUNIT_EXPECT_EQ_MSG(test, cs, c->time_cs, "case %s", c->name);
+
+		/* Converting back gives the original time. */
+		exfat_get_entry_time(ctx->sbi, &back, tz, t, d, cs);
+		KUNIT_EXPECT_EQ_MSG(test, back.tv_sec, c->sec, "case %s", c->name);
+		KUNIT_EXPECT_EQ_MSG(test, back.tv_nsec, c->nsec, "case %s", c->name);
+	}
+}
+
+static int exfat_test_to_utf16(struct exfat_test_ctx *ctx, const char *s, int len,
+			       struct exfat_uni_name *uni, int *lossy)
+{
+	return exfat_nls_to_utf16(ctx->sb, (const unsigned char *)s, len, uni, lossy);
+}
+
+/* The name hash is stored on disk and is computed over the upcased name. */
+static void exfat_nls_name_hash_test(struct kunit *test)
+{
+	struct exfat_test_ctx *ctx = test->priv;
+	static const struct {
+		const char *name;
+		u16 hash;
+		unsigned char len;
+	} c[] = {
+		{ "a",                  0x8020, 1 },
+		{ "abc",                0xc82b, 3 },
+		{ "ABC",                0xc82b, 3 },
+		{ "Test",               0x3037, 4 },
+		{ "\xc3\xa9",           0x8064, 1 },
+		{ "\xc3\x89",           0x8064, 1 },
+		{ "\xf0\x9f\x98\x80",   0xa11b, 2 },
+	};
+	struct exfat_uni_name uni;
+	char buf[255];
+	int i, lossy, ret;
+
+	for (i = 0; i < ARRAY_SIZE(c); i++) {
+		ret = exfat_test_to_utf16(ctx, c[i].name, strlen(c[i].name), &uni, &lossy);
+		KUNIT_EXPECT_EQ_MSG(test, ret, (int)c[i].len, "name %s", c[i].name);
+		KUNIT_EXPECT_EQ_MSG(test, uni.name_len, c[i].len, "name %s", c[i].name);
+		KUNIT_EXPECT_EQ_MSG(test, uni.name_hash, c[i].hash, "name %s", c[i].name);
+	}
+
+	memset(buf, 'x', sizeof(buf));
+	ret = exfat_test_to_utf16(ctx, buf, sizeof(buf), &uni, &lossy);
+	KUNIT_EXPECT_EQ(test, ret, 255);
+	KUNIT_EXPECT_EQ(test, uni.name_hash, (u16)0x5455);
+}
+
+/* The limit is 255 UTF-16 code units, not characters or bytes. */
+static void exfat_nls_name_limit_test(struct kunit *test)
+{
+	struct exfat_test_ctx *ctx = test->priv;
+	struct exfat_uni_name uni;
+	char buf[4 * 128 + 2];
+	int i, lossy;
+
+	memset(buf, 'x', 256);
+	KUNIT_EXPECT_EQ(test, exfat_test_to_utf16(ctx, buf, 255, &uni, &lossy), 255);
+	KUNIT_EXPECT_EQ(test, exfat_test_to_utf16(ctx, buf, 256, &uni, &lossy), -ENAMETOOLONG);
+
+	/* A character outside the BMP takes two code units. */
+	for (i = 0; i < 127; i++)
+		memcpy(buf + 4 * i, "\xf0\x9f\x98\x80", 4);
+	buf[4 * 127] = 'a';
+	KUNIT_EXPECT_EQ(test, exfat_test_to_utf16(ctx, buf, 4 * 127 + 1, &uni, &lossy), 255);
+
+	memcpy(buf + 4 * 127, "\xf0\x9f\x98\x80", 4);
+	KUNIT_EXPECT_EQ(test, exfat_test_to_utf16(ctx, buf, 4 * 128, &uni, &lossy), -ENAMETOOLONG);
+
+	/* Malformed UTF-8 is rejected. */
+	KUNIT_EXPECT_LT(test, exfat_test_to_utf16(ctx, "\xff", 1, &uni, &lossy), 0);
+}
+
+/* Control characters and the characters that exFAT forbids set the lossy flag. */
+static void exfat_nls_lossy_test(struct kunit *test)
+{
+	struct exfat_test_ctx *ctx = test->priv;
+	static const char bad[] = "\"*/:<>?\\|\x01";
+	struct exfat_uni_name uni;
+	char name[3] = { 'a', 0, 'b' };
+	int i, lossy;
+
+	KUNIT_EXPECT_EQ(test, exfat_test_to_utf16(ctx, "ab", 2, &uni, &lossy), 2);
+	KUNIT_EXPECT_EQ(test, lossy, 0);
+
+	for (i = 0; bad[i]; i++) {
+		name[1] = bad[i];
+		KUNIT_EXPECT_EQ(test, exfat_test_to_utf16(ctx, name, 3, &uni, &lossy), 3);
+		KUNIT_EXPECT_NE_MSG(test, lossy, 0, "char %#x", bad[i]);
+	}
+}
+
+static void exfat_nls_roundtrip_test(struct kunit *test)
+{
+	struct exfat_test_ctx *ctx = test->priv;
+	static const char * const names[] = {
+		"plain.txt", "Mixed Case",
+		"\xc3\xa9t\xc3\xa9", "\xf0\x9f\x98\x80 smile",
+		"\xe4\xb8\xad\xe6\x96\x87",
+	};
+	struct exfat_uni_name uni;
+	unsigned char out[4 * MAX_NAME_LENGTH + 4];
+	int i, lossy, ret;
+
+	for (i = 0; i < ARRAY_SIZE(names); i++) {
+		ret = exfat_test_to_utf16(ctx, names[i], strlen(names[i]), &uni, &lossy);
+		KUNIT_ASSERT_GT(test, ret, 0);
+		KUNIT_EXPECT_EQ_MSG(test, exfat_utf16_to_nls(ctx->sb, &uni, out, sizeof(out)),
+				    (int)strlen(names[i]), "name %s", names[i]);
+		KUNIT_EXPECT_STREQ(test, (char *)out, names[i]);
+	}
+}
+
+static struct kunit_case exfat_test_cases[] = {
+	KUNIT_CASE(exfat_chksum16_test),
+	KUNIT_CASE(exfat_chksum32_test),
+	KUNIT_CASE(exfat_calc_num_entries_test),
+	KUNIT_CASE(exfat_get_entry_time_test),
+	KUNIT_CASE(exfat_get_entry_time_tz_test),
+	KUNIT_CASE(exfat_set_entry_time_test),
+	KUNIT_CASE(exfat_nls_name_hash_test),
+	KUNIT_CASE(exfat_nls_name_limit_test),
+	KUNIT_CASE(exfat_nls_lossy_test),
+	KUNIT_CASE(exfat_nls_roundtrip_test),
+	{}
+};
+
+static struct kunit_suite exfat_test_suite = {
+	.name = "exfat",
+	.init = exfat_test_init,
+	.test_cases = exfat_test_cases,
+};
+
+kunit_test_suite(exfat_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for exFAT helper functions");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
diff --git a/fs/exfat/misc.c b/fs/exfat/misc.c
index dfd0bbf31c94..8f7f827aa93a 100644
--- a/fs/exfat/misc.c
+++ b/fs/exfat/misc.c
@@ -11,6 +11,7 @@
 #include <linux/slab.h>
 #include <linux/buffer_head.h>
 #include <linux/blk_types.h>
+#include <kunit/visibility.h>
 
 #include "exfat_raw.h"
 #include "exfat_fs.h"
@@ -88,6 +89,7 @@ void exfat_get_entry_time(struct exfat_sb_info *sbi, struct timespec64 *ts,
 	else
 		ts->tv_sec -= exfat_tz_offset(sbi) * SECS_PER_MIN;
 }
+EXPORT_SYMBOL_IF_KUNIT(exfat_get_entry_time);
 
 /* Convert linear UNIX date to a EXFAT time/date pair. */
 void exfat_set_entry_time(struct exfat_sb_info *sbi, struct timespec64 *ts,
@@ -114,6 +116,7 @@ void exfat_set_entry_time(struct exfat_sb_info *sbi, struct timespec64 *ts,
 	 */
 	*tz = EXFAT_TZ_VALID;
 }
+EXPORT_SYMBOL_IF_KUNIT(exfat_set_entry_time);
 
 /*
  * The timestamp for access_time has double seconds granularity.
@@ -146,6 +149,7 @@ u16 exfat_calc_chksum16(void *data, int len, u16 chksum, int type)
 	}
 	return chksum;
 }
+EXPORT_SYMBOL_IF_KUNIT(exfat_calc_chksum16);
 
 u32 exfat_calc_chksum32(void *data, int len, u32 chksum, int type)
 {
@@ -160,6 +164,7 @@ u32 exfat_calc_chksum32(void *data, int len, u32 chksum, int type)
 	}
 	return chksum;
 }
+EXPORT_SYMBOL_IF_KUNIT(exfat_calc_chksum32);
 
 int exfat_update_bh(struct buffer_head *bh, int sync)
 {
diff --git a/fs/exfat/nls.c b/fs/exfat/nls.c
index bec4d9e5e5bd..b6ccdf5d23d0 100644
--- a/fs/exfat/nls.c
+++ b/fs/exfat/nls.c
@@ -7,6 +7,7 @@
 #include <linux/slab.h>
 #include <linux/buffer_head.h>
 #include <linux/unaligned.h>
+#include <kunit/visibility.h>
 
 #include "exfat_raw.h"
 #include "exfat_fs.h"
@@ -634,6 +635,7 @@ int exfat_utf16_to_nls(struct super_block *sb, struct exfat_uni_name *uniname,
 				buflen);
 	return __exfat_utf16_to_nls(sb, uniname, p_cstring, buflen);
 }
+EXPORT_SYMBOL_IF_KUNIT(exfat_utf16_to_nls);
 
 int exfat_nls_to_utf16(struct super_block *sb, const unsigned char *p_cstring,
 		const int len, struct exfat_uni_name *uniname, int *p_lossy)
@@ -643,6 +645,7 @@ int exfat_nls_to_utf16(struct super_block *sb, const unsigned char *p_cstring,
 				uniname, p_lossy);
 	return exfat_nls_to_ucs2(sb, p_cstring, len, uniname, p_lossy);
 }
+EXPORT_SYMBOL_IF_KUNIT(exfat_nls_to_utf16);
 
 static int exfat_load_upcase_table(struct super_block *sb,
 		sector_t sector, unsigned long long tbl_size,
-- 
2.56.1

