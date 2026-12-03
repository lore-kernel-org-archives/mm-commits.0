Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796335277;
	b=nmRYBCZrBd4bcMwQkmMWsPca1P2Wh8IlZz9eA2iGRhmvpO9wsqsHE9YR/sdqNiZJcpDK
	 ATqKF2+6RsA6C7KIBPAnndt1GdonWAHrVPfwhFfH4LKhlQyBZWrN5CoKZ89RevAMjMFic
	 bnIgDPaWtuqvv2P9Ru0Zvn/coVy7yfxmdjD44onhQcyhIxJuSfJSXvTV3ZEo3pd8fBNiU
	 RFgtUF+TMvv+F54HVXoDT11KlRjO3Mxa4e1kUmgl49XHYkzGpIc8O+ULbB4xhCpauhUIP
	 jAJxoDw4HTwQiQ/dHM4K2EgzJVnS/d4M4I4521CyXoR8tRr+os5qviJZ1V5wKcJyODw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796335277;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-Id:X-Mailer:
	 Mime-Version:Content-Type:Content-Transfer-Encoding;
	bh=t9BW+hn1ShEStTt64l0G8QqmA+zLqFqWGNXarifyuis=;
	b=axg5xwOxZBJ9Gsp1q9py4AdOM4OsOA3n3orzRQ32PKJmIW46xf72Ye2HVTKwzsbar//8
	 sJici7s0GxPPLu6s8p+GOh7+BfQakW6HmUnZtDP0/3Fqj3Su17zMf96H/CkkA/15en05c
	 lJJ32aTnuIBf8smk1b2Tugjzxcgj2Ov4uSxJ/SXIfpGYJK+MX4x0jxm4+mL0pG8ypSvz4
	 FcRGSAbTNdBG1aVqa2pR0I5LfLb8G8dMqI2JTeAww0tSlr7k4pXahjPV1y7dGaY4nUbYX
	 i+u7G3Z6gaTBPHWHYAtmO3twL3sOMRgh99EyLQeyW8RRmujgpiqaY4yJ6NTEDo5qmNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=otlAGwvK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71C04606A32F;
	Thu,  3 Dec 2026 22:01:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=otlAGwvK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AC3881F00A05;
	Thu,  3 Dec 2026 22:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1796335276;
	bh=t9BW+hn1ShEStTt64l0G8QqmA+zLqFqWGNXarifyuis=;
	h=Date:From:To:Cc:Subject;
	b=otlAGwvKc4bhq6S761k5ItdWPeen4nFDoz8pcyaUKzANiZjqfECemzUjUnrxHgMwS
	 382iWDMKM5C+Xi2mAjxEnoNHOGBCN9pkJAcEST6cycj9PCXCp+QeTdl9aT4M9pWzNU
	 G4GCYrL5jTAkz7dxNm8PZiW6uEtFoMw5HMSfga/Q=
Date: Thu, 3 Dec 2026 14:01:16 -0800
From: Andrew Morton <akpm@linux-foundation.org>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: linux-mm@kvack.org, mm-commits@vger.kernel.org,
 linux-kernel@vger.kernel.org, David Hildenbrand <david@kernel.org>
Subject: [GIT PULL] MM  hotfixes for 7.4-rc6
Message-Id: <20261203140116.163f7c5d1373ef130e16eeed@linux-foundation.org>
X-Mailer: Sylpheed 3.7.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit


Linus, please merge this batch of hotfixes, thanks.


The following changes since commit 6cce17ffe54a9fdcadbadfd59c00de7ac2cba25d:

  Merge tag 'staging-7.4-rc5' of git://git.kernel.org/pub/scm/linux/kernel/git/gregkh/staging (2026-11-27 11:36:48 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm tags/mm-hotfixes-stable-2026-12-03-13-49

for you to fetch changes up to 858187069c7923cadd022db0fdbc563a57720287:

  mm/hugetlb: charge the copy made at fork to the parent (2026-12-01 19:47:12 -0800)

----------------------------------------------------------------
mm.git review status for linus..mm-hotfixes-stable

Everything:

