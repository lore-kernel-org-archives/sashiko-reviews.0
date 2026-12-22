Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=198.175.65.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797983334;
	b=c4BVL4KKe9Pd1/F0GaBY2VNyzUYYerXkPc9hn0Y/ghPbxb+zwiDA0GgCnQpULq0OEG0O
	 ej64Pt+s5WwvGJtpaUZMJQ58Kw2t58z5JmtaaHfg2wxQODgM+PfjGhesvL2zAGQPoTBz9
	 viClEdaKukAkyL3f5v741qCTIEtYw1yE6I5XyYLHDHbWrsIy44MvnRQSxaoH5KYVKsino
	 y13+adHzZqaWckSMhgQ2v/DnjTtNwvoyfTFloRXj6mK96dv25OODYEpkhzvQ3+RreKGJr
	 Kjv1p6gCyh8L0eArRGqeYcluLIuncUPgml87ds1pPNyHUj1f/OW+GcwJYRUVqkmg14A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983334;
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
	bh=boru2xSK6uwYnkNf6FCz8A63tRRwTxAvJ/bpO7jwLgE=;
	b=vz2/EtjE5E37ptbfQeD8KwJVMAr58yb5rOYfpEHuZAN6Efx7kd73yhrkYiDI84acWctQ
	 knAKKddkVfziIod90o7vWTBHqp1EPVUPLTCJXLZ8lkfhCVTQiRZt8W8fO5EwXqm3+kUSc
	 iDB8rnxHGgto5V7caV0GwCnwz1zbgTy0BfMh/Y3GaduZfICZqZg80bRGqIW3oxXHjJMa4
	 GyaCixvNOtW/RaJNlx8KRGfsnOt0q+WZEav4Htukx+tJwrLeciqscUgs/gvsDStpf8yf5
	 0ZFjT9rddkQYOLl8/LkTkTUluLRXrL/6uRL67tiQadSCGE2bWpljCfnH+dYpRxj/4nw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwbavGB1;
	arc=fail smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAC9606A31A
	for <sashiko-reviews@lists.linux.dev>; Tue, 22 Dec 2026 23:48:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABAC9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwbavGB1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797983334; x=1829519334;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=boru2xSK6uwYnkNf6FCz8A63tRRwTxAvJ/bpO7jwLgE=;
  b=mwbavGB1wzlMTfp3VetGoFlkyxZ7809MnC1oqIsDU97cq2+I4//c9lAZ
   b/GZwrdYIf3m3nUpNe8+B/dnqq3mlvZdFHc0MpS0IRSup0BCuqQLf50iI
   eYnGtqckYZeLd2eihMCszo6ozu6CVYlsfbltxogmlievA8ANn1p1G02O8
   78W4WGV/Lgf0RIPfc86oGUSioo5qYzwnjGyOnATqnTNg0ounARdpDwAKN
   4/X9PtA//jXikZ1R6J2Q03xtuQoVCxxbUQTa6WDsTaOZ2eFJBJeysRrYu
   7LDRVVRrtowMESe5DgTO3bAAw4UkbhoqYIs3ERDEM8Rkt6+gZ+Y1Lb5ko
   g==;
X-CSE-ConnectionGUID: UdttprLERQyoN3fFNSwzrw==
X-CSE-MsgGUID: ek485jWcTia5EnMd6RER4g==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7014387"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="7014387"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:48:53 -0800
X-CSE-ConnectionGUID: i9bEnB44SXiJbMjtneLTTQ==
X-CSE-MsgGUID: PElpgxSuQ3euMK38QFQEFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="19251612"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 15:48:53 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 15:48:52 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 15:48:52 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.54) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 15:48:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Fty9fXBbLKfQ4LdTw/LSZhBuc8n/fN0uvYjnhnw01oAbOiL85L7+VvaX48GfmgEb39G11PxS+dNM06SP+EnsIzmdIlp7+lszZfpj70qeMmCY7DKvTv06Wnux30wlEfwkDR5iCQJYcrsTXjlBlrZZ59z5iPLByKZ5hmiTlfWnX3iKBrnojw7Jnjsl0hbKMeUBoTU7k6sE9SSuyJOJLSyfiJ3ZnhzlEBXlHB8hiO4eYEpOIbt6jwNZE3xXSoNu2pooIi2sHvioEvduIkByTX6NPxNIOTwtnQWYN/kZnQlLkGUx+gk2YcdA5qckULLE9ZdM8fGE3NJhO3FCpWgoo0d0xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UeJNhpEzz9tIl/XEOJg2VMQBNizf01XrBJkR2v213FQ=;
 b=yhlVrH9NHNPKks9CHEaPcj8pkbBkyXvqpEtAjG14EROWxvV0seaYtRREstitIOtWRj1klWOCAx1etCnWaufBsQDOy12/Z/7NTijeWX8L8MVyPgtJnf950QiLiutjm83stBC468c6S8Gw8uaEtxIHbZydVn/C8MKPOwNyHRPKeUFvXClx4oV0Q5ElG59sr4Lu5Uzn1J+5zBBDSG5p8CniXZUJkH9Z2qdRL7BdPgfY2s+X342rWg2+qu2ZFzYMm9GCYDYn2zcKhWGgNXfzjJd3p5uWCP4t0jUCPNSTkqM+uvIC2HEZssvW2Yoj75ifMuIlwKciovgUAtwvvxgiVfwKhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by MW6PR11MB8440.namprd11.prod.outlook.com (2603:10b6:303:242::17) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Tue, 22 Dec
 2026 23:48:47 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 23:48:47 +0000
