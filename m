Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798633016;
	b=eV+43xV8hJRj+jSvqGOsHrlrvo5xMs+TT7OaaM2ccjCKb+nsulPwZQMFx3FJ7WHpiU4P
	 uut6pJZHUeqr7rTxXPsNwMuF0ytDJYSZ9oHSXkxLEGRn9rtviNYkDkUaItyGbL16XpR43
	 qKjz6CfE0aMPXoYI7VbkK1ZsiSL6C9IS9e06nPgi2DaO7m5Fx7EHSo8YHKLmUpfAF8FE8
	 PZzsiwA9EhGtIP9GR6wCufKNRa88CquYUo9vEKGyA3xGN732DUhFUDblmzq5N2l2ERr7W
	 ghExjIrbxri8iJJY1uTOOZXfZjOBiSo/BNArlXgTlt8SLzaxG9zs5csAVnMV1O9RHNA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798633016;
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
	bh=NndAFAwu4UM68Kemo/ZOGsWna4COYIfrOGwey/NqzSQ=;
	b=V1A2kciEHDtT30VdVq5ko89yMZdq+angno/SzJbW43gkLZIW/uq2D0My2KlXAvRwXVEb
	 HkQu072S+1SlnbRdIoglUh2qQv1JORwejWIKKtZP4LNSIq9DwdiIey2vFyK2JaNZBvVs4
	 N5ccR040pHb1MC4TqbNFaLbjeervAwyBuhx4zyX83Ixj7XITcuFd8CmDKf4CHCYlxi1q8
	 BHxqIfxQNFkVl5/wsRA0nSNghp34eEYrhSbcUGFxnx4M9r2/4NHWv1BLpMlvWpiCLUR/C
	 HGkBVmL+SJoQP85vTlXnP97ME2uY9Zwm2dP6KgQMvV1qN9DAFsyJlCqTmISRBUmjEfg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QYGoQAQk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140D5606A31F
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 12:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140D5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QYGoQAQk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798633016; x=1830169016;
  h=message-id:date:subject:to:references:from:in-reply-to:
   content-transfer-encoding:mime-version;
  bh=NndAFAwu4UM68Kemo/ZOGsWna4COYIfrOGwey/NqzSQ=;
  b=QYGoQAQkhnjcSc4AYUQxKSicXWTo3A9CYEd3NFf7m5hOBuk/RLQ8QAS7
   QHBxlUkg8z7hSaRn8DHeBM7PvUqAeKGfI5SF3m2bItjVQrBhjANqCB4Js
   UqRMHFzQlp6JsQ06wr5HnDSMWvB97v9/RHpKS+OPKIDAncOj9eq3zw3v+
   2h/tuc2Ect8W9+6qo5+++foyJwcIMsKM5FCoRyD0Q1QxWLR/QzcEj1hms
   93+fgYjS8FPJwIlC0NCe0OJyC05mxjWRkaCV+eN9Y3+gHN9x4UOvMQxMq
   ttO0s3hPnYwf5JdMLq+J2F7t+VVU2bPxsxofELMHMZL9PTzmP1m6WW39J
   g==;
