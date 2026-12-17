Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=192.198.163.4
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797487992;
	b=itN82nTzbp7lpMcDwST91aMlQE/fQQ2gs3xqfShNlX1jYaUgro6OOXkEWxw9GPP1OA7D
	 ul/UeUi9GPDFA1R4AlUOdTatSHbHpJKchUv34ZKq0q03Q4/ueZnF79Q5FN1P55HJDON7l
	 RiDnjYNFDv+ouD5ahXp1O/JHYm4uBvSZdUvbbCRi3sWWK6BaFmKyoflam+avuAS8oC2bc
	 mf19cvVjg6SVIT0GeACWoE37q4c12pQgnIrda19VvZcLC8F+1Qu4IALCjaSLVfbWJPx7Z
	 sdJf5iZJ+5Hw0ygq0hhP42vqvrUHMk7ZY9FbDJsWg6rDsIecJK0PZyfQhnHr2jUFwUQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797487992;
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
	bh=lneCls0SVSDmOeLnKMCQmbsCfdMh/Fwp2i+kom4Hlns=;
	b=GqQVo38BwFxCBAX0QaBTN7yPJFe6MIiEQLfRZPhpzdqFs2DhYPzvtt0cVoxyk7yAru80
	 ykceVVGM3FiTVDE2bBn6Dtq3ZdgHEKWBwhLKiTTg2/QlcQrvjPh+IX8n8PrhfhirWA468
	 6FiV3EFUajS659xUg/d+u6KhfKs1FGUS9RHKYrb9/cUWJq01j3V8wkdIOy5tZ7/MVS8vz
	 6w0r9BMNMkQhgEB0Oid2Iuh6FM0JVyD6tuMcF1Qz6i2tZxfmlF3lNs7hET0p3pHDpu26/
	 8n1Gc/fGggL9KRCeeTcYllJoFLvN/UJc98LDry2rJ/+DXeumJDdqioKERJEGaFFzpcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="kerG//GG";
	arc=fail smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C02D606A321
	for <sashiko-reviews@lists.linux.dev>; Thu, 17 Dec 2026 06:13:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C02D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kerG//GG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797487990; x=1829023990;
  h=date:from:to:cc:subject:message-id:references:
   content-transfer-encoding:in-reply-to:mime-version;
  bh=4GZQ+skg9k//RwuIUxD8vJ8Se6MqQlnCtFwVocYjsJ4=;
  b=kerG//GGrMh4VDs7/8WKIXkgOguCGeMoYPUtEenmzyrDA/m9lw20PzB0
   oVD1aFVe045+uTZ5p2+4YgkMMQFjQwHmNfapYW6q4p0m6WVSZdl0xuSs4
   20RJkrthET4D605TR2Ngm2EsdLML8GNN39RNIomI16eIkeWulq0g8vKzZ
   hV+ITb/NNAzg9kzkbfs2w0oobT4CiAZHmbk/Tj4h5E6ogaEHCN5h9ogod
   Ba9UFXePK9QFe8wi+3L7zs3ui47O07k783C3UMegXQteUvRnT6OpWnT70
   jBBGmqhRQCnWIX78WwsA/X7HVV5JdXC5rUbNtGd1FeMf9mTR48qx51oc0
   Q==;
X-CSE-ConnectionGUID: vSko+0uUQDOycx4vi39t0w==
X-CSE-MsgGUID: XTtqnqnaRcetl7fzPVN7Xg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="1358979"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1358979"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:13:10 -0800
X-CSE-ConnectionGUID: KzkFTV+ZQxiWLvgtahFJLA==
X-CSE-MsgGUID: vbBuuA2/QIKP7jqGwc8Pjw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18095507"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
  by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 22:13:10 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:13:09 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 22:13:09 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.19) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:13:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WdECZb0Gr1MjdLynvCR+a+qdLEvpfaf6RmvUCfe+u02TqqzhrZ+Ev/cSwdfusOAEulocIHtBPpNwsm8AOVHXiRDmLGMlY/h/INdVpOWT3YlgYaH1NyjVqJBvGCi6RaNc+bDVXqbsMTkqsNlyKyk+zlSSmHyQe0W6OJyBcoPrM30chsAJ5Wp+FnO9o7U6XaYVXnd2wGf89/yBy+ahGiz/OZDR30yyMrWTYolVmZrYd3g1q9OEim13LCACyGDNPP/4FQVSjo6lDrgbOvf56n73eI9/DoMlGEY55dD0iSXk+Sp//G1INNw4R3BBUqaAhTR9QNEyAA02xW1WJmPLX7bIvw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=csCvE3GgnwqPUBMmCn/a9vEOFKJSXf3GDMQZ/Hjcm6g=;
 b=phSn1k6Yew4xaJLouv7zib9btW9EA1tkdf1FmxgFZxjojIhGseOkVAD4SgGtagsZCFe6Xsew+Db1Z8dvUb0MEj9s8/LDt8aFiTcLiLn9JIsUOdnDG04tE/PH+GRnbJ/v1JBhajRnwUuAm3qA9cDfXGT7PFfRCCKL+3fLdSac1HQbWMtSgM4jwhPhMSzjvlfvzguqx7dtjsSX5oCmO7M/Nhpaqj3CIdQ+OCkpHgSX1Pu4KPr9g7q7my7xvdtwyTyYQr9Q1lpZhsD9qtV5Y8sCclgC+pT53UGCWIT810IsRd3SNBkb/U2mAwhhKEvzNKwmooUz5v6fWPaxmviahcwGjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ0PR11MB4960.namprd11.prod.outlook.com (2603:10b6:a03:2ac::7) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 06:13:01 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 06:13:01 +0000
