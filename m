Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003110;
	b=okEWLgANgfXFh3kdphWOv1nL3HAi1c7WNGW7MVEa6cxczFoqkkKJlN9aIphm33O5abpZ
	 Jg7BdKOb3YfupRYodGGlnlD2BXV6At7RGxGURDdzXBoF9LIFlhKTGHC16bp9RuYUEuTjg
	 qtdeQ4goQCwxaMdIw5RSiqsON21ZJSxzRhFSUicq++zHs6Ux/ITG/FixGfszV/KliutKi
	 yVPK5CPcbX4sZNYGSeRXknhEuMbBvRVEoeVrsDhTFf3s78x5Oy0tcydhVeFmRoekgTYmZ
	 +hjfKVRJyXb8x1pOlIcDWU3L7ltQ/FT7X8xSBgXSw1lNcnL4eVI1YkR5tUTnCOVvFNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jGbZGFNFCR2P/FKRXpOihBh/UPUeBQUmDWqjF2mgXsY=;
	b=vIMwxeetD+rULUYwdCy+B0nL8S+S1MOwz3bryM0Hg9INoNPPLKgkYwOKYkENhjBFOJB0
	 3zrUr0C7x9n0V8IaIThl1nogKULlujXCUNGsosHuadqzjdMy9uRM4QbqOkb7aGNTaKiBZ
	 PlL0pjLMIX/IDjLlT2II7ysGPsC68Oq15OkQP62BnfuFipNEllTM1Oqm9VKKOC5ZNhe94
	 b3D/3aQ2aWczWjbcY1wqOmyWHmcnZsJZ4fLarJAjKUizhFw/PhSPA1IZU9lTcGiwAjHwI
	 wYqwyWf7IHiXxoxK2fLbpsy6nrBblOp7PiAhnHZBx/aQINvlfZEFgYOF8+/WMm0XV8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQQDmIvQ;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F0CB606A325
	for <exfat@lists.linux.dev>; Mon, 30 Nov 2026 01:45:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F0CB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qQQDmIvQ
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso453087f8f.3
        for <exfat@lists.linux.dev>; Sun, 29 Nov 2026 17:45:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796003108; x=1796607908; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jGbZGFNFCR2P/FKRXpOihBh/UPUeBQUmDWqjF2mgXsY=;
        b=qQQDmIvQVxCxjyobjfhW7evelgMUJb0cHgHY9kfDO2IQ0ubJNbsfEi0II3g9eahkrB
         /Gf3jdc10L2PpDXEznnsUgMR3TLUmiZXLCXlwd74squnZAUz7r9qRWD6ZlilBXu8tOaj
         XUtIIYOGWE2fIU03H7Iql1EDOKHxsdHh1zUL8nDHHtTS920Hro8v0f54d3BbHn5IfNfc
         dtReiKygIw7cqsKcgqjnukcXOfPqcZEGJX5u9oOP5XfZUuawnSMESQ0KD9p83RuJHoKR
         /43+7chTRj3rliN5zWgT1LBSq/WIdFSzMZaA1a7zb02LnjPz3DdywHmBGu62BgdWbmwg
         nkNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796003108; x=1796607908;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jGbZGFNFCR2P/FKRXpOihBh/UPUeBQUmDWqjF2mgXsY=;
        b=x5YBb038sSCPXiz4cw2mxBKvUYyTSIjifxNsXMEVkQDMWA5c7gLnSziCFWUo0KteUt
         gxKMUk7IvooFmS4eqwJDTpi+xdm6xcuk40jex+uNmhWs8+S9hS+i8zlDjtSkM4dOnmpe
         z5CypSEam1iHxPplemmJLwDRO/0MFJ8XbqlLFqgt1VzcvyZ6NyP5qrfofOQICAX66TVq
         8alBmUXCVCnSv+wFibZ3g2Qoq5EjeNOsp0fwFLuKJc12F49vfbrR73EjnuuuSqKQR/MY
         GvC8Sg+8HeBgNpEKigyk5nr6FGlMvbvG+B1ZV5IPZ6UAyWptrssayV8C2g292NDG0xX6
         FPrg==
X-Forwarded-Encrypted: i=1; AL+hErEElHpQOHTCzSd2Z+ACgkOQKc33f2wfLXYVujMaInZx0HA0p0JSVQa4sXp3Udv9XcM5j3we4g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/G0fzUowcjjDsgf6V/Y29sHrpCyk/oNFxPNx+UULE8k9mDkm8S
	aWt/ogfydeXDGjWab3Tm0PO2wFOLaS9c5ph9cqvlz8QGrHuGQzSlCo6u
X-Gm-Gg: AZFdTZcrHGiXkQYycBWFMoXoS+PaaMHzRxDd4WI18My5OTTzWA00wGEhlowJQEIM6QI
	gVjw2l/JIlTA8vIuVLA77EgixKVhjPNkeVqeigLBDBq8CCi/utMKINyJCJKSEtczRtCz2cpH9yM
	6d43Bn35GdsU8mNUWxr2ADjMUb76Gr+1RtCTkamo8rrORfJ+xiRrmLqehlpWc79LLKCrDiCH5lF
	YA9LT9aStdDid/MoJzjteyHikGs25ZuLrOXL6/+URrPZe1BbAmM7soUEr6S21HtiN6j9WjVHm99
	YV6d1yHeAlFJ50jA0wqEXA//mFJiHfi+dv4Z/P7baEnRV0szbnxiPVXkpMvpa7md8pV8CB/nPI/
	f9Dr3vHHOR7T/R37uWVRA73FSkRWKMnCmGovmWdfY4bG3ZclTx6ksoF9Bkr0csXN3uNupGfHGzx
	rmvkGbruCQbJYkcfaMRCjhsNg3upjx3VStY43pyai+94+qb7AiHSSVuUH4HIc6rAd7jb7r15z64
	VqBV6TEYvAI6n+myW04GtI2s0lZcGtn/SqbOvs9O/9H3T7eNBrch9CN96AcIKzRX97FrWL1dieX
	QwHHOmDJcpauk7G9cH0OqXDuClKCVQ==