X-CSE-ConnectionGUID: b+N+IsvvSPiAr0/zf81FOg==
X-CSE-MsgGUID: BMARlmnDTZSpMVmnBtsDnA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7448428"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7448428"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:16:55 -0800
X-CSE-ConnectionGUID: F2F0yHPUQeqRS/kolZcEQw==
X-CSE-MsgGUID: v874gXxEQKC00trkiqZ8PA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="22327462"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
  by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 04:16:55 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 04:16:54 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 04:16:54 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.41) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 04:16:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J1fO1zCy7XZ+JOE/c6pKF297sZ7YmFVx1fiC0tRzXreRcAzlwcyQDgO57bnJbkWMHD/XVDC32wlKds0b26smqfZ6ENmXeh9fr+vqSgh35zQ27Li1XXBbxDSQcpTgtnZ7uJaOwDLm4/um2jJX0bTmUe0ARdpsXtmv5VXCHicF+NZvnllyyOhBt2YCxD7epS3sigv1xCmsScDtv3VTEzAoBKGgyOoDQjC/UFrbqhs4L48e9SywkzZhOTRmkSrHvPiI7QlqyzqgRLW96/j/LHm290DzHL+Y/k/XZ67cm/868VblcsGiRiz7LBezrM8d+YW2AuhT6jZY7rTZCmBjsH8LzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NndAFAwu4UM68Kemo/ZOGsWna4COYIfrOGwey/NqzSQ=;
 b=fAqEa5rSDrnei/4RBqOijiTri0wWxjJdVThlUDsMytee9VbskdDtzrN1vJDloePfk8zMTLaxxfL6BB//3T/4k3aGkh0COHkay13gyTIUXO8wTi2kL9fw9rJ1VPs/nMMq+sqo32rENl6/hRIYVWVemUIoDfMHkQRy8fr9XCJuVA402k7vkscobnMuecxhuea6VwWjY8kQLMkJfSATP+FmT6Z/QVg83VQwmvaQifT3fnAfAKxrWOOmBCxtevBj2YOZOh3oLkFjsZo/SAXiw/9dExmU6CxgaBvqMIsioHow83eYMknusQU6oBkVidSZu7rIdhU0afSXVXkAGjDo/BuDhA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by SJ2PR11MB7574.namprd11.prod.outlook.com
 (2603:10b6:a03:4ca::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 12:14:49 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0779.008; Wed, 30 Dec 2026
 12:14:48 +0000
Message-ID: <b3bee3f6-ecc2-4f16-b068-041628ba30a8@intel.com>
Date: Wed, 30 Dec 2026 17:44:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 2/2] drm/xe/hwmon: Expose memory voltage
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261230102313.1730533-1-karthik.poosa@intel.com>
 <20261230102313.1730533-3-karthik.poosa@intel.com>
 <sashiko-outbox-292691@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-292691@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0299.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21e::18) To FT1PR11MB960200.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|SJ2PR11MB7574:EE_
