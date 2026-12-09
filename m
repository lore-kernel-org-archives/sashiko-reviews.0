Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.21
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796825438;
	b=xMQfqXhsvzCGgrb6muMpL5Qjf9Gc5167TOHYjFjA3ZM8hkNWpUSduBgelBvMauqVHonP
	 UHIg5XFlm10HKRG1lN/WapsKRAf0JRKWjbATE/ME/hCTAruuYXr0i7zggCJlpOPF+gjTF
	 bo3XR9iNbnLWZ/V8xjvPynSblkxWambcaFcP00DG3+1lmA/JtCmxEwtWjNY+d9YpNaixd
	 jBTJwvApaZqfbzYh/JWhRmOdaM9L3bPFJX9HweOUjtDrtPdaYDikvHEgTFrxHcWQUwywu
	 qY7emnF1ZzeYOy/sm6Fe6kvfPhd0GaYL57+y5VNFGaJgCl92x6Sc5GBhyaiQkQN54/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825438;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Date:From:To:CC:Subject:Message-ID:
	 Reply-To:References:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:Organization:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:X-OriginatorOrg;
	bh=zxJY5gfWi//Hp+JSmn0x1I5NiQ5LEv6eCk8Cj+uwGCg=;
	b=DWekTn45ok+qIuDw57JU2L8A1NdVmyKZMpoBy/Fw3aMp/jzlYS0WYbGXqyErc+YstwDj
	 /3tQgvNd4rduqsdtDSEvx3PmSrrs7TwXEW4SHCQ/ewcrfXkDuqTaAFO3mDAOhkOSltJ1m
	 ocHz8hHD6nkBij/n15HISxROg0c74bE2y1PxOod2Ml7lvaTwlyGV/AkbSuWUZf3K2DtCa
	 R8AIYogxJW+Iiyz4Yru3n+LE4QbJ0tG8tGZg4U2O7E5WgtwKkmhjoCtwia+yJqCQ511GC
	 jrBE+v3VbPJ8R5DCKr1gMVIXpwEUgJxWJlfTB2sityP2Ln+IckW/juFAs8OtcZgfMPg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BLWDCpz4;
	arc=fail smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 974F3606A31D
	for <sashiko-reviews@lists.linux.dev>; Wed,  9 Dec 2026 14:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 974F3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BLWDCpz4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796825438; x=1828361438;
  h=date:from:to:cc:subject:message-id:reply-to:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=zxJY5gfWi//Hp+JSmn0x1I5NiQ5LEv6eCk8Cj+uwGCg=;
  b=BLWDCpz4u72LwOHAtn91/TWzF7w1AIny901v6hwc/NmdxM5c4y13O658
   ubnnUV/RXcpUtjXCzj43cFq4yoa6/DX8CF3KlEJmOAy3I4n+njceCmM30
   XxH6qprFcJ7CAA2SqFgK1V2w5wpPe3PPgerunmmbnyMYqHasqyvP9OFuk
   wwJRmaCCJr0/hnm4dMpmBNrxsqF2hCvUjFKoDI+jrJESoAiyrLZcnyIKr
   2wZ8mntChUeXI3BAOONmKcAoi+bb9oRdevV4ly8cDLYZm3CZtXxNdC+9G
   R+ZYpv392MepNJnfRBVPBxGJL5m3tOzzB1XYNTKjZZZjd3j4odsI63R2T
   A==;
