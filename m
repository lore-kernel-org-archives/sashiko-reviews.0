Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796101827;
	b=Tdb6C55TTp0FaY29Ovbw/+CpAT6q1CgD8iUekD3OWT02VW1zA9MYQkPnoNVD+fnwG/SU
	 vYHWRAJVhxCuyAb7uKZsGseroHZjE1fi4VG/vX+I94byJmG47e6Skq+D02gicHrW7IYJB
	 Fq3c/bIPw8Rkam63NhEA6hS90L1KmbN0Sx6cuaV2cXGpdhdEzyxIvOL8IYSpExTkFj9Tk
	 uAHTVCj8AdL5y2uaMAH0pL19jDJeuk9+JC3LFETvamFAI0lyuhw9MqWfBFnD9RBiT0tax
	 jNmGsdRhgIclXK1HqGvZ3Qp2kKqNxL/tXgINxGo1cjnwb2SeH+6bRq8QqTAE6QYEuJQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101827;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Received:
	 Received:Received:Received:Message-ID:Date:User-Agent:Subject:To:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-ClientProxiedBy:MIME-Version:
	 X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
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
	bh=rptrnUmPxnWqpJcxzURQjgfkoRI61ySJUhJHW3/+MOY=;
	b=1HSYzopi59xH8NVj1EjQ266C9s0mQqRrXuhd32EnvNotnN8JtWgc6Q+6RKI9hCMqmzHm
	 lTXrqSMn7jT/2uB1efWHFbfy1vn894shJKIwVd1pMKTLz0GnsuqBlQO3V7KJ+EfffjUnA
	 qbNjXO7yc4aUJZeXv+0NOlOULVGLzhiv1Fj5A0QpulbFzqO4KIfu4abpc/E8/UxnPA/H+
	 j2Rb8CcU9khDY141Jhb7F+HKi9P7fYvpT1E86egUjJMi2TJRwo5u7BBM4dZ6NDnQNjQlA
	 MxQNj0UmcCpglbsVNGW0UyuOce88FuXba+oL9PiT8Jb3VP7erROi1gkOL+v0qN9wHrQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U+kL+31f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCFC3606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue,  1 Dec 2026 05:10:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCFC3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U+kL+31f
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796101827; x=1827637827;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=rptrnUmPxnWqpJcxzURQjgfkoRI61ySJUhJHW3/+MOY=;
  b=U+kL+31fa6b5GleK6+rZDECkJJVAAetOvypKFOK0LNHN1lddz/DyfHSw
   smO9CqV8SizbOnh9LlXAobSK3DAtIVPy11LIJEYx8XNz6HDUGAeEjZJTd
   lsbyG70mSR0l3GiQsrMooGfOEQC2rdWoXCVBBdI0+ANR3UoDQR9PDd0cG
   q42fYBhtghXTnUkex1KOP1/h39K4QoWXDK2cP+o/D2qUUJgHMe3w6cCKQ
   0zFTzZi0iV4HZz+n1ralcB2dHo3AtS4GaPETiM06qUUaD9EfLJG9aD0Tt
   QAB241Bf4J2V99kQc2ZbqsGIqoibS8kKxl1YYzhFzZE2X1gsWlFfPL8Kt
   g==;