Date: Tue, 22 Dec 2026 15:48:44 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: Daniel Charles <daniel.charles@intel.com>,
	<intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v7 3/3] drm/xe: Synchronously wait for queue kill on FD
 close
Message-ID: <aysMXH1agwFkDe9O@gsse-cloud1.jf.intel.com>
References: <20261209015854.144585-1-daniel.charles@intel.com>
 <20261209015854.144585-4-daniel.charles@intel.com>
 <sashiko-outbox-257891@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-257891@kernel.org>
X-ClientProxiedBy: MW4PR03CA0328.namprd03.prod.outlook.com
 (2603:10b6:303:dd::33) To CO1PR11MB4787.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|MW6PR11MB8440:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b71094f-dd21-4c57-5e53-08df60861eb6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|261021121427099003|10067099003|261021123027099003|261026140227099003|261009223027099003|261022105027099003|261022075727099003|261102123227099003|261028144727099003|261026121527099003|6133799003|4143699003|56012099006|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: BhftITKj8GFDB9uR8bBUz2vM4np2ro8z1hyl3B5VQZi3txoX669UESFwwSMaMI1qI1WYwJicWCIqOFcBkT2yPtrjPKKvHZfTm4NGbtOAbm0H4lDNjibiL8x7MfEsKh5mw00t/TTVxwwFW+4OZXFFzrFovJGywJs0Js3rDcgbIfvczEae1iiyFPNA4t7NI0pp8ocVX2PgM3nHMTh2znFC9sf8ftPePmyCKYbBf0XaoJBzNl/yIbVbNo80g8qdGbkOml6rJzXBkAmCYZ4fDJEF7cSMBlj2FZFh2DyFoDcLtQk8DKCaCZUSXUjiEa/d1ePbEWfH9g3zC6+Wz5hHOyzZA/H/WpYHMwT3OXBH8xhpUiyRY74SnEsh/Sc9/tD4uvilRGoy190ceChh/n/KsQvdh/xAeqNZ5rehRa5itdVUHEf2R0hdaP8yrFzfB7fiPZvFY3IuTdk6qWKJgWtigJLKS7N2bxvaRyMhqB90q64TjhkhocOdKQsn5Refcp+bzMyMOA16VMqx5LlwrKion8ushEGSK1AA2R5y3UEAnRpggkUrbDX+ggKmBvmOLcSLdDcnEb3Egb/vJpK3+7pZodxk3bK3/SVKC93bj1gtlKpNfYg=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(261021121427099003)(10067099003)(261021123027099003)(261026140227099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026121527099003)(6133799003)(4143699003)(56012099006)(5023799004)(11063799006);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?182gOXrjnk+9NhGV4aMTN2ZLl9dobHd/NtpX4yTKX5K/jyJ1QnNPZ+8NOv?=
 =?iso-8859-1?Q?IE1s6Z5QRuuHaS8yXWeL1irp3LWIm6zcxq2rBHxu+4y85a2sYAAsm6CxS0?=
 =?iso-8859-1?Q?6i0N5yRJNwH/NvpFEKFZVERTNsk0SbrP11nkLTY7mun4I6LB4BuEYwU20x?=
 =?iso-8859-1?Q?qX40EfhpkSm0j4UlD3f5QOAWKJEBA3LzOq3uyYwQmC12/gMRg9YDz6StBP?=
 =?iso-8859-1?Q?bafbMddItEA/6jr+9f1u+0XUJ3fns5dNBHJzD21uCf1SOZcaIVzLUFzLx5?=
 =?iso-8859-1?Q?2WGs5I4hdSdpnBTLd+IAVAQ5a7gObCoDmt3P7TZkvG59gBo1Bjw/+5XJEQ?=
 =?iso-8859-1?Q?7XLhHWtln+Es3SyYV5zcmytnM11N/QHOtSA6pBbCA+5+fv8IfT0NcjeBRw?=
 =?iso-8859-1?Q?+xNj8KnXzWfAV4Cy9g4AcrbbjOtUjy3gyL3o3d0LKj9bofXfXe0ceogmj3?=
 =?iso-8859-1?Q?5rD8TS+Rf0TysCXXgB7/9XT+eBba6al2fFMb+4MmT6xlFDe+hfyoxPqHHA?=
 =?iso-8859-1?Q?An/l4FykWiwnFqZ+FyGsOsHf67e5bptwmyZ2iUdi21ISfmRTljlJGMpPzQ?=
 =?iso-8859-1?Q?5BvS64Lq3uYtgv4DNpKQvbREJZfODqV07x8lUyPnq3xgVKpWfS3NTkifKL?=
 =?iso-8859-1?Q?hrmDwZMvcoTXnaA2v+6sIiCepPj+kxkSW5/E/Kg4eu+KKp6FhBuO3Zyavf?=
 =?iso-8859-1?Q?bsKYYLYx3xfLaHpAySfrLXqnDakCBO1kVYO+w2DpuyJbspICWGbSeQupd4?=
 =?iso-8859-1?Q?JfjcmsbI+D3g4y0cnLB4PEs5FNtpqhujBuNOR5a34+xwPMIYGoVjRMwiFZ?=
 =?iso-8859-1?Q?+qjC85iOh9u9oTvWpv9InLQG2WN3gnhxoLdgyYbj9ipaBkL82fQejenGMt?=
 =?iso-8859-1?Q?KxO9zKzAw1b8TtM1WlTSeaUnogaTUpt5yZ/4uaQUf/2mQa0CazUnLQhBQK?=
 =?iso-8859-1?Q?nD9w5guzTmNr0os+55nW4jXYj3lSzHuMuPs+8HlPcMTGeeBX1ZnzQGeHve?=
 =?iso-8859-1?Q?E+h7gknWd1RGbnRzQe+LpyrmaIWOfU4+aIPEvNuarNnmoc/u99L53RV0CR?=
 =?iso-8859-1?Q?9t3qBdy2iHSxGsCDxxID3P4hES19DyuLKh/Fu7Cu3F1wyQXWzrBDixFSDG?=
 =?iso-8859-1?Q?6OHiP5NcbMEC+kQsV3zv+mm3HJhG5fqysZMqu2viIb4+hjy6nNfFczsLD8?=
 =?iso-8859-1?Q?6OWX1kJM4cPjnijDQsHmpARTgVtO/L/FCeMDvYq0A8emRBdwYKRG7YXU9u?=
 =?iso-8859-1?Q?ULO4uYrCbEy2EYPWqa6uwPJrypC5gFDgZYXfJVyl4Nyy2GlzL1NChA8CAd?=
 =?iso-8859-1?Q?tDpnq2Yg+ktp6r9nqfSlVICX0CAckoy+kXSDBBTCW6gAqo3TBxRRuNtmwN?=
 =?iso-8859-1?Q?3EJtRt+HLMPS2maHoGvDpWnEmZvSAPMW8P8ER4N6eE2yYS2QUtmP1HJHjX?=
 =?iso-8859-1?Q?6D7ev466l26lcFFzhXI8xsgXeKZzsn9/xiKRd05ZGm+zyUVF1Rc7mr2PDP?=
 =?iso-8859-1?Q?wODhS58N4mRY7GuprboIoT184LsILOp1qUf850B4ExRXqlovjQ0KbbyNpQ?=
 =?iso-8859-1?Q?mCE8fPLsmpElb54M9TJOWaI38C8whrQ29nC/F/mR6dH8yR7/Br6a8MNF6v?=
 =?iso-8859-1?Q?aVWZ1JmUKwNwqkPhyiLWl2v8vHqcMX1rdwsafxZ0tKXAO1IS3WUH85hToM?=
 =?iso-8859-1?Q?rI/+YcUPOEYmfldxn8gi+Wd5wsKRcIsv8GYDSgS+g6ojrUgZWdw2a2P2Ww?=
 =?iso-8859-1?Q?1sjn8QZpsrrx9G0X4NDrIJk6lCeO7Y/Zz2GMOIcup5SIJvMG26MPEz2EG+?=
 =?iso-8859-1?Q?iMN+0t9zheO3c3ftDEBv+sl/hPPmxXw=3D?=
