Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065504;
	b=KXA3CrU/x3UnwSg4vQQq/py1vHjasd039tJew/0SmIgCJd7EVJL0tELwPthP1N6izduU
	 8UocSTxPTneiBnOfA7ATTnk/Hwq7BsyiWyTceXGV8vpxI7FMd+/LcRE72cMcrEOhtWspJ
	 rLgwylFZbN17O5g6IUvvvXizxCVXX8cMfWlTLaW99LcB91MQo2vr+CWZoViRlHEHAE+S/
	 XpNSyLe+xumNMfLB71kYzJ2ACdLKCOjbl+tG8DLQLpZHcKovJSr06+fHRz7yZQe+FEzlL
	 +4Ly4aQz8bAJa9Zh8A3FrdwRG1sZuWJIU+dYmRtB6u8krpGsmxKSA3RzisNXk1alVvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065504;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=WhaojfDKU0WypGahIgQPd5hrfxfde/4DgydcVAXtPTc=;
	b=wvgLVdvcex/yCynkxYXwjce/8YHp5lqDVn83kTPtlOH9ytndxpBRKq6A5UVH/n1Jkxoa
	 qZQp45INFmmBPIMegrgoaw7THE/+b7lpqoZs4o9c5e7+CPOPNv3fVNodYVga9Q0J1ssui
	 uwWA2/O2pj9iKYEr7v7F0c1qV9zyITHROCz6/GLrCa6T8YtjqNlDmgUXZnEI0lBJoZiyO
	 5HzVI0rg4Bno1/NJ/08k/RmChNid/sslDQuc3xitQSfcNoK9FXQxeHiLbwfNCb2Q7IDGE
	 toyeHMFzTBPu56PpvjSlfMFV+aDBN6kHdVqMRMv6KJXBf84koeMzy4YdGWA4IT0f4Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tfZepTMz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66EDB606A32E
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=tfZepTMz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDD4E1F00936;
	Sat, 12 Dec 2026 08:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065504;
	bh=WhaojfDKU0WypGahIgQPd5hrfxfde/4DgydcVAXtPTc=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=tfZepTMzt2HOE6i28i77hEHcFyXSFbA/AFM6o//QyHPuuguPBohNCBhyV0Mb/HMgh
	 45fLzrFsT52rl6WTQUkoPdbjGi3iDhB2ercTaz9OiAA5+MWY39trkzkHf19nXHxE2S
	 vqnvh7b2JjG3XUpjbNneCUX4hz2hpLcmJeBxYZKM=
Date: Sat, 12 Dec 2026 00:51:43 -0800
To: mm-commits@vger.kernel.org,lienze@kylinos.cn,lianux.mm@gmail.com,
	jm5905938@gmail.com,enze.li@linux.dev,sj@kernel.org,akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261129190152.89889-2-sj@kernel.org>
References: <20261129190152.89889-2-sj@kernel.org>
Subject: [merged mm-stable] mm-damon-sysfs-define-damon_sysfs_cmd_name-type-and-array.patch removed from -mm tree
Message-Id: <20261212085143.DDD4E1F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/damon/sysfs: define damon_sysfs_cmd_name type and array
has been removed from the -mm tree.  Its filename was
     mm-damon-sysfs-define-damon_sysfs_cmd_name-type-and-array.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: SJ Park <sj@kernel.org>
Subject: mm/damon/sysfs: define damon_sysfs_cmd_name type and array
Date: Sun, 29 Nov 2026 11:01:48 -0800

Patch series "mm/damon/sysfs: refactor state input matching".

DAMON sysfs interface uses an array of strings, damon_sysfs_cmd_strs,
for kdamond state file input matching.  The array has expected input
strings in an order that matches that of enum damon_sysfs_cmd.

It is easy to mistakenly make the order broken.  Other file input
handling functions use dedicated structs for such matching.  Use the
pattern for kdamond state file.

Define a dedicated struct for the matching, and an array of the structs
for the existing inputs, via patch 1.  Change kdamond state file write
and read handling functions to use the array of the new struct, via
patches 2 and 3.  Finally, remove the input string array,
damon_sysfs_cmd_strs, which is no more being used, via patch 4.


This patch (of 4):

Define a new struct for kdamond state file user input handling.  The
struct explains what user inputs are for what kdamond commands.  Define
an array of the structs for all existing inputs.

Link: https://lore.kernel.org/20261129190152.89889-1-sj@kernel.org
Link: https://patch.msgid.link/20261129190152.89889-2-sj@kernel.org
Signed-off-by: SJ Park <sj@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Aveline Noir <jm5905938@gmail.com>
Reviewed-by: Enze Li <lienze@kylinos.cn>
Reviewed-by: Lian Wang <lianux.mm@gmail.com>
Cc: Enze Li <enze.li@linux.dev>

 mm/damon/sysfs.c |   48 +++++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 48 insertions(+)

--- a/mm/damon/sysfs.c~mm-damon-sysfs-define-damon_sysfs_cmd_name-type-and-array
+++ a/mm/damon/sysfs.c
@@ -2254,6 +2254,54 @@ static const char * const damon_sysfs_cm
 	"update_tuned_intervals",
 };
 
+struct damon_sysfs_cmd_name {
+	enum damon_sysfs_cmd cmd;
+	char *name;
+};
+
+static const struct damon_sysfs_cmd_name damon_sysfs_cmd_names[] = {
+	{
+		.cmd = DAMON_SYSFS_CMD_ON,
+		.name = "on",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_OFF,
+		.name = "off",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_COMMIT,
+		.name = "commit",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_COMMIT_SCHEMES_QUOTA_GOALS,
+		.name = "commit_schemes_quota_goals",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_STATS,
+		.name = "update_schemes_stats",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_TRIED_BYTES,
+		.name = "update_schemes_tried_bytes",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_TRIED_REGIONS,
+		.name = "update_schemes_tried_regions",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_CLEAR_SCHEMES_TRIED_REGIONS,
+		.name = "clear_schemes_tried_regions",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_SCHEMES_EFFECTIVE_QUOTAS,
+		.name = "update_schemes_effective_quotas",
+	},
+	{
+		.cmd = DAMON_SYSFS_CMD_UPDATE_TUNED_INTERVALS,
+		.name = "update_tuned_intervals",
+	},
+};
+
 static ssize_t state_show(struct kobject *kobj, struct kobj_attribute *attr,
 		char *buf)
 {
_

Patches currently in -mm which might be from sj@kernel.org are

mm-damon-core-use-pfns-covered-physical-addresses-for-eligible_mem_bp.patch
mm-damon-paddr-return-pfns-covered-address-from-damon_pa_phys_addr.patch

