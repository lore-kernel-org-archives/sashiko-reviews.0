Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797911073;
	b=U+7Ijc5pue+X+RRIcqHPE1yJW9HvQm8Smg3VL+V/o7ozxkBl5Mjd+qU3h84785EvPp9o
	 0yEqOzovh6zdBO83Evc5ZWRokuhljv6ZcHGA8dsHuEQjAaC7OezMekrEoScq9cOkor0Dx
	 aBfhTQLY9Zswq/sG9i0MSDijHoDCZCtn+ouy7kNz8eRwZ6b/i57WS72twU8e3iP62yG2s
	 gzS323e+sZcZXDgSZiQhNXhjzu//cYMdja7LDyYNa9mh0oSe5cg5kgpc5EGDRfqRghfWG
	 jj9AUxpxajmU+Lduy+RBipplH0FX3prMPskPsfSyHwTAdkUb6SrhrV1uokl/WgXc2jg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797911073;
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
	bh=0Eex7BCA8fId749W/7HhhbjMd8bfTaMtIIRytLlRLOw=;
	b=got/ICp+Rg/5uTEAWSv4W7h0rIViKQ5AUdjBQDlXFUfW7vBW46JcOi7x25VMSxWDYfYU
	 K2/ivpnqMUpqj5MPMXKYPrChhlise+y2hfZt+PVOjz8DlJOPAwP1rwGyFACEUKUzH/P+A
	 tVsVm3gxIrvVzaTa0ozSZCvuRqoVwMzunrPwjI/TJmDgpZEz2vQ2hNFCvAYAdr4J2ZU3G
	 yB2kGHKAUKZvKnuq6Arpc6wCJXLcX4CJgTKHzLsPRb3nAjATRRfb7VwGpWZaymqSF0f5i
	 drVtjenQkGLSFdQF9bVamJ3tuWHa3tH1nHFnUHqjTrK98qnjdO4z9uMtAoOvAHWR97A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ErtwZRIs;
	arc=fail smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04A6C606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 03:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04A6C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ErtwZRIs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797911072; x=1829447072;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=0Eex7BCA8fId749W/7HhhbjMd8bfTaMtIIRytLlRLOw=;
  b=ErtwZRIsOMT9JeE2p4zEVVvVgVyTauNCcvUC5X5GS4PTQ4gh7w6JbqBv
   5d80IZawyrDM/JNyDJVeoGgeKqck1d3aVatHWGOSfo+kXbdnZgu8+ZQvK
   jZ+t5ZcMhE+mu6or3AlHkWH0ILjiwbquTZir+y1zH4PjMQdjjNAPcTapm
   /jqpUb6w1ecgWll0JBNjstWm+Wo3uqAYNeCEsQpG9YmtuQdIaS/1fJ88f
   NntD1CLxd6ZR0aBjPOV27LytAdPeGaWE1Q8uEsVsX1qN0Hm2UAKF28T8f
   Q3Ozx+6kfTrr8CIacaK5PF8Z1ykulFln7sKnfB+JOCDoYhCUeFkIwlP8q
   A==;