X-Exchange-RoutingPolicyChecked: OgNBKXLRFPcd2fhLdB/LS5AVcvrs548XB8p0xQloiS3MIMKa29w21gSm/z5NSVKGKt/lTCNM4/lHgNy32knwSE+jZW/g9wDk4M8wuW/jsWBplKrAqTWQbNXv3Yc8ovzokENTXNdXy56mqnyBmluru7CeFmogj9NpLec30RpwqTwjBtg2Us9E8Hh98Ggmm51aX57YetrFHMO59lpW9uFbNdFTZ6KMalBnRv6gZgCYRRsxXLRtJBCG0/KnTjA5xWTKBw1NkW3N/kwn/lq9r/jPTFgDdlWdqUcOA003cQB5yUUFvnnoX7N5/oFx44pKWUy5e1DHa5BPbWM9BdoOnnsDEw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b71094f-dd21-4c57-5e53-08df60861eb6
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 23:48:46.9370
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jcEFJ8aDRvxw2X0+q4T1BqZQzxVgWCP/rrsLLFG137Arbpk8Eih82y8zEPvvQCx3l9rWRgidGjtJpScIdfcUww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW6PR11MB8440
X-OriginatorOrg: intel.com

On Wed, Dec 09, 2026 at 02:30:35AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 12 potential
> issues to consider:
> - [High] drm/xe: kill_sync() races with clear-before-set in
>   disable_scheduling()
> - [High] drm/xe: kill_sync() can return before in-flight run_job/resume
>   enables GuC
> - [High] drm/xe: guc_exec_queue_kill_sync() times out after VF migration
>   recovery
> - [High] drm/xe: killing a multi-queue secondary disables the live
>   primary queue
> - [High] drm/xe: guc_exec_queue_kill_sync() returns before pending GT
>   reset halts GPU
> - [Medium] drm/xe: fixed 5s kill_sync() timeout ignores
>   preempt_timeout_us on suspend
> - [Medium] drm/xe: missing vf_recovery and wedge guards in
>   guc_exec_queue_kill_sync()
> - [Medium] drm/xe: guc_exec_queue_kill_sync() exits early during VF
>   migration recovery
> - [Medium] drm/xe: missing unplug check in guc_exec_queue_kill_sync()
> - [Medium] drm/xe: missing release-acquire on
>   submission_state.initialized for kill_wq
> - [Medium] drm/xe: spurious and GT-wide kill_wq broadcast wakeups in
>   handle_sched_done()
> - [Low] drm/xe: redundant kill_wq contradicts kerneldoc and adds
>   spurious wakeups
> --
> 
> commit e3640489da8086504ca44ac8221773cdf941f1fb
> Author: Daniel Charles <daniel.charles@intel.com>
> 
> drm/xe: Synchronously wait for queue kill on FD close
> 
> This patch splits FD close teardown into two passes so all exec queues are
> killed in parallel before waiting for GuC scheduling to stop via a new
> xe_exec_queue_kill_sync() callback backed by a dedicated kill_wq wait queue.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> > index 0f3309c7a3f1a..9a8c13180db69 100644
> > --- a/drivers/gpu/drm/xe/xe_device.c
> > +++ b/drivers/gpu/drm/xe/xe_device.c
> > @@ -196,8 +196,13 @@ static void xe_file_close(struct drm_device *dev, struct drm_file *file)
> >  		if (q->vm && q->hwe->hw_engine_group)
> >  			xe_hw_engine_group_del_exec_queue(q->hwe->hw_engine_group, q);
> >  		xe_exec_queue_kill(q);
> > +	}
> > +
> > +	xa_for_each(&xef->exec_queue.xa, idx, q) {
> > +		xe_exec_queue_kill_sync(q);
> >  		xe_exec_queue_put(q);
> >  	}
> > +
> >  	xa_for_each(&xef->vm.xa, idx, vm)
> >  		xe_vm_close_and_put(vm);
> 
> [Severity: High]
> Can killing a multi-queue secondary queue here (or in
> xe_exec_queue_destroy_ioctl()) disable a still-live primary queue?
> 

