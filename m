Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797874751;
	b=tb9d80sITkj1ZLoCpjU58mhQSQTXnIRtwR7e5kP5a2lGXRYmEdJcZpM6xDYm3Q2SxKy6
	 6gAQerV+8APkDAAp5btnXd+ix2XcFW91hl8obGTI/cSS19E7QSeKqmjhGdSqiVrP2L/5Y
	 1d8NW/i3nkkDBjxU2NMoGHyawWpg4aWjqFXCQenaXAhdB/in4NswQpkIHMTHcKRCVhL2W
	 zf5naWjIUmxRNfidCZ9fN0vIlvhraOgmRlstxwdOQ9v2xUXOALoIEo2eRGBrqE6/e5HQD
	 fdlniX0/SwJrYK4UoPLRdXyK3CReC5IJTFRuAoDhuUc0yspD9ECwg3Oj7gaProJ49yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874751;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=mMR4r8nIsJ9s5ErS6JTWHpW1v2PxYJ9OuezEYhfHYbQ=;
	b=LqQn4tS+b+mMjaQ3J99wy8YeqRkFOqzIN72ROsq77C3/gtjie/81RIUku+PMYu36MEKF
	 VgLivwok9rIjyxxvVWMxKergL7pACM7kKBsHG2qB54QfBmvV5bPREtKyAgP5f8jTGN21V
	 1IRQqwHB4x5f2pzX/VIcENiTdAs/dvW7dbM/WG2AK5pQ0IEJAKSM3WP+qc4m+L5WMbjGo
	 HnkYLD8uIhizXmNw4qx+BLE0cnxUQKeSqg9gH/zdW4gan3Chz7OV2AP/9QSi1JPiQwibh
	 5Xa0l/PtOPJKaUbTmoaQjwgSIrhSPPfHNf9UguOzgJVc+G2NULXKBakfxM+GZhFaI+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iiBbusyg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.93.198.8
