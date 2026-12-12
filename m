Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797065558;
	b=NwVFcRMhQlkV+RiopS617fn1eSgpvhHrhcQHp4T/bwzyVIxX848YbvvAyWJe0BeO+zQ1
	 3VSV4sCVkJnQsYDcJfawzQCIySxnqJAiD6tf3AT/tuRMfhx0DJUQ5wPKCbx+YZ1X5fJ0T
	 nM+AoP2zjjDr1uI8GncBo7kn7sSdMLJeWeJI7um/UUnlVeGOuA7P/ct5/4Kh/yMVqhuPa
	 oUIz1OUpnmCYSdeILkeRn76p7aBlFMmNwCLYh2yvZ/OgtYe3l3EktaaBg8n/2HDz/CgTp
	 uHgtyijxk3M/XBZSHqlVzEFbPUsZCBY+JherUmty/DcfEUVoQ0mZ00oEtveNBHPJigw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797065558;
	h=Received:DKIM-Signature:Date:To:From:In-Reply-To:References:Subject:
	 Message-Id;
	bh=DXJXOr8KEYbPA/eKDsOQ4Ai4+yEhuFQtBL6VETPuPQw=;
	b=UCri4gAFWNlySj3bHyXJRy1JQm8BCwWyazZoUhyiUiky0/hQc9Q5kOKLCTE4SUE9aWl3
	 Kf6r71N60SM7erIWKjjFE+UGDED/oNU9p7yk/GHaEwJBkfDNM0HLGIBBTf+5MY7tIyyfu
	 q52YnmVgL68+DyRIIx/gQ3J0le2uuxT8NFo/9fMjSlB+JSEmeHuF20ta27JzwG50qNIq6
	 FvluUHQbLc0Y1VoYsV3ue/qvs7xpyG7pTErORcYd3jsZK6I+i8Theq1SKgGq8jaIBY/Ki
	 D4AFiF1Yt0Sm7xOFw1uQV3LXcMi673Eaj09KLaX/4B4nPZ6yOKDYOb1WsOhs2RiP5QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eByD6ztL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86794606A325
	for <mm-commits@vger.kernel.org>; Sat, 12 Dec 2026 08:52:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=eByD6ztL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D8861F00936;
	Sat, 12 Dec 2026 08:52:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797065558;
	bh=DXJXOr8KEYbPA/eKDsOQ4Ai4+yEhuFQtBL6VETPuPQw=;
	h=Date:To:From:In-Reply-To:References:Subject;
	b=eByD6ztLGegp7f6QngaexzGKtKxkzsleTo/VClF6oLm9YPRlBrIQhGGr4WUh/MLPh
	 Vh3XVGfUR+RTDtPB6wfBj8gCbCeBmrphy51OD+smuveeYrmqGT+7nfjA8Toa303Y1q
	 ymUm5pV26gY6p/ccj4zzO8PPY+4ITOPpvrkze66Q=
Date: Sat, 12 Dec 2026 00:52:37 -0800
To: mm-commits@vger.kernel.org,thomas.hellstrom@linux.intel.com,
	skinsburskii@gmail.com,matthew.brost@intel.com,leon@kernel.org,
	jgg@nvidia.com,apopple@nvidia.com,nitin.r.gote@intel.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
In-Reply-To: <20261201130627.3544416-2-nitin.r.gote@intel.com>
References: <20261201130627.3544416-2-nitin.r.gote@intel.com>
Subject: [merged mm-stable] mm-hmm-fix-premature-ebusy-in-hmm_range_fault_unlocked_timeout.patch removed from -mm tree
Message-Id: <20261212085238.4D8861F00936@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()
has been removed from the -mm tree.  Its filename was
     mm-hmm-fix-premature-ebusy-in-hmm_range_fault_unlocked_timeout.patch

This patch was dropped because it was merged into the mm-stable branch
of git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm

------------------------------------------------------
From: Nitin Gote <nitin.r.gote@intel.com>
Subject: mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()
Date: Tue,  1 Dec 2026 18:36:28 +0530

hmm_range_fault_unlocked_timeout() starts its retry deadline before
mmu_interval_read_begin() and mmap_read_lock_killable(), and checks it
before calling hmm_range_fault_locked().  Both calls can sleep for a long
time if another thread is invalidating or holds mmap_lock for write. 
Today, if that sleep is longer than the timeout, we return -EBUSY without
even trying the fault, although nothing invalidated our range.

This is seen with igt@xe_exec_threads@threads-hang-*userptr-invalidate*:
one thread's mmap(MAP_FIXED) holds mmap_lock for write while the xe
notifier waits for a hung job to time out.  Another thread repinning its
own userptr waits behind it for more than HMM_RANGE_DEFAULT_TIMEOUT, and
DRM_IOCTL_XE_EXEC fails with -EBUSY:

  xe/xe_ioctl-CRITICAL: Failed assertion: __xe_exec(fd, exec) == 0
  xe/xe_ioctl-CRITICAL: error: -16 != 0

Time spent waiting in mmu_interval_read_begin() and
mmap_read_lock_killable() still counts toward the deadline, but only check
for expiry after hmm_range_fault_locked() returns -EBUSY with mmap_lock
still held, i.e.  after an actual invalidation collision.  A long wait
therefore no longer fails on its own; the fault is always attempted at
least once.  The deadline is still reset when a fault drops mmap_lock.

For drm_gpusvm_get_pages() this restores the behaviour of the open-coded
loop the helper replaced, which only checked the deadline after
hmm_range_fault() returned -EBUSY.

Link: https://patch.msgid.link/20261201130627.3544416-2-nitin.r.gote@intel.com
Fixes: 121170831228 ("mm/hmm: add hmm_range_fault_unlocked_timeout() for mmap lock-drop support")
Signed-off-by: Nitin Gote <nitin.r.gote@intel.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9096
Reviewed-by: Stanislav Kinsburskii <skinsburskii@gmail.com>
Reviewed-by: Jason Gunthorpe <jgg@nvidia.com>
Reviewed-by: Alistair Popple <apopple@nvidia.com>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellstrom <thomas.hellstrom@linux.intel.com>

 mm/hmm.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/mm/hmm.c~mm-hmm-fix-premature-ebusy-in-hmm_range_fault_unlocked_timeout
+++ a/mm/hmm.c
@@ -819,15 +819,15 @@ int hmm_range_fault_unlocked_timeout(str
 			return -EFAULT;
 		}
 
-		if (timeout && time_after(jiffies, deadline)) {
-			mmap_read_unlock(mm);
-			return -EBUSY;
-		}
-
 		locked = true;
 		ret = hmm_range_fault_locked(range, &locked);
-		if (locked)
+		if (locked) {
 			mmap_read_unlock(mm);
+			/* Only act on an expired deadline after an invalidation collision */
+			if (ret == -EBUSY && timeout &&
+			    time_after(jiffies, deadline))
+				return -EBUSY;
+		}
 	} while (ret == -EBUSY);
 
 	return ret;
_

Patches currently in -mm which might be from nitin.r.gote@intel.com are