I think this part is fine + intent. See my reply to the previous patch.

> Deferring xe_exec_queue_put() to the second loop leaves q->refcount non-zero
> when STATIC_MSG_KILL runs, exposing __guc_exec_queue_process_msg_kill() from
> commit "drm/xe: Disable scheduling early on FD close to avoid CAT error
> cascade".  That handler resolves primary = xe_exec_queue_multi_queue_primary(q)
> unconditionally and calls disable_scheduling(primary, true) even when only a
> secondary was killed.
> 
> That overwrites the live primary's preemption timeout to 1 us, trips the
> !exec_queue_pending_disable(q) assertion in guc_exec_queue_run_job(), and
> causes submit_exec_queue() to send GUC_CONTEXT_ENABLE while
> GUC_CONTEXT_DISABLE is still pending.
> 

Yea, the assert in run_job isn't quite right... That would need to be
tweaked or we'd have to have __guc_exec_queue_process_msg_kill set
killed on the primary queue too.

> [ ... ]
> 
> > diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> > index f28af714e7849..3241a7e261005 100644
> > --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> > +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> > @@ -981,6 +981,7 @@ static void vf_start_migration_recovery(struct xe_gt *gt)
> >  		smp_wmb();	/* Ensure above writes visible before wake */
> >  
> >  		xe_guc_ct_wake_waiters(&gt->uc.guc.ct);
> > +		xe_guc_submit_wake_kill_waiters(&gt->uc.guc);

