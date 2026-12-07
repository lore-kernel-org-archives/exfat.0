Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657723;
	b=NYY/tYVXKLqCdGxJijwKgrch6PLC9e4NBFXWA4cioJCu7CXjcwaIskF8A5X39gOR6tTT
	 0ExlZ6/iwN1hMgrKCDpONLbI8j/uIcWj/0zty29sVWUafxjaWO2R+948o7LgiTHlHXsUk
	 ck6F6gH/SFA9Eb/TTt2+eWnBQDu7pKUDYWJsxY6izkwIclX2+eoNdsNb93nnfAyOLm1ok
	 5Kv/sG2HkD673eWWwG41jlbKHAOubN1IzhIjDrGhtalSRpdM8tLe18cCTIIQuFjjRFk4+
	 oy7dcCNuIUpyvX+tlcqsg4QKubyIrXaH0Qcw+mkfJ6ISNwn8gesZ1hGyPH9KyINdjJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NEpR2FfzLUHwlqO6MRo6ZJOFeihsILu8MTk0aPDAsh4=;
	b=MOqUBUV6lD7Hxx2j/hHmqlSkRdKpcdw7qXYWnZt/J+Gto6hy0j85VVHUM9bVmdSn/4+a
	 ut0KeiYcHiI71l9tDQn6GC94HPzG0F5Wl22S4JFMHl/xZSm00mgLgVCZc5mLxZ5dfIYax
	 6/cDwvm1/Y2y8+zbX5q2A9Egku6rMxgMz2K8l48ol2lLpy7I/f6Hv1wvtxdZVvhSShqML
	 EZMwfciKDuAyUDw4bsPR+pWT1nL21t/uTwOoJ75x5c1MJvJ83Pn1FSiqgXirQBVXg+SQt
	 KXuu8uVEm8KhNOHOl4KRQyskbjA6d1lZMv1ZaNA3DqEQZkWRv8MFTxg72XV5zjjeztQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hevyssHu;
	arc=none smtp.remote-ip=209.85.216.47