X-CSE-ConnectionGUID: ZcXKENJvQhqDHgkzmzEebg==
X-CSE-MsgGUID: CIkZWt3XTV+Y/fNacCxRLg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6943053"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6943053"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 19:44:31 -0800
X-CSE-ConnectionGUID: v3Pq3unTQsqEApelF8+oNg==
X-CSE-MsgGUID: s98LN/wtTaypK/f24a1/ZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="19211215"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
  by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 19:44:31 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 19:44:30 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 19:44:30 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.6) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 19:44:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LA0ZO7lRaPcvboVIaqyh8oH/wDVYI5P51zoYXsAD3UP/he49mZeS4jQYlT81oERfiq3Ebek7PBmvHNVJ4wKdPZJ4VPfkwrP6LbKjGHRmVp0vKKuip9Z++V5gnZ4OGlFxjAzsYtM8nbsMCP/WOHwYKQ6NijpQg7urW7tweP8cqtL2MzElu62dX/jkgNFTwsxCxMf/xObPfffcuUoLqEvZeS1ADeNONhoQFbQem46qKJ2UmVF7BfvaqcpALpGIvmo5XhVETqec8NxwFd8KBN/2k56llCnc58y5F1XfS4LmXGkBecfpdldvP8Q6+tfygEkc52fcv4/5puZ4Y0BwdpDjmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=brHf2bO83H7uAMMcmzaKP5kZex1FLR24AN9V2P5O6qM=;
 b=immRs9Ft4561DjsJRrvVDQkpAuw8Ks72iHZo/OHSaNJ/wM2ZeU0W/9HkqvsPIjctqqBQPo352cUZyhEq2CLZu08GEE+VSdcDyhGbVGZlJhoeX1O73d53gkQyO0hvFMQP1XcpstPzkiLQBEEf/EnQBGiK0c2UQDTT3Hh4QNYtaxkAGgQ4yuA/cawLj9jQnvYzOQRjqIoc87bc+kC7iQ/JXnCzZrRR5FE2H1P3DU92DFSDOakk41g96z1lksEh8lM5OX1aPFIT8qAw58S3SGtxX+GjzT2IruByCjny+2Gxp1yZ+hclUcrtKxFcPQGp6p1e64MNIaHtZ0ncSPPVPv0ocQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MW6PR11MB8437.namprd11.prod.outlook.com (2603:10b6:303:249::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 03:44:22 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 03:44:22 +0000
Date: Mon, 21 Dec 2026 19:44:19 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe: Bind prefetched SVM ranges under the range lock
Message-ID: <aynyE9HQtZlWfKFN@gsse-cloud1.jf.intel.com>
References: <20261222020839.1756597-1-matthew.brost@intel.com>
 <sashiko-outbox-283625@kernel.org>
 <aynq1vGOojDQ7h6e@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aynq1vGOojDQ7h6e@gsse-cloud1.jf.intel.com>
X-ClientProxiedBy: SJ0PR05CA0086.namprd05.prod.outlook.com
 (2603:10b6:a03:332::31) To CO1PR11MB4787.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MW6PR11MB8437:EE_
X-MS-Office365-Filtering-Correlation-Id: a378e524-8724-488e-bc74-08df5fdddd74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261028144727099003|261026140227099003|261026121527099003|6133799003|56012099006|4143699003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: XgiIuEyJyDvmeM99OlUpg0H2VQqiuiEqVZ4G6eubHU3s7Zteb9OowbPrYLdtgShmijImNXoIarSASTqV3aI87cWUayuy3rLNWyVJCgrabfYLR/h87vNJvuDsl9XVIV/fO7xj4/ihxrnGpuqVGDslAp1FEc4F8MORTxfnquKYo6HWKUAAy4Cqe0WXNlGM+Aoz5EhOUY6RBnzU6aZjFdt2BKFIoSdkaaqngtVTbR5cnZTxRAHIXJgTrnrscZ65nxG+q6mVDeS9jbz8KrZ2nL8a696kZnH8EkEaU8P+bzxaCTBP2bny/zIrTrUS653mWPs8xMvOhE3FS76sR0XLFOyv1nJMOeGuT5Uc59MUK47BlgP608Dr9rtTu/bxnUXyAgoRTEQq8A5K4J1OIbNgyGK0JH436VNHBcMzdtO+3cBxzLDua3JfWdaYlDnt1jawrokb7D+PFUtqNycDCupxhFkIDzxNvyEEeZg78sydWtbVHto6lD6YCqM3CGbcdxkI0LB9qDiOaiu1d1RTkyFjXD40cRfcj+SYE9bntPqIqCb2KztoaMiYuPNFTUbjDXhlMtv4fZZJTErMw+n+7z7RswX1VYzEm77JCTWJMWuIi+qsNkY=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261028144727099003)(261026140227099003)(261026121527099003)(6133799003)(56012099006)(4143699003)(11063799006)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?qD6ldvWLq03kJLWoaevsTwvytGPYTIymJBoLuzRhA3FKMrV6hFpLsQt7mu?=
 =?iso-8859-1?Q?n2Knb6ntt6YSZ8RoSoLTugLsE1pNalGBKcIhrIftIfnvgK5BPqRFGcYG7e?=
 =?iso-8859-1?Q?cgpABOeoI1M3yNj7WQRDeG4GzQSninv2GEN/dfv/Oy5W9un7bBbj1kOAJ3?=
 =?iso-8859-1?Q?Ud+l6xSAkKz55TgDTWCDvxEuIht52TcleShI08ARFxdmBfp9iycXAr+PNZ?=
 =?iso-8859-1?Q?gajTEtNccz98Q5G9JDHVUnItBfY03VonprZMkaPfvQAQ74nVVxnl26R4VE?=
 =?iso-8859-1?Q?ovLIkJSSo12EPmS4LslxQFZT6EaBrYqNxNh6A6THgdOhvv/LcFMn23BtLG?=
 =?iso-8859-1?Q?51D6sr4TSuBudEOZJrLppI6x21JIknfDY9Xj7Qp0O6XaU71Sdc8ZvYQCoi?=
 =?iso-8859-1?Q?bI4uBW1PUf4C8dQ4RtGMaq0Ubwo+1KFmyYRJDGa3iSqk5MEywzPvK7tKRz?=
 =?iso-8859-1?Q?ryXP3ZWUx7Lpb4AED4HoUPuF55BpJgWjfqfHpdtYxr+9CC1KkLmtKfzOds?=
 =?iso-8859-1?Q?0gRSNlcJXepdpMvfb4vGKlt9Pka6BvDgC4imTE0qg/hy3FHibHRdnXmUhf?=
 =?iso-8859-1?Q?uzZCqYii/CLEFr23husj8n2AIhCVy4wTF3mNIwZEO8Qj4ske/w2cpJJ2br?=
 =?iso-8859-1?Q?E5yQRAtez2S0zldxx6oylMwqEhLtMUSOqCguM3uG9BgJvx9l7Hlve2zUq3?=
 =?iso-8859-1?Q?GwdO3WXPb39bey3y84iXuMxIUoKit+WyyXe9NJQGReUznDMVFSKMWbeEQG?=
 =?iso-8859-1?Q?Z8tkCjacVI8ICW5TY9bo1JXCX3BQQG6CYvoEzdlpzjNl9qloWwCfrQoKTJ?=
 =?iso-8859-1?Q?Ca7WkLAugwYnGU2QoJW6YHvRUET/kacYLrxWMhjKx0w+8x3AfmGiiokVfH?=
 =?iso-8859-1?Q?Dpb3C1Q9cSH30ov6wmyx4SfWmK9akOWdPGCrtxOi+kN4sNiyLVBCpJbgl/?=
 =?iso-8859-1?Q?kv6gTkqXpPO5rn3ZsnguS8IvkBb7OQigmDCb6kSg6e5qMYOglw5EetT8mC?=
 =?iso-8859-1?Q?RZakqg8lXEAvpp4cV7Un12bdEA8FsNwTEmRiNy/kcqEFbRHKX37w6GLyMG?=
 =?iso-8859-1?Q?LgEJ5XBEp8YO/RmFI8Zq8gNZHyo6suUAxZSLTgOy6rJTxUcTu9dMwfWF/M?=
 =?iso-8859-1?Q?846eC9Z9VwP/P3+TEq3OJ9mvmKZDeJ4mAr/Hfi1HvTyB+XVKd4Rs58qQJ/?=
 =?iso-8859-1?Q?E7dWVit/Fkfd1YShiDTBv6vz3fsFKPf2PigGOI1fYc5NQ9gEXWsl3Utmk8?=
 =?iso-8859-1?Q?L2+vzqTkn20EEiPDveZ0Ouub7h86pU/JDsxpsPRotyU2XLfCx4RLXvrcry?=
 =?iso-8859-1?Q?H33ZE9gdLvg+8GgSCIHFgnO/bEkVlucG/cv9uki8LQB2ImduY14uc7FrV1?=
 =?iso-8859-1?Q?EU/os01HJQpmbiwa3pgF2Wn4Dp7Ow38cuaDzwq4Ev2RsBjcHnrVOKhvgRA?=
 =?iso-8859-1?Q?HwoNH9+FfioRl/0yAr2hOU9oWIzYRI1+sv37lZxdhKMQBjYE/K594hwjlf?=
 =?iso-8859-1?Q?xc/0AKJYJP7VoDNEKipuke/P9c41tz50elTFhK5EksLuK68iB8MRC29Rij?=
 =?iso-8859-1?Q?Abd5wGwm2bzQVLlqac6TMxxyQK/sBGwcR5rlia3OgMs8SRmqm9/4Sg5CIa?=
 =?iso-8859-1?Q?1wnvlfSnAGiSwj33MAZpzXrncavrQkLQhwJltmgPcqa84k7EJ4auYx+tMs?=
 =?iso-8859-1?Q?nRcz4EdZQFxEmMWMion4sshKcFi4KTgyVQX+l5ERZweQop40sKBeXxwEGp?=
 =?iso-8859-1?Q?nlgH5MrIdMf+ack2cZ9KdpX8fedSmV5d/dqUy4YNpTQDH7KaJcNeZ0c9eA?=
 =?iso-8859-1?Q?AyPmBg30WGadDPL41to6hf0WNUQN7f8=3D?=