I said this in previous rev - xe_guc_submit_wake_kill_waiters isn't need
just make this normal CT waiter like anything else.

> 
> [Severity: Medium]
> Should VF migration recovery wake guc_exec_queue_kill_sync() and let it exit
> early via vf_recovery(guc)?
> 
> Unlike a GT reset or device wedge, VF migration preserves GuC contexts and
> vf_post_migration_recovery() resumes them via GUC_ACTION_VF2GUC_RESFIX_DONE
> before vf_post_migration_kickstart() unpauses schedulers to run CLEANUP or
> TDR.  If xe_file_close() exits kill_sync early on a long-running VM,
> xe_vm_close() does not wait on job fences or CT TLB invalidations (which
> return -ECANCELED during recovery) and frees the page tables before
> RESFIX_DONE, letting GuC schedule the migrated context against freed memory.
> 
> Note that waiting across VF recovery also requires replaying KILL on unpause
> so idle killed queues do not time out once recovery finishes.
> 
> > diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> > index 6c938aa4e1545..bf220b98c26fc 100644
> > --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> > +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> > @@ -326,6 +326,7 @@ int xe_guc_submit_init(struct xe_guc *guc)
> >  	gt->exec_queue_ops = &guc_exec_queue_ops;
> >  
> >  	xa_init(&guc->submission_state.exec_queue_lookup);
> > +	init_waitqueue_head(&guc->submission_state.kill_wq);
> >  
> >  	primelockdep(guc);
> >  
> > @@ -560,6 +561,26 @@ static bool vf_recovery(struct xe_guc *guc)
> >  	return xe_gt_recovery_pending(guc_to_gt(guc));
> >  }
> >  
> > +static void guc_wake_kill_waiters(struct xe_guc *guc)
> > +{
> > +	/* wq_has_sleeper() implies a full barrier, pairing with the waiter */
> > +	if (wq_has_sleeper(&guc->submission_state.kill_wq))
> > +		wake_up_all(&guc->submission_state.kill_wq);
> > +}
> > +
> > +/**
> > + * xe_guc_submit_wake_kill_waiters() - Wake exec queue kill_sync waiters
> > + * @guc: the &xe_guc
> > + *
> > + * Wake any exec queue kill_sync waiters so they re-evaluate their wait
> > + * condition, e.g. after VF migration recovery has started.
> > + */
> > +void xe_guc_submit_wake_kill_waiters(struct xe_guc *guc)
> > +{
> > +	if (guc->submission_state.initialized)
> > +		guc_wake_kill_waiters(guc);
> > +}
> 
> [Severity: Medium]
> Does xe_guc_submit_wake_kill_waiters() need acquire-release ordering on
> guc->submission_state.initialized?
> 

Again just use xe_guc_ct_wake_waiters and drop
xe_guc_submit_wake_kill_waiters.

