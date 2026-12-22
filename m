Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797909219;
	b=3G/IpJdgZ7/UQEVUZ0Ng85Qk27zJWQb6zPgWeJkO+WP+44glu5Y1tStG84trFPYGvXpj
	 m3knMhpzTvqmTuepjSwQ22gu74YeTaT1GUEgDmCLmh2tIDFD3f/Lv3oiKoQt/5+dEnKMp
	 uZe6AOTr0tdWcaT5kXltFqCL+SwQ6JbxZSx4w13s4959T+dBYaEnRpnIw5W1R3ugIzfwp
	 FdU2z9rz4fr1N5oVXC4VxjvmtditUiDGoPEUo7QcOSRTeNkV/6bIuCggR+s1SGjpZzPK3
	 24y1WQ2ysR8B86fn6J3tyn/mKv6Tx78+Ee05YNjydlLmAhJ8B+1UY6Z4WpjHQX9Y7Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797909219;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 References:Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=OQf4mCYwZJpkCI1vMNlLw7KUcLzTggxdy5wt4CO+BWI=;
	b=h2EyP4pRO8bFyvmNuUyrIJ8CPFel+NGZPELNYAEsOour3iVrGWbqPKLu0fzQoTWhy4lP
	 2sDMKJ4qr6ueea7Z3kcMO1My26Uqhh6kWbDXo5EexyO9+pWYQvDlrC6jY6oDNsT9CNJ2Z
	 NEYIjYXXHeHDViVpQakxabUEIRnVBrKqaxagGP93NHnxwh69a8miCoYvpZuyHbpfdQlAZ
	 X4Mp5BfcBm8BxAmXkPMDUAQMtBq+1xudqFR/XSlffYLGQnB4v52BLZAgF8B0XH/AD6lcF
	 cIWozx0pzeNZ/K9ULR4am1P/yifUoyfAWi5l3AB221SwBzm5XkppfphsKG/IG/f21pQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R2jWQFEY;
	arc=fail smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7406606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 03:13:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7406606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R2jWQFEY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797909217; x=1829445217;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=OQf4mCYwZJpkCI1vMNlLw7KUcLzTggxdy5wt4CO+BWI=;
  b=R2jWQFEY4O5DKoRmDCMrwLdE5yHn2rYhfO5EKCERIHnL/FR3fqMTl01h
   28uxxgQm1ICVi3n/PghBpAfUWS/NIJgyFKnYrKBeE2piNCu092MpYxIXQ
   ozwDppH7T/BifvXNBAaV08Xb3pnklOFu+5KhQUQH/0KIQblZnxnWtKlEF
   h9wFJsVFX74Ak4gtfkcZgr0lFqpfbMAsOlzjAOOTYzS3aVM/DvFtF1fGn
   oBQBvR5xpq5ienBEkp5tyOV74IQaOhDQsARJfMMHxd8zkF9RX+oNOTyRM
   1RNd8GCUDnt5AWRD7xLNSbsJ82/KzapmK1Yi1QWeKeYLGNiPQ/Z9ERbdR
   A==;