X-CSE-ConnectionGUID: 7FsBnFxMQSmGtB0aVyKYOA==
X-CSE-MsgGUID: mhnhfyLBTJ6yEbV1UsXz6Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5902984"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5902984"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:10:38 -0800
X-CSE-ConnectionGUID: ttBZ2RlSR8SwE4HsXeh8ow==
X-CSE-MsgGUID: 4Zt9HkJFQkW7o1X4wwZr4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6772702"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 06:10:38 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 06:10:36 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 06:10:36 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.65) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 06:10:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NlZpaL2XxeqJpiYGOxqMBpo0jDg3bXmw3pN4XAkc0oNvh4tNRl1zE8rJd118yWoCASzCmnjk+r6PfDvKEbAz9P2ycYIDI7m8jvXPgzTjL+6qVK5D6ZYnFAEF/qApfruhn4bfUi4xyO1OSf1AGPxlmCx4agP1BJBPzKewdFWyTdaIiKFKtpjTZJ7DQ6OnvXCMy8RbdfHC91lILrG5uvuw7u89deyCDlAuXpnRzWdVRbA5gfaWHp+dw9B9aM61NpzoW8u3+LVAvGNbOuOKopakoN3ApQHOxgnYIHx0Vt9njG1V/9nwQSEfL1FihxbU7oZRCweI8kmTxSC80avuKgLMww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qkg/zMCAMNmhp4ZJR9w/0slkj3dltuXMBuZAjvA87Oc=;
 b=qdCzaYTSKXs8cWl+Pehg67eYKGgZHDLychpyT08WiHSdTczjWfKLBMEgg54o2/YZs/sd7NrgQiY6EwI+NhbK2Zr3oupqetq7+J9LF9EFgCCl0ddqTP4tVs0KkulpOjo1y6qjNL2cJ4sjlJawDMremx3HwVsr7/QaPjh3U9877yoUU+cf7GziDBcojsC6m150dK4OpLB6p3ESr09bpUA82N7ySLhvA4ZdDPLXwoMuvw8l2w/wmYKbXfkNfXX1yK/5MpI0QrZmARcTfrBLKtgOTA5aOAYsfxMzMRyCY0dwjLlyJUaF2p8kfdpKPA5Gm2wR/m5qr0q4CjOkrIQ00kAHGQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by SJ2PR11MB8421.namprd11.prod.outlook.com (2603:10b6:a03:549::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 14:10:27 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Wed, 9 Dec 2026
 14:10:24 +0000
Date: Wed, 9 Dec 2026 16:10:19 +0200
From: Imre Deak <imre.deak@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 04/13] drm/xe/display: Distinguish failed system
 suspend recovery