> During VF probe, xe_irq_install() and xe_memirq_init_guc() run before
> xe_guc_submit_init(), so vf_mem_irq_handler() can invoke
> vf_start_migration_recovery() -> xe_guc_submit_wake_kill_waiters() in
> hardirq context concurrently with xe_guc_submit_init().  When CONFIG_LOCKDEP
> is disabled, primelockdep() is a no-op and there is no release barrier
> between init_waitqueue_head(&guc->submission_state.kill_wq) and
> guc->submission_state.initialized = true.
> 
> On weakly ordered architectures, the IRQ handler can observe
> initialized == true while kill_wq.head.next is still NULL, making
> waitqueue_active() return true and crashing in __wake_up_common().  Using
> smp_store_release() and smp_load_acquire() on initialized (or initializing
> kill_wq before xe_irq_install()) would close this race.
> 
> [ ... ]
> 
> > @@ -2347,6 +2369,28 @@ static void guc_exec_queue_kill(struct xe_exec_queue *q)
> >  	xe_guc_exec_queue_trigger_cleanup(q);
> >  }
> >  
> > +static void guc_exec_queue_kill_sync(struct xe_exec_queue *q)
> > +{
> > +	struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
> > +	struct xe_guc *guc = exec_queue_to_guc(primary);
> > +	long ret;
> > +
> > +	xe_assert(guc_to_xe(guc), exec_queue_killed(q));
> > +
> > +	ret = wait_event_timeout(guc->submission_state.kill_wq,

Again use existing CT WQ.

> > +				 (!exec_queue_enabled(primary) &&
> > +				  !exec_queue_pending_disable(primary) &&
> > +				  !exec_queue_pending_enable(primary)) ||
> > +				 xe_guc_read_stopped(guc) ||
> > +				 vf_recovery(guc) ||
> > +				 exec_queue_wedged(primary), HZ * 5);
> 
> [Severity: High]
> Can guc_exec_queue_kill_sync() return prematurely during the window between
> clear_exec_queue_enabled() and set_exec_queue_pending_disable()?
>

In disable_scheduling / disable_scheduling_deregister,
set_exec_queue_pending_disable and clear_exec_queue_enabled need their
ordering inverted.
 
> Both disable_scheduling() and disable_scheduling_deregister() clear
> EXEC_QUEUE_STATE_ENABLED before setting EXEC_QUEUE_STATE_PENDING_DISABLE:
> 
> CPU0 (xe_file_close)                CPU1 (submit_wq)
> xe_exec_queue_kill(q)
> guc_exec_queue_kill_sync(q)
>                                     disable_scheduling(primary, true)
>                                       clear_exec_queue_enabled(primary)
>   wait_event_timeout() sees all 3
>     scheduling bits 0               <-- premature return
>   xe_vm_close_and_put(vm)             set_exec_queue_pending_disable(primary)
>     xe_vm_pt_destroy(vm)              xe_guc_ct_send(GUC_CONTEXT_DISABLE)
> 
> This lets xe_file_close() tear down VM page tables before GuC has even been
> sent GUC_CONTEXT_DISABLE, reproducing the CAT errors and engine resets (and
> on LR preempt-fence VMs, xe_exec_queue_kill() already signals q->lr.pfence
> with -ENOENT).  Setting PENDING_DISABLE before clearing ENABLED and testing
> all three bits in one atomic_read() would avoid the transient all-zero state.
> 
> [Severity: High]
> Can guc_exec_queue_kill_sync() also return while an in-flight
> guc_exec_queue_run_job() or __guc_exec_queue_process_msg_resume() is about
> to enable scheduling?
>

This is a pretty convoluted race but seemly possible.

I guess in worst possible case we'd accidentially return early on
guc_exec_queue_kill_sync and possibly take a GPU page fault. This isn't
fatal, just not ideal. So I think we can live with this race.

> guc_exec_queue_run_job() checks exec_queue_killed() only once before
> register_exec_queue() and emit_job(), and submit_exec_queue() never
> re-checks it before sending GUC_CONTEXT_ENABLE:
> 
> CPU0 (xe_file_close)                CPU1 (submit_wq)
>                                     guc_exec_queue_run_job(job)
>                                       checks !killed (still false)
>                                       register_exec_queue() ...
> xe_exec_queue_kill(q)
>   queues STATIC_MSG_KILL
> guc_exec_queue_kill_sync(q)
>   all 3 scheduling bits are 0       <-- returns before KILL runs
> xe_vm_close_and_put(vm)
>   xe_vm_pt_destroy(vm)
>                                       submit_exec_queue(q, job)
>                                         send GUC_CONTEXT_ENABLE
> 
> Because submit_wq is ordered, STATIC_MSG_KILL sits behind the active run_job
> or RESUME item while all three scheduling bits are still 0, allowing page
> tables to be destroyed before GuC enables the context.
> 
> [Severity: High]
> Will guc_exec_queue_kill_sync() time out after VF migration recovery
> completes on an idle, previously enabled queue?
> 
> If VF migration starts between xe_exec_queue_kill() and
> xe_exec_queue_kill_sync(), __guc_exec_queue_process_msg_kill() drops
> STATIC_MSG_KILL on vf_recovery(guc) (or
> guc_exec_queue_revert_pending_state_change() reverts PENDING_DISABLE back to
> EXEC_QUEUE_STATE_ENABLED without marking a KILL replay).  When recovery
> finishes, guc_exec_queue_unpause() has no KILL replay and
> xe_guc_exec_queue_trigger_cleanup() is a no-op with an empty pending_list.
> 
> guc_exec_queue_kill_sync() then stalls for 5 seconds per affected queue,
> triggers a spurious GT reset, and returns with the queue still enabled.
> 

This one look right. VF migration looks to be broken...

We'd likely need some state replay a KILL message.

> [Severity: Medium]
> What happens if xe_file_close() runs after drm_dev_unplug() in
> xe_device_remove() and before devres_release_all() runs guc_submit_fini()?
> 
> Once dev->unplugged is set, __guc_exec_queue_process_msg_kill() returns
> early on !bound and guc_exec_queue_timedout_job() returns early on
> !drm_dev_enter(), leaving EXEC_QUEUE_STATE_ENABLED set with no kill_wq
> wakeup.  If xe_bo_pci_dev_remove_all() takes 5 seconds or more,
> guc_exec_queue_kill_sync() times out and calls xe_gt_reset_async(q->gt) on
> the unplugged device, where gt_reset_worker() runs MMIO forcewake and
> do_gt_reset() without checking drm_dev_enter().  Checking
> drm_dev_is_unplugged() here and waking kill_wq after drm_dev_unplug() would
> avoid this.

Right, I think kill_sync needs hotplug protection and bail if the device
is unplugged.

> 
> [Severity: High]

Convoluted race, I don't think we need to worried about.

> Is it safe for guc_exec_queue_kill_sync() to return as soon as
> xe_guc_read_stopped(guc) is set or xe_gt_reset_async() is queued, without
> waiting for do_gt_reset() to halt the GPU?
> 
> guc_submit_reset_prepare() sets submission_state.stopped and wakes kill_wq
> before gt->reset.worker even runs.  For long-running and fault-mode VMs,
> xe_vm_resv(vm) holds no unsignaled job or preempt fences after
> xe_exec_queue_kill(), so xe_file_close() immediately runs xe_pt_clear() and
> xe_vm_pt_destroy() to free page-table and user BO backing memory while the
> un-reset GPU is still executing the context, causing GPU DMA use-after-free
> and CAT/IOMMU faults.  Waiting for the reset (for example via
> xe_gt_wait_for_reset() or xe_guc_submit_reset_wait()) would ensure hardware
> execution has stopped before VM teardown.
>
> > +	if (!ret) {
> > +		xe_gt_warn(q->gt, "Queue kill failed to respond, guc_id=%d\n",
> > +			   primary->guc->id);
> > +		xe_gt_reset_async(q->gt);
> > +	}
> > +}
> 
> [Severity: Medium]
> Is a hardcoded HZ * 5 timeout sufficient when a SUSPEND message is already
> in flight on submit_wq?
> 
> __guc_exec_queue_process_msg_suspend() can sleep for up to
> q->vm->preempt.min_run_period_ms and then calls disable_scheduling(q, false),
> which honors q->sched_props.preempt_timeout_us (configurable up to 10
> seconds via sysfs).  When their sum exceeds 5 seconds,
> guc_exec_queue_kill_sync() times out spuriously and triggers a GT reset
> disrupting unrelated workloads.  Accounting for both values as
> guc_exec_queue_wait_suspend_done() does would avoid false timeouts.
> 