X-CSE-ConnectionGUID: mKUPXQeiRRCw4gwfLB4NmA==
X-CSE-MsgGUID: 4LTVTiJYSDeR7vRPRiNBRA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6896092"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6896092"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 19:13:36 -0800
X-CSE-ConnectionGUID: iZKf4uOOQpqJAJ8VzhE6Pw==
X-CSE-MsgGUID: CXJnBDT/RNqkBdQlGTYsOw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18840073"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 19:13:36 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 19:13:36 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 19:13:36 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.27) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 19:13:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D4ENpTb70cXoW2N6KWDP0MfEPPbP1Z3FH/oTVQfjcOjzF4A+hZJKi2p/y7s/eEe5NBcRADRDDAOmZf2TtCZCAblhoGJ8/Pga0TwjhlFgbYHWGsxUaIAj5TH6OuhFJ4GFsWS4IWakSUMN4xZduTGBDBIg0aPIjVsTl0XG97kcacGNdac9wk2G7QIYG1742/PcdparM/L4dix1/5brUamSZ1oh5lOuHd2ZCSvQc7/XC3pX+j4XeIJUFaJR5U5nCk9vgx6IS8IYXoTTYZeb0UFAhioP4FB++TCnjnERLstwhqhYEUq95206R0uuhYpXq0rw8LUlqk++5NNUJ4K3fBmv/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZOsvzOk8jI5BgNblg8AGuilcXOqI7MFG7HxlWI+OYb0=;
 b=d7lQJMDb0h/hCtG7w9L8vQdjlpKNpUBflU/wnuke0FVSUiXaGS/VXfTXnnQfxooiSZt0JL5Vj54AiMYX6mwR97cDv3UbirFqpTijitaYeKuwRB6PTtEY4NOFH+VeuLAuT/leOxPzvmPdLFKRPFjxO8v9RQEClYKDZ5ILu2ZgWaEMCLTjNPyG+11J9J3WRut22PR+/bD/vuT6Rwe2DSp2az7a8P0mja3avr3Alkw2BBe7+TlqnYKQT+E7kDoWVHw9FhJMHKiHbl2gQH7ln5lBYm3AXuUZH3J4hE90nxCJcg9148PpCnyUpI869e8mKwJ4QKkUDh7f4PXdMLhvT3LWrg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by CY8PR11MB7686.namprd11.prod.outlook.com (2603:10b6:930:70::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 22 Dec
 2026 03:13:28 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 03:13:28 +0000
Date: Mon, 21 Dec 2026 19:13:26 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe: Bind prefetched SVM ranges under the range lock
Message-ID: <aynq1vGOojDQ7h6e@gsse-cloud1.jf.intel.com>
References: <20261222020839.1756597-1-matthew.brost@intel.com>
 <sashiko-outbox-283625@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-283625@kernel.org>
X-ClientProxiedBy: SJ0PR05CA0063.namprd05.prod.outlook.com
 (2603:10b6:a03:332::8) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|CY8PR11MB7686:EE_
X-MS-Office365-Filtering-Correlation-Id: e5c38019-896d-4fe4-c86c-08df5fd98c9b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261022105027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261028144727099003|261026140227099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: VnLiSqbH7sVjM8eG6sn5ITzP72VSyCAyMsIUgbMRlGxw30MVWVV7Ld9TWMqigA5ovj2Xh4PkSjYg7Cysv8es6wmNcz388OpeO7rJSgw9m9tdHnXuixwN7eCst60NYcVV/4kaFaR56MFSlBUOqXm0Xy9FhtK7EfPgKXFQk/3PNlCF83ijyWjTYXdsjI0VpZxR5bc65R0/bSWlqvUMTalIuzm8Z5PuiQznSgnx05gEaMKA4skJmD8PfeL5+nRzZBVb/lOhQKADzkaiR5P8Bil6nviv/amA9FDNCgwpeiAbgYARUIRN+BYB7dQr146bM7Ne254p3okDAJRTUPOQiilRzePqkSlunDLfOlkMP4XsyCb8UNV4I6PqooSUQBuJ+nCusuKMJ6J/SXdbJ7smcp5zCZIXs9hpb5Et8sAelQj2KJY8WnAD7WBPTL8FK9Ck32Gjd4zY96v06/TtFc5XQFlPfIBO8kIw2koL5EKqFLSKjKtus1jdIqJZKDU4HczFZZmCOdmcaQRE2MZwHUc7nnYmuqMuB1fH+Ll+twEHQARp/GnkPcllBXyG73So5sWeZFdDwBX580T2XprpcsSp4TpC7i7gqcY+2Ayp8RtmjHoklEc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261028144727099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?bxis25cCID3XCi2gO97wkSKewhXDNaGyzNT+18ucEYPxDSOJG1dxzVvE1K?=
 =?iso-8859-1?Q?Ssap7q7UHFY+pb3NKf5TQ62tIMLAbAidP6YbKZ2tSzrwSaMbW7exO/qlEo?=
 =?iso-8859-1?Q?pFUCXjWw0ppheN+aHsMAf00/ZSfCz8DXb0UAW2YR3P+Iprqd1BsI1RKyOo?=
 =?iso-8859-1?Q?ncx8UZZvWz5zQz2xz/qeMkiw0QUEPqqFOcgYc3ZuuIOtL+F3MNlqgp5XE8?=
 =?iso-8859-1?Q?DRyRgo0UoJzyOVczigTlIKfPHEZBJWXVizy4neXN6eyInVc6uab5cg62Vr?=
 =?iso-8859-1?Q?ZfqieYIPldSmPlTljL8CJz9ComJGEfYeLsUM19ZSf7eSS3gLDfE+dkqoU2?=
 =?iso-8859-1?Q?HwnLvxGlFq4LIaXOOh/w9sDBltT8TzhCUljGKOfZrAPrsPHD5KOmI7N5wG?=
 =?iso-8859-1?Q?7NpmsUvOlG2fhikSL6w1/ZFGkLGUQ9rV+nWuCODeDVDCp9WVxjvkHgyFqN?=
 =?iso-8859-1?Q?b05BGXDr73futiNrDK4wCJj97xzwFbDKdpVWIVLX6d98pbsNFhZR2Aigo9?=
 =?iso-8859-1?Q?7MWJX2youeA2MRWZppr7nFPHqd/2IodN5r7YNhX5DYgytbftCF0vzpbUbc?=
 =?iso-8859-1?Q?dM+9+sJWFoqxIMbn+awNrcRjz0RJST2HWSbOClaDt4DtPc45/1hGlFRQyx?=
 =?iso-8859-1?Q?+4wPwHKLyEm4kM1zl61ZX3v9WYbHbkxjy4OwC4697HCgrEJkqNYtx9vVOb?=
 =?iso-8859-1?Q?am7emcNUaW7BXm9QODJKyhz2kkCD7X5d4xgGj18PQPM59q/drCwwksyr5d?=
 =?iso-8859-1?Q?wChyrOlevmeTx1YplUtOus2t4pom7ehPYm3qoe3WCtB8JW9H9Zp+RCwrQ2?=
 =?iso-8859-1?Q?vHrcg1UYB48xyxHdZe1YuFNhGDndUpDd78SMP0niaTT3ePUclvdsFBarNo?=
 =?iso-8859-1?Q?LFV+XdhC4Do9J6dIXI5Q79N1Qf/Zm7D/kNqZ2Y1MegMABtUsbhgF7oynzi?=
 =?iso-8859-1?Q?DtVWq2pC/V5tFsTPDrHT+w5v0m12ohlLNaGDhhRziFvwLyGLJyQCfNhD/p?=
 =?iso-8859-1?Q?ZQufSkwSTvDLl+MhAIjBea3OeAqbDC17XjVUxlvYv477HqvfhoHEmBQU/L?=
 =?iso-8859-1?Q?BFBfGRRJ4iVaCDklg2xF5oVTXHAMSnpaFJiO1+T79+7lpv3fktDSPuNCNv?=
 =?iso-8859-1?Q?N+6CEhbnDLqWhRmEH8RTdBfIuhPOYi+h9RvkLr0C2n6thUCREj4VQ4bXZx?=
 =?iso-8859-1?Q?rPegNSlx49DtgCcRhKZ/nBb51U+lSnXY18yPSDxUIIAYnN9RRDp+MqTkTp?=
 =?iso-8859-1?Q?xsRnL1IhvUVT7CCXUE5AV03qTusUbUj0iCdt19B6wqRQeF4RS5RnoUMtTr?=
 =?iso-8859-1?Q?yQq254qfezN0FJV40yzUiujnRsNvi2K4ZlFtGPEOH1JAuxdCAzUZW1LxT1?=
 =?iso-8859-1?Q?qpBTj7kT6i/DOI8jL/pjyzv+mc2/VRupEqbwIqZLN6fcs3odQ1XmExBV5Z?=
 =?iso-8859-1?Q?qq6QLNHI8PPU7RTUM1MnsnaVdpdJ+m1TEhqTSp+OhCp7gXRN0x1l0nXtVK?=
 =?iso-8859-1?Q?RKuPBk8Rse4L6oJnuJbqoRhEyg09eUpR09UMwz7HP6OipJhtb2qcoWGwfN?=
 =?iso-8859-1?Q?ktcc9Pp7x77o018XJsn9lYIxouN82WxUijPtUTBeYfHtapUhY7BjcsGtwM?=
 =?iso-8859-1?Q?KOliPOGU/Z6qhih/7mB7N9mC0TJMzDU4AzJfhhcD0QQ/kT9waIWawVUblz?=
 =?iso-8859-1?Q?y8keAeV7gUWAyGqOLJoZIfM6hKTeKHMkYx54DsuTrC/Ppmh3peu7e8E8jE?=
 =?iso-8859-1?Q?D9IrOHaVWUU8r4BiXsBEqVNOgRf24aT9L8Iz9k7FVOarQIC4Y41jC/FCEM?=
 =?iso-8859-1?Q?P5Ng11ihUkq1BCc0X0ndHsuvVMoRBL8=3D?=
X-Exchange-RoutingPolicyChecked: bpLFKESGcNZFGAj7jqnPwjnlLQJZJ9f+oD4JXNhc/3fvEy5XXv9Z4qKN63rGdgXtH0CKCbqOQsfsg2BH89EPsaQrjFZ6tKq+P8C0E2VjC+fup6IQyjQrQxFw0MozOzxuDHnXq7kiTHf+/KgABzA9+CEdZbsU7ZiQrglyKzwp+8ePK6Ixx9XEowFPjBjWoPeqZrSUg8XEZ3pKlc0fbEEtcUGCbtop/W6GNDkYN7oYzSCSGbGRkhjqeN+4ZpLfJK8aVIQNGgkC7Jv4v7hBsZeLzAD+jbtnHSztyKJF4NKWXV6Fz2z6mI4om/xT40ZH2HR9p15EjuZVLuvKsSBjJbtVyw==
X-MS-Exchange-CrossTenant-Network-Message-Id: e5c38019-896d-4fe4-c86c-08df5fd98c9b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 03:13:28.2879
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zYzvqSu4xkBRzcuweV73l4DOazC5hiJjN2CCEoAMSHHHbg3UcxEstkVgB1989Ze0mfpcsDv+WNET5yZhoHwa0Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7686
X-OriginatorOrg: intel.com

On Tue, Dec 22, 2026 at 02:26:28AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [High] drm/xe: prefetch_ranges() breaks VM_BIND in-fences and wedges
>   vma->ufence
> - [High] drm/xe: prefetch_range_bind() uninterruptible wait hangs IOCTL
>   and prefetch_wq
> - [Medium] drm/xe: -ENODATA in prefetch_thread_func() drops sibling BO
>   prefetch ops
> - [Medium] drm/xe: per-range xe_vm_range_rebind() regresses SVM prefetch
>   scaling
> - [Medium] drm/xe: xe_vma_ops_alloc() wastes pt_job_ops for dropped SVM
>   prefetches
> --
> 
> commit 1230db86fe680695ea6f248aa7c7d08d544fa660
> Author: Matthew Brost <matthew.brost@intel.com>
> 
> drm/xe: Bind prefetched SVM ranges under the range lock
> 
> This commit binds prefetched SVM ranges inside prefetch_thread_func() via
> xe_vm_range_rebind() while holding svm_range->lock whenever vm->lock is
> downgraded to read mode, then drops the ranges from the prefetch op so the
> deferred bind step skips them.  It also adds a lockdep assertion in xe_pt.c
> requiring either vm->lock in write mode or range->lock when preparing SVM
> range binds and unbinds.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> > index c774804ca5567..b31ebafd63d49 100644
> > --- a/drivers/gpu/drm/xe/xe_vm.c
> > +++ b/drivers/gpu/drm/xe/xe_vm.c
> > @@ -3269,9 +3269,47 @@ struct prefetch_thread {
> >  	struct xe_vma *vma;
> >  	struct xe_svm_range *svm_range;
> >  	struct drm_pagemap *dpagemap;
> > +	u8 tile_mask;
> > +	bool bind;
> >  	int err;
> >  };
> >  
> > +static int prefetch_range_bind(struct xe_vm *vm, struct xe_vma *vma,
> > +			       struct xe_svm_range *svm_range, u8 tile_mask)
> > +{
> > +	struct xe_validation_ctx vctx;
> > +	struct drm_exec exec;
> > +	struct dma_fence *fence;
> > +	int err = 0;
> > +
> > +	lockdep_assert_held(&svm_range->lock);
> > +
> > +	xe_validation_guard(&vctx, &vm->xe->val, &exec, (struct xe_val_flags) {}, err) {
> > +		err = xe_vm_drm_exec_lock(vm, &exec);
> > +		drm_exec_retry_on_contention(&exec);
> > +		if (err)
> > +			break;
> > +
> > +		xe_vm_set_validation_exec(vm, &exec);
> > +		fence = xe_vm_range_rebind(vm, vma, svm_range, tile_mask);
> > +		xe_vm_set_validation_exec(vm, NULL);
> > +		if (IS_ERR(fence)) {
> > +			drm_exec_retry_on_contention(&exec);
> > +			err = PTR_ERR(fence);
> > +			xe_validation_retry_on_oom(&vctx, &err);
> > +			break;
> > +		}
> > +	}
> > +	if (err)
> > +		return err;
> > +
> > +	/* Wait under the range lock so the pages can't change underneath us */
> > +	dma_fence_wait(fence, false);
> > +	dma_fence_put(fence);
> > +
> > +	return 0;
> > +}
> 
> [Severity: High]
> Can the uninterruptible dma_fence_wait() here hang the ioctl thread and
> starve xe->usm.prefetch_wq?
> 

None - issue binds are fast, less than 1us.

> xe_vm_range_rebind() sets XE_VMA_OPS_FLAG_WAIT_VM_BOOKKEEP, so
> xe_pt_vm_dependencies() makes the rebind job wait on every unsignaled
> DMA_RESV_USAGE_BOOKKEEP fence in xe_vm_resv(vm), including prior pipelined
> binds waiting on syncobj in-fences.  Both xe_validation_guard() (with empty
> flags) and dma_fence_wait(fence, false) block uninterruptibly while holding
> svm_range->lock, with the ioctl thread holding vm->lock in read mode in
> flush_work().

Exec IOCTLs can't install BOOKKEEP fences in exec IOCTLs on faulting VMs.

> 
> An unprivileged user can chain long-running exec jobs behind a map in-fence
> and issue a multi-range SVM prefetch to park workers on the device-global
> xe->usm.prefetch_wq (default max_active is 2) in unkillable D-state.  That
> blocks concurrent page faults and vm->lock writers, starves other users'
> threaded prefetches, and stalls GPU FLR in xe_migrate_flr_prepare().
> 
> [Severity: Medium]
> Does calling xe_vm_range_rebind() per range regress multi-range SVM prefetch
> scaling?
> 
> Each worker now contends on vm->xe->val.lock and xe_vm_resv(vm) and executes
> xe_device_wmb() once per range instead of once per batch.
> 
> Because xe_vm_range_rebind() hardcodes the device-global cpu_bind queue and
> sets XE_VMA_OPS_FLAG_WAIT_VM_BOOKKEEP, any active cpu_bind job or VM bookkeep
> fence makes xe_pt_vm_dependencies() return -ETIME.  That demotes the no-job
> CPU fast path into serialized jobs while prefetch_wq workers block on fences.
> 

No. Binds are less than 1us, compared to 10us for migrate setup + 60us
for copy (fastest BMG), the goal with threads is hit line rate on the
copy engine so this scales as designed. 

> [ ... ]
> 
> > @@ -3322,14 +3360,39 @@ static void prefetch_thread_func(struct prefetch_thread *thread)
> >  		return;
> >  	}
> >  	xe_svm_range_debug(svm_range, "PREFETCH - RANGE GET PAGES DONE");
> > +
> > +	if (!thread->bind)
> > +		return;
> > +
> > +	err = prefetch_range_bind(vm, vma, svm_range, thread->tile_mask);
> > +	if (err) {
> > +		drm_dbg(&vm->xe->drm, "Bind failed, asid=%u, gpusvm=%p, errno=%pe\n",
> > +			vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
> > +		/*
> > +		 * Don't tell user space to retry, rather let page faults fixup
> > +		 * the pages.
> > +		 */
> > +		if (err == -EAGAIN)
> > +			err = -ENODATA;
> > +		thread->err = err;
> > +		return;
> > +	}
> > +	xe_svm_range_debug(svm_range, "PREFETCH - RANGE BIND DONE");
> >  }
> 
> [Severity: Medium]
> If a single range hits -EAGAIN here, does propagating -ENODATA silently drop
> sibling BO prefetch ops in the same ioctl?
> 
> Neither SVM nor BO prefetch ops set XE_VMA_OPS_FLAG_MODIFIES_GPUVA, so a
> mixed prefetch-only VM_BIND array downgrades vm->lock and runs this path.
> Returning -ENODATA aborts vm_bind_ioctl_ops_prefetch_ranges() and makes
> xe_vm_bind_ioctl() jump to unwind_ops, skipping vm_bind_ioctl_ops_execute().
> 
> Because err == -ENODATA also skips unwind and calls
> vm_bind_ioctl_signal_fences(), sibling BO prefetch migrations and binds (as
> well as remaining SVM prefetch ops) are dropped while the ioctl returns 0.
> 