X-MS-Office365-Filtering-Correlation-Id: c2e10788-ce02-41ba-d8dd-08df666e7fb2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261026121527099003|261022105027099003|261028144727099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: jtBhBPFPUnSzgpzRZw3Vl1uAlYtQTmO5nTgRCL+eBaTkpDGHWd9FKHS7RisPkiDtYWm/eR8xFo0EQqsjmPI7wBmQcBVnvnzoXqvaKJ5RQG9G6Tw6OiZrkQIdFUmZZwJkgGj34JIzbSWCJS16r8goz3ig5ScrrupMJ7y/F/B4T80WAiqS46Iz8vkf5sv4vbT5+OaFyhWgyPdcBMUawnsa+xmoOd5CZWoidg6NXCYBGwTRVxgaX34aXzpclSV3tKKR1tTrI+QXtLxZ5ZiiY1PDjLoJPdr2ncJK6IbhwrhMz1NS5cr8t8WRGNMUVORWGT88wsC/SXiiDwMvztkPei+bpKjhtxVdcFyReiS99g2+VgdIY/lLAqgjNQJ/LChnHlsU9Nj31dcOeBaihO3GXvz+XQ4BqrOLlGLZ/3iEKaLHnsBX3lPTT84YBrkS3nUGZ1zKkqjLOU1A+XuktGornenVxSPJhj1uYsk5T+Ge196Wstk+xYOZVIpC/8dYl0Yfc/F/TkYwLNdlxLm+FMwD5eC6+4CF9SbRDc/jlsmjTpJObhxPizdYxQwumLbTwBwMUpNDibl7p5NBlBnBTnhENTlpgWFFJ3fan2ykPzcJnCkLahAqCSr0Zn578DhxL826jhFqVDqXy/UOur0UUZYDI7Z9pBpWwqgabs4/cIQapwSk0A0=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:FT1PR11MB960200.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REhWMmF6YWRlWlV1RUwrc1ZVVkNweE1vRXB5UDNVTXJlR25kVXFGcnBBMmdM?=
 =?utf-8?B?ZGdseUlkeEI1emZoQXduRWNuS1dYTkV1ZFA2SnVpWDAyOG1iN2dZQ0RNTkxm?=
 =?utf-8?B?OFNSQS9ZYXhGQW5iT0FzQm5vMUhySndMMHNkU2pmOVVCMWpEQktwSXpBMXFv?=
 =?utf-8?B?OVhqWkRVVmwxY2M0a3g3NWhkMkZ4SGR3aFRLZjlHM3lsYVduV1BTOVBTaUNZ?=
 =?utf-8?B?eWdNczdxZks2elRlZXNvSlJXV1VlTVpYdjhJeGJKc1gvY1pBbm9HVEw2VzFl?=
 =?utf-8?B?VEY3b0MzSzVqaFM1czhPOVVwN2poVlRIS2xBdU41cGx2dGhwV29JWDl5LytQ?=
 =?utf-8?B?NThOdFp5VnE4RVZmR3VKQzhsU0o1QTZ4TTZIS24xaWRNUGRhZU5SSEIveUhI?=
 =?utf-8?B?Nyt2RGRBeWpjbVBxMFRZV0ZDQkdIWkE2b2ZhdkN0S1ZDZXNzclFwRkVsa3pM?=
 =?utf-8?B?bG4wRllVY0tZSmVFUTJIOU1jT2VLamc0cmVhM1B6SFBQRWVsMDRKbXI4REQ2?=
 =?utf-8?B?NDFyaE93WnJpUTJCY05wakN5a1h4TFpIbys5TkMyWU1rM3RDRTl4UnRYUkR1?=
 =?utf-8?B?QTB0aVo2Z2JQakU0WVE1OHh1UDlyb3ozRkZWOGM3NFFZUEQ4TGFqTStSYlpy?=
 =?utf-8?B?eFU1Wms4aEI5amZ0c2FYNjBsbGRtSmo1WFhYZUpsZUNYWmEwSm9RZldCNUtX?=
 =?utf-8?B?TFhybkpIanR2WWp4bWJSRXRQUWZIWEJEUlZWb2diN0szd3dwNysxLzNaL0Z3?=
 =?utf-8?B?cnEyY3JhenV4VDRUQkFwSHgyZzBId1RLRm1XazUrbGNNMktndnNKbTlDcm50?=
 =?utf-8?B?eUgraW85RHpBaFF1ck5PNmdOS3h1M0xkZG5hMkk2bUdnWGkvUnlBbWNHK2Ex?=
 =?utf-8?B?MUV6SzN4MThUN2pBV2RVVWtTcUFaWDFvSFdxeFJkMGc5aEtlYkZhYXd1Mmto?=
 =?utf-8?B?WUg5YjVUQmoxY2N1VFQrZSs5RTZra25jVU93TXlJM1lEcGVTczFKNEJjWElY?=
 =?utf-8?B?Y29HNFFwRDkzVitlMFhycngrTGZPYiszWGpDRys2UnJDeE94Yk5YdmJjdHAv?=
 =?utf-8?B?M2lLSlFNdXFpbEIwU2V2aDBZbENyTmlDWlkxS0hQbkRNR05PN3E2eFVsT28z?=
 =?utf-8?B?SU44a1BSSXdtOS83N3pGQTQyR3ExUXU0cmxiZ3hJMzczRmZEQ01aRjhyc3Zu?=
 =?utf-8?B?TlNsM29ENWd0MU0rcXp3VDlRZ2orajYrLzBvS0tCdjZEd2NFS0g4WC9PMkdy?=
 =?utf-8?B?aVVBdWlNTjhRK2xLcEJRRUc2cnpsN2VaTDJMNkFkZXJGbkxGakMyMThSMHZl?=
 =?utf-8?B?Q1oyUXZ4UG9kTk4yRUo4N0pnbnFnOUlEblV0QTJRZWtQV2Y1TW5ZYmRDdWNq?=
 =?utf-8?B?TFhIanBUenV3YWJab0Q2N0xiMGExdDYzNk1YRjZZcHhaK2NpZHR1Q2xINkt3?=
 =?utf-8?B?Mjh3ZE8wWXZVdGtCdnh5VDNmeFV2QkZXN0ZlaVFHeDA3ZTkzVjN3ZE5XRXk3?=
 =?utf-8?B?SUVWTUtLQVNUS2NlN2NXQ29Tak1LMVhRTytFVHcrc0piQ2dGOWFYNWNEQXhx?=
 =?utf-8?B?VERXM3hPcXZ6MGRGcit2aFZqZlYvdVZzdlcxZkxtQ3oyQzBVVnZYZnJiU1Nm?=
 =?utf-8?B?NS9vWWdua1c5MlJybVM1ZTRzcGMvdjVkeWMxcmdOSjRDMEtpcWZxdFE4ZEJ2?=
 =?utf-8?B?RTBlM0FqQ3dlUHZFWjV6ZkYwSTdkQnlHTjY3SVQwc0Fvb0V6S09QZ2lBYWV4?=
 =?utf-8?B?cXFnQ1FlQ0p3U21BNE9YaFQ4T1ZGRWdDOHl3c2RXVDRTQllMQ1lEV29NdE1Y?=
 =?utf-8?B?VGhuSndDaGoycDl1c3RtdEJPNVROY2JiNGwzUHQwZ04wWlR3STJzTC93WXJX?=
 =?utf-8?B?NXJQd25NZTNVMDZDc2w2NWEwQVRKaWlDUzBhUHdObHkzUjNCZlZsaVYvOU1J?=
 =?utf-8?B?cjhhRzhqYzVBNXRsNytZYVpTRzVVZWdTY09iRURjbWNja3VtUjJHcEtXSS9J?=
 =?utf-8?B?QWtnbVRaaDJ5OTZVbUVGUFR0M2RDTVRLVzdYeGptNGh0N3dlVkIvSlYyRDVK?=
 =?utf-8?B?dXNqMHlab2kxcFlVZFFwUnFrWEJCSk5rT0hYZC9rcC9VcGd2TGYrOTNESnNp?=
 =?utf-8?B?dXBEZDlvMFE2Y01BQTVOK1pkcEY4eU1PUEpjR2xxc2xhZEdqeG9NUkZJZng0?=
 =?utf-8?B?SVFJRkowZVZBdmRwb2dGYjlYRmFaNG1UMm5kWEpkQ2YrM2pyb1hZeFgzWnl2?=
 =?utf-8?B?YndWQjFucXFNWktaVXNTWURwelFOVHZ4WlVCSmNLbytwWlo0MERwSXY5c2hu?=
 =?utf-8?B?ZHhZek5EVzZFSlIvaCttZkZ5SlFkdkFMd0l5TVpqS0ZqZmljcHR2UT09?=