Total patches:       15
Fixes: tags:         14
cc:stable patches:   13
Reviews/patch:       1.87
Reviewed rate:       80%

Excluding DAMON:

Total patches:       9
Fixes: tags:         8
cc:stable patches:   7
Reviews/patch:       2.78
Reviewed rate:       100%

Summary of patch series in this merge:

- "mm/damon: three fixes for idle_time overflow and damos_walk()
  hang" (SJ Park):

  Fix a DAMOS walk which can wait forever when watermarks disable all
  schemes. Preserve watermark activation state across scheme commits
  and fix 32-bit idle-time statistics after about 36 minutes.

Summary of the 12 singletons in this merge:

Swapoff now drops a large swap-in folio which was never mapped, instead
of leaving it for a later fault to trip a kernel BUG. cachestat() returns
zeros for DAX files rather than mistaking DAX entries for workingset
shadows and crashing. HMM returns the right subpage of a device-private
PMD; the old offset could give a GPU the wrong application data, and
Nouveau could select a page before the folio.

Dropping an mm from the VMA read path is deferred so a BPF VMA iterator
cannot deadlock while a page-table lock is held. Hugetlb folios copied
at fork are charged to the parent's memcg, which is the one the child
belongs to at that point. A swap header with multiple bad pages no
longer trips UBSAN bounds checking during swapon. Failed cgroup creation
no longer permanently consumes one of memcg's private IDs.

Make kdamond freezable so DAMOS cannot reclaim or migrate memory while
a hibernation image is copied. Fix incomplete DAMOS walk results after
a cancelled walk, and avoid counting regions rejected by core filters
as failed quota attempts. Move lengthy vmap drain work to dedicated
unbound workqueues. An overflowing page-aligned msync() length now
returns -ENOMEM instead of reporting success.

----------------------------------------------------------------
Aveline Noir (1):
      mm/hmm: account for subpage offsets in device-private PMDs

David Carlier (1):
      mm/damon/stat: avoid 32-bit overflow in idle time milliseconds

David Hildenbrand (Arm) (1):
      mm/hugetlb: charge the copy made at fork to the parent

Henry Martin (1):
      mm: report all-zero cachestat for DAX mappings

Kalesh Singh (1):
      mm: swap: make swap_header badpages a flexible array

Lorenzo Stoakes (ARM) (2):
      mm/msync: return -ENOMEM if page-aligned length overflows
      mm/vma: drop mm asynchronously in vma_start_read()

Mani Tofigh (1):
      mm/swapfile: drop a large unmapped swap-in folio in unuse_pte()

SJ Park (3):
      mm/damon/core: make kdamond freezable
      mm/damon/core: cleanup damos->walk_completed in damos_walk_cancel()
      mm/damon/core: do not update stat for core filter rejecting region

Shakeel Butt (1):
      memcg: free the private ID of a memcg that never comes online

Uladzislau Rezki (Sony) (1):
      mm/vmalloc: use dedicated unbound workqueues for vmap drain

Yifan Feng (2):
      mm/damon/core: fix damos_walk() hang with zero watermarks interval
      mm/damon/core: do not overwrite wmarks.activated in damos_commit()

 include/linux/cgroup.h |  5 ++++
 include/linux/swap.h   |  2 +-
 kernel/fork.c          | 16 ----------
 mm/damon/core.c        | 26 ++++++++++++++---
 mm/damon/stat.c        |  4 +--
 mm/filemap.c           |  8 +++--
 mm/hmm.c               |  3 +-
 mm/hugetlb.c           | 26 ++++++++++++++---
 mm/internal.h          |  3 ++
 mm/memcontrol.c        |  7 +++++
 mm/memory.c            | 13 +++------
 mm/mmap_lock.c         | 25 ++++++++++++----
 mm/msync.c             | 10 +++----
 mm/swap.h              | 10 +++++++
 mm/swapfile.c          |  9 ++++++
 mm/vmalloc.c           | 79 +++++++++++++++++++++++++++++++++-----------------
 16 files changed, 169 insertions(+), 77 deletions(-)