Prexisting and Himal is looking at fixing this a seperate series.

> [Severity: Medium]
> Should this timeout path guard xe_gt_reset_async() with !vf_recovery(guc)
> and !exec_queue_wedged(primary)?
> 

This is correct, xe_gt_reset_async shouldn't be called on those
conditions.

> If vf_recovery(guc) becomes true right at timeout, xe_gt_reset_async() calls
> xe_guc_submit_reset_prepare(), which hits xe_gt_WARN_ON(guc_to_gt(guc),
> vf_recovery(guc)) and returns 0 without setting submission_state.stopped.
> xe_gt_reset_async() then queues gt->reset.worker with stopped == 0, tripping
> the stopped == 1 assertions in xe_guc_submit_stop()/xe_guc_submit_start()
> and underflowing stopped to -1.
> 
> Similarly, if exec_queue_wedged(primary) is set in no-reset wedge mode at
> timeout, xe_gt_reset_async() sets stopped = 1 before gt_reset_worker() exits
> early on xe_wedged(), leaving submission_state.stopped stuck at 1.
> 
> [ ... ]
> 
> > @@ -3482,6 +3528,7 @@ static void handle_sched_done(struct xe_guc *guc, struct xe_exec_queue *q,
> >  		clear_exec_queue_pending_enable(q);
> >  		smp_wmb();
> >  		wake_up_all(&guc->ct.wq);
> > +		guc_wake_kill_waiters(guc);
> >  	} else {
> >  		bool was_pending;
> >  
> > @@ -3527,6 +3574,7 @@ static void handle_sched_done(struct xe_guc *guc, struct xe_exec_queue *q,
> >  		 */
> >  		smp_wmb();
> >  		wake_up_all(&guc->ct.wq);
> > +		guc_wake_kill_waiters(guc);
> >  	}
> >  }
> 
> [Severity: Medium]