Received: from mail-pj1-f47.google.com (mail-pj1-f47.google.com [209.85.216.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C653F606A333
	for <exfat@lists.linux.dev>; Mon,  7 Dec 2026 15:35:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C653F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hevyssHu
Received: by mail-pj1-f47.google.com with SMTP id 98e67ed59e1d1-3b487f44ee0so2100927a91.0
        for <exfat@lists.linux.dev>; Mon, 07 Dec 2026 07:35:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796657722; x=1797262522; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NEpR2FfzLUHwlqO6MRo6ZJOFeihsILu8MTk0aPDAsh4=;
        b=hevyssHuQ6HygS85+wYRcxdxQ9EFxUhmkWg42Hufqsfj3siHrqJ6nLcSn/MpAHS46M
         G/T5Vk0QIO7HOi3C+UWuTmN76qMD5VpJqHIoVtkJrJ7bzxI/pTZQbADeVFbSLF7r29fY
         G9jBy8OiZlLoZUeyuPHIXP/bVfNyFQfyo8cjlTKKc8yCbEqYIh4MG4oIHCudiopY/HEj
         bh8KUIrki+zgB0xE8aZX//NyKmbIp+HENPENgwgNtkwf3fcgiN5552bdVBbS8g0n+u7S
         s+Rm6MHQg1vI3mX/S8M1ZRxjWMdTuysvljLWcS6m/ev9C077tb0pgsTPklNLz579H1H6
         ViUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657722; x=1797262522;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NEpR2FfzLUHwlqO6MRo6ZJOFeihsILu8MTk0aPDAsh4=;
        b=SlTGo4jKvdxjbBkaMBqrrWf4mbWczIO01MhtLZXxporwRQ6uNzFT1C3Y5DAWyeNtsP
         NPy//Lu1v6rUwzBJo003NnutxZ4sWhyMl+TjboTa2qy3oRuNqeLctle0dbXZ6YTuFWg9
         QdYJS7dhn6XpAr87PtLT40uWhTXSySWybEH83Fgt8mznbka+ZCa1qFMcAncvX4reIhEL
         11jqBKV0ycves8xHXgRZmfbm1fZWQniRzmgOrsU8RUFzMCeCAuPUdf/oJodIc6e3B6jo
         KqxPaJWHD5tvJIeVDF5+WQEQCbRlbX8p1xNYeI6n3sFtIu6MpAIAQlH7E9yLQYZizO5j
         2baw==
X-Forwarded-Encrypted: i=1; AL+hErGlz1wm1dy+Z/KxFSVDHCtHtsO+rlZKRhqfqvQlBwfZztSd8kdkkjSR8Aw6BDuRn1eUihV0wQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGw/oGT1qtJQ+pHVzlqJ91CvWMJlraKj0KSRCLXooloGwDSJRvo
	iSHS8N0pzsBLCRQCBWSsbT2KkfK9Wg0DI7/YedtpXewwtGx/UTRK0TCnjNvFCVkLhbw=
X-Gm-Gg: AZFdTZd6KofpXabSNPXFIVKNL5d2Z6Wwxiv9apb3NgUsluygm16HPGQyTD8P47114Pa
	+z3A/DzsMlM2is0OVvu/NqPt+6iTxjuvtLFMyTBMxoQeKJ50kOb46OsoVGEVSVg1betohA85/VR
	3QFwztuV1Rk4SSCj8jbwN2YKQBN/nOTXUmIM3QYt75PPje+CIS1OSHCcRW0uuBhzZ2khOgU0DKK
	lRfrjBfeyFPVi9taiX2x8/b5FfCMuJ8jf1tuTdwBguHg/CzI36Tx5iTvW+ofMccDGAPATlxjweu
	wJ2qp20Oz7UuXA0VWfekQ9o+2fUCplmr6gaY7f/6Sxj5uvpDLgs5gm+0TMUjWIT0GIPREOpY6CQ
	g254oJF7r24Dfzh3Nl2B9/WMj96wXMJsn1lhkz7d1qWeLzTANgw2xvBFnW0CqdTb6mQxqBtH4qQ
	D3AcevtVbeC6AVOJO85JyesUGjXJkaQz9AzHrbQ1wxHXUvGOG8HS4tQhMDawuCooLkWrYVzVW/Q
	4V/YE/ofYvoHc8vLa2XWb97/1RLSnXknnUpralBCmOdBiGGhKtcZPFJM3cIzIiF2a9m0LHg1Vso
	e/wxnYluhNq5jCMrxq9kozkU2PLpXImuBkeddLNA5Rdf3qj90JJYaA6Ad6G3tUTCQA==
X-Received: by 2002:a17:90a:e7ca:b0:3b4:1877:8d30 with SMTP id 98e67ed59e1d1-3b5e06ba868mr9917032a91.62.1796657721762;
        Mon, 07 Dec 2026 07:35:21 -0800 (PST)
Received: from localhost.localdomain ([47.100.192.162])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12db32besm6386383b3a.34.2026.12.07.07.35.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:35:21 -0800 (PST)
From: Yang Wen <anmuxixixi@gmail.com>
To: linkinjeon@kernel.org,
	hyc.lee@gmail.com,
	dxdt@dev.snart.me
Cc: yuezhang.mo@sony.com,
	exfat@lists.linux.dev,
	Yang Wen <anmuxixixi@gmail.com>
Subject: [PATCH v4 1/2] fsck: detect case-insensitive duplicate filenames
Date: Mon,  7 Dec 2026 23:34:47 +0800
Message-Id: <20261207153448.2980208-2-anmuxixixi@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207153448.2980208-1-anmuxixixi@gmail.com>
References: <20261207153448.2980208-1-anmuxixixi@gmail.com>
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

exFAT file names are case-insensitive, but filter_lookup_file() compares
them with memcmp().  This makes fsck miss duplicate names that differ only
in case.

Keep memcmp() as the fast path and fall back to the volume upcase table.
When the table is unavailable, keep exact matching.

With case-insensitive lookup, a regular file named lost+found blocks
creation of the LOST+FOUND recovery directory. On -EEXIST, find an
unused LOST+FOUND-N name, then use that directory for orphan recovery.
Propagate recovery errors to the main fsck path.

In exFAT orphan-recovery tests, Windows CHKDSK created
FOUND.000/FILE0000.CHK when the directory name was unused. When a
file or directory named found.000 already existed, CHKDSK preserved
it and recovered the data into FOUND.001/FILE0000.CHK.

Extend the case-insensitive duplicate-name image with a lost+found
file and an orphan cluster. Check that the original path and the
recovered file both exist after repair.

Signed-off-by: Yang Wen <anmuxixixi@gmail.com>
---
 fsck/fsck.c                                     |   61 +++++++++++++++++------
 lib/exfat_dir.c                                 |   26 +++++++++-
 tests/duplicated_name_casefold/exfat.img.tar.xz |  Bin
 tests/test_fsck.sh                              |   14 +++++
 tests/duplicated_name_casefold/expected_paths   |    2 +
 5 files changed, 85 insertions(+), 18 deletions(-)
 create mode 100644 tests/duplicated_name_casefold/exfat.img.tar.xz
 create mode 100644 tests/duplicated_name_casefold/expected_paths

diff --git a/fsck/fsck.c b/fsck/fsck.c
index 8b2e569b3d5c070665ded3ebd88f4099c5441de2..419abd335516113b59a6bbacdf906294177edb46 100644
--- a/fsck/fsck.c
+++ b/fsck/fsck.c
@@ -1735,13 +1735,14 @@ static int exfat_root_dir_check(struct exfat_fsck *fsck)
 					  &root->dentry_set, &root->dentry_count);
 }
 