X-Exchange-RoutingPolicyChecked: a4wzWP6GZTI9yWhYup770rS1cSPFRQGCqFTPCMW542FmXCSOIySnqWuF6RttzIygHz7/3/v4fCYAoC8PJKY1SPEBYqOLFWc/jiana+A4lvHsijWGh0/QorB1/sc27m6L81y7YW09+RrpjRJHS7Xh4oqPDMVA0Qhb4CeICNOG9FyJAgWlIKA0AxkZVbfkcwjmBbOKbOTniBv0YuE+Vs7lFpNXgONykFkexiO0oMOCs0M0jppfgYKEIE0Kax98/5aW5i6YNTHMpNLA94tP7vqQOlJM5qXDlHzfSpOo6A0ZPL+VN20Q+nVcPnzI2mKlqRj0euEyq6fpard1z8Mxy4w9AQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a378e524-8724-488e-bc74-08df5fdddd74
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 03:44:21.9846
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3ZtcVcpnP7UPVThf9/2NS6YY6TflxiRiPqrSexynXh6yGjYMu/PkiUelBBgKCbV/neC6XQCgsIvWW9jDRQjHQA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR11MB8437
X-OriginatorOrg: intel.com

On Mon, Dec 21, 2026 at 07:13:26PM -0800, Matthew Brost wrote:
> On Tue, Dec 22, 2026 at 02:26:28AM +0000, sashiko-bot@kernel.org wrote:
> > Thank you for your contribution! Sashiko AI review found 5 potential
> > issues to consider:
> > - [High] drm/xe: prefetch_ranges() breaks VM_BIND in-fences and wedges
> >   vma->ufence
> > - [High] drm/xe: prefetch_range_bind() uninterruptible wait hangs IOCTL
> >   and prefetch_wq
> > - [Medium] drm/xe: -ENODATA in prefetch_thread_func() drops sibling BO
> >   prefetch ops
> > - [Medium] drm/xe: per-range xe_vm_range_rebind() regresses SVM prefetch
> >   scaling
> > - [Medium] drm/xe: xe_vma_ops_alloc() wastes pt_job_ops for dropped SVM
> >   prefetches
> > --
> > 
> > commit 1230db86fe680695ea6f248aa7c7d08d544fa660
> > Author: Matthew Brost <matthew.brost@intel.com>
> > 
> > drm/xe: Bind prefetched SVM ranges under the range lock
> > 
> > This commit binds prefetched SVM ranges inside prefetch_thread_func() via
> > xe_vm_range_rebind() while holding svm_range->lock whenever vm->lock is
> > downgraded to read mode, then drops the ranges from the prefetch op so the
> > deferred bind step skips them.  It also adds a lockdep assertion in xe_pt.c
> > requiring either vm->lock in write mode or range->lock when preparing SVM
> > range binds and unbinds.
> > 
> > > diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> > > index c774804ca5567..b31ebafd63d49 100644
> > > --- a/drivers/gpu/drm/xe/xe_vm.c
> > > +++ b/drivers/gpu/drm/xe/xe_vm.c
> > > @@ -3269,9 +3269,47 @@ struct prefetch_thread {
> > >  	struct xe_vma *vma;
> > >  	struct xe_svm_range *svm_range;
> > >  	struct drm_pagemap *dpagemap;
> > > +	u8 tile_mask;
> > > +	bool bind;
> > >  	int err;
> > >  };
> > >  
> > > +static int prefetch_range_bind(struct xe_vm *vm, struct xe_vma *vma,
> > > +			       struct xe_svm_range *svm_range, u8 tile_mask)
> > > +{
> > > +	struct xe_validation_ctx vctx;
> > > +	struct drm_exec exec;
> > > +	struct dma_fence *fence;
> > > +	int err = 0;
> > > +
> > > +	lockdep_assert_held(&svm_range->lock);
> > > +
> > > +	xe_validation_guard(&vctx, &vm->xe->val, &exec, (struct xe_val_flags) {}, err) {
> > > +		err = xe_vm_drm_exec_lock(vm, &exec);
> > > +		drm_exec_retry_on_contention(&exec);
> > > +		if (err)
> > > +			break;
> > > +
> > > +		xe_vm_set_validation_exec(vm, &exec);
> > > +		fence = xe_vm_range_rebind(vm, vma, svm_range, tile_mask);
> > > +		xe_vm_set_validation_exec(vm, NULL);
> > > +		if (IS_ERR(fence)) {
> > > +			drm_exec_retry_on_contention(&exec);
> > > +			err = PTR_ERR(fence);
> > > +			xe_validation_retry_on_oom(&vctx, &err);
> > > +			break;
> > > +		}
> > > +	}
> > > +	if (err)
> > > +		return err;
> > > +
> > > +	/* Wait under the range lock so the pages can't change underneath us */
> > > +	dma_fence_wait(fence, false);
> > > +	dma_fence_put(fence);
> > > +
> > > +	return 0;
> > > +}
> > 
> > [Severity: High]
> > Can the uninterruptible dma_fence_wait() here hang the ioctl thread and
> > starve xe->usm.prefetch_wq?
> > 
> 
> None - issue binds are fast, less than 1us.
> 
> > xe_vm_range_rebind() sets XE_VMA_OPS_FLAG_WAIT_VM_BOOKKEEP, so
> > xe_pt_vm_dependencies() makes the rebind job wait on every unsignaled
> > DMA_RESV_USAGE_BOOKKEEP fence in xe_vm_resv(vm), including prior pipelined
> > binds waiting on syncobj in-fences.  Both xe_validation_guard() (with empty
> > flags) and dma_fence_wait(fence, false) block uninterruptibly while holding
> > svm_range->lock, with the ioctl thread holding vm->lock in read mode in
> > flush_work().
> 
> Exec IOCTLs can't install BOOKKEEP fences in exec IOCTLs on faulting VMs.
> 
> > 
> > An unprivileged user can chain long-running exec jobs behind a map in-fence
> > and issue a multi-range SVM prefetch to park workers on the device-global
> > xe->usm.prefetch_wq (default max_active is 2) in unkillable D-state.  That
> > blocks concurrent page faults and vm->lock writers, starves other users'
> > threaded prefetches, and stalls GPU FLR in xe_migrate_flr_prepare().
> > 
> > [Severity: Medium]
> > Does calling xe_vm_range_rebind() per range regress multi-range SVM prefetch
> > scaling?
> > 
> > Each worker now contends on vm->xe->val.lock and xe_vm_resv(vm) and executes
> > xe_device_wmb() once per range instead of once per batch.
> > 
> > Because xe_vm_range_rebind() hardcodes the device-global cpu_bind queue and
> > sets XE_VMA_OPS_FLAG_WAIT_VM_BOOKKEEP, any active cpu_bind job or VM bookkeep
> > fence makes xe_pt_vm_dependencies() return -ETIME.  That demotes the no-job
> > CPU fast path into serialized jobs while prefetch_wq workers block on fences.
> > 
> 
> No. Binds are less than 1us, compared to 10us for migrate setup + 60us
> for copy (fastest BMG), the goal with threads is hit line rate on the
> copy engine so this scales as designed. 
> 
> > [ ... ]
> > 
> > > @@ -3322,14 +3360,39 @@ static void prefetch_thread_func(struct prefetch_thread *thread)
> > >  		return;
> > >  	}
> > >  	xe_svm_range_debug(svm_range, "PREFETCH - RANGE GET PAGES DONE");
> > > +
> > > +	if (!thread->bind)
> > > +		return;
> > > +
> > > +	err = prefetch_range_bind(vm, vma, svm_range, thread->tile_mask);
> > > +	if (err) {
> > > +		drm_dbg(&vm->xe->drm, "Bind failed, asid=%u, gpusvm=%p, errno=%pe\n",
> > > +			vm->usm.asid, &vm->svm.gpusvm, ERR_PTR(err));
> > > +		/*
> > > +		 * Don't tell user space to retry, rather let page faults fixup
> > > +		 * the pages.
> > > +		 */
> > > +		if (err == -EAGAIN)
> > > +			err = -ENODATA;
> > > +		thread->err = err;
> > > +		return;
> > > +	}
> > > +	xe_svm_range_debug(svm_range, "PREFETCH - RANGE BIND DONE");
> > >  }
> > 
> > [Severity: Medium]
> > If a single range hits -EAGAIN here, does propagating -ENODATA silently drop
> > sibling BO prefetch ops in the same ioctl?
> > 
> > Neither SVM nor BO prefetch ops set XE_VMA_OPS_FLAG_MODIFIES_GPUVA, so a
> > mixed prefetch-only VM_BIND array downgrades vm->lock and runs this path.
> > Returning -ENODATA aborts vm_bind_ioctl_ops_prefetch_ranges() and makes
> > xe_vm_bind_ioctl() jump to unwind_ops, skipping vm_bind_ioctl_ops_execute().
> > 
> > Because err == -ENODATA also skips unwind and calls
> > vm_bind_ioctl_signal_fences(), sibling BO prefetch migrations and binds (as
> > well as remaining SVM prefetch ops) are dropped while the ioctl returns 0.
> > 
> 
> Preexisting known limitation. Prefetches are opportunistic and if user
> does something prefetch in a thread and unmap in another, kinda their
> fault the prefetch aborts.
> 
> > [ ... ]
> > 
> > > @@ -3400,6 +3472,19 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
> > >  		kvfree(prefetches);
> > >  	}
> > >  
> > > +	/*
> > > +	 * Ranges are bound, drop them and their PT op accounting so the IOCTL
> > > +	 * bind step skips them. If no PT ops remain, ops_execute() returns
> > > +	 * -ENODATA and the IOCTL signals syncs via vm_bind_ioctl_signal_fences(),
> > > +	 * preserving in-fence and bind queue ordering.
> > > +	 */
> > > +	if (!err && bind) {
> > > +		xe_vma_ops_incr_pt_update_ops(vops, op->tile_mask,
> > > +					      -(int)op->prefetch_range.ranges_count);
> > > +		xe_vma_svm_prefetch_ranges_fini(op);
> > > +		op->prefetch_range.ranges_count = 0;
> > > +	}
> > > +
> > >  	return err;
> > >  }
> > 
> > [Severity: High]
> > Does routing pure SVM prefetches through -ENODATA break VM_BIND in-fences
> > and leave vma->ufence wedged?
> > 
> 
> This actually design oversight allowing in-fences on LR VMs for exec
> IOCTLs or VM binds. This is valid, but IMO a different issue and we
> should actually disallow in-fences on LR VMs - this should be safe as
> our compute UMD certainly doesn't pass in-fences to either of these. 
> 

