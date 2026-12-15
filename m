Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797376400;
	b=cXMQk2O+Vj9f9WlqCGwiLqw/4lgpEgmkVUACVF+gEGHjT0QqPjrxk1IA7QCHPAG4njyn
	 h2hmYpXyd7ad0nvfwG1jF1WFUR7elacpra+KFKAvyVlXYj7E9HoDwSb9NbZ6ujsqf3EPy
	 r1xK2lFV5OPSzQWgZH6Iqa4PTK/DOP66dJLWi0T0bv+H2MyVVBhhB8onCbROfTjOeSPjb
	 O4yNYUJr++Y6DN/WhnHhsQAxchQial3xstr/je/iiQVnNbhK8rt0fHdOkvPNyLKF9MSOJ
	 mIJy1taMsRRlExlNCsw/Qg2g5USjHv1+mUnv3PUb07wY1XPE16dt+onVTMcUDAIvnUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797376400;
	h=Received:DKIM-Signature:Date:To:From:Subject:Message-Id;
	bh=6IGhzk7TyV8gWBhbMgRNO5tLTUEP9UXMemgL1NDP+cI=;
	b=ON+sCxqg6TIqA0QprvL90Nd0nFyGShzQK4lCMuEeZCUN0EO5/DR0hw+xVfleS6R13ERA
	 QONK3Iy0ePaNvVGTa3BQaiv8pwGMBbw+DRj7r6bJQnU7UhEIQfxfeaSxKri7JHEe5FdzU
	 CQ49BEoUvjfAMwm5i8ejXBZlq49htb+TtvnQIQDz4PeSS4rrS+KsMPfUrRT8lwmyoaZfq
	 oXLr5eWjHWMJZCL/xcQU2GRgiakfmX9S9HfsCUtLQkS4U5uBCQ2orvo3UiOJXWKsPa9fI
	 5Nh2SifBp0gCZ81ouLU/UFpdeH4fikJj9QIDr695ykcPdWEbdF60v2XluhxUYieRR/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V8ek2UUI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0756606A338
	for <mm-commits@vger.kernel.org>; Tue, 15 Dec 2026 23:13:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=korg header.b=V8ek2UUI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E4961F01568;
	Tue, 15 Dec 2026 23:13:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux-foundation.org; s=korg; t=1797376400;
	bh=6IGhzk7TyV8gWBhbMgRNO5tLTUEP9UXMemgL1NDP+cI=;
	h=Date:To:From:Subject;
	b=V8ek2UUIlt+mWQ1lXaxZWTFBd5HWNf7b0KvpTWVqEemjAyTZK9Rg5ZqPu0luJrnMM
	 r8UBiMIpJgNwM87n/Dx019K5R8RWrlqa7CP4Ci2GHGvBRTKxazjWkrNuGdmcis78iG
	 0vxyTzXMsUo1iQiUHqSCNtdbl3TDgLC8HPHV99Qs=
Date: Tue, 15 Dec 2026 15:13:19 -0800
To: mm-commits@vger.kernel.org,tj@kernel.org,shakeel.butt@linux.dev,
	gregkh@linuxfoundation.org,brauner@kernel.org,alex@amutable.com,
	akpm@linux-foundation.org
From: Andrew Morton <akpm@linux-foundation.org>
Subject: [merged vfs.fixes] kernfs-fix-a-race-on-the-count-of-mmapped-files.patch removed from -mm tree
Message-Id: <20261215231320.2E4961F01568@smtp.kernel.org>
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list


The quilt patch titled
     Subject: kernfs: fix a race on the count of mmapped files
has been removed from the -mm tree.  Its filename was
     kernfs-fix-a-race-on-the-count-of-mmapped-files.patch

This patch was dropped because it was merged into vfs.fixes

------------------------------------------------------
From: Andrew Morton <akpm@linux-foundation.org>
Subject: kernfs: fix a race on the count of mmapped files
Date: Sun, 29 Nov 2026 12:50:00 -0800

kernfs can leave a file mapped after the file has been removed.  A
process which has mmapped a sysfs binary attribute keeps access to the
memory behind it after the driver has removed the attribute, where it
should get SIGBUS.  The same race can also fire the WARN_ON_ONCE() at
the end of kernfs_drain_open_files().

It is unlikely to be hit: two processes have to mmap or close the same
file at the same moment, and the window is a few instructions wide.  I
know of no report from the field.  KCSAN reports the race.  With a delay
added in the window, the mapping stayed readable after removal in 20
attempts out of 20, and the other ordering fired the WARN_ON_ONCE().
With this patch the same tests get SIGBUS and no warning.

