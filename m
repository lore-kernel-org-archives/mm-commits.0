Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942399;
	b=bqElgF+6uRR/Sh+HLhWck6sxij5WLSyXog1nAqaqGhNCKqnBpmFl9koVr1/SU8gzA82C
	 RPFHWLOb2HlbdM+2sRfZJsgJAf5VXM1Ptq/7qfQMOMoiEgsURLV0JG1K4EvUV/1Rge+FG
	 /a6oVufJpatSZJuxTCaMHbvUgii5P9SbWmLNkeIq9PT+U3iYay4tY8MlvYOmJT98ybnqR
	 AmzBrEIjlIhq+PtmY2EBSfWq9m4Ku5rnfpxqnwYTKGr7DIKHiI6qCtnPormkIt0jHfWaO
	 jXEtgsiOO82tqoVq3JKTM6x/22oBW/iDSkM2CgrXfF5PLkIWueFntUYdTrQhqMP7Wtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942399;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=FDWJpJNqGWbZ/AmU0aiTdBh6e/KPD/pc9CDQzB1nokM=;
	b=o+GpxVNzIvpssyEZQYRUhVdA+crnR54O6miXEQgBnF7ZOfLrBljvruRJLeN6cL6f5nWk
	 A+Oy5Hx63EIHmgq4PhkseLiUjT7r2jvUFAkt5D41u5uVnEdJnqPqb5llI1VV3hfhA0AdS
	 Q6zfNnThwxw5yUx4138ndm3AngGx8oW0+3C6aeCwr6sVmK2T/dA9mwGuXs6okkVXtLKjw
	 T6dksnqqlcVCPM7EKXQTj0FOsWh0l5RIH4vzWOcS3SGapr56t/VDU3dShX4RuTHHgBPf5
	 nyZp6I+uBrmIjHfZxKSsUphWcq2HUdtxXDxkDvL/7SkX1XIEaUV+SlpXPN5tR549h7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b="wOMc/Rv/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BDA606A31A
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:39:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=wOMc/Rv/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9D45E1F00A06;
	Thu, 10 Dec 2026 22:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942399;
	bh=FDWJpJNqGWbZ/AmU0aiTdBh6e/KPD/pc9CDQzB1nokM=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=wOMc/Rv/MNgFQwCAkAV+yqcspOXt1AjYHkEWKVM+1UOVZXTnecMY+2hJKZUt9bkk4
	 skvPGDq+5MKbuhr6WxXafG7ymnS9BS2M4o6A9qgs0uXuJeg56AiuLwkY8vLjIoIYYD
	 Cm3YLAFnt/R9s56hyDuuPmN3IbWvZVOPss7Yrnko=
Date: Thu, 10 Dec 2026 14:39:59 -0800
To: mm-commits@vger.kernel.org,vbabka@kernel.org,surenb@google.com,
	rppt@kernel.org,mhocko@suse.com,ljs@kernel.org,liam@infradead.org,
	elkin@google.com,david@kernel.org,irogers@google.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261119170517.1515872-1-irogers@google.com>
References: <20261119170517.1515872-1-irogers@google.com>
Subject: [merged mm-stable] mm-backing-dev-pass-%s-format-string-to-device_create-in-bdi_register_va.patch removed from -mm tree
Message-Id: <20261210223959.9D45E1F00A06@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/backing-dev: pass "%s" format string to device_create() in bdi_register_va()
has been removed from the -mm tree.  Its filename was
     mm-backing-dev-pass-%s-format-string-to-device_create-in-bdi_register_va.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Ian Rogers <irogers@google.com>
Subject: mm/backing-dev: pass "%s" format string to device_create() in bdi_register_va()
Date: Thu, 19 Nov 2026 09:05:17 -0800

bdi_register_va() formats (fmt, args) into bdi->dev_name via vsnprintf()
and then passes bdi->dev_name directly as the format string argument to
device_create(), causing vsnprintf() to run a second time on the already
formatted device name with no variadic arguments.  If a caller formats an
identifier containing '%', device_create() interprets it as format
specifiers and reads arbitrary stack slots.

Pass "%s", bdi->dev_name to device_create().

Found via an x86_64 LLVM=1 (Clang 21.1.8) allyesconfig audit with
-Wformat-security enabled; fix and changelog drafted with an AI coding
assistant.  Build-tested under LLVM=1 W=1 and -Wformat-security; not
runtime-tested with '%' in backing-device names.

Link: https://patch.msgid.link/20261119170517.1515872-1-irogers@google.com
Fixes: 6bd87eec23cb ("bdi: add a ->dev_name field to struct backing_dev_info")
Signed-off-by: Ian Rogers <irogers@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Acked-by: Lorenzo Stoakes (ARM) <ljs@kernel.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Liam R. Howlett <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Cc: Elkin Cruz <elkin@google.com>

 mm/backing-dev.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/mm/backing-dev.c~mm-backing-dev-pass-%s-format-string-to-device_create-in-bdi_register_va
+++ a/mm/backing-dev.c
@@ -1097,7 +1097,8 @@ int bdi_register_va(struct backing_dev_i
 		return 0;
 
 	vsnprintf(bdi->dev_name, sizeof(bdi->dev_name), fmt, args);
-	dev = device_create(&bdi_class, NULL, MKDEV(0, 0), bdi, bdi->dev_name);
+	dev = device_create(&bdi_class, NULL, MKDEV(0, 0), bdi, "%s",
+			    bdi->dev_name);
 	if (IS_ERR(dev))
 		return PTR_ERR(dev);
 
_

Patches currently in -mm which might be from irogers@google.com are


