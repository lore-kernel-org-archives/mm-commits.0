Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942461;
	b=Q+e6nLBnuylUu9wfOV0p/LFIOOxBnpw0eoSaY0b/iQBprCYp33Z+Dhk1vyeQ0YSc4nId
	 jW0dDR2jZMkoX1uaNk6d5UVjcON5EhN5X/1SVhV3kmqlI3c7YiWqqFdJa23NMzYdTLsd5
	 4V80OPz+9Ii0v1QNfSjyf7Kv8sYiS8hvrbLO16ggZlTWd4o2S103+l/jM/bE0F0Cjj+QO
	 8qS6D86D+99VP+2brMJl8BY1mYkshA9/u2NGBYk2wwtoqs+pftXvvNgLB34ItuyzZ10zR
	 o4vJco0hcYgeuyrUiNbLP5BuLqVXeqHF5Num5K3LieL+OmE+lHg1IVqndqwuIz+6LYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942461;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=I+cgk3IHSM3lU+Pz7VRiDjrlVvnRsa2FvHtBeDraJeU=;
	b=yXCyVaqeNGH1gGBrz2JIQHEtEqWkIFe99q8XRK0vZpspkHp6cEaZ0sx8Z0Iqj0rhbrCY
	 KithWiZ0JbXUXuhxj9kSGtVauTJm7ynnRMca/5itGhwONK4xmuoOIcQYFNgK/91po6aoN
	 sdPhuxHGEDxnrYU5C2bW4134av3L8EB6zcoCAHwN//nhX8+SsZy4cQOAt0/yf6193CTdw
	 zeP2rNz7BvQkJkWRy8JvVdNxsN/tJyHE9Ga2B/1/nbfionQ9VCa8rNkvixDQ7s5d5A5BO
	 0jwg8jAujKdRwJDUYNpewZSlgXo8pW00fnJVjkm/xUaXsrRbZN+u/n66TZZEwDQbNkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=e3CaagSR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 427E0606A31D
	for <mm-commits@vger.kernel.org>; Thu, 10 Dec 2026 22:41:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=e3CaagSR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C14E1F0092B;
	Thu, 10 Dec 2026 22:41:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796942461;
	bh=I+cgk3IHSM3lU+Pz7VRiDjrlVvnRsa2FvHtBeDraJeU=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=e3CaagSRIPX5H0iT3ZDQZzXLS6WrS12IiySLAPmAT+6a2iNZ32wXhXDE5JTzGGQtW
	 OfYVnkfpAjMWluWxBqDaCn9+J9M4pXpCTCt6j23oIpKPEVOSQPba4NJEZE/HGoIBCM
	 RzfWfLMikaVGfkSim8BEHnQjPD/n/W2TGzR9lc8Y=
Date: Thu, 10 Dec 2026 14:41:00 -0800
To: mm-commits@vger.kernel.org,roman.gushchin@linux.dev,qi.zheng@linux.dev,
	muchun.song@linux.dev,david@fromorbit.com,wangxuewen@kylinos.cn,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261123055020.287151-1-wangxuewen_ky@163.com>
References: <20261123055020.287151-1-wangxuewen_ky@163.com>
Subject: [merged mm-stable] mm-shrinker-stop-counting-when-the-seq-buffer-overflows.patch removed from -mm tree
Message-Id: <20261210224101.0C14E1F0092B@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm: shrinker: stop counting when the seq buffer overflows
has been removed from the -mm tree.  Its filename was
     mm-shrinker-stop-counting-when-the-seq-buffer-overflows.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Xuewen Wang <wangxuewen@kylinos.cn>
Subject: mm: shrinker: stop counting when the seq buffer overflows
Date: Mon, 23 Nov 2026 13:50:20 +0800

The shrinker debugfs count file uses single_open(), so all memcg rows
belong to one seq_file record.  When the buffer overflows, seq_file grows
it and retries the entire record.  Queries for subsequent memcgs in an
overflowing pass cannot contribute to the final output.

Stop the traversal once seq_has_overflowed() is true, using the existing
mem_cgroup_iter_break() path to release the current memcg reference. 
Check for pending signals first to preserve the existing -EINTR priority. 
Leave the overflow state intact and return zero on overflow so seq_file
can grow the buffer and retry.

Tested in a single-node KVM guest with 1024 cgroups each caching 16
ordinary files on ext4.  Output remained 8865 bytes with three show
attempts.  Count callbacks fell from 3075 to 2472 (19.6%).  Six fresh
guests per variant each performed 101 full reads with no probes
registered.  The median of guest medians fell from 127.8 us to 114.0 us
(10.7%, about 13.7 us per read).

Link: https://patch.msgid.link/20261123055020.287151-1-wangxuewen_ky@163.com
Signed-off-by: Xuewen Wang <wangxuewen@kylinos.cn>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Qi Zheng <qi.zheng@linux.dev>
Cc: Dave Chinner <david@fromorbit.com>
Cc: Roman Gushchin <roman.gushchin@linux.dev>
Cc: Muchun Song <muchun.song@linux.dev>

 mm/shrinker_debug.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/mm/shrinker_debug.c~mm-shrinker-stop-counting-when-the-seq-buffer-overflows
+++ a/mm/shrinker_debug.c
@@ -84,6 +84,11 @@ static int shrinker_debugfs_count_show(s
 			ret = -EINTR;
 			break;
 		}
+
+		if (seq_has_overflowed(m)) {
+			mem_cgroup_iter_break(NULL, memcg);
+			break;
+		}
 	} while ((memcg = mem_cgroup_iter(NULL, memcg, NULL)) != NULL);
 
 	kfree(count_per_node);
_

Patches currently in -mm which might be from wangxuewen@kylinos.cn are

tools-mm-page-types-flush-pending-idle-bitmap-bits-after-walking.patch
lib-test_vmalloc-check-vrealloc-page-counts-and-data-ranges.patch