-static int read_lostfound(struct exfat *exfat, struct exfat_inode **lostfound)
+static int read_lostfound(struct exfat *exfat, const char *name,
+			  struct exfat_inode **lostfound)
 {
 	struct exfat_lookup_filter filter;
 	struct exfat_inode *inode;
 	int err;
 
-	err = exfat_lookup_file(exfat, exfat->root, "LOST+FOUND", &filter);
+	err = exfat_lookup_file(exfat, exfat->root, name, &filter);
 	if (err)
 		return err;
 
@@ -1764,8 +1765,33 @@ static int read_lostfound(struct exfat *exfat, struct exfat_inode **lostfound)
 	return 0;
 }
 
-/* Create temporary files under LOST+FOUND and assign orphan
- * chains of clusters to these files.
+static int create_lostfound(struct exfat *exfat, char *name, size_t size)
+{
+	struct exfat_lookup_filter filter;
+	unsigned int i;
+	int err;
+
+	err = exfat_create_file(exfat, exfat->root, name, ATTR_SUBDIR);
+	if (err != -EEXIST)
+		return err;
+
+	/* Leave an existing file alone and use an unused directory name. */
+	for (i = 1; i <= INVALID_NAME_NUM_MAX; i++) {
+		snprintf(name, size, "LOST+FOUND-%u", i);
+		err = exfat_lookup_file(exfat, exfat->root, name, &filter);
+		if (err == EOF)
+			return exfat_create_file(exfat, exfat->root, name,
+						 ATTR_SUBDIR);
+		if (err)
+			return err;
+		free(filter.out.dentry_set);
+	}
+
+	return -ENOSPC;
+}
+
+/* Create temporary files under the recovery directory and assign
+ * orphan chains of clusters to these files.
  */
 static int rescue_orphan_clusters(struct exfat_fsck *fsck)
 {
@@ -1777,6 +1803,7 @@ static int rescue_orphan_clusters(struct exfat_fsck *fsck)
 	int err, dcount;
 	unsigned int i;
 	char name[] = "FILE0000000.CHK";
+	char recovery_dir[sizeof("LOST+FOUND-") + 10] = "LOST+FOUND";
 	struct exfat_dentry_loc loc;
 	struct exfat_lookup_filter lf = {
 		.in.type = EXFAT_INVAL,
@@ -1800,30 +1827,29 @@ static int rescue_orphan_clusters(struct exfat_fsck *fsck)
 				EXFAT_FIRST_CLUSTER, &s_clu))
 		return 0;
 
-	err = exfat_create_file(exfat_fsck.exfat,
-				exfat_fsck.exfat->root,
-				"LOST+FOUND",
-				ATTR_SUBDIR);
+	err = create_lostfound(exfat, recovery_dir, sizeof(recovery_dir));
 	if (err) {
-		exfat_err("failed to create LOST+FOUND directory\n");
+		exfat_err("failed to create recovery directory %s\n",
+			  recovery_dir);
 		return err;
 	}
 