X-Exchange-RoutingPolicyChecked: dlZTMk3s7rQdVmZEx0r85z0XLp61E31jjX9xgvYZu8CykdG4/TQOK4yFBpdtRet3odlepfhlS8OBk5nsN+qi6jiSGbfNziuebIpwayrliPZEQCdIMs10TF17NCKwYG3/9hfQ1kv301y2MBt9KHQ19FtB+/ijU8x9+tdf9e6kmDSI1l9u6oRYSudf1Lh4MjNHfA59AgYQ6g5Dlx20yeTFJho7ebEp7lGGdpY/vpiCvq9/6iHCOaGU+YWe+MzjItsIgsfLYIU+hjzh//Gpyuaa5nGJJdc3BLKwdZ/Zy1gdWimGcbMGu9AckHn8YSSyatrQqE6SMnlnxKdb+9Zxcn6kHA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c2e10788-ce02-41ba-d8dd-08df666e7fb2
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 12:14:48.7620
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CCzbhz98CffGpb0otimcE0PqzpAG+v8LCBLVnzcpRI7pcVbw+ew12U6u3UJmHXqdPrwaZ88+vDPTCrRjwxMBRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7574
X-OriginatorOrg: intel.com


On 30-12-2026 15:57, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] drm/xe/hwmon: commit message label names contradict
>    xe_hwmon_read_label()
> --
>
> commit aa8d08951e8ed705675f569212ce78e243a952be
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
> drm/xe/hwmon: Expose memory voltage
>
> This commit exposes the VCCDDRQX and VCCDDRQ memory voltages read from
> PMT telemetry as hwmon in2 and in3 channels on Crescent Island.
>
>> Expose memory voltages VCCDDRQX, VCCDDRQ, read from the PMT telemetry,
>> as in2_input to in3_input with labels, mem_vccdrqx and mem_vccdrq.
> [Severity: Low]
> The commit message lists the labels as mem_vccdrqx and mem_vccdrq, whereas
> xe_hwmon_read_label() and the ABI documentation expose mem_vccddrqx and
> mem_vccddrq.  Should the commit message be updated to match?
Missed this by mistake. I'll update the commit message in the next 
revision.