X-CSE-ConnectionGUID: FWI7cnugRXOWTygSoQneJA==
X-CSE-MsgGUID: M53ZrXviQ12M3IcZXw/lsw==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4961296"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4961296"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 21:10:27 -0800
X-CSE-ConnectionGUID: 0JzUoeLJRrG+wc9/d+lmnw==
X-CSE-MsgGUID: zBHTETJrQzGJnJmK1Q3S9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="12977535"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
  by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 21:10:27 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 21:10:25 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 21:10:25 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.44) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 21:10:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k7LQvte1+3zPcSlZdAuSWb4GasaArDvIWYHeuoPJX23CQjoKXvQkapD0JGZOxCTAEZx3TvZqiuKe0kGcEVET5mehvOYEqGHQBcPUgRPeWaIAOKUX21mm4IJ47ZnGQjFRupr1wVCY2ZKA8uLnVuQZjoZK1jgWcQK+8SmS5NEsY/N8FPce1TlC1CMo5TzBHO20jL1FwZLE0nORHantIyYxfBgeBOzQo2r3ct5XyN8LK/pgqRX2gvakndZX+btvUye8yqRE9R/S1k/NWlvFHywQ9U6AwcL157kKIy+cJoKslisI2ICZq3jF4SuOggM0Wg8fbgC0AFHOwnrhfqK5lcSvOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rptrnUmPxnWqpJcxzURQjgfkoRI61ySJUhJHW3/+MOY=;
 b=xdeBmKqrr+O5akiYDg+7TDMCdpydfHD0aReLrgVDZcrVZk2YGBtb1SwOrD4juVlbDlRxqKvHfHLJfyG3tKleB93Oh9wWse9S4Viroo6xCwwMk/Jw6wEfB68Mz0WgevP1+aBeUaN67NDt/ctjBxZjrwk/CDYAPeX5BTIwOLh6OJqyqP8B7aspgGQ7Hyk//fXjn2WvSS1VTZi+6so5h9WDcQoX22GGE5B0yGQ/0I/yne7AYtnKb1oh6YzHBo8DX60bfm45HrFqFWeZtgxNWIFDgNna8ffdiA+Q4vnuW+x3iLDUaZ3fTHmhKbfmf/SXHKcBvNSF3LXkokKMS3Wl3iaYuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by CHAPR11MB9631.namprd11.prod.outlook.com
 (2603:10b6:610:2fe::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Tue, 1 Dec
 2026 05:10:17 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0662.012; Tue, 1 Dec 2026
 05:10:17 +0000
Message-ID: <8756fe93-d3e7-40d0-a930-be4daf6a9403@intel.com>
Date: Tue, 1 Dec 2026 10:40:10 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 01/10] drm/xe/hwmon: Initialize fan-control backend and
 table cache
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
 <20261130185050.36979-2-karthik.poosa@intel.com>
 <sashiko-outbox-241897@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-241897@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0097.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d4::12) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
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
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|CHAPR11MB9631:EE_
X-MS-Office365-Filtering-Correlation-Id: 453f2758-6328-4d02-3d3e-08df4f6963b8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|261009223027099003|22082099003|18002099003|261026135527099003|56012099006|10067099003|261028144727099003|261026121527099003|261022113327099003|261026130827099003|261026140227099003|261022105027099003|261021121427099003|261022075727099003|261102123227099003|261021133027099003|261022115727099003|261021130227099003|261021135927099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: dTog2FYRyZJ6IsLewacrXrcl+QwaDSpJQWRI3If/+bXz4GvVAXoPK7LFT9MFUd3ZJpGX5b4LVEuMmIb1HFFy0emRJpqZmGYAXBeaQ2LMYU8eHShjl5yhLQdMxQG02PROD4SWlJjZs8EgHpOdWJQCK2JaWK5S79PbYAordZgkDV+iHB6YLH25RVxcp1XV0GK13S9lvSvAlBsJsHqGP6mqx5KvbFssu+GxIO5xOfR7egY/l7d+Oax6tNHbb7mgMYVW2ddqvi+L+kG4DlfKGAyQmtU9fr6iAlyiVnWtuFJYkAa++0ckd9b3quueepX1wEEmNJhaNXws2+0oEPNpYUT0yhXtr6nwDOrbESdWQ5UgbN//0mFrvuZk8Mh52QlQo591TSX6Bd5r9KO0YXrfzLoUX18eHVPKeL3Y6skeO5hHPpsCW6xMkXDrHcgaYLIkZUyRDNlhF+Tyr7rj50927NHm09beWHx8aDyOWX8iLbUj5V444415WQ9l70XMG99qy+cg52wyx4NRmvf+NTIhq7fCtCVvgK6qkEYTaOz8hw4s4flIfYZ97oKHrgNmQIRW/M5QwnEKs+pB27TlQ+XPgdk0NuJPnCfjvcQSQ1WoAcDl3NVFyPUVJO0c52PeMryo5aMfkS2z8dFTb5zLojrLUMCYU4DPAHmOjGTvdjvG1AvCF2s=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR11MB960200.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026135527099003)(56012099006)(10067099003)(261028144727099003)(261026121527099003)(261022113327099003)(261026130827099003)(261026140227099003)(261022105027099003)(261021121427099003)(261022075727099003)(261102123227099003)(261021133027099003)(261022115727099003)(261021130227099003)(261021135927099003)(261021123027099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RElNcGQzaE1CcjFHK3RNdHdVRCtpQWdjcUtPOXhaSDVUUk53TjRKYlJRZERK?=
 =?utf-8?B?M2cvT2JBYzRHZDJBR2dyUDF3cW9VTTRnWUVrWlNGQWFROWJQaHFpMUNkQlZ5?=
 =?utf-8?B?S1dFdjJ4YWxITjBFTUJYZWduQ3JUSEhQeFRoUG5iaW5wTTUwWnNYd2xNK0JK?=
 =?utf-8?B?UDJmRUs4dTNldGExTUNVTzNmWTY1aVBtcjJueUpOV29wSndKc3ZQNlV0UjRU?=
 =?utf-8?B?UE8ybWQwMHFOdFZyZWNzQ1BDTkVyK2NhT1BCWFJSRzZvc052b3BDVGVSd05v?=
 =?utf-8?B?Umk1cjBVTW0ySEJlWU8rZTV3aENEN0pYOUo2TUdabDRnSi9jK3hjNTd0Z2NE?=
 =?utf-8?B?OW5HM3pONzFicmZTL1RSVk91RVJJVjlDVU5LbHhxNXBPaDR4QVpIOVF1Y1Ex?=
 =?utf-8?B?NzEzYVNWK0RROFVRbHJuL3hjWHJRT0I3ajJ1RHNVQmhteUV1SDYwVSt3L0lC?=
 =?utf-8?B?YS9Pd1Yxd0lSeFpxeEtUNFFJZk9EVW5MTjV5N21WS3pLKzFrRUt5aDZ6RVdY?=
 =?utf-8?B?WEtRQm0vOC8vOHdZOTV1aGpBNzJ6OXZEWXpGMVBEYlF5VG9VcHBFbHhGTkZQ?=
 =?utf-8?B?bDVqYyttMVQxTkRmYjQ3N0FvR2NkUlZieHZWdTZmMzNhQ3hrQmlWWFNLOHI1?=
 =?utf-8?B?MG1MV2JWV1BhQUY3c01XY043YTdlYXZsT2hKUmRlMnpPVUV1Y3d1dGR5RXBD?=
 =?utf-8?B?QVZKcmEybUI4WGQxSWpFeERETjFQQmRXWlppNm0zUmg1RWdpWmxqeVhKdFRK?=
 =?utf-8?B?cjl0ZmNpV2xCM2QyaXlueDVGRnJLcWdWcHlDa01MeGJTdjE2cUJENEpCdVhp?=
 =?utf-8?B?MEs3VjhCTjJldmxzVkRwWE1kZE9oSzhZNnNHZU9MV1NhVzc1UXZNdU5aazBV?=
 =?utf-8?B?YjB2MHRwVWNMb0FxZXl2NTNYTGczMzlISXpHRlYwSk1sMitYYWFvOGhpVWVu?=
 =?utf-8?B?a0VYa1dFS3AvMUhxczFCQzJGcFMzZ0hHMmZXYWRIS1hLajVXMFNzQjJIRkdh?=
 =?utf-8?B?WTRMcTFDc2FZVDA4S3UyTWFEc1FIYy9CWU9BZXJZS2RRdGNXbC95bVlpcE93?=
 =?utf-8?B?VU8vaVp4ZnkzSHg2VXh0QVJkaC9mazVhSURLU1ZhRzk3SWpEVWlqRXNzYlZO?=
 =?utf-8?B?bk1zMkxKZHZMTHhTRVUzaXdxV09QaWk3aktKMUtFbnFkTko3V3U5d0dmR0RZ?=
 =?utf-8?B?WGViN1JEUTBYOHc3WTc0elhiUnkweG5OaDUvNTNlMXpteXVsZUU0TVJOcjRN?=
 =?utf-8?B?djdDQVVPUUJiSjExd0NueHd2MTN3RmdCQ3YxQ0ZqWU1DbHFldjhaU3JuL3Rt?=
 =?utf-8?B?eDBwVWtFQTR4c20xYWx4TjNxK2FsSXR3YnYvRGtmMmM0c3BqNkZlQnVjOTRw?=
 =?utf-8?B?eHRFdGxaKyswRWs1VmpQZERUNmozWmNNOXJkeU1zYjJOSW1GM1daT2hhYm1L?=
 =?utf-8?B?MUhyR0drSjU2aDl6UmhsVDVuMGp3RE85NlN1WUgvc2d5OGkxSjY1b3JpNTNp?=
 =?utf-8?B?Yi9PaVcxc0lXcVdQSEM1a1NLR0V0ZndYR1pBZEc2b3U5emJwNWs2a2xBOUFt?=
 =?utf-8?B?aHNDMUdyTS9INFdGTGVYRXUvYkIzTjIweEl0VTVIbWV0aWlkUWJyZUNqSHN6?=
 =?utf-8?B?aW9tbnVDTjBMSDhkQkJ0WXN6ZFZzTDd0NHRnTDMxcXA0eitEZXJWV2pxOUdi?=
 =?utf-8?B?Zkp4UjdFOUpzN21HanNyUUZZWHlPSTk0aEVYYTBpWG9HV04xS2c2ajA3dWZD?=
 =?utf-8?B?Mklmd0ZtdlV1KzB4bS82MVczUEs3YjVjL2JjSkh1YzZvZ3Y1Q3JiVGQwU0wv?=
 =?utf-8?B?OURsd01acmZWTTZLdDVyc2JGVTJubTcwR2xWZDNRMm1CUEFpUXBnR1R0b08y?=
 =?utf-8?B?eXdoTjlVcktOWitDTVlRcG9iaG5Sbll6ckVTTWw3OS9uMGpiK0pHYVVHNTZG?=
 =?utf-8?B?bERacXVPNCtwZUhtU0Fqb0RycTMyZmN3VVVwalZmVFFQUHVzYVIxbkZKcG5P?=
 =?utf-8?B?dzZDMHVmOVRkUXNUU08vemk1NFk1TldDQm9DVElqeDYyWnByaFhnakdpTElY?=
 =?utf-8?B?ZUFwdnVnbXJta0hRM0JpVDBwcHE0NllBenllNjY2M0xnVmZTRDNKM3VwdnQ5?=
 =?utf-8?B?Vk85c25KUEdKdFZBWXh6cHM5Z2VVR2FJRlJGbHBWSjk3bWo5OWtLL2F1bFMx?=
 =?utf-8?B?bmtwU0dzTTQ3b3piVE1vTGlOYmdQakpsZFIvdEdpczNITVFvci8zRERHd0dU?=
 =?utf-8?B?QWhqaDI5eW0xbi9KR0I4bUFaMFJIK2lyVThBaU1mZlMwNE4wNTlwcGlwWkNj?=
 =?utf-8?B?b2loZS9RWCtsWWU5S1VodDhnZWxobkJCY3JSdVY1c0dCOXRod3BJUT09?=