Drop guc_wake_kill_waiters as discussed.

> Does calling guc_wake_kill_waiters() unconditionally in both branches of
> handle_sched_done() cause spurious wakeups and lock contention under
> ct->lock?
> 
> In the runnable_state == 1 branch, EXEC_QUEUE_STATE_ENABLED remains set so
> guc_exec_queue_kill_sync()'s wait condition cannot become true; every enable
> G2H while any FD is closing triggers a spurious broadcast wakeup of kill_wq.
> In the runnable_state == 0 branch, broadcasting wake_up_all() on a single
> GT-wide kill_wq for every disable G2H (including non-killed LR suspends and
> secondary queues) wakes all M concurrently closing processes while ct->lock
> is held by receive_g2h(), causing O(M^2 * K) wakeups and kill_wq.lock
> contention that stalls GT CT traffic.
> 
> [ ... ]
> 
> > diff --git a/drivers/gpu/drm/xe/xe_guc_types.h b/drivers/gpu/drm/xe/xe_guc_types.h
> > index 6da43691e54c5..0f8d1a5e3aea7 100644
> > --- a/drivers/gpu/drm/xe/xe_guc_types.h
> > +++ b/drivers/gpu/drm/xe/xe_guc_types.h
> > @@ -93,6 +93,12 @@ struct xe_guc {
> >  		atomic_t reset_blocked;
> >  		/** @submission_state.lock: protects submission state */
> >  		struct mutex lock;
> > +		/**
> > +		 * @submission_state.kill_wq: wait queue for exec queue kill_sync
> > +		 * waiters, kept separate from &xe_guc_ct.wq so that waking them
> > +		 * from the G2H handler does not wake every CT waiter.
> > +		 */
> > +		wait_queue_head_t kill_wq;
> 
> [Severity: Low]
> As reported by Matthew Brost on v3 [1], is a dedicated kill_wq needed here
> instead of reusing guc->ct.wq?
> 

Yes, this is must fix.

Matt

> The kerneldoc comment says kill_wq is kept separate so waking kill_sync
> waiters from the G2H handler does not wake every CT waiter, but
> handle_sched_done() still unconditionally calls wake_up_all(&guc->ct.wq)
> immediately before guc_wake_kill_waiters(guc) in both branches (as do
> guc_submit_reset_prepare() and vf_start_migration_recovery()).  Every other
> scheduling-state waiter in xe_guc_submit.c waits on guc->ct.wq, and
> xe_gt_wedge_declare() already wakes guc->ct.wq via
> guc_submit_reset_prepare().
> 
> [1] https://lore.kernel.org/r/atJPKWl8hPAfPm3k@gsse-cloud1.jf.intel.com
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209015854.144585-1-daniel.charles@intel.com?part=3