On second thought we have patch in the tree from myself, reviewed by
Thomas where explictly allow this. So this one seems legit and also
pre-existing in some cases too.

Will include a patch prior to this one which fixes this.

Matt

> > When num_ops drops to 0, ops_execute() returns -ENODATA and
> > xe_vm_bind_ioctl() calls vm_bind_ioctl_signal_fences() ->
> > xe_sync_in_fence_get().  Contrary to the comment above,
> > xe_sync_in_fence_get() rejects any syncobj or timeline-syncobj in-fence:
> > 
> > drivers/gpu/drm/xe/xe_sync.c:xe_sync_in_fence_get() {
> > 	...
> > 	/* Reject in fences */
> > 	for (i = 0; i < num_sync; ++i)
> > 		if (sync[i].fence)
> > 			return ERR_PTR(-EOPNOTSUPP);
> > 	...
> > }
> > 
> > As a result, a valid fault-mode SVM prefetch with an in-fence now fails with
> > -EOPNOTSUPP after already migrating and binding the ranges.
> > 
> > If userspace also supplied an out user-fence, vm_bind_ioctl_ops_execute()
> > already called vm_bind_ioctl_ops_fini(vm, vops, NULL) on -ENODATA.  That
> > installs an unsignaled vma->ufence, causing all later unmap or remap
> > operations on that VMA to fail with -EBUSY in check_ufence().
> > 
> > [Severity: Medium]
> > Is xe_vma_ops_alloc() in xe_vm_bind_ioctl() now wasting pt_job_ops
> > allocations for these dropped ranges?
> >
> 
> We could optimize this in a follow-up patch, but it's out of scope for a
> fix.
> 
> Matt
>  
> > xe_vma_ops_alloc() still runs before vm_bind_ioctl_ops_prefetch_ranges(), so
> > xe_pt_job_ops_alloc() allocates 384 bytes per range per tile via
> > kvmalloc_objs() even though prefetch_ranges() binds each range independently
> > and subtracts ranges_count back out without touching pt_job_ops.
> > 
> > On large SVM prefetches, that spills into vmalloc/vfree (with kernel TLB
> > shootdowns) only to free the buffer unused.  Moving xe_vma_ops_alloc() after
> > vm_bind_ioctl_ops_prefetch_ranges() would avoid this allocation.
> > 
> > -- 
> > Sashiko AI review · https://sashiko.dev/#/patchset/20261222020839.1756597-1-matthew.brost@intel.com?part=1