The cause: kernfs_open_node->nr_mmapped counts the mmapped open files of
a node, and kernfs_should_drain_open_files() uses it to decide whether a
node which is being removed has anything to unmap.  kernfs_fop_mmap()
increments it holding only that file's of->mutex, while close and drain
decrement it under the hashed open file mutex.  These are plain
increments and decrements under different locks, so an update can be
lost.  A lost increment leaves the count at zero with a file still
mapped, and removal skips the unmap.  A lost decrement leaves it above
zero forever, and the drain finds nothing to do and warns.

Make the count atomic.  Taking the open file mutex in kernfs_fop_mmap()
would also do, but that nests it inside of->mutex and mmap_lock, which
nothing does today.

Fixes: bdb2fd7fc56e ("kernfs: Skip kernfs_drain_open_files() more aggressively")
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: Alexander Mikhalitsyn <alex@amutable.com>
Acked-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Reviewed-by: Shakeel Butt <shakeel.butt@linux.dev>
Acked-by: Tejun Heo <tj@kernel.org>
Cc: Christian Brauner <brauner@kernel.org>

 fs/kernfs/file.c |   13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

--- a/fs/kernfs/file.c~kernfs-fix-a-race-on-the-count-of-mmapped-files
+++ a/fs/kernfs/file.c
@@ -23,7 +23,8 @@ struct kernfs_open_node {
 	atomic_t		event;
 	wait_queue_head_t	poll;
 	struct list_head	files; /* goes through kernfs_open_file.list */
-	unsigned int		nr_mmapped;
+	/* incremented by mmap, which does not hold the open file mutex */
+	atomic_t		nr_mmapped;
 	unsigned int		nr_to_release;
 };
 
@@ -502,7 +503,7 @@ static int kernfs_fop_mmap(struct file *
 	rc = 0;
 	if (!of->mmapped) {
 		of->mmapped = true;
-		of_on(of)->nr_mmapped++;
+		atomic_inc(&of_on(of)->nr_mmapped);
 		of->vm_ops = vma->vm_ops;
 	}
 	vma->vm_ops = &kernfs_vm_ops;
@@ -608,7 +609,7 @@ static void kernfs_unlink_open_file(stru
 				on->nr_to_release--;
 		}
 		if (of->mmapped)
-			on->nr_mmapped--;
+			atomic_dec(&on->nr_mmapped);
 		list_del(&of->list);
 	}
 
@@ -815,7 +816,7 @@ bool kernfs_should_drain_open_files(stru
 
 	rcu_read_lock();
 	on = rcu_dereference(kn->attr.open);
-	ret = on && (on->nr_mmapped || on->nr_to_release);
+	ret = on && (atomic_read(&on->nr_mmapped) || on->nr_to_release);
 	rcu_read_unlock();
 
 	return ret;
@@ -840,14 +841,14 @@ void kernfs_drain_open_files(struct kern
 		if (of->mmapped) {
 			unmap_mapping_range(inode->i_mapping, 0, 0, 1);
 			of->mmapped = false;
-			on->nr_mmapped--;
+			atomic_dec(&on->nr_mmapped);
 		}
 
 		if (kn->flags & KERNFS_HAS_RELEASE)
 			kernfs_release_file(kn, of);
 	}
 
-	WARN_ON_ONCE(on->nr_mmapped || on->nr_to_release);
+	WARN_ON_ONCE(atomic_read(&on->nr_mmapped) || on->nr_to_release);
 	mutex_unlock(mutex);
 }
 
_

Patches currently in -mm which might be from akpm@linux-foundation.org are

mips-rename-unroll-to-avoid-clang-pragma-collision.patch
userfaultfd-fix-lost-wakeup-after-uffdio_writeprotect-unprotect.patch
userfaultfd-dont-wait-on-a-missing-entry-for-a-write-protect-fault.patch
userfaultfd-dont-wait-on-a-missing-entry-for-an-rwp-fault.patch
userfaultfd-let-uffdio_zeropage-fill-a-uffd-wp-marker.patch
selftests-mm-test-uffdio_zeropage-on-a-uffd-wp-marker.patch
lib-test_xarray-fix-lockdep-splat-in-check_xa_root_offset.patch
afs-do-not-put-error-pointer-after-address-lookup-failure.patch
drivers-media-v4l2-core-v4l2-vp9c-reduce-inlining.patch