Received: from CY7PR03CU001.outbound.protection.outlook.com (mail-westcentralusazon11010008.outbound.protection.outlook.com [40.93.198.8])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C8BC60B8325
	for <sashiko-reviews@lists.linux.dev>; Mon, 21 Dec 2026 17:39:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C8BC60B8325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=iiBbusyg
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PbrXjjiePeSmWMeCUu6aNBK40xBV7j+r4eS0bRWzmzJxcxFVjMO5MI9P2iE5B6tAQGBoqPitw+OrrIOjmUCaygm/LCgM10c5HEOP2ZUlSdukFOjDe2QHV1Pvzj9BkWNjtmrK3j3qiKCJktzksMiM5Lqh/8OK1xChbgjGlQEIGBtC8TVScIijciC/PUVwmcdc85J3qHse6g/QYOUkHcjcC9cey8li9rkXEkNnxHeTnDoos1sF/GnC/jJtgGjI0LYXRC4ljWwpttWlS78iMGdsDB1ci1oJI1Nx4t7vx9GxRB+gjGYWJHKvGFCsr4tqUvZD108qH1AnThOWh/FjpfT6Hg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mMR4r8nIsJ9s5ErS6JTWHpW1v2PxYJ9OuezEYhfHYbQ=;
 b=MXt/7w+qhyUijO+ofkHYxayDBmBtMvN3U4PDMqVfm6AwPXFVHSj+QniQHDuOW2lzcirON3ElfoHAYvpgM57rM7JLb9DLbuv3r0L3EzLQ0WLxn7CpqcTAN98nAP2CAnuvAovAlonAAOd9ksI+rnbo5/Soh5p08iFzZ+JP2xzMAFN2ZCHVqs9KkwP2QgtSuMUXfq1Kkke0/HNqSvEudvLxTZGQLnV86jOtKJauSGMi0DXJPzHSVZ2+y8kPq6LFLbu2NaXP6Wcm885pO3pduAPaRN7zlAswRwP+4olm6nuprMmju8SkkO1UrCSnNO4Xvnz2AhYmWzOzzQRB2eKm8MA8RA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=mMR4r8nIsJ9s5ErS6JTWHpW1v2PxYJ9OuezEYhfHYbQ=;
 b=iiBbusygsDn3/9Awq9ly3M3fHqfWxp79+b1coPIvdrFsUwItXiaYeTdqS7hy7eaOHxE6s1hcKyKFjTyvYDDusdoAPTkT1QdiHk6RcQ/7AMWO45qCIHQLt8SpeymAY2ScTqZNLHZqlytSuYzlP67Uv43slFOROymb/QO6fWIOCE3lN40eE5Bcu6ufzDKJhuxGzCYcyiWYUiBjadgnB4W9v7N5emOMs/1xq/piI+ze+/aszZ7D0MgpcyBe5ggwdkgD4PO1+QbSqEbMey4QUzJqv7zyPdrxYo4wFafbsw5Nlhzk2IHu1ADpSVX+lpXnPwJ3VHkQn8k2TRP43vsUTDdlrA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12) by LV0PR12MB193244.namprd12.prod.outlook.com
 (2603:10b6:408:3f0::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 17:39:05 +0000
Received: from CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d]) by CHBPR12MB731189.namprd12.prod.outlook.com
 ([fe80::b0e5:123d:fe06:e10d%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 17:39:05 +0000
Date: Mon, 21 Dec 2026 13:39:04 -0400
From: Jason Gunthorpe <jgg@nvidia.com>
To: sashiko-reviews@lists.linux.dev
Cc: Ding Feng <dingf3ng@gmail.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Yiming Qian <yimingqian591@gmail.com>,
	Keenan Dong <keenanat2000@gmail.com>,
	John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	Christian =?utf-8?B?S8O2bmln?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Kevin Tian <kevin.tian@intel.com>, Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	linux-mm@kvack.org, dri-devel@lists.freedesktop.org,
	media-ci@linuxtv.org
Subject: Re: [PATCH v3] mm/gup: check write access in memfd_pin_folios()
Message-ID: <20261221173904.GH130723@nvidia.com>
References: <20261216181137.9736-1-dingf3ng@gmail.com>
 <sashiko-outbox-275876@kernel.org>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-275876@kernel.org>
X-ClientProxiedBy: YT1PR01CA0051.CANPRD01.PROD.OUTLOOK.COM
 (2603:10b6:b01:2e::20) To CHBPR12MB731189.namprd12.prod.outlook.com
 (2603:10b6:610:33d::12)
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CHBPR12MB731189:EE_|LV0PR12MB193244:EE_
X-MS-Office365-Filtering-Correlation-Id: 1fc20557-c69c-44dc-c164-08df5f894f50
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|1800799024|366016|23010399003|22082099003|18002099003|261028144727099003|10067099003|261021121427099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|261102123227099003|56012099006|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info:
	Wg3IXHOcH0/z1Vk7RlEkH7zGxYSg4S6KZ2p4mxabngwceeLQr7L49NXkUXuwSjtfnuyTe/0d0szlZDw7qzS41ntV3NMOifp7smSLb0xtI+fZjDEB2XF7ILG+pQ5+GQZLoVLRGk6QuD5nzGiTzJh7iY5NaRQ4KkXgHzUeGhZh52tROz4BhukmOuSeIWS9W+vj5t44Pj/vU79Q9uxDu/sLE3RF+NRwJotWgAjgDk8yslxGvZgke1z0Tr2rmCywaPnHMrOHwIdB4K8GeUmaQ/mGhBpHb9ovl+GAYJbl2Ve6Qbh1ocQKmcqmbGPS7ogZUrsKNCIbCnYMPRjlOVTFDuTaUpucshmIjDayqLZrhi7ZdSXVQg32b0NcT/ZpS0Jr8L8ZIGWPECsq8rXjj020SWoS7mfWpdJM52s9SkiSXsYiF0XRhVnlkjxoGFRy5zlot0yi22Vucn1JQ/EA6fJOj9+b3n3f37zShgmANZRyYKYiWA5nPAHPdcrzrSsvVaGg3DJJvVY+vjUnU1hlmR8yIdqGyt2LwFGwTQSOBmOSI5cfNCXj/2AlEwVcjc6F+Ud2SnNvn1odoetgb53IsCFvduUWQMNIMcuOZ01IUzPp7ELaEWE5dUazf4PKsankfO+S9JyMCumrgcoh/pys58x8T8xKSthgg7681LeJNS2JdDvEAkw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CHBPR12MB731189.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261028144727099003)(10067099003)(261021121427099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261102123227099003)(56012099006)(11063799006)(4143699003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?4TeMG7zMCk6rqQF4zL55YA5vplTwi8JQRcaFyEWnYY8Xz1zSZtzPk46wDmPE?=
 =?us-ascii?Q?TPkMa17vnNSt9YyYMND0YhANXCmFhxrPSLcP+/L+sX3UkdvMSeMzpOxyyyPv?=
 =?us-ascii?Q?eKe/gThM/M9+OQEILrCkHINbR6iRDSoYGZ+vD3IqpymfkxAUzqQ3rUemDUwg?=
 =?us-ascii?Q?Lfm7Kxgk8+6gvx3pKwJGTgDwn85EvlDHFLz6c0dNFjiD+hryRMyUblMVdsdw?=
 =?us-ascii?Q?gtmBojW+vColWVgtYbOHAYZ4mFOmf9COQ1jZhP496cjG8Bk4kD4m0UkgfK5C?=
 =?us-ascii?Q?RBfxhcecUJ34bz9pun+ZqLBFsGopBbWkTb5bRyim/ouZ1UXluQyDr+SmNZ5P?=
 =?us-ascii?Q?dRr4eTwuIR1hL/Crk9enGQklZS8vUoHEuxpYyETSJTGdxzDbsqbJfcXM5vjF?=
 =?us-ascii?Q?GDsyD0VGx95PiDpdYlCCetetrP4t+AZWkxnqlbuMeTlgKGPTX0uAri44tWst?=
 =?us-ascii?Q?81w8AyaqQCnephsRDY/huE6HmNtMFmJBFwCqHZaWb9x1x0YRL/09nuZzb2BW?=
 =?us-ascii?Q?BiogBwrN2kPEZRGB6h6BMoQBjVa9PyEVOi+fFXsjWXxdBjY4UUJcT0zFGlsc?=
 =?us-ascii?Q?z3bQABSjX06II67gj70gBeqw3vBZv10PI1cXd4fpGBKD/zT1lyqwXKVfm2Nz?=
 =?us-ascii?Q?HCuTDmdoreckyZZyYYJtH1z/3DPNLhEMzKFGmOHS/MYfDH17JUHpPAJo9g4J?=
 =?us-ascii?Q?5ioPWuB84uJ299yx1QXcMe+mpmzVpz/0HNq5HdWe1sAFo63H9hwzf7eKSveO?=
 =?us-ascii?Q?gNnrLG3pLXRRJTA9CLK6/7d5dknabEKJIfhaGR1rcF4YNClM/tn3MhTrTBai?=
 =?us-ascii?Q?1csWmWWzMBGSRhS7S1UupJ+jOhSz0TLTvNJ3ctQn7cmlb7jD1kMEGeoO/Qg/?=
 =?us-ascii?Q?kALBN6ZXouYJmadTIdFi/GJIoJhwrJHbj6VZPOIh72G9tMz59BL1JjqkIOCb?=
 =?us-ascii?Q?VS5EcPSbfByokvOxzhP+KDaCG5MAXNhizDYZwdGZi2AIYoMvJxQOAmDKDPTD?=
 =?us-ascii?Q?2FPQyXugPd7v+mLYEYlXyTxjPJvOyOhTjYKwfVR1IvL9mB3GDm217nIw5qf4?=
 =?us-ascii?Q?xx9ln5Yj6aGhgPdStklTq4BCDSpG0KvhR2hYFXlF6EgA2gDzGVFdm/9YPzgJ?=
 =?us-ascii?Q?Wc/C9UqOkdWqqQ79xpshbobLpDJMSXAQysXMwnZlCVI2/pVkeeiw4c8R0qic?=
 =?us-ascii?Q?Rm1HodA3AzMludwEVfrRkcUdooE3TBHFphysHMRuXaERcCooxh2Q9v7KOZT+?=
 =?us-ascii?Q?r2xxcvn8OeFzkm1ADi+85P9HIyD0/J8fpag/2K8bsCOtskiMl/RtNM+9fLiv?=
 =?us-ascii?Q?HcsJVEygIz9KbPT+BagwVi9ER5YGKjyLsRHxGTYBgVaDnbxaTaSRy4DhhMR4?=
 =?us-ascii?Q?/HgexUgIBU06bfiEGL3xMv/hftoI/u5jeNC0Ub9mYoMvsnWntJzXwi/0YzTc?=
 =?us-ascii?Q?izc//vgNiQzGpBlwJMAxtCuwfnZ2NpZ3sHPN4EvAe1knsOplGB+SpALvwt/t?=
 =?us-ascii?Q?nNVDqLBExSW2TXS4ZPAGvIARN2wNjXWw4LTeTsplTdWfuqiSR4thBSbkZbUb?=
 =?us-ascii?Q?NPn5RHGjen0wX+88p8GfCjEkF06DEL6W5wlUFZ8eOJGARRxn730x4RKDJKS2?=
 =?us-ascii?Q?dWIHsh1IKq9rTaclJFoogjBNiReUyKFoVo/GUbiH4FcrJrpFMTurQwL3II2N?=
 =?us-ascii?Q?U2wi7eK2K5f13H7wN4MJxC1NJjjK7VOWewXBPAM3vahra72A?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1fc20557-c69c-44dc-c164-08df5f894f50
X-MS-Exchange-CrossTenant-AuthSource: CHBPR12MB731189.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 17:39:05.6663
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oHRNSBmk0ekPsLCIwkIL8JkU6wSwe8ZBBkaiX33pTb5PQ77m07I3l4GOUajgmSZN
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR12MB193244

On Thu, Dec 17, 2026 at 06:12:08PM +0000, sashiko-bot@kernel.org wrote:
> > @@ -3648,6 +3671,10 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
> >  	if (end >= i_size_read(file_inode(memfd)))
> >  		return -EINVAL;
> >  
> > +	ret = memfd_pin_writable(memfd);
> > +	if (ret)
> > +		return ret;
> 
> [Severity: High]
> Does unconditionally requiring write access here regress read-only
> IOMMU_IOAS_MAP_FILE mappings?
> 
> iommufd supports read-only file mappings (IOMMU_IOAS_MAP_READABLE without
> IOMMU_IOAS_MAP_WRITEABLE) by clearing pages->writable in
> iopt_map_file_pages() and rejecting writes, yet pin_memfd_pages() still
> pins them through memfd_pin_folios().
> 
> As a result, read-only mappings of read-only, append-only, or write-sealed
> files now fail with -EACCES or -EPERM (lazily on domain attach if the IOAS
> has no domain yet).  This breaks QEMU guests using read-only shared
> file-backed memory with iommufd and would regress stable kernels.

This seems correct, but I don't know if these QEMU guests are real or
not.. A read only DMA mapping in a memfd seems like a fairly peculiar
thing for a VMM to do..

Is it hard to fix?

Jason