Preexisting known limitation. Prefetches are opportunistic and if user
does something prefetch in a thread and unmap in another, kinda their
fault the prefetch aborts.

> [ ... ]
> 
> > @@ -3400,6 +3472,19 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
> >  		kvfree(prefetches);
> >  	}
> >  
> > +	/*
> > +	 * Ranges are bound, drop them and their PT op accounting so the IOCTL
> > +	 * bind step skips them. If no PT ops remain, ops_execute() returns
> > +	 * -ENODATA and the IOCTL signals syncs via vm_bind_ioctl_signal_fences(),
> > +	 * preserving in-fence and bind queue ordering.
> > +	 */
> > +	if (!err && bind) {
> > +		xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask,
> > +					      -(int)op->prefetch_range.ranges_count);
> > +		xe_vma_svm_prefetch_ranges_fini(op);
> > +		op->prefetch_range.ranges_count = 0;
> > +	}
> > +
> >  	return err;
> >  }
> 
> [Severity: High]
> Does routing pure SVM prefetches through -ENODATA break VM_BIND in-fences
> and leave vma->ufence wedged?
> 

This actually design oversight allowing in-fences on LR VMs for exec
IOCTLs or VM binds. This is valid, but IMO a different issue and we
should actually disallow in-fences on LR VMs - this should be safe as
our compute UMD certainly doesn't pass in-fences to either of these. 

