Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796137684;
	b=W+yc0eUOCMDXN0o2nKGvGDGyn6BUh0bUbyD4ZTXUaMQjElNg1fEQArlB4ZIqDFpfkv8l
	 eut0Tl1FU0+XGki6rHlAWMdNz3NPwEwCd+vAtv5o7nGq91E0/zdpq6B4C+flzN152XQux
	 9C2hChuibJAHSHY9cGlx43wynvfckSz5jbb+iEmY1Dnwej6HIDfug1YN/0HozT2TizNXd
	 QIpwBJHGgFOGlfF3w69pp8q8skHxDr7NtI9g8EvX5xxkGwnyLEAtdxNyQEBb0pGe9Q4ta
	 Cf6xp3+zD4/SwXQZZHwsy26pC+sAR6uYe7+cM3iChTuGo0gJLYoTTUSk6WFb9pS42Ag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137684;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:X-Mailer:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:X-MS-Reactions:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=XK32IbvAtKOF6ya+lRpayqqybzSam+cIRr9pbDCypgE=;
	b=R94hbWOtIphtfwRQoaNjreD/ECE0V6mjz06lP03K30h5WkpMXnp1QuYfcMY7lX4puCIh
	 07UsTr6TGd3mxit88J+qx0J2lKicX7YgopTirXAz8QKmLynI8tXQNOMyEqWZWjCB6HlzO
	 FT81MHZ73tq27hWDQ51hxP9O9ZvOKIWS9KSvj2sIhbtGxZGuR/m+viajZ/+s9sqkIrl9r
	 wpHIAYh9S3zLoXJbO/wvZSV2IBO+nGG9+Eb31kAnQATUwr5+rfTaxSypZ7QToSoVHa2Pk
	 fOBI9epFG46BL171lTw5ON4LXP8V1k1e7TFag6bwdn3Eb6kZhxIGGjnCt8FuLgLR51A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b="E/Oh1oXQ";
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.52
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012052.outbound.protection.outlook.com [52.101.48.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA8D7606A31A
	for <mm-commits@vger.kernel.org>; Tue,  1 Dec 2026 15:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA8D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=E/Oh1oXQ
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=x36WaU6eiIjdjYRKRKxPok7zUi6ZGtqu4fMXGg7e7drSTkrhd35hdlIRRCDoiVfnrxJu96UEKlJdP/boR+VPtZ8GnFXWw7rV7RnbmdFO7ym+K3pr4ddSMOWg1zKjZR1KRjq9ZtYdhfl4/RWaJ2C+AGCIn6rF//OqBUScmet59xvcDIUB4gpWUhxXrvh1h8aItIn3nNH4oyVU3ioVZXknuTmGLgxLaquBVugQX+nC0lfZbMfrOgiMTZKpzVQKkd7SMRyM9naB7s199b1pyEqIU2aSeiu0hvuacc8oeALiX0xI/3/enHxlJaBc9OKSvyDfsb0BE5bkBbrhdDrvgBeqBw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XK32IbvAtKOF6ya+lRpayqqybzSam+cIRr9pbDCypgE=;
 b=Qv12m+bIWcQ6KTQpEMEllKhyRT9ahr7jU7fGA90/DA0Y+BX2dkhqPo/BmnKhU1yv4u5pt6hG/2P1nWzEd37xZSR81FAa08K0kq0w501tpNeM20HeLyeEHQawLhXWP9B/gjOkUJSL9IohSlyhz4PW5RIm1UpLxhylp3NspX+ThWf1tbPzWCtunTi5mVed+6GbzOGX99528RyyOSyCx0kLJcgu0zilK+x0Vv6I/0zOzt0AjGccZxa1wHyK3iFuazVVw6GEO1Rk7aAWqWVfwWZ/cI5MWKMaRuvSHOc5L0zZNKpNEhRoQXYbZB7CGhcgNq5/IVdydp8IoUrtvlAHgxp0vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=XK32IbvAtKOF6ya+lRpayqqybzSam+cIRr9pbDCypgE=;
 b=E/Oh1oXQN4xYPOYhL+8jV5DgxDD6pyxRfdaCOvikYI/c4EpakpYx9rPcuobou2RdiWVeKli6eS733Agkb+AshRdjCiFr/x6mwiEBkV6kPmMMIp84qJCDDpOCLNGFQJa47eNJhgvj6XupGyAesF2aMmI0yySpXq6cNuVWARYZELwL1Oml69ZKgGXyIceg/4gXKSaF6eikasVuI6OFNIb5rkFyfPJj6y8/WkqBC0Quqn0MHUWBmRgPQDq2nBvAWyo0E2If/RHjIs2VhypsiglV6seyFnZsyYmpUNOkvy5F8JsXG01R5Oef7reyxnjwAHpmJT1UtVMFFIKBexf5lMqeCw==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from IA0PR12MB8374.namprd12.prod.outlook.com (2603:10b6:208:40e::7)
 by DS0PR12MB8018.namprd12.prod.outlook.com (2603:10b6:8:149::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 15:07:43 +0000
Received: from IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16]) by IA0PR12MB8374.namprd12.prod.outlook.com
 ([fe80::d85f:4c87:ae84:3f16%6]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 15:07:42 +0000
From: Zi Yan <ziy@nvidia.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: mm-commits@vger.kernel.org, willy@infradead.org, vbabka@kernel.org,
 usama.arif@linux.dev, surenb@google.com, shakeel.butt@linux.dev,
 ryan.roberts@arm.com, roman.gushchin@linux.dev, nico.pache@linux.dev,
 muchun.song@linux.dev, mhocko@kernel.org, liam@infradead.org,
 lance.yang@linux.dev, kas@kernel.org, hannes@cmpxchg.org,
 escape@deepseek.com, dev.jain@arm.com, david@kernel.org,
 daejun7.park@samsung.com, brendan.jackman@linux.dev,
 baolin.wang@linux.alibaba.com, baohua@kernel.org
Subject: Re: +
 mm-huge_memory-set-memcg_data-before-a-split-page-leaves-the-folio-fix.patch
 added to mm-new branch
Date: Tue, 01 Dec 2026 10:07:41 -0500
X-Mailer: MailMate (3.0r7038)
Message-ID: <9E25AED5-C709-48B0-A6CA-3F5BF34A2FBE@nvidia.com>
In-Reply-To: <20261201052516.16DC11F00893@smtp.kernel.org>
References: <DMMKKOIGA9UJ.353PCUUMFLCCJ@nvidia.com>
 <20261201052516.16DC11F00893@smtp.kernel.org>
Content-Type: text/plain
Content-Transfer-Encoding: quoted-printable
X-MS-Reactions: disallow
X-ClientProxiedBy: MN0PR05CA0019.namprd05.prod.outlook.com
 (2603:10b6:208:52c::26) To IA0PR12MB8374.namprd12.prod.outlook.com
 (2603:10b6:208:40e::7)
X-Mailing-List: mm-commits@vger.kernel.org
List-Id: <mm-commits.vger.kernel.org>
List-Post: <mailto:mm-commits@vger.kernel.org>
List-Help: <mailto:mm-commits+help@vger.kernel.org>
List-Subscribe: <mailto:mm-commits+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:mm-commits+unsubscribe@vger.kernel.org>
List-Owner: <mailto:mm-commits+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR12MB8374:EE_|DS0PR12MB8018:EE_
X-MS-Office365-Filtering-Correlation-Id: 831ec620-2ad8-4f94-e126-08df4fbcd93d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|1800799024|23010399003|7416014|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021135927099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info:
	HHxoADfpn9sdfQ2bjl2UB44y8IELE1+X0/ca2SIKVw4UFL1WCierezP5Pl3xp37pZ8hwVqbk9piWog1Y5E7/HuAvHoFUgqnP0UZcgF9LpOcKOJRtznxTBaZalr2XvJ5tHIPXUDAaCG1UBQoTsYiaV1tYI64LeY5QYzQgtZEkbDkZzjjuRfpN4ap0mTJCQzWvOMzVgoG/QNr3Jo2W/1WJX655z3Y+/wNd/PzDy9EAKxifTBf9J58H5P5PZdaAhwf+UFOSw+hAfY1LWI/ZuyFVcHOaKC+HwdPh8DJGJONUebwA3o0+z/O25rtjHowJGoyTrK8l4nZbb6bb2Y5NE7Vq3cgulR8RDCMMVUsEiHsmoV0b9K2Eco9hFXWYusYS7pm5Rm/c3dopP6cE5AVCgF+RebgZ8qrIWGpMSc563vZmaI5FiqEm4mD+E2opCugWRDbf4UmUEy3/kilYE8T8zp+gY+e+idwu+K3N1u9Q25S8eBD7mTA+K2Ql2Z1DeNs037ARoZhF/KsDvZhaD1uR8XKBm6zmXDukQ/w9FCqFw2rvOn4GFTMkhU5IaYRr/bei13wUxPQp8/NoIc0MBJxXFbSa+Pccf0qNK1ZRP7LBfS2UnFC73z0AHu+BNF+G2pMxni6KO2bgNC3u55UJNq5k8oHirXrwlW7fFnUI9SjdwHIZX30=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA0PR12MB8374.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(1800799024)(23010399003)(7416014)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021135927099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?M/hy1DwfmYwcVsY31t5Kc4ShoOwy+CKtQSYIJsF/JL1lfEHVS2mr2LMu1qTU?=
 =?us-ascii?Q?1KwM0S7v7oHxThOXXhcY7+gHv+SsoSO4q5vC90Eh1BIZEnjSFqCw9JL9vb+P?=
 =?us-ascii?Q?1F5C5iudIaNEjLz1+tZmrtKqMhss+BAOxv6F3K0YlUIMKFmIr3Xml/0T2y0b?=
 =?us-ascii?Q?tyRlV01SexvIoNMIuPahdPNLwK1uOPyMGD3FQCEF3eXYkrNdSlit8G+FECrg?=
 =?us-ascii?Q?R1jI+OGfCgVVmTZBdJjo7htIeNDfDze8pCjP1n51bhAMPt7EhKPcHGgvyOW7?=
 =?us-ascii?Q?MtmYlqM49F0Gx/0oVCNHiXgIhwvnCIqT2UgrcMDdGqXgGT77cFxmz6l/YjRH?=
 =?us-ascii?Q?EbvvoNnHzxsmlB+Lv+dHiwGi7PFKJdkN9GPqz3nzZgVAN1S4SZB7yZngZByR?=
 =?us-ascii?Q?kUz7/rZFoDROgukVGmjZkhOZEhYX9eVHBbOhR75J6xvWxe6ZgNzCffc3FiAA?=
 =?us-ascii?Q?Cemcimt8erXFF/fcO5vKRvPgiIqsrKjXd5Z5vboxR76JWQ+IAkfn9+3SgAFh?=
 =?us-ascii?Q?M5AJflj3uYr8KnXN3nQrASF5mVdbZLroKTYvusg+cbuipLiTecGYdTlSvQuf?=
 =?us-ascii?Q?/qAJx1fGCgEfU8MGJggzxqOoAQOFFTn/mTW7t7yA0f4pF6lfTh1rHnW7Ni90?=
 =?us-ascii?Q?iNNyHUsGkFe8TaqZvQYyqwXoaEuSoHgopyi4hqtgnXhQtg3fhMb8TYPQFz/p?=
 =?us-ascii?Q?sThC5CzoVwhNWaS7cTleHADSv7B+2K71zAzMryVUcu4XS/dAXD8eFuV2xJO/?=
 =?us-ascii?Q?ktLkIssKVF2HlX6Q4snmZAwVMN4dh6uZ7mpJr3u3oFrUkV8DrHcp09SG+Qvd?=
 =?us-ascii?Q?8laoQGuO/PYSO0ayset6qepZgT6JmzWs8K5wJpE3U9U8fdhIiKX3jMz3GODi?=
 =?us-ascii?Q?UA8K7dz4kYcp6YRc115DnZAqWsMpsgvB/IZsEIcqI9IgebvyD5Rg/llHiDHD?=
 =?us-ascii?Q?fbFVaAHuLeOrwAiyhzq63+YjdEMJJMb5mMGYqj8omlRbrkh7QRExiRUTuSqH?=
 =?us-ascii?Q?c0itrTe1/jeixTs02yaMiqhpDipd4zeaRaNRV/l0flipEZaRhjWI7EmNkyxj?=
 =?us-ascii?Q?hDbljfMjqJ0yfnpEJwf15AQZaEn1vE+eRWaEMzilKH5jstNHFWgZCVC53Vrt?=
 =?us-ascii?Q?WA42lwoZoLIlG0qXMqxYPJAOnTabrBWbZvtTCzMtDDdt1YudeyKXXphCQk6A?=
 =?us-ascii?Q?5Gge5qZ1P7EEsJ+NvjmRy4rhgIRA/Qdpm4h1Jr+Pi43wRNzKEnXkbH8qEKgW?=
 =?us-ascii?Q?6WeEqdqKS3B4Tcvr8xMCD4NXTWULkMBy9ez+CyJM8iTnMDPLngTZ+2YCCjaB?=
 =?us-ascii?Q?ka/I/IDEXrI5fU9Y65umFF+c6WGOVu2QsTzuVWhzREgmTASTxbt2gP/Ksfdc?=
 =?us-ascii?Q?HD3HBjvPFd2wttOt6eowLYx/h4x5GexFjJnBBlHszV+fBuZPP9Bu9ajRDsU/?=
 =?us-ascii?Q?Tk94TAApuNuqEawGJFaUAGQWWnWR7Md4plCXiK9tP84JDjG4k4RAJmQvdD7d?=
 =?us-ascii?Q?aWdgS4s8guN0oq2fF2y/aQ8LHf56I2e3ZbYoiM/7g92LDMSWL4k3iACsXNvX?=
 =?us-ascii?Q?W2XMMhUmkN6MAx3QsIEfhX7C24X+jvwA9suqNBWsN1FLR0wkIGfKyG1xbpOK?=
 =?us-ascii?Q?kCUEg/dvypCne9DBiwHaonpHbhj7+HiWO6mLGN8HMzSo54dVHvNP/idRRkO7?=
 =?us-ascii?Q?mAkNk+nMfAplHEvXNA0/B0VX+6tO2iW24SYODMJTseIfMguNV3CIi9aVhrZT?=
 =?us-ascii?Q?dJo5niwP4g=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 831ec620-2ad8-4f94-e126-08df4fbcd93d
X-MS-Exchange-CrossTenant-AuthSource: IA0PR12MB8374.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 15:07:42.8780
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: I4MgMeR0M2VBT6roWkJPsBw/e0eNY2wtmi06aNIxTA3fOb+lPvrBPLQYyXNVN0pQ
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR12MB8018

On 1 Dec 2026, at 0:25, Andrew Morton wrote:

> The patch titled
>      Subject: mm/huge_memory: explain memcg_data ordering during a foli=
o split
> has been added to the -mm mm-new branch.  Its filename is
>      mm-huge_memory-set-memcg_data-before-a-split-page-leaves-the-folio=
-fix.patch
>
> This patch will shortly appear at
>     https://git.kernel.org/pub/scm/linux/kernel/git/akpm/25-new.git/tre=
e/patches/mm-huge_memory-set-memcg_data-before-a-split-page-leaves-the-fo=
lio-fix.patch
>
> This patch will later appear in the mm-new branch at
>    git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
>
> Note, mm-new is a provisional staging ground for work-in-progress
> patches, and acceptance into mm-new is a notification for others take
> notice and to finish up reviews.  Please do not hesitate to respond to
> review feedback and post updated versions to replace or incrementally
> fixup patches in mm-new.
>
> The mm-new branch of mm.git is not included in linux-next
>
> If a few days of testing in mm-new is successful, the patch will me mov=
ed
> into mm.git's mm-unstable branch, which is included in linux-next
>
> Before you just go and hit "reply", please:
>    a) Consider who else should be cc'ed
>    b) Prefer to cc a suitable mailing list as well
>    c) Ideally: find the original patch on the mailing list and do a
>       reply-to-all to that, adding suitable additional cc's
>
> *** Remember to use Documentation/process/submit-checklist.rst when tes=
ting your code ***
>
> The -mm tree is included into linux-next via various
> branches at git://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm
> and is updated there most days
>
> ------------------------------------------------------
> From: Andrew Morton <akpm@linux-foundation.org>
> Subject: mm/huge_memory: explain memcg_data ordering during a folio spl=
it
> Date: Mon, 30 Nov 2026 21:14:59 -0800
>
> update comment, per Zi
>
> Link: https://lore.kernel.org/r/DMMKKOIGA9UJ.353PCUUMFLCCJ@nvidia.com
> Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
> Cc: Daejun Park <daejun7.park@samsung.com>
> Cc: Zi Yan <ziy@nvidia.com>
> Cc: Baolin Wang <baolin.wang@linux.alibaba.com>
> Cc: Barry Song <baohua@kernel.org>
> Cc: Brendan Jackman <brendan.jackman@linux.dev>
> Cc: David Hildenbrand <david@kernel.org>
> Cc: Dev Jain <dev.jain@arm.com>
> Cc: Johannes Weiner <hannes@cmpxchg.org>
> Cc: Kiryl Shutsemau <kas@kernel.org>
> Cc: Lance Yang <lance.yang@linux.dev>
> Cc: Liam R. Howlett <liam@infradead.org>
> Cc: Matthew Wilcox (Oracle) <willy@infradead.org>
> Cc: Michal Hocko <mhocko@kernel.org>
> Cc: Muchun Song <muchun.song@linux.dev>
> Cc: Nico Pache <nico.pache@linux.dev>
> Cc: Roman Gushchin <roman.gushchin@linux.dev>
> Cc: Ryan Roberts <ryan.roberts@arm.com>
> Cc: Shakeel Butt <shakeel.butt@linux.dev>
> Cc: Suren Baghdasaryan <surenb@google.com>
> Cc: Tao Yi <escape@deepseek.com>
> Cc: Usama Arif <usama.arif@linux.dev>
> Cc: Vlastimil Babka <vbabka@kernel.org>
>
>  mm/huge_memory.c |    7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
>
> --- a/mm/huge_memory.c~mm-huge_memory-set-memcg_data-before-a-split-pag=
e-leaves-the-folio-fix
> +++ a/mm/huge_memory.c
> @@ -3860,9 +3860,10 @@ static void __split_folio_to_order(struc
>
>  #ifdef CONFIG_MEMCG
>  		/*
> -		 * In the first tail page, memcg_data still holds
> -		 * folio->_nr_pages. Lockless PFN walkers (page_cgroup_ino(),
> -		 * page_owner) read memcg_data once the page is not a tail.
> +		 * clear_compound_head() makes new_folio visible as a folio to
> +		 * lockless, reference-free PFN walkers. In the first tail page,
> +		 * memcg_data overlays folio->_nr_pages. Set it before clearing
> +		 * compound_head so readers cannot mistake _nr_pages for an objcg.
>  		 */
>  		new_folio->memcg_data =3D folio->memcg_data;
>  #endif

Thanks.

Reviewed-by: Zi Yan <ziy@nvidia.com>

Best Regards,
Yan, Zi