X-Exchange-RoutingPolicyChecked: dIjKTzVzUDtCOyNMHVmb/7xXLork4lkatVzY3rescSuHT5famV/w4yBvPDAlUOweRlZnO2ygwyjVcJ9SnVlbmDwXvJ8NVsW+WH9YXM8hayN6EXN8j3egp+KwyvDQx1fAsQpY1uvDYBKrym8LNYbhcGTVl+vwJvDQW+gGTEOXVl3SpjRaTwbadH+HRChSdmU61xMHF+W+841E8cIVzba44C6wVZ6c7YsFXq+YqqQyBcSoSXb0nZmlyBTL5ze9ZsDeiYXQRrH9Hn60QzePTG7u6J16716Gg1SWwI/hdZzjfVjnHlXbXjPSxLaDquqW5jRRN5nA8Y+bGBodFeVF00aiRg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 453f2758-6328-4d02-3d3e-08df4f6963b8
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:10:17.5922
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: IC+52kyZY/83M3bBb/AJhZUE1nWraOaWL+r3/t7lPAhvTdy95U7Fj0vbczfiUhm32BFk7n+lwaQtYyhVXVWcrw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9631
X-OriginatorOrg: intel.com


On 01-12-2026 00:34, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] drm/xe/hwmon: overwritten return status in
>    xe_hwmon_read_fan_control_info()
> - [Low] drm/xe/hwmon: commit message claims min PWM read removed in v5
> --
>
> commit 3b481ee0a99b1ba8da639e856d7c106898545563
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
> drm/xe/hwmon: Initialize fan-control backend and table cache
>
> This commit initializes Xe hwmon fan-control support by caching the enabled
> fan bitmask from PCODE and reading the stock fan control tables for each
> enabled fan.
>
>> Initialize Xe hwmon fan-control support by detecting enabled fans,
>> reading stock fan control points and min PWM.
> [Severity: Low]
> This isn't a bug, but the commit message still mentions reading min PWM,
> which was dropped from the patch in v5.
I'll remove this.
>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 171990602f537..72e176011ea7b 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> [ ... ]
>> +static int xe_hwmon_read_fan_control_info(struct xe_hwmon *hwmon)
>> +{
>> +	int point;
>> +	int fan;
>> +	int ret = 0;
>> +
>> +	for (fan = 0; fan < FAN_MAX; fan++) {
>> +		struct fan_control_point stock_fcp[MAX_FAN_CONTROL_POINTS];
>> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
>> +		u32 stock_fcp_count = 0;
>> +
>> +		if (!IS_FAN_ENABLED(hwmon, fan))
>> +			continue;
>> +
>> +		ret = xe_hwmon_pcode_read_fan_control(hwmon,
>> +						      FSC_READ_STOCK_FAN_CONTROL_POINTS,
>> +						      fan, &stock_fcp_count);
>> +		if (ret || !stock_fcp_count) {
>> +			xe_warn(hwmon->xe,
>> +				"fan %d stock table unavailable, ret=%d, point count=%u\n",
>> +				fan, ret, ret ? 0 : stock_fcp_count);
>> +			continue;
>> +		}
> [ ... ]
>> +		memcpy(fi->fan_table[STOCK_FAN_TABLE].fcp, stock_fcp,
>> +		       stock_fcp_count * sizeof(stock_fcp[0]));
>> +		fi->fan_table[STOCK_FAN_TABLE].point_count = stock_fcp_count;
>> +	}
>> +	return ret;
>> +}
> [Severity: Low]
> Does xe_hwmon_read_fan_control_info() return only the last PCODE read status
> instead of whether fan control tables are available?
>
> Because ret is reused across the loop and not set when stock_fcp_count is 0,
> an error on an earlier fan is overwritten if a higher-numbered fan succeeds,
> and returning 0 when all enabled fans report stock_fcp_count == 0 suppresses
> the "Fan control tables are not available" warning in
> xe_hwmon_get_preregistration_info().  Conversely, if fan 0 succeeds and a
> later fan fails (for example on single-fan DG2 cards where fan_enable_mask
> is hardcoded to GENMASK(1, 0)), the caller logs that fan control tables are
> not available even though fan 0's stock table was initialized.
We shall return failure if all the fans reads have failed.
If atleast 1 has returned success, we shall return pass.