> When num_ops drops to 0, ops_execute() returns -ENODATA and
> xe_vm_bind_ioctl() calls vm_bind_ioctl_signal_fences() ->
> xe_sync_in_fence_get().  Contrary to the comment above,
> xe_sync_in_fence_get() rejects any syncobj or timeline-syncobj in-fence:
> 
> drivers/gpu/drm/xe/xe_sync.c:xe_sync_in_fence_get() {
> 	...
> 	/* Reject in fences */
> 	for (i = 0; i < num_sync; ++i)
> 		if (sync[i].fence)
> 			return ERR_PTR(-EOPNOTSUPP);
> 	...
> }
> 
> As a result, a valid fault-mode SVM prefetch with an in-fence now fails with
> -EOPNOTSUPP after already migrating and binding the ranges.
> 
> If userspace also supplied an out user-fence, vm_bind_ioctl_ops_execute()
> already called vm_bind_ioctl_ops_fini(vm, vops, NULL) on -ENODATA.  That
> installs an unsignaled vma->ufence, causing all later unmap or remap
> operations on that VMA to fail with -EBUSY in check_ufence().
> 
> [Severity: Medium]
> Is xe_vma_ops_alloc() in xe_vm_bind_ioctl() now wasting pt_job_ops
> allocations for these dropped ranges?
>

We could optimize this in a follow-up patch, but it's out of scope for a
fix.

Matt
 
> xe_vma_ops_alloc() still runs before vm_bind_ioctl_ops_prefetch_ranges(), so
> xe_pt_job_ops_alloc() allocates 384 bytes per range per tile via
> kvmalloc_objs() even though prefetch_ranges() binds each range independently
> and subtracts ranges_count back out without touching pt_job_ops.
> 
> On large SVM prefetches, that spills into vmalloc/vfree (with kernel TLB
> shootdowns) only to free the buffer unused.  Moving xe_vma_ops_alloc() after
> vm_bind_ioctl_ops_prefetch_ranges() would avoid this allocation.
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261222020839.1756597-1-matthew.brost@intel.com?part=1