Date: Wed, 16 Dec 2026 22:12:59 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <sashiko-reviews@lists.linux.dev>
CC: Matthew Auld <matthew.auld@intel.com>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 2/6] drm/xe/dma-buf: keep non-p2p imported buffers in
 system memory
Message-ID: <ayN9axmEDmdwE62V@gsse-cloud1.jf.intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-2-0c580467a11d@intel.com>
 <sashiko-outbox-274074@kernel.org>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-274074@kernel.org>
X-ClientProxiedBy: MW4PR04CA0224.namprd04.prod.outlook.com
 (2603:10b6:303:87::19) To CO1PR11MB4787.namprd11.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ0PR11MB4960:EE_
X-MS-Office365-Filtering-Correlation-Id: 2789e686-093e-4b17-6d16-08df5c04cdd1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;ARA:13230040|23010399003|366016|376014|1800799024|11063799006|56012099006|4143699003|5023799004|22082099003|18002099003|261026140227099003|261021121427099003|261102123227099003|261009223027099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: bRRg/H4xqB/d6AOdiRaPwxdFPGQph7+WHP+1I/Y5dH2Ptk0RNoH3jc4aNYhZUOqntFGIeRRlotFSFHOieGD5ORoPAQMuUvoezOV0W6WGX9vqEeqUGzlRSd8QcV6aw4C2ESYIWL4z4FhpJc2wh3D6bQ6dSJKaPofcvqdnojQGGngjkYF6vhHwaAmxdBdWtpHgc05G+3BsXTD+hdw8D+vuHTDnq7k/pqoCmK5WQbznKHNaGwlaxFP1P+1ozC4kt90ajC//G9ZOtF2fqulw58AsLxi7gQIheb7z9aYeFgaSy97KdLTLrP/7GmV5N4NRp9YruOJgufZ/emEOS2ga4nFC1Oj++AdA3u290QLDD4DSwXYq8wrRT4YFnRG6qLPpEv8EuslScgpJwZ4So/VkbBJACh+R7ri3KAPQOpG0/WsHEcjKuYRkUDzRJ45HtT3REM2sGO9UYGEncgqsDEwS5H0/ZgzDZOYy34Tnq/8094HspyIV9+nClv78CFrONpRZWbeYhSOBMb9FoM6NVhwCefw8sL2Nmq1jzXlNBMWS+dVlDblIDR9pXCjMJW9yegK2CGDC+EU0AHxnl3YT/4CP31/Tz0lm8Lona2Be/d1MZkRGzlc=
X-Forefront-Antispam-Report: CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO1PR11MB4787.namprd11.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(56012099006)(4143699003)(5023799004)(22082099003)(18002099003)(261026140227099003)(261021121427099003)(261102123227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?YTIp0Dnm+nLJP4juXMb30iT87IVfzNkLzAIlz0t7oiEHi/4GUyiGpe7qU4?=
 =?iso-8859-1?Q?ukciLNSO9r3ukrUtol9NIDZxSGGF3xIWmFwNWYn94vmXTRt825jk6RlDJ9?=
 =?iso-8859-1?Q?EJ0hC/F8x4ES1F7iKPxjy+Otslr3A5DF5TebVbJ27MfR/0jUZk82OTo8AO?=
 =?iso-8859-1?Q?qwtiGE3rjNMzeeVdqFmR7Pd7se8FahhsECrmOq6VVm3n4HJX6G0hNyWC5v?=
 =?iso-8859-1?Q?i+Pw3eU5Ia9AgVYwr0I5/DImsHimqwSXpGrZvuM9LU2PaDlNwNBivH6D7i?=
 =?iso-8859-1?Q?imcNMwPlWR+7lnnepFvIEp0AhgBhB8Ua083CwgtFMcbcLH/oOdiRsWdnxs?=
 =?iso-8859-1?Q?B8scAmFFQ3Z83Hdlx+1g7fRtnk1RZ+a+WzYdB+bC63iuDtEJXTEPbpFmSW?=
 =?iso-8859-1?Q?nQuyMOLifRemHxv6XdMSe3+OIFo7A2kKt6cfcjqMZH07IkrBoxC14DtFAS?=
 =?iso-8859-1?Q?T4YkwQ7xAIhSDvUDblw1j6gkrTGOxkCODVRc2FbKoekadDpeH0nWTrgLRI?=
 =?iso-8859-1?Q?xgvqrg+OQpOk4H8vXSPaKSsoKN6Hww8rqmpQXzJTlRp3H60RONLm0Cfe1q?=
 =?iso-8859-1?Q?fy/I9d7b4oJmmsh98lokiZkDSTAKP7J5zaoaOKgA5Yr1AwMv9S37hsHzHd?=
 =?iso-8859-1?Q?f2CUHKUMpnNA6hxalK0wG6zqZZ10uKsVJ8xHlZWaC+dxi0eI5QkNmYSkCE?=
 =?iso-8859-1?Q?o3smhzcf51v9Dc5cWaALjNBXaOIX0jJI+mB9+kBYh5eND6giA8xLynDCUS?=
 =?iso-8859-1?Q?RRJMVUQkOcDBMVqETuVXJEfrL6IUqMaIyNvQLKb+VDKcnNWfhNxJ0Ncbe6?=
 =?iso-8859-1?Q?Vo19H4s5Szu9jpdCZX0Cc6b41qtKk07Bm9j6QHr77V4bm3elSm60bf8mIK?=
 =?iso-8859-1?Q?PEKUzYbZWn9c7QiLKjEWRdb296Y8vdLwfg6o1LXBGWklXHs7tH4qPBjQFK?=
 =?iso-8859-1?Q?1xsK+4kgUxBFMctqi2EG3+BhtUE8LfD4o+AGx+9D8E8h+DxaUWkrwsOgJJ?=
 =?iso-8859-1?Q?YMaSuKdiGFDQVi4Mqli+YchsPIPhottMPaFLvvzHoTn/UWrsgjyXAZqfo/?=
 =?iso-8859-1?Q?O54FX9zmm/IlqACoBtL8ddovS7ceDcPb8h9xrPWPUAFnceRjucAQV3fo6T?=
 =?iso-8859-1?Q?YM9H3ph8lSH1ckvkirGBF0pUaXkkiD0ws4OA6pKgwEjelUQ09fbzKwg5DE?=
 =?iso-8859-1?Q?7qS3uZXIhLSILJ/nc0sQ/ColkMtewxEm21S0uf+yPVzpu3BmhnMknyLYUa?=
 =?iso-8859-1?Q?xFQfSkKlboEwBWqugPtgHFgLRnTqwllH3kteaRFgUsxmzSXhhohGF/Vpx/?=
 =?iso-8859-1?Q?BjkQRtdcoks/GMi0Tr++LAvI/QNGngTYk17EkWorwvZdyhzcw6t2EFsnNh?=
 =?iso-8859-1?Q?XoS5KpAHUGuunxqla+iliHrNWMyWKh1dHqxm+wjtZWUiQIgsahF5J6Yy72?=
 =?iso-8859-1?Q?TbnG3luav6691RtofZeLwHdutrUecimKEkTqxJIQjOxm++mUfhobXnojLL?=
 =?iso-8859-1?Q?g54jQl0Nl/EixdlHX+WjvVqYgMIXALHtdMGrf5sNE6B0S7/+4Y1kJPngcs?=
 =?iso-8859-1?Q?lFIXoRLi6/nN8bbAQH+7q1NSzvG3EzzVte27e2yNcWJwsfwxuDU5qZPhAv?=
 =?iso-8859-1?Q?RmB6m5MjAacgc/1CoR7hB/R/NByONwkLSY1fzqxDosrAtoHoVRnqH/rKd/?=
 =?iso-8859-1?Q?KZTkIR6nBN0uEevltkF15N9vCtIxXB4n9zVk+rK45l+50YD3Nlb1RvYBaq?=
 =?iso-8859-1?Q?Nw9TEC48jieYSTqZUZhOnz7NnPEzbqbn0tuupeYmKLDA9iVWdk4N8n7hYM?=
 =?iso-8859-1?Q?Max7Re9qtA=3D=3D?=
X-Exchange-RoutingPolicyChecked: haSiCYU5dOm4nRiXWut739heELwnU40Ya6X8Q1bgBSJlAe/BHH+lNL/slb3w1Beg4jSJV46HxTDvpAJZfU3c5xlGDpmMj3NkTnqTYy7kI9cGLVXJIrvaL+l+IFYQf1cDgaqO7zgZqj6kXefxbZOJAJfU0B64ycX5fI7Fmrt7my6cM6AYpQj1kwh5UhFNeFl+Vn/+t++UvSVqqsDIIXPqby5tuOQ+vJeSVrHmnDnCYYEXC6KFcmIIoEfhDm58P32Pxikkbzd2ZRplsvKGHq+HP3adnm0nTPuQe4efQ3PTc7EqKD/F/gudkkTl5vlbj64Y4KTLLvl3G1ByFBttv0jFKw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2789e686-093e-4b17-6d16-08df5c04cdd1
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:13:01.3984
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aBPAgMmKxoT9T2ANFuCE6vvv3UVsexeQ9LrUmXIysU9KNymizIx05uhDuYGo3sxHlq4KwpJCKV3O9GA0ppdWNg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4960
X-OriginatorOrg: intel.com

On Wed, Dec 16, 2026 at 09:59:13PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] drm/xe: xe_dma_buf_detach() leaves detached BOs stranded in
>   XE_PL_TT
> --
> 
> commit 8289ce2f666d027f85d05b45f32ba5c694ffa789
> Author: Matthew Auld <matthew.auld@intel.com>
> 
> drm/xe/dma-buf: keep non-p2p imported buffers in system memory
> 
> This commit adds a sticky XE_PL_TT placement flag for VRAM-capable BOs
> migrated to system memory for non-p2p dma-buf attachments, so subsequent
> validations keep them in system memory until the non-p2p attachment
> detaches or memory pressure forces a fallback.
> 
> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9415
> 
> > diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
> > index 90c9b90de552c..b23fcfebae5bd 100644
> > --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> > +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> > @@ -59,6 +59,23 @@ static void xe_dma_buf_detach(struct dma_buf *dmabuf,
> >  			      struct dma_buf_attachment *attach)
> >  {
> >  	struct drm_gem_object *obj = attach->dmabuf->priv;
> > +	struct xe_bo *bo = gem_to_xe_bo(obj);
> > +
> > +	if (!attach->peer2peer) {
> > +		bool has_non_p2p = false;
> > +		struct dma_buf_attachment *a;
> > +
> > +		dma_resv_lock(dmabuf->resv, NULL);
> > +		list_for_each_entry(a, &dmabuf->attachments, node) {
> > +			if (!a->peer2peer) {
> > +				has_non_p2p = true;
> > +				break;
> > +			}
> > +		}
> > +		if (!has_non_p2p)
> > +			xe_bo_reset_sticky_placement(bo);
> > +		dma_resv_unlock(dmabuf->resv);
> > +	}
> >  
> >  	xe_pm_runtime_put(to_xe_device(obj->dev));
> >  }
> 
> [Severity: Medium]
> Can resetting bo->sticky_tt here leave a previously bound BO stranded in
> XE_PL_TT after the non-p2p importer detaches?
> 
> While the non-p2p attachment is active, a dGPU submission validates the BO
> in XE_PL_TT via xe_gpuvm_validate(), removing vm_bo from gpuvm->evict.list
> with drm_gpuvm_bo_evict(vm_bo, false).  When the importer later detaches,
> xe_bo_reset_sticky_placement() only clears bo->sticky_tt.
> 
> Because drm_gpuvm_validate_locked() only validates entries on
> gpuvm->evict.list, later submissions will never call xe_bo_validate() on
> this BO again.  The buffer stays in system memory over PCIe bandwidth
> instead of migrating back to VRAM.
> 
> Marking the BO's bound drm_gpuvm_bo entries evicted with
> drm_gpuvm_bo_evict(vm_bo, true) under the held dmabuf->resv lock (and
> invalidating fault-mode VMAs) would let the next submission revalidate it
> back to VRAM.
> 

I think this one is techincally right. Probably worth adding to the
evicted list if the BO has VRAM placement, right?

Matt

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261216-drm-tip-v1-0-0c580467a11d@intel.com?part=2