Message-ID: <axlhS_LXxSwVlZsQ@ideak-desk.lan>
Reply-To: <imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-5-imre.deak@intel.com>
 <sashiko-outbox-255119@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-255119@kernel.org>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GVZP280CA0051.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:271::13) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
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
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|SJ2PR11MB8421:EE_
X-MS-Office365-Filtering-Correlation-Id: a29d0ce9-1ce5-4c01-cf2d-08df55fe2b3c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|366016|23010399003|1800799024|4143699003|11063799006|261009223027099003|18002099003|22082099003|56012099006|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|10067099003;
X-Microsoft-Antispam-Message-Info: eystE3B3e1jHZdGScUrx3p3S4qgPfmL1/uS7AspjWRZdwS9mkdfdRyK1ryD5WKlqwAhJ3PeL2MzZWZp3BKPo/vPFx3iEio9sYcJmW1RXgghA5YRH/dd+E0R/m+m8WFZO4t8UGLRI+L1GiUJiGDyI6Fpz8AJ55uMOs7AXo5CQEjIlVKU5AMfakd/DOQRgrFuBVOX/tmm80jCr9tppIqETwPCMaCAzecbQSjXMezXsH+HTC4oNQWfKRt0zwPebxESJ/NkVIf61jmhGPVrsnSOaNgscBwUgI8+T2WoAlZbJdtuA2KPZoacOIGE/fT+NT9oxj2gB+5pb7Ho/rsSeu+33avTXUYBxX+xw/3s3Src0/jVPnmg7P8gK2GJis02jlYiD41YX4Bw1aufp5PnLiIc0ZZlW/JNi2VWpBeWXFBSa2/UCmkGUnh6gU+MdR1GNU/0ypHPCFUoHY/8lQ9KXq8yOSj0F989e4hMRdrFyYOTBzz/03SVc6dsGoO7MilKc3HMJ11kAi5Y2fbnD8BXlAN5mHtryQGzVWSEP5OLiUhC28VQRVx+BF9au/4Lx9++TiILe0aBZf65a6HosV24THbkCjQhHQb1BRXwhmj6rsYros5w=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:IA3PR11MB9273.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?6Lpd8zZ7Yt/vOfdB0fmRHL9t1592qbRO23ExvQjOHJBHY/lSjSFPZe04tj?=
 =?iso-8859-1?Q?AovYLPUzs07gE2s3HKBOcNX1eq1+PBhWjHB0IzsUvU8A2cD194ojjMjB8a?=
 =?iso-8859-1?Q?HPwSaj4d4/Qmp9+L2Fl2kVjPVTEk1fca+k2oQ18Z94XsbFhslfKaf+p5Ma?=
 =?iso-8859-1?Q?zjz6yNjSi+wgwKNDnf2J89+5773DHlh6Yooe85jVJUlDQB1BAF8ucFyxJT?=
 =?iso-8859-1?Q?LW0fkJBMJGjy4kUhUs2USFgE/FtLbgU4VT0GPUzWrAhSvibQ8KHBaJNmzE?=
 =?iso-8859-1?Q?E7gjAMjdGCh1B0mWVMjCgeWrk9ox/8y6+SrEYjYmo1Vk/QfWobufJhLLWR?=
 =?iso-8859-1?Q?RxMBmCqEjo//vlPbYlm1T7u7kM6FGpnu5Ie7NEWX/R4FsBqTSIsaOxkARl?=
 =?iso-8859-1?Q?4r08giY4b2nIHpkcK8FBfB20qPfzcktImfLLQZoURiYPq56tqwmcLGbBY+?=
 =?iso-8859-1?Q?FIuBYAHF34rHiIgMdDQmTH6zAZSFEUfI5gMrz8+xc6bajgXgwSHxyAVzv/?=
 =?iso-8859-1?Q?rctkJ35jUi5S08q4qk7w49t1hkBNNMUOvaeR5X+Q8TuAF1lKH6ozaccWju?=
 =?iso-8859-1?Q?9vZzpZfbYeRBe0quMgHYTYRvlPWsHkF8AvwUfxNgowqmjlg/0FebCFPVyE?=
 =?iso-8859-1?Q?4kFVHPo/hFWj1DVUt9Oi8lEFdWKknlVUfcWtLZERS6W6DRM6LtJkuqLYf7?=
 =?iso-8859-1?Q?OXxgLp9S0AQzU7QkjuhR1GgVEMFDaaRrkSQfoaTp+WtKzuANVDiMGPwA43?=
 =?iso-8859-1?Q?FksFZya2D0PE6UukaeCaAGcNe0RRdh5vwSa/5tS9KUPZ9U8FlgvZDYxmTq?=
 =?iso-8859-1?Q?rXGJ2UueMSzIpKvndE4JFA7ELT3FFNUJrRg2qSwc3aqv3K/1MRGHvQG60J?=
 =?iso-8859-1?Q?Sk9QmYfPn4SjaUyE4PYN9TvKg+rE94ruTbCCKCEVtsuvswoqUFvv7btEj+?=
 =?iso-8859-1?Q?srAfVxgRQFkXi694xLkR802BaMucRM5HXm+bAcCb07p623LgvqzUxejcd+?=
 =?iso-8859-1?Q?0nwhgWcd1+TJL13iao1bEtxFjCsh/aBVMNDFb+N7THsBHCjbnVUtBMsZi+?=
 =?iso-8859-1?Q?74iSPf8rJpr+/b0hio0btuvtHM0tE4qQ6Jx4jnWQJX4VeerBbYWcbKVrG1?=
 =?iso-8859-1?Q?/NsOQJzxycTI2KeL+ixmgsOE85nB5Rsk0tK9bdd2jc9EDl0iHkuTusWUAJ?=
 =?iso-8859-1?Q?cFJP6RU800nSHotoRzGwnNriP507iRznncbFyn010RUTFrZyXnOMIvqqiY?=
 =?iso-8859-1?Q?uE5Drla1FoEhBldOCa41WCpym0aWsww1jUTMNfQxyjszVPYvSM3hAuzAGh?=
 =?iso-8859-1?Q?UGpXDlLu79uTE6OBRCz1GktkHbbhIcRyEe3jlOMdR6eOHEf8zhIh+u3KOs?=
 =?iso-8859-1?Q?32PZppSefpSj2M1DfxoO6rk2SMcX9MX6NKYh6XCZR4MsH0ouqK2pU3W31O?=
 =?iso-8859-1?Q?owWibL6+NUKlT8cJks8b43qPta0rvPA5HDEIkA/r7Gp5Br/R/y5dRJfHEu?=
 =?iso-8859-1?Q?YC8YnLH0SFGCcI1Ed4fWXPhKNfJQ5W44+rZVuJpMFnOjP8lnLgUvPSV/KT?=
 =?iso-8859-1?Q?1+x9Xl09NZ3FsEo0xcmDD7i3MLEEF13MB2gwrEKW0jEgtcwhMyIy5cB/AN?=
 =?iso-8859-1?Q?N4OpYnMD7hDt9V28zDAQknIKmfkRYr5vkhdkE72glVE6U4To6avSACu9Ti?=
 =?iso-8859-1?Q?DvOI0yAZof+nAbNvU1EBJek4UWFIRZrxopor9f5Mh7wM0DKVuDMWibCrFD?=
 =?iso-8859-1?Q?p0Z7if124UAmb+kzwEWT2dcz3+1FtrANULPbh7cHtkoLJYcCioopprjeqC?=
 =?iso-8859-1?Q?rLwNmy9r/g=3D=3D?=