-	if (exfat_fsync(exfat_fsck.exfat->blk_dev->dev_fd) != 0) {
+	if (exfat_fsync(exfat->blk_dev->dev_fd) != 0) {
 		exfat_err("failed to sync()\n");
 		return -EIO;
 	}
 
-	err = read_lostfound(exfat, &lostfound);
+	err = read_lostfound(exfat, recovery_dir, &lostfound);
 	if (err) {
-		exfat_err("failed to find LOST+FOUND\n");
+		exfat_err("failed to find recovery directory %s\n", recovery_dir);
 		return err;
 	}
 
-	/* get the last empty region of LOST+FOUND */
+	/* Get the last empty region of the recovery directory. */
 	err = exfat_lookup_dentry_set(exfat, lostfound, &lf);
 	if (err && err != EOF) {
-		exfat_err("failed to find the last empty slot in LOST+FOUND\n");
+		exfat_err("failed to find the last empty slot in %s\n",
+			  recovery_dir);
 		goto out;
 	}
 
@@ -1834,7 +1860,8 @@ static int rescue_orphan_clusters(struct exfat_fsck *fsck)
 	/* build a template dentry set */
 	err = exfat_build_file_dentry_set(exfat, name, 0, &dset, &dcount);
 	if (err) {
-		exfat_err("failed to create a temporary file in LOST+FOUND\n");
+		exfat_err("failed to create a temporary file in %s\n",
+			  recovery_dir);
 		goto out;
 	}
 	dset[1].dentry.stream.flags |= EXFAT_SF_CONTIGUOUS;
@@ -2260,7 +2287,9 @@ int main(int argc, char * const argv[])
 		goto out;
 
 	if (exfat_fsck.options & FSCK_OPTS_RESCUE_CLUS) {
-		rescue_orphan_clusters(&exfat_fsck);
+		ret = rescue_orphan_clusters(&exfat_fsck);
+		if (ret)
+			goto out;
 		exfat_fsck.dirty = true;
 		exfat_fsck.dirty_fat = true;
 	}
diff --git a/lib/exfat_dir.c b/lib/exfat_dir.c
index 9b63b04bef5a7355e99858ba4bf76907ff170622..bcea7f4c10e778043be8aa01da4d0d596b343740 100644
--- a/lib/exfat_dir.c
+++ b/lib/exfat_dir.c
@@ -551,6 +551,7 @@ static int filter_lookup_file(struct exfat_de_iter *de_iter,
 
 	for (i = 2; i <= file_de->dentry.file.num_ext && name_len > 0; i++) {
 		int len;
+		int j;
 
 		retval = exfat_de_iter_get(de_iter, i, &name_de);
 		if (retval || name_de->type != EXFAT_NAME)
@@ -558,8 +559,29 @@ static int filter_lookup_file(struct exfat_de_iter *de_iter,
 
 		len = MIN(name_len + 1, ENTRY_NAME_MAX);
 		if (memcmp(name_de->dentry.name.unicode_0_14,
-			   name, len * 2) != 0)
-			return 1;
+			   name, len * sizeof(*name)) != 0) {
+			if (!de_iter->exfat->upcase_table)
+				return 1;
+
+			__le16 dentry_name[ENTRY_NAME_MAX];
+			memcpy(dentry_name, name_de->dentry.name.unicode_0_14,
+			       sizeof(dentry_name));
+			/*
+			 * exFAT file names are case-insensitive according to the
+			 * volume upcase table. Keep the exact comparison as the fast
+			 * path, then compare the canonical characters when the on-disk
+			 * spelling differs.
+			 */
+			for (j = 0; j < len; j++) {
+				__u16 dentry_ch = de_iter->exfat->upcase_table[
+					le16_to_cpu(dentry_name[j])];
+				__u16 name_ch = de_iter->exfat->upcase_table[
+					le16_to_cpu(name[j])];
+
+				if (dentry_ch != name_ch)
+					return 1;
+			}
+		}
 
 		name += len;
 		name_len -= len;
diff --git a/tests/duplicated_name_casefold/exfat.img.tar.xz b/tests/duplicated_name_casefold/exfat.img.tar.xz
new file mode 100644
index 0000000000000000000000000000000000000000..4c8659722453d9e591f4be8cf79cf5913b8fbdf0
GIT binary patch
literal 3932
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
TgFez7&4cbYg#R-V+uHpX?a7l_

literal 0
HcmV?d00001

diff --git a/tests/test_fsck.sh b/tests/test_fsck.sh
index b911fc5221740315aee7c6edec45a1c2c7397281..18e8f56004cb6be9709a03f50f13f9817386aaa7 100755
--- a/tests/test_fsck.sh
+++ b/tests/test_fsck.sh
@@ -5,6 +5,7 @@ NEED_LOOPDEV=$2
 IMAGE_FILE=exfat.img
 FSCK_PROG=${FSCK1:-"fsck.exfat"}
 FSCK_PROG_2=${FSCK2:-"fsck.exfat"}
+DUMP_PROG=${DUMP:-"dump.exfat"}
 FSCK_OPTS="-y -s"
 PASS_COUNT=0
 
@@ -91,6 +92,19 @@ for TESTCASE in ${TESTCASE_LIST[*]}; do
 		cleanup
 	fi
 
+	# Verify paths expected to exist after repair.
+	if [ -f "${TESTCASE}/expected_paths" ]; then
+		while IFS= read -r path; do
+			if ! "$DUMP_PROG" -d "$path" "$DEV_FILE" >/dev/null; then
+				echo "Failed to verify $path after repairing ${TESTCASE}"
+				if [ "$NEED_LOOPDEV" ]; then
+					losetup -d "${DEV_FILE}"
+				fi
+				cleanup
+			fi
+		done < "${TESTCASE}/expected_paths"
+	fi
+
 	echo ""
 	echo "Passed ${TESTCASE}"
 	PASS_COUNT=$((PASS_COUNT + 1))
diff --git a/tests/duplicated_name_casefold/expected_paths b/tests/duplicated_name_casefold/expected_paths
new file mode 100644
index 0000000000000000000000000000000000000000..f081d26b88b5b5c5ca33850c1d8119d8ce50e70b
--- /dev/null
+++ b/tests/duplicated_name_casefold/expected_paths
@@ -0,0 +1,2 @@
+/lost+found
+/LOST+FOUND-1/FILE0000000.CHK

-- 
2.34.1