X-Received: by 2002:a05:6000:184d:b0:4b7:66fb:b15d with SMTP id ffacd0b85a97d-4b766fbb8b1mr37773739f8f.11.1796003108221;
        Sun, 29 Nov 2026 17:45:08 -0800 (PST)
Received: from thinkpad ([2a00:1370:81ac:4181:10b1:754b:3cfe:5139])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm62056967f8f.2.2026.11.29.17.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 17:45:07 -0800 (PST)
From: Andrey Zakharov <dedemorow@gmail.com>
To: Namjae Jeon <linkinjeon@kernel.org>,
	Sungjong Seo <sj1557.seo@samsung.com>
Cc: Yuezhang Mo <yuezhang.mo@sony.com>,
	exfat@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Andrey Zakharov <dedemorow@gmail.com>
Subject: [PATCH] exfat: add KUnit tests for checksum and entry count helpers
Date: Mon, 30 Nov 2026 04:44:48 +0300
Message-ID: <20261130014448.2114125-1-dedemorow@gmail.com>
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

Add a small KUnit suite covering exfat_calc_chksum16(),
exfat_calc_chksum32() and exfat_calc_num_entries(), which have no
tests so far. The tests check that the skipped byte offsets depend on
the checksum type, that a checksum carried over between two calls
matches a single call, and the boundary values of the entry count.

The three helpers are exported with EXPORT_SYMBOL_IF_KUNIT() so the
test can be built as a separate module, as done for hfs and hfsplus.
The expected values were computed with a separate script that uses the
same formula as the code, so the tests pin the current behaviour; they
were not compared with the exFAT specification.

Tested with kunit.py (ARCH=um, EXFAT_FS=y): 3 of 3 pass, and changing
the skipped offset in exfat_calc_chksum16() makes
exfat_chksum16_test fail. Not tested: building the tests as a module,
other architectures, and a mutation of the other two helpers.

Signed-off-by: Andrey Zakharov <dedemorow@gmail.com>
---
Hi,

A few questions, in case they help with review:

 - Is it fine to add EXPORT_SYMBOL_IF_KUNIT() to misc.c and dir.c for
   these three helpers, the way hfs and hfsplus do it? I was not sure
   whether you would prefer another way for the test to reach them.
 - Would you rather keep the test in fs/exfat/ as a separate module, as
   done here, or somewhere else?
 - Is a new fs/exfat/.kunitconfig welcome, or is it better left out?

This is based on exfat/dev at 833f6b288993.

 fs/exfat/.kunitconfig |  6 +++
 fs/exfat/Kconfig      | 13 +++++++
 fs/exfat/Makefile     |  3 ++
 fs/exfat/dir.c        |  2 +
 fs/exfat/exfat_test.c | 89 +++++++++++++++++++++++++++++++++++++++++++
 fs/exfat/misc.c       |  3 ++
 6 files changed, 116 insertions(+)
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
index 000000000000..bd10e621d34b
--- /dev/null
+++ b/fs/exfat/exfat_test.c
@@ -0,0 +1,89 @@
+// SPDX-License-Identifier: GPL-2.0-or-later
+/*
+ * KUnit tests for exFAT helper functions
+ */
+
+#include <kunit/test.h>
+#include <linux/string.h>
+
+#include "exfat_raw.h"
+#include "exfat_fs.h"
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
+static struct kunit_case exfat_test_cases[] = {
+	KUNIT_CASE(exfat_chksum16_test),
+	KUNIT_CASE(exfat_chksum32_test),
+	KUNIT_CASE(exfat_calc_num_entries_test),
+	{}
+};
+
+static struct kunit_suite exfat_test_suite = {
+	.name = "exfat",
+	.test_cases = exfat_test_cases,
+};
+
+kunit_test_suite(exfat_test_suite);
+
+MODULE_DESCRIPTION("KUnit tests for exFAT helper functions");
+MODULE_LICENSE("GPL");
+MODULE_IMPORT_NS("EXPORTED_FOR_KUNIT_TESTING");
diff --git a/fs/exfat/misc.c b/fs/exfat/misc.c
index dfd0bbf31c94..a7436ef63807 100644
--- a/fs/exfat/misc.c
+++ b/fs/exfat/misc.c
@@ -11,6 +11,7 @@
 #include <linux/slab.h>
 #include <linux/buffer_head.h>
 #include <linux/blk_types.h>
+#include <kunit/visibility.h>
 
 #include "exfat_raw.h"
 #include "exfat_fs.h"
@@ -146,6 +147,7 @@ u16 exfat_calc_chksum16(void *data, int len, u16 chksum, int type)
 	}
 	return chksum;
 }
+EXPORT_SYMBOL_IF_KUNIT(exfat_calc_chksum16);
 
 u32 exfat_calc_chksum32(void *data, int len, u32 chksum, int type)
 {
@@ -160,6 +162,7 @@ u32 exfat_calc_chksum32(void *data, int len, u32 chksum, int type)
 	}
 	return chksum;
 }
+EXPORT_SYMBOL_IF_KUNIT(exfat_calc_chksum32);
 
 int exfat_update_bh(struct buffer_head *bh, int sync)
 {
-- 
2.56.1