X-Exchange-RoutingPolicyChecked: id1//iWzBxFOIjPTFvAVzW2sWcCvND0n8C/C8UQokQAhYmY2zkUJCebzDxmDull/S+o5Ypj86TdPPNr8S+zuVT9UViF0our64FH3ciFHFqgNYdnWb4BN9mde0HF73eK4Rf6YKx+jgTLjioLoWptah/Kd7173+Jk0YhRQsRBJMHTM0Ir76YIWi8pgnyJpXyBN9s4Dd126ovuoNfyYZROAoQVtT0zsskkCEMJ3wTH7dNr5iYkMMudhYyan7YMUEWL/lhbO4ocfNDeCzDHYhn0CllxvpU30NGCXMSjd2NBIYYjUohArceROkUdjp3sshQMUdRn2hQkDpl4wfunwc13DPg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a29d0ce9-1ce5-4c01-cf2d-08df55fe2b3c
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 14:10:24.7227
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QbfU7Iu8GWYnLa2QRSKBfNIFO7rE74nKTbPYQYvVPpJddIfmHK+81EsuWsPzor82bdGq/OotAveTCbz9t/YSlw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8421
X-OriginatorOrg: intel.com

On Mon, Dec 07, 2026 at 09:10:56PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe/display: unaddressed v1 maintainer request against
>   suspend_failed
> --
> 
> commit 65d0d89daf8cc429ecb2cc4199c8d59a1762ff91
> Author: Imre Deak <imre.deak@intel.com>
> 
> drm/xe/display: Distinguish failed system suspend recovery
> 
> This commit adds a suspend_failed parameter to xe_display_pm_resume() so
> the failed-suspend recovery path in xe_device_suspend() is distinguished
> from normal system resume.
> 
> > diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
> > index 6a179d0683e50..0f35105b7d29c 100644
> > --- a/drivers/gpu/drm/xe/display/xe_display.c
> > +++ b/drivers/gpu/drm/xe/display/xe_display.c
> > @@ -283,7 +283,12 @@ void xe_display_pm_resume_early(struct xe_device *xe)
> >  	intel_display_driver_pm_resume_early(display);
> >  }
> >  
> > -void xe_display_pm_resume(struct xe_device *xe)
> > +/*
> > + * FIXME: Disable display-only interrupts at the end of xe_display_pm_suspend()
> > + * and reinitialize them here, including failed-suspend recovery. That would
> > + * remove the need to distinguish recovery without an interrupt reset.
> > + */
> > +void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed)
> >  {
> >  	struct intel_display *display = xe->display;
> 
> [Severity: Medium]
> As reported by Jani Nikula on v1 [1], display suspend/resume interrupt
> handling should stay uniform between i915 and xe rather than introducing
> an xe-specific suspend_failed flag.
> 
> Deferring display-only interrupt teardown forces commit
> "drm/i915/ddi_mgr: Handle DDI pool system suspend and resume" to carry
> the xe-only suspend_failed parameter into shared intel_ddi_mgr_resume(),
> where i915 always passes false.
> 
> Can xe_display_pm_suspend() disable display-only interrupts and
> xe_display_pm_resume() reinitialize them so both drivers share the same
> resume interface?

I explained in my reply to Jani why I added handling for the failed
suspend case [1]. I also explained why I kept the DDI manager resume
calls in the non-display code for now [2][3].

[1] https://lore.kernel.org/intel-xe/axcFrAoWJ6xNWpwv@ideak-desk.lan
[2] https://lore.kernel.org/intel-xe/axcGl-NDTMSqLamR@ideak-desk.lan
[3] https://lore.kernel.org/intel-xe/axcHBDFd7FdDgRSD@ideak-desk.lan

> [1] https://lore.kernel.org/r/6c6693b410e6ea3ff65cc30fb4f373c9301bcc1e@intel.com
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261207192418.1584765-1-imre.deak@intel.com?part=4
